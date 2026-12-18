$ErrorActionPreference = 'Stop'
Push-Location (Join-Path $PSScriptRoot 'firmware\ATU100_N7DCC_dl4jal')
try {
    & gpasm -c -w1 mc_i2c_v03.pic
    if ($LASTEXITCODE -ne 0) { throw 'gpasm fehlgeschlagen' }
    & gplink -o mc_i2c_v03.hex -c -a inhx32 -m mc_i2c_v03.o
    if ($LASTEXITCODE -ne 0) { throw 'gplink fehlgeschlagen' }
    Get-Item mc_i2c_v03.hex,mc_i2c_v03.map
} finally {
    Pop-Location
}
