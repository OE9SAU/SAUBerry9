"""Windows-only launcher: only processes started by Web-Control belong to its job."""
import ctypes as C
from ctypes import wintypes as W
from pathlib import Path
import json
import os
import subprocess
import time

class BasicLimits(C.Structure):
    _fields_=[('PerProcessUserTimeLimit',C.c_int64),('PerJobUserTimeLimit',C.c_int64),
              ('LimitFlags',W.DWORD),('MinimumWorkingSetSize',C.c_size_t),
              ('MaximumWorkingSetSize',C.c_size_t),('ActiveProcessLimit',W.DWORD),
              ('Affinity',C.c_size_t),('PriorityClass',W.DWORD),('SchedulingClass',W.DWORD)]

class IOCounters(C.Structure):
    _fields_=[(name,C.c_uint64) for name in ('ReadOperationCount','WriteOperationCount',
              'OtherOperationCount','ReadTransferCount','WriteTransferCount','OtherTransferCount')]

class ExtendedLimits(C.Structure):
    _fields_=[('BasicLimitInformation',BasicLimits),('IoInfo',IOCounters),
              ('ProcessMemoryLimit',C.c_size_t),('JobMemoryLimit',C.c_size_t),
              ('PeakProcessMemoryUsed',C.c_size_t),('PeakJobMemoryUsed',C.c_size_t)]

class StartupInfo(C.Structure):
    _fields_=[('cb',W.DWORD),('lpReserved',W.LPWSTR),('lpDesktop',W.LPWSTR),
              ('lpTitle',W.LPWSTR)]+[(n,W.DWORD) for n in ('dwX','dwY','dwXSize','dwYSize',
               'dwXCountChars','dwYCountChars','dwFillAttribute','dwFlags')]+[
              ('wShowWindow',W.WORD),('cbReserved2',W.WORD),('lpReserved2',C.POINTER(C.c_ubyte)),
              ('hStdInput',W.HANDLE),('hStdOutput',W.HANDLE),('hStdError',W.HANDLE)]

class ProcessInfo(C.Structure):
    _fields_=[('hProcess',W.HANDLE),('hThread',W.HANDLE),('dwProcessId',W.DWORD),('dwThreadId',W.DWORD)]

def resolve_program(path):
    """Resolve Windows shortcuts without evaluating user-provided shell commands."""
    target=Path(path)
    if not target.is_file():
        raise ValueError('Programmdatei nicht gefunden: '+str(target))
    args=''
    cwd=target.parent
    if target.suffix.lower()=='.lnk':
        ps=Path(os.environ.get('SystemRoot',r'C:\Windows'))/'System32/WindowsPowerShell/v1.0/powershell.exe'
        code=("[Console]::OutputEncoding=[System.Text.UTF8Encoding]::new($false);"
              "$s=(New-Object -ComObject WScript.Shell).CreateShortcut($env:SAUBERRY_WEB_LINK);"
              "@{target=$s.TargetPath;arguments=$s.Arguments;cwd=$s.WorkingDirectory}|ConvertTo-Json -Compress")
        result=subprocess.run([str(ps),'-NoProfile','-NonInteractive','-Command',code],
              env={**os.environ,'SAUBERRY_WEB_LINK':str(target)},capture_output=True,
              timeout=10,creationflags=getattr(subprocess,'CREATE_NO_WINDOW',0),check=True)
        link=json.loads(result.stdout.decode('utf-8-sig'))
        target=Path(link['target'])
        args=link.get('arguments') or ''
        cwd=Path(link['cwd']) if link.get('cwd') else target.parent
    if not target.is_absolute() or not target.is_file() or target.suffix.lower() not in ('.exe','.cmd','.bat'):
        raise ValueError('Verknüpfung muss auf eine EXE-, CMD- oder BAT-Datei zeigen')
    if not cwd.is_dir():
        cwd=target.parent
    return target,args,cwd

class WindowsLauncher:
    def __init__(self):
        if os.name!='nt':
            raise ValueError('Programmstarter ist nur unter Windows verfügbar')
        self.job=None
        self.k=C.WinDLL('kernel32',use_last_error=True)
        self.u=C.WinDLL('user32',use_last_error=True)
        self.cb_type=C.WINFUNCTYPE(W.BOOL,W.HWND,W.LPARAM)
        self._bind(self.k,'CreateJobObjectW',W.HANDLE,[W.LPVOID,W.LPCWSTR])
        self._bind(self.k,'SetInformationJobObject',W.BOOL,[W.HANDLE,C.c_int,W.LPVOID,W.DWORD])
        self._bind(self.k,'QueryInformationJobObject',W.BOOL,[W.HANDLE,C.c_int,W.LPVOID,W.DWORD,C.POINTER(W.DWORD)])
        self._bind(self.k,'CreateProcessW',W.BOOL,[W.LPCWSTR,W.LPWSTR,W.LPVOID,W.LPVOID,W.BOOL,W.DWORD,W.LPVOID,W.LPCWSTR,C.POINTER(StartupInfo),C.POINTER(ProcessInfo)])
        self._bind(self.k,'AssignProcessToJobObject',W.BOOL,[W.HANDLE,W.HANDLE])
        self._bind(self.k,'ResumeThread',W.DWORD,[W.HANDLE])
        self._bind(self.k,'TerminateProcess',W.BOOL,[W.HANDLE,W.UINT])
        self._bind(self.k,'CloseHandle',W.BOOL,[W.HANDLE])
        self._bind(self.u,'EnumWindows',W.BOOL,[self.cb_type,W.LPARAM])
        self._bind(self.u,'GetWindowThreadProcessId',W.DWORD,[W.HWND,C.POINTER(W.DWORD)])
        self._bind(self.u,'PostMessageW',W.BOOL,[W.HWND,W.UINT,W.WPARAM,W.LPARAM])

    @staticmethod
    def _bind(dll,name,restype,argtypes):
        fn=getattr(dll,name)
        fn.restype=restype
        fn.argtypes=argtypes

    def _pids(self):
        if not self.job:
            return set()
        # JOBOBJECT_BASIC_PROCESS_ID_LIST: two DWORDs, then pointer-sized IDs.
        for capacity in (64,256,1024,4096):
            buf=C.create_string_buffer(8+C.sizeof(C.c_size_t)*capacity)
            if self.k.QueryInformationJobObject(self.job,3,buf,len(buf),None):
                count=W.DWORD.from_buffer(buf,4).value
                return {int(v) for v in (C.c_size_t*count).from_buffer(buf,8)}
            if C.get_last_error()!=234: # ERROR_MORE_DATA
                raise C.WinError(C.get_last_error())
        raise RuntimeError('Zu viele Interface-Prozesse')

    def open(self,path):
        if self.job:
            if self._pids():
                return False
            self.close()
        target,args,cwd=resolve_program(path)
        env=dict(os.environ)
        flags=0x00000004|0x00000400 # suspended + Unicode environment
        if target.suffix.lower() in ('.bat','.cmd'):
            exe=Path(os.environ.get('SystemRoot',r'C:\Windows'))/'System32/cmd.exe'
            env['SAUBERRY_WEB_SCRIPT']=str(target)
            # The selected file path stays in a quoted variable; disable delayed expansion.
            command=f'"{exe}" /d /v:off /s /c ""%SAUBERRY_WEB_SCRIPT%"{(" "+args) if args else ""}"'
            flags|=0x00000010 # own console for the batch file
        else:
            exe=target
            command=subprocess.list2cmdline([str(exe)])+(' '+args if args else '')
        envblock=C.create_unicode_buffer('\0'.join(f'{k}={v}' for k,v in sorted(env.items(),key=lambda kv:kv[0].upper()))+'\0\0')
        commandbuf=C.create_unicode_buffer(command)
        job=self.k.CreateJobObjectW(None,None)
        if not job:
            raise C.WinError(C.get_last_error())
        pi=ProcessInfo()
        try:
            limits=ExtendedLimits()
            limits.BasicLimitInformation.LimitFlags=0x00002000 # kill on last job handle close
            if not self.k.SetInformationJobObject(job,9,C.byref(limits),C.sizeof(limits)):
                raise C.WinError(C.get_last_error())
            si=StartupInfo();si.cb=C.sizeof(si)
            if not self.k.CreateProcessW(str(exe),commandbuf,None,None,False,flags,C.cast(envblock,W.LPVOID),str(cwd),C.byref(si),C.byref(pi)):
                raise C.WinError(C.get_last_error())
            # Assign before resuming so even short-lived scripts cannot leave untracked children.
            if not self.k.AssignProcessToJobObject(job,pi.hProcess):
                raise C.WinError(C.get_last_error())
            if self.k.ResumeThread(pi.hThread)==0xffffffff:
                raise C.WinError(C.get_last_error())
            self.job=job
            return True
        except BaseException:
            if pi.hProcess:
                self.k.TerminateProcess(pi.hProcess,1)
            self.k.CloseHandle(job)
            raise
        finally:
            if pi.hThread:self.k.CloseHandle(pi.hThread)
            if pi.hProcess:self.k.CloseHandle(pi.hProcess)

    def close(self):
        if not self.job:return
        try:
            pids=self._pids()
            if pids:
                @self.cb_type
                def notify(hwnd,_):
                    pid=W.DWORD()
                    self.u.GetWindowThreadProcessId(hwnd,C.byref(pid))
                    if pid.value in pids:
                        self.u.PostMessageW(hwnd,0x0010,0,0) # WM_CLOSE, only job-owned windows
                    return True
                self.u.EnumWindows(notify,0)
                end=time.monotonic()+3
                while time.monotonic()<end and self._pids():
                    time.sleep(.15)
        finally:
            # CloseHandle kills any remaining processes in our job, not other app instances.
            self.k.CloseHandle(self.job)
            self.job=None
