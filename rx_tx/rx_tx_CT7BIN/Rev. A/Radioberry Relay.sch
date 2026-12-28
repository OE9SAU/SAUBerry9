<?xml version="1.0" encoding="utf-8"?>
<!DOCTYPE eagle SYSTEM "eagle.dtd">
<eagle version="7.7.0">
<drawing>
<settings>
<setting alwaysvectorfont="yes"/>
<setting verticaltext="up"/>
</settings>
<grid distance="0.1" unitdist="inch" unit="inch" style="lines" multiple="1" display="no" altdistance="0.01" altunitdist="inch" altunit="inch"/>
<layers>
<layer number="1" name="Top" color="4" fill="1" visible="no" active="no"/>
<layer number="2" name="Route2" color="1" fill="3" visible="no" active="no"/>
<layer number="3" name="Route3" color="4" fill="3" visible="no" active="no"/>
<layer number="14" name="Route14" color="1" fill="6" visible="no" active="no"/>
<layer number="15" name="Route15" color="4" fill="6" visible="no" active="no"/>
<layer number="16" name="Bottom" color="1" fill="1" visible="no" active="no"/>
<layer number="17" name="Pads" color="2" fill="1" visible="no" active="no"/>
<layer number="18" name="Vias" color="2" fill="1" visible="no" active="no"/>
<layer number="19" name="Unrouted" color="6" fill="1" visible="no" active="no"/>
<layer number="20" name="Dimension" color="15" fill="1" visible="no" active="no"/>
<layer number="21" name="tPlace" color="7" fill="1" visible="no" active="no"/>
<layer number="22" name="bPlace" color="7" fill="1" visible="no" active="no"/>
<layer number="23" name="tOrigins" color="15" fill="1" visible="no" active="no"/>
<layer number="24" name="bOrigins" color="15" fill="1" visible="no" active="no"/>
<layer number="25" name="tNames" color="7" fill="1" visible="no" active="no"/>
<layer number="26" name="bNames" color="7" fill="1" visible="no" active="no"/>
<layer number="27" name="tValues" color="7" fill="1" visible="no" active="no"/>
<layer number="28" name="bValues" color="7" fill="1" visible="no" active="no"/>
<layer number="29" name="tStop" color="7" fill="3" visible="no" active="no"/>
<layer number="30" name="bStop" color="7" fill="6" visible="no" active="no"/>
<layer number="31" name="tCream" color="7" fill="4" visible="no" active="no"/>
<layer number="32" name="bCream" color="7" fill="5" visible="no" active="no"/>
<layer number="33" name="tFinish" color="6" fill="3" visible="no" active="no"/>
<layer number="34" name="bFinish" color="6" fill="6" visible="no" active="no"/>
<layer number="35" name="tGlue" color="7" fill="4" visible="no" active="no"/>
<layer number="36" name="bGlue" color="7" fill="5" visible="no" active="no"/>
<layer number="37" name="tTest" color="7" fill="1" visible="no" active="no"/>
<layer number="38" name="bTest" color="7" fill="1" visible="no" active="no"/>
<layer number="39" name="tKeepout" color="4" fill="11" visible="no" active="no"/>
<layer number="40" name="bKeepout" color="1" fill="11" visible="no" active="no"/>
<layer number="41" name="tRestrict" color="4" fill="10" visible="no" active="no"/>
<layer number="42" name="bRestrict" color="1" fill="10" visible="no" active="no"/>
<layer number="43" name="vRestrict" color="2" fill="10" visible="no" active="no"/>
<layer number="44" name="Drills" color="7" fill="1" visible="no" active="no"/>
<layer number="45" name="Holes" color="7" fill="1" visible="no" active="no"/>
<layer number="46" name="Milling" color="3" fill="1" visible="no" active="no"/>
<layer number="47" name="Measures" color="7" fill="1" visible="no" active="no"/>
<layer number="48" name="Document" color="7" fill="1" visible="no" active="no"/>
<layer number="49" name="Reference" color="7" fill="1" visible="no" active="no"/>
<layer number="51" name="tDocu" color="6" fill="1" visible="no" active="no"/>
<layer number="52" name="bDocu" color="7" fill="1" visible="no" active="no"/>
<layer number="90" name="Modules" color="5" fill="1" visible="yes" active="yes"/>
<layer number="91" name="Nets" color="2" fill="1" visible="yes" active="yes"/>
<layer number="92" name="Busses" color="1" fill="1" visible="yes" active="yes"/>
<layer number="93" name="Pins" color="2" fill="1" visible="no" active="yes"/>
<layer number="94" name="Symbols" color="4" fill="1" visible="yes" active="yes"/>
<layer number="95" name="Names" color="7" fill="1" visible="yes" active="yes"/>
<layer number="96" name="Values" color="7" fill="1" visible="yes" active="yes"/>
<layer number="97" name="Info" color="7" fill="1" visible="yes" active="yes"/>
<layer number="98" name="Guide" color="6" fill="1" visible="yes" active="yes"/>
<layer number="99" name="SpiceOrder" color="5" fill="1" visible="no" active="no"/>
</layers>
<schematic xreflabel="%F%N/%S.%C%R" xrefpart="/%S.%C%R">
<libraries>
<library name="mmsd4148">
<description>&lt;b&gt;Fairchild MMSD4148 Signal Diode&lt;/b&gt;&lt;br&gt;
&lt;br&gt;
Version 1.0&lt;br&gt;
&amp;copy; 2017 Samuel Lourenço</description>
<packages>
<package name="SOD123">
<description>&lt;b&gt;SOD-123 Plastic Small Outline&lt;/b&gt;</description>
<smd name="C" x="-1.58" y="0" dx="0.9" dy="0.95" layer="1"/>
<smd name="A" x="1.58" y="0" dx="0.9" dy="0.95" layer="1"/>
<rectangle x1="-0.6" y1="-0.6" x2="0.6" y2="0.6" layer="35"/>
<wire x1="-1.35" y1="-0.66" x2="-1.35" y2="-0.8" width="0.1524" layer="21"/>
<wire x1="-1.35" y1="-0.8" x2="1.35" y2="-0.8" width="0.1524" layer="21"/>
<wire x1="1.35" y1="-0.8" x2="1.35" y2="-0.66" width="0.1524" layer="21"/>
<wire x1="-1.35" y1="0.66" x2="-1.35" y2="0.8" width="0.1524" layer="21"/>
<wire x1="-1.35" y1="0.8" x2="1.35" y2="0.8" width="0.1524" layer="21"/>
<wire x1="1.35" y1="0.8" x2="1.35" y2="0.66" width="0.1524" layer="21"/>
<wire x1="-1.35" y1="-0.66" x2="-1.35" y2="0.66" width="0.1524" layer="51"/>
<wire x1="1.35" y1="-0.66" x2="1.35" y2="0.66" width="0.1524" layer="51"/>
<rectangle x1="-0.85" y1="-0.8" x2="-0.35" y2="0.8" layer="21"/>
<rectangle x1="-1.85" y1="-0.25" x2="-1.35" y2="0.25" layer="51"/>
<rectangle x1="1.35" y1="-0.25" x2="1.85" y2="0.25" layer="51"/>
<text x="-1.3" y="1.2" size="1.27" layer="25">&gt;NAME</text>
<text x="-1.3" y="-2.5" size="1.27" layer="27">&gt;VALUE</text>
</package>
</packages>
<symbols>
<symbol name="D">
<wire x1="-1.27" y1="-1.27" x2="1.27" y2="0" width="0.254" layer="94"/>
<wire x1="1.27" y1="0" x2="-1.27" y2="1.27" width="0.254" layer="94"/>
<wire x1="1.27" y1="1.27" x2="1.27" y2="0" width="0.254" layer="94"/>
<wire x1="-1.27" y1="1.27" x2="-1.27" y2="-1.27" width="0.254" layer="94"/>
<wire x1="1.27" y1="0" x2="1.27" y2="-1.27" width="0.254" layer="94"/>
<text x="2.54" y="0.4826" size="1.778" layer="95">&gt;NAME</text>
<text x="2.54" y="-2.3114" size="1.778" layer="96">&gt;VALUE</text>
<pin name="A" x="-2.54" y="0" visible="off" length="short" direction="pas"/>
<pin name="C" x="2.54" y="0" visible="off" length="short" direction="pas" rot="R180"/>
</symbol>
</symbols>
<devicesets>
<deviceset name="MMSD4148" prefix="D">
<description>&lt;b&gt;MMSD4148&lt;/b&gt; Small Signal Diode&lt;br&gt;
&lt;br&gt;
Source: &lt;a href="http://www.fairchildsemi.com/datasheets/MM/MMSD4148.pdf"&gt;http://www.fairchildsemi.com/datasheets/MM/MMSD4148.pdf&lt;/a&gt;</description>
<gates>
<gate name="G$1" symbol="D" x="0" y="0"/>
</gates>
<devices>
<device name="" package="SOD123">
<connects>
<connect gate="G$1" pin="A" pad="A"/>
<connect gate="G$1" pin="C" pad="C"/>
</connects>
<technologies>
<technology name="">
<attribute name="MF" value="Fairchild" constant="no"/>
<attribute name="MPN" value="MMSD4148" constant="no"/>
<attribute name="OC_FARNELL" value="1467565" constant="no"/>
<attribute name="OC_NEWARK" value="58K1902" constant="no"/>
</technology>
</technologies>
</device>
</devices>
</deviceset>
</devicesets>
</library>
<library name="bss138">
<description>&lt;b&gt;Fairchild BSS138 Field Effect Transistor&lt;/b&gt;&lt;br&gt;
&lt;br&gt;
Version 1.0&lt;br&gt;
&amp;copy; 2015 Samuel Lourenço</description>
<packages>
<package name="SOT23">
<description>&lt;b&gt;SOT-23 Plastic Small Outline&lt;/b&gt;</description>
<wire x1="1.45" y1="0.65" x2="1.45" y2="-0.37" width="0.1524" layer="21"/>
<wire x1="1.45" y1="-0.37" x2="1.45" y2="-0.65" width="0.1524" layer="51"/>
<wire x1="-0.37" y1="-0.65" x2="0.37" y2="-0.65" width="0.1524" layer="21"/>
<wire x1="-1.45" y1="-0.65" x2="-1.45" y2="-0.37" width="0.1524" layer="51"/>
<wire x1="-1.45" y1="-0.37" x2="-1.45" y2="0.65" width="0.1524" layer="21"/>
<wire x1="-1.45" y1="0.65" x2="-0.58" y2="0.65" width="0.1524" layer="21"/>
<wire x1="0.58" y1="0.65" x2="1.45" y2="0.65" width="0.1524" layer="21"/>
<smd name="1" x="-0.95" y="-1" dx="0.8" dy="0.9" layer="1"/>
<smd name="2" x="0.95" y="-1" dx="0.8" dy="0.9" layer="1"/>
<smd name="3" x="0" y="1" dx="0.8" dy="0.9" layer="1"/>
<text x="-1.85" y="-0.6" size="1.27" layer="25" rot="R90">&gt;NAME</text>
<text x="3.15" y="-0.6" size="1.27" layer="27" rot="R90">&gt;VALUE</text>
<rectangle x1="-1.15" y1="-1.2" x2="-0.75" y2="-0.65" layer="51"/>
<rectangle x1="-0.2" y1="0.65" x2="0.2" y2="1.2" layer="51"/>
<rectangle x1="0.75" y1="-1.2" x2="1.15" y2="-0.65" layer="51"/>
<wire x1="-1.45" y1="-0.65" x2="-0.37" y2="-0.65" width="0.1524" layer="51"/>
<wire x1="0.37" y1="-0.65" x2="1.45" y2="-0.65" width="0.1524" layer="51"/>
<wire x1="-0.58" y1="0.65" x2="0.58" y2="0.65" width="0.1524" layer="51"/>
<rectangle x1="-0.6" y1="-0.4" x2="0.6" y2="0.4" layer="35"/>
</package>
</packages>
<symbols>
<symbol name="N-MOSFET">
<wire x1="0.762" y1="0.762" x2="0.762" y2="0" width="0.254" layer="94"/>
<wire x1="0.762" y1="0" x2="0.762" y2="-0.762" width="0.254" layer="94"/>
<wire x1="0.762" y1="3.175" x2="0.762" y2="2.54" width="0.254" layer="94"/>
<wire x1="0.762" y1="2.54" x2="0.762" y2="1.905" width="0.254" layer="94"/>
<wire x1="0.762" y1="0" x2="2.54" y2="0" width="0.1524" layer="94"/>
<wire x1="2.54" y1="0" x2="2.54" y2="-2.54" width="0.1524" layer="94"/>
<wire x1="0.762" y1="-1.905" x2="0.762" y2="-2.54" width="0.254" layer="94"/>
<wire x1="0.762" y1="-2.54" x2="0.762" y2="-3.175" width="0.254" layer="94"/>
<wire x1="0" y1="2.54" x2="0" y2="-2.54" width="0.254" layer="94"/>
<wire x1="2.54" y1="-2.54" x2="0.762" y2="-2.54" width="0.1524" layer="94"/>
<wire x1="3.81" y1="2.54" x2="3.81" y2="0.508" width="0.1524" layer="94"/>
<wire x1="3.81" y1="0.508" x2="3.81" y2="-2.54" width="0.1524" layer="94"/>
<wire x1="2.54" y1="-2.54" x2="3.81" y2="-2.54" width="0.1524" layer="94"/>
<wire x1="0.762" y1="2.54" x2="3.81" y2="2.54" width="0.1524" layer="94"/>
<wire x1="4.572" y1="0.762" x2="4.318" y2="0.508" width="0.1524" layer="94"/>
<wire x1="4.318" y1="0.508" x2="3.81" y2="0.508" width="0.1524" layer="94"/>
<wire x1="3.81" y1="0.508" x2="3.302" y2="0.508" width="0.1524" layer="94"/>
<wire x1="3.302" y1="0.508" x2="3.048" y2="0.254" width="0.1524" layer="94"/>
<circle x="2.54" y="-2.54" radius="0.3592" width="0" layer="94"/>
<circle x="2.54" y="2.54" radius="0.3592" width="0" layer="94"/>
<text x="-11.43" y="0" size="1.778" layer="96">&gt;VALUE</text>
<text x="-11.43" y="2.54" size="1.778" layer="95">&gt;NAME</text>
<pin name="S" x="2.54" y="-5.08" visible="off" length="short" direction="pas" rot="R90"/>
<pin name="G" x="-2.54" y="-2.54" visible="off" length="short" direction="pas"/>
<pin name="D" x="2.54" y="5.08" visible="off" length="short" direction="pas" rot="R270"/>
<polygon width="0.1524" layer="94">
<vertex x="3.81" y="0.508"/>
<vertex x="3.302" y="-0.254"/>
<vertex x="4.318" y="-0.254"/>
</polygon>
<polygon width="0.1524" layer="94">
<vertex x="1.016" y="0"/>
<vertex x="2.032" y="0.762"/>
<vertex x="2.032" y="-0.762"/>
</polygon>
</symbol>
</symbols>
<devicesets>
<deviceset name="BSS138" prefix="Q">
<description>&lt;b&gt;BSS138&lt;/b&gt; N-Channel Logic Level Enhancement Mode Field Effect Transistor&lt;br&gt;
&lt;br&gt;
Source: &lt;a href="http://www.fairchildsemi.com/datasheets/BS/BSS138.pdf"&gt;http://www.fairchildsemi.com/datasheets/BS/BSS138.pdf&lt;/a&gt;</description>
<gates>
<gate name="G$1" symbol="N-MOSFET" x="0" y="0"/>
</gates>
<devices>
<device name="" package="SOT23">
<connects>
<connect gate="G$1" pin="D" pad="3"/>
<connect gate="G$1" pin="G" pad="1"/>
<connect gate="G$1" pin="S" pad="2"/>
</connects>
<technologies>
<technology name="">
<attribute name="MF" value="Fairchild" constant="no"/>
<attribute name="MPN" value="BSS138" constant="no"/>
<attribute name="OC_FARNELL" value="9845330" constant="no"/>
<attribute name="OC_NEWARK" value="67R2009" constant="no"/>
</technology>
</technologies>
</device>
</devices>
</deviceset>
</devicesets>
</library>
<library name="supply2">
<description>&lt;b&gt;Supply Symbols&lt;/b&gt;&lt;p&gt;
GND, VCC, 0V, +5V, -5V, etc.&lt;p&gt;
Please keep in mind, that these devices are necessary for the
automatic wiring of the supply signals.&lt;p&gt;
The pin name defined in the symbol is identical to the net which is to be wired automatically.&lt;p&gt;
In this library the device names are the same as the pin names of the symbols, therefore the correct signal names appear next to the supply symbols in the schematic.&lt;p&gt;
&lt;author&gt;Created by librarian@cadsoft.de&lt;/author&gt;</description>
<packages>
</packages>
<symbols>
<symbol name="GND">
<wire x1="-1.27" y1="0" x2="1.27" y2="0" width="0.254" layer="94"/>
<wire x1="1.27" y1="0" x2="0" y2="-1.27" width="0.254" layer="94"/>
<wire x1="0" y1="-1.27" x2="-1.27" y2="0" width="0.254" layer="94"/>
<text x="-1.905" y="-3.175" size="1.778" layer="96">&gt;VALUE</text>
<pin name="GND" x="0" y="2.54" visible="off" length="short" direction="sup" rot="R270"/>
</symbol>
<symbol name="+05V">
<wire x1="-0.635" y1="1.27" x2="0.635" y2="1.27" width="0.1524" layer="94"/>
<wire x1="0" y1="0.635" x2="0" y2="1.905" width="0.1524" layer="94"/>
<circle x="0" y="1.27" radius="1.27" width="0.254" layer="94"/>
<text x="-1.905" y="3.175" size="1.778" layer="96">&gt;VALUE</text>
<pin name="+5V" x="0" y="-2.54" visible="off" length="short" direction="sup" rot="R90"/>
</symbol>
</symbols>
<devicesets>
<deviceset name="GND" prefix="SUPPLY">
<description>&lt;b&gt;SUPPLY SYMBOL&lt;/b&gt;</description>
<gates>
<gate name="GND" symbol="GND" x="0" y="0"/>
</gates>
<devices>
<device name="">
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="+5V" prefix="SUPPLY">
<description>&lt;b&gt;SUPPLY SYMBOL&lt;/b&gt;</description>
<gates>
<gate name="+5V" symbol="+05V" x="0" y="0"/>
</gates>
<devices>
<device name="">
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
</devicesets>
</library>
<library name="resistor">
<description>&lt;b&gt;Resistors, Capacitors, Inductors&lt;/b&gt;&lt;p&gt;
Based on the previous libraries:
&lt;ul&gt;
&lt;li&gt;r.lbr
&lt;li&gt;cap.lbr 
&lt;li&gt;cap-fe.lbr
&lt;li&gt;captant.lbr
&lt;li&gt;polcap.lbr
&lt;li&gt;ipc-smd.lbr
&lt;/ul&gt;
All SMD packages are defined according to the IPC specifications and  CECC&lt;p&gt;
&lt;author&gt;Created by librarian@cadsoft.de&lt;/author&gt;&lt;p&gt;
&lt;p&gt;
for Electrolyt Capacitors see also :&lt;p&gt;
www.bccomponents.com &lt;p&gt;
www.panasonic.com&lt;p&gt;
www.kemet.com&lt;p&gt;
&lt;p&gt;
for trimmer refence see : &lt;u&gt;www.electrospec-inc.com/cross_references/trimpotcrossref.asp&lt;/u&gt;&lt;p&gt;

&lt;map name="nav_main"&gt;
&lt;area shape="rect" coords="0,1,140,23" href="../military_specs.asp" title=""&gt;
&lt;area shape="rect" coords="0,24,140,51" href="../about.asp" title=""&gt;
&lt;area shape="rect" coords="1,52,140,77" href="../rfq.asp" title=""&gt;
&lt;area shape="rect" coords="0,78,139,103" href="../products.asp" title=""&gt;
&lt;area shape="rect" coords="1,102,138,128" href="../excess_inventory.asp" title=""&gt;
&lt;area shape="rect" coords="1,129,138,150" href="../edge.asp" title=""&gt;
&lt;area shape="rect" coords="1,151,139,178" href="../industry_links.asp" title=""&gt;
&lt;area shape="rect" coords="0,179,139,201" href="../comments.asp" title=""&gt;
&lt;area shape="rect" coords="1,203,138,231" href="../directory.asp" title=""&gt;
&lt;area shape="default" nohref&gt;
&lt;/map&gt;

&lt;html&gt;

&lt;title&gt;&lt;/title&gt;

 &lt;LINK REL="StyleSheet" TYPE="text/css" HREF="style-sheet.css"&gt;

&lt;body bgcolor="#ffffff" text="#000000" marginwidth="0" marginheight="0" topmargin="0" leftmargin="0"&gt;
&lt;table border=0 cellspacing=0 cellpadding=0 width="100%" cellpaddding=0 height="55%"&gt;
&lt;tr valign="top"&gt;

&lt;/td&gt;
&lt;! &lt;td width="10"&gt;&amp;nbsp;&lt;/td&gt;
&lt;td width="90%"&gt;

&lt;b&gt;&lt;font color="#0000FF" size="4"&gt;TRIM-POT CROSS REFERENCE&lt;/font&gt;&lt;/b&gt;
&lt;P&gt;
&lt;TABLE BORDER=0 CELLSPACING=1 CELLPADDING=2&gt;
  &lt;TR&gt;
    &lt;TD COLSPAN=8&gt;
      &lt;FONT SIZE=3 FACE=ARIAL&gt;&lt;B&gt;RECTANGULAR MULTI-TURN&lt;/B&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
  &lt;/TR&gt;
  &lt;TR&gt;
    &lt;TD ALIGN=CENTER&gt;
      &lt;B&gt;
      &lt;FONT SIZE=3 FACE=ARIAL color="#FF0000"&gt;BOURNS&lt;/FONT&gt;
      &lt;/B&gt;
    &lt;/TD&gt;
    &lt;TD ALIGN=CENTER&gt;
      &lt;B&gt;
      &lt;FONT SIZE=3 FACE=ARIAL color="#FF0000"&gt;BI&amp;nbsp;TECH&lt;/FONT&gt;
      &lt;/B&gt;
    &lt;/TD&gt;
    &lt;TD ALIGN=CENTER&gt;
      &lt;B&gt;
      &lt;FONT SIZE=3 FACE=ARIAL color="#FF0000"&gt;DALE-VISHAY&lt;/FONT&gt;
      &lt;/B&gt;
    &lt;/TD&gt;
    &lt;TD ALIGN=CENTER&gt;
      &lt;B&gt;
      &lt;FONT SIZE=3 FACE=ARIAL color="#FF0000"&gt;PHILIPS/MEPCO&lt;/FONT&gt;
      &lt;/B&gt;
    &lt;/TD&gt;
    &lt;TD ALIGN=CENTER&gt;
      &lt;B&gt;
      &lt;FONT SIZE=3 FACE=ARIAL color="#FF0000"&gt;MURATA&lt;/FONT&gt;
      &lt;/B&gt;
    &lt;/TD&gt;
    &lt;TD ALIGN=CENTER&gt;
      &lt;B&gt;
      &lt;FONT SIZE=3 FACE=ARIAL color="#FF0000"&gt;PANASONIC&lt;/FONT&gt;
      &lt;/B&gt;
    &lt;/TD&gt;
    &lt;TD ALIGN=CENTER&gt;
      &lt;B&gt;
      &lt;FONT SIZE=3 FACE=ARIAL color="#FF0000"&gt;SPECTROL&lt;/FONT&gt;
      &lt;/B&gt;
    &lt;/TD&gt;
    &lt;TD ALIGN=CENTER&gt;
      &lt;B&gt;
      &lt;FONT SIZE=3 FACE=ARIAL color="#FF0000"&gt;MILSPEC&lt;/FONT&gt;
      &lt;/B&gt;
    &lt;/TD&gt;&lt;TD&gt;&amp;nbsp;&lt;/TD&gt;
  &lt;/TR&gt;
  &lt;TR&gt;
    &lt;TD BGCOLOR="#cccccc" ALIGN=CENTER&gt;&lt;FONT FACE=ARIAL SIZE=3 &gt;
      3005P&lt;BR&gt;
      3006P&lt;BR&gt;
      3006W&lt;BR&gt;
      3006Y&lt;BR&gt;
      3009P&lt;BR&gt;
      3009W&lt;BR&gt;
      3009Y&lt;BR&gt;
      3057J&lt;BR&gt;
      3057L&lt;BR&gt;
      3057P&lt;BR&gt;
      3057Y&lt;BR&gt;
      3059J&lt;BR&gt;
      3059L&lt;BR&gt;
      3059P&lt;BR&gt;
      3059Y&lt;BR&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
    &lt;TD BGCOLOR="#cccccc" ALIGN=CENTER&gt;&lt;FONT FACE=ARIAL SIZE=3&gt;
      -&lt;BR&gt;
      89P&lt;BR&gt;
      89W&lt;BR&gt;
      89X&lt;BR&gt;
      89PH&lt;BR&gt;
      76P&lt;BR&gt;
      89XH&lt;BR&gt;
      78SLT&lt;BR&gt;
      78L&amp;nbsp;ALT&lt;BR&gt;
      56P&amp;nbsp;ALT&lt;BR&gt;
      78P&amp;nbsp;ALT&lt;BR&gt;
      T8S&lt;BR&gt;
      78L&lt;BR&gt;
      56P&lt;BR&gt;
      78P&lt;BR&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
    &lt;TD BGCOLOR="#cccccc" ALIGN=CENTER&gt;&lt;FONT FACE=ARIAL SIZE=3&gt;
      -&lt;BR&gt;
      T18/784&lt;BR&gt;
      783&lt;BR&gt;
      781&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      2199&lt;BR&gt;
      1697/1897&lt;BR&gt;
      1680/1880&lt;BR&gt;
      2187&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
    &lt;TD BGCOLOR="#cccccc" ALIGN=CENTER&gt;&lt;FONT FACE=ARIAL SIZE=3&gt;
      -&lt;BR&gt;
      8035EKP/CT20/RJ-20P&lt;BR&gt;
      -&lt;BR&gt;
      RJ-20X&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      1211L&lt;BR&gt;
      8012EKQ&amp;nbsp;ALT&lt;BR&gt;
      8012EKR&amp;nbsp;ALT&lt;BR&gt;
      1211P&lt;BR&gt;
      8012EKJ&lt;BR&gt;
      8012EKL&lt;BR&gt;
      8012EKQ&lt;BR&gt;
      8012EKR&lt;BR&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
    &lt;TD BGCOLOR="#cccccc" ALIGN=CENTER&gt;&lt;FONT FACE=ARIAL SIZE=3&gt;
      -&lt;BR&gt;
      2101P&lt;BR&gt;
      2101W&lt;BR&gt;
      2101Y&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      2102L&lt;BR&gt;
      2102S&lt;BR&gt;
      2102Y&lt;BR&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
    &lt;TD BGCOLOR="#cccccc" ALIGN=CENTER&gt;&lt;FONT FACE=ARIAL SIZE=3&gt;
      -&lt;BR&gt;
      EVMCOG&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
    &lt;TD BGCOLOR="#cccccc" ALIGN=CENTER&gt;&lt;FONT FACE=ARIAL SIZE=3&gt;
      -&lt;BR&gt;
      43P&lt;BR&gt;
      43W&lt;BR&gt;
      43Y&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      40L&lt;BR&gt;
      40P&lt;BR&gt;
      40Y&lt;BR&gt;
      70Y-T602&lt;BR&gt;
      70L&lt;BR&gt;
      70P&lt;BR&gt;
      70Y&lt;BR&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
    &lt;TD BGCOLOR="#cccccc" ALIGN=CENTER&gt;&lt;FONT FACE=ARIAL SIZE=3&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      RT/RTR12&lt;BR&gt;
      RT/RTR12&lt;BR&gt;
      RT/RTR12&lt;BR&gt;
      -&lt;BR&gt;
      RJ/RJR12&lt;BR&gt;
      RJ/RJR12&lt;BR&gt;
      RJ/RJR12&lt;BR&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
  &lt;/TR&gt;
  &lt;TR&gt;
    &lt;TD COLSPAN=8&gt;&amp;nbsp;
    &lt;/TD&gt;
  &lt;/TR&gt;
  &lt;TR&gt;
    &lt;TD COLSPAN=8&gt;
      &lt;FONT SIZE=4 FACE=ARIAL&gt;&lt;B&gt;SQUARE MULTI-TURN&lt;/B&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
  &lt;/TR&gt;
  &lt;TR&gt;
   &lt;TD ALIGN=CENTER&gt;
      &lt;FONT SIZE=3 FACE=ARIAL&gt;&lt;B&gt;BOURN&lt;/B&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
    &lt;TD ALIGN=CENTER&gt;
      &lt;FONT SIZE=3 FACE=ARIAL&gt;&lt;B&gt;BI&amp;nbsp;TECH&lt;/B&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
    &lt;TD ALIGN=CENTER&gt;
      &lt;FONT SIZE=3 FACE=ARIAL&gt;&lt;B&gt;DALE-VISHAY&lt;/B&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
    &lt;TD ALIGN=CENTER&gt;
      &lt;FONT SIZE=3 FACE=ARIAL&gt;&lt;B&gt;PHILIPS/MEPCO&lt;/B&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
    &lt;TD ALIGN=CENTER&gt;
      &lt;FONT SIZE=3 FACE=ARIAL&gt;&lt;B&gt;MURATA&lt;/B&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
    &lt;TD ALIGN=CENTER&gt;
      &lt;FONT SIZE=3 FACE=ARIAL&gt;&lt;B&gt;PANASONIC&lt;/B&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
    &lt;TD ALIGN=CENTER&gt;
      &lt;FONT SIZE=3 FACE=ARIAL&gt;&lt;B&gt;SPECTROL&lt;/B&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
    &lt;TD ALIGN=CENTER&gt;
      &lt;FONT SIZE=3 FACE=ARIAL&gt;&lt;B&gt;MILSPEC&lt;/B&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
  &lt;/TR&gt;
  &lt;TR&gt;
    &lt;TD BGCOLOR="#cccccc" ALIGN=CENTER&gt;&lt;FONT FACE=ARIAL SIZE=3&gt;
      3250L&lt;BR&gt;
      3250P&lt;BR&gt;
      3250W&lt;BR&gt;
      3250X&lt;BR&gt;
      3252P&lt;BR&gt;
      3252W&lt;BR&gt;
      3252X&lt;BR&gt;
      3260P&lt;BR&gt;
      3260W&lt;BR&gt;
      3260X&lt;BR&gt;
      3262P&lt;BR&gt;
      3262W&lt;BR&gt;
      3262X&lt;BR&gt;
      3266P&lt;BR&gt;
      3266W&lt;BR&gt;
      3266X&lt;BR&gt;
      3290H&lt;BR&gt;
      3290P&lt;BR&gt;
      3290W&lt;BR&gt;
      3292P&lt;BR&gt;
      3292W&lt;BR&gt;
      3292X&lt;BR&gt;
      3296P&lt;BR&gt;
      3296W&lt;BR&gt;
      3296X&lt;BR&gt;
      3296Y&lt;BR&gt;
      3296Z&lt;BR&gt;
      3299P&lt;BR&gt;
      3299W&lt;BR&gt;
      3299X&lt;BR&gt;
      3299Y&lt;BR&gt;
      3299Z&lt;BR&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
    &lt;TD BGCOLOR="#cccccc" ALIGN=CENTER&gt;&lt;FONT FACE=ARIAL SIZE=3&gt;
      -&lt;BR&gt;
      66P&amp;nbsp;ALT&lt;BR&gt;
      66W&amp;nbsp;ALT&lt;BR&gt;
      66X&amp;nbsp;ALT&lt;BR&gt;
      66P&amp;nbsp;ALT&lt;BR&gt;
      66W&amp;nbsp;ALT&lt;BR&gt;
      66X&amp;nbsp;ALT&lt;BR&gt;
      -&lt;BR&gt;
      64W&amp;nbsp;ALT&lt;BR&gt;
      -&lt;BR&gt;
      64P&amp;nbsp;ALT&lt;BR&gt;
      64W&amp;nbsp;ALT&lt;BR&gt;
      64X&amp;nbsp;ALT&lt;BR&gt;
      64P&lt;BR&gt;
      64W&lt;BR&gt;
      64X&lt;BR&gt;
      66X&amp;nbsp;ALT&lt;BR&gt;
      66P&amp;nbsp;ALT&lt;BR&gt;
      66W&amp;nbsp;ALT&lt;BR&gt;
      66P&lt;BR&gt;
      66W&lt;BR&gt;
      66X&lt;BR&gt;
      67P&lt;BR&gt;
      67W&lt;BR&gt;
      67X&lt;BR&gt;
      67Y&lt;BR&gt;
      67Z&lt;BR&gt;
      68P&lt;BR&gt;
      68W&lt;BR&gt;
      68X&lt;BR&gt;
      67Y&amp;nbsp;ALT&lt;BR&gt;
      67Z&amp;nbsp;ALT&lt;BR&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
    &lt;TD BGCOLOR="#cccccc" ALIGN=CENTER&gt;&lt;FONT FACE=ARIAL SIZE=3&gt;
      5050&lt;BR&gt;
      5091&lt;BR&gt;
      5080&lt;BR&gt;
      5087&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      T63YB&lt;BR&gt;
      T63XB&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      5887&lt;BR&gt;
      5891&lt;BR&gt;
      5880&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      T93Z&lt;BR&gt;
      T93YA&lt;BR&gt;
      T93XA&lt;BR&gt;
      T93YB&lt;BR&gt;
      T93XB&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
    &lt;TD BGCOLOR="#cccccc" ALIGN=CENTER&gt;&lt;FONT FACE=ARIAL SIZE=3&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      8026EKP&lt;BR&gt;
      8026EKW&lt;BR&gt;
      8026EKM&lt;BR&gt;
      8026EKP&lt;BR&gt;
      8026EKB&lt;BR&gt;
      8026EKM&lt;BR&gt;
      1309X&lt;BR&gt;
      1309P&lt;BR&gt;
      1309W&lt;BR&gt;
      8024EKP&lt;BR&gt;
      8024EKW&lt;BR&gt;
      8024EKN&lt;BR&gt;
      RJ-9P/CT9P&lt;BR&gt;
      RJ-9W&lt;BR&gt;
      RJ-9X&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
    &lt;TD BGCOLOR="#cccccc" ALIGN=CENTER&gt;&lt;FONT FACE=ARIAL SIZE=3&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      3103P&lt;BR&gt;
      3103Y&lt;BR&gt;
      3103Z&lt;BR&gt;
      3103P&lt;BR&gt;
      3103Y&lt;BR&gt;
      3103Z&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      3105P/3106P&lt;BR&gt;
      3105W/3106W&lt;BR&gt;
      3105X/3106X&lt;BR&gt;
      3105Y/3106Y&lt;BR&gt;
      3105Z/3105Z&lt;BR&gt;
      3102P&lt;BR&gt;
      3102W&lt;BR&gt;
      3102X&lt;BR&gt;
      3102Y&lt;BR&gt;
      3102Z&lt;BR&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
    &lt;TD BGCOLOR="#cccccc" ALIGN=CENTER&gt;&lt;FONT FACE=ARIAL SIZE=3&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      EVMCBG&lt;BR&gt;
      EVMCCG&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
    &lt;TD BGCOLOR="#cccccc" ALIGN=CENTER&gt;&lt;FONT FACE=ARIAL SIZE=3&gt;
      55-1-X&lt;BR&gt;
      55-4-X&lt;BR&gt;
      55-3-X&lt;BR&gt;
      55-2-X&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      50-2-X&lt;BR&gt;
      50-4-X&lt;BR&gt;
      50-3-X&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      64P&lt;BR&gt;
      64W&lt;BR&gt;
      64X&lt;BR&gt;
      64Y&lt;BR&gt;
      64Z&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
    &lt;TD BGCOLOR="#cccccc" ALIGN=CENTER&gt;&lt;FONT FACE=ARIAL SIZE=3&gt;
      RT/RTR22&lt;BR&gt;
      RT/RTR22&lt;BR&gt;
      RT/RTR22&lt;BR&gt;
      RT/RTR22&lt;BR&gt;
      RJ/RJR22&lt;BR&gt;
      RJ/RJR22&lt;BR&gt;
      RJ/RJR22&lt;BR&gt;
      RT/RTR26&lt;BR&gt;
      RT/RTR26&lt;BR&gt;
      RT/RTR26&lt;BR&gt;
      RJ/RJR26&lt;BR&gt;
      RJ/RJR26&lt;BR&gt;
      RJ/RJR26&lt;BR&gt;
      RJ/RJR26&lt;BR&gt;
      RJ/RJR26&lt;BR&gt;
      RJ/RJR26&lt;BR&gt;
      RT/RTR24&lt;BR&gt;
      RT/RTR24&lt;BR&gt;
      RT/RTR24&lt;BR&gt;
      RJ/RJR24&lt;BR&gt;
      RJ/RJR24&lt;BR&gt;
      RJ/RJR24&lt;BR&gt;
      RJ/RJR24&lt;BR&gt;
      RJ/RJR24&lt;BR&gt;
      RJ/RJR24&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
  &lt;/TR&gt;
  &lt;TR&gt;
    &lt;TD COLSPAN=8&gt;&amp;nbsp;
    &lt;/TD&gt;
  &lt;/TR&gt;
  &lt;TR&gt;
    &lt;TD COLSPAN=8&gt;
      &lt;FONT SIZE=4 FACE=ARIAL&gt;&lt;B&gt;SINGLE TURN&lt;/B&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
  &lt;/TR&gt;
  &lt;TR&gt;
    &lt;TD ALIGN=CENTER&gt;
      &lt;FONT SIZE=3 FACE=ARIAL&gt;&lt;B&gt;BOURN&lt;/B&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
    &lt;TD ALIGN=CENTER&gt;
      &lt;FONT SIZE=3 FACE=ARIAL&gt;&lt;B&gt;BI&amp;nbsp;TECH&lt;/B&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
    &lt;TD ALIGN=CENTER&gt;
      &lt;FONT SIZE=3 FACE=ARIAL&gt;&lt;B&gt;DALE-VISHAY&lt;/B&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
    &lt;TD ALIGN=CENTER&gt;
      &lt;FONT SIZE=3 FACE=ARIAL&gt;&lt;B&gt;PHILIPS/MEPCO&lt;/B&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
    &lt;TD ALIGN=CENTER&gt;
      &lt;FONT SIZE=3 FACE=ARIAL&gt;&lt;B&gt;MURATA&lt;/B&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
    &lt;TD ALIGN=CENTER&gt;
      &lt;FONT SIZE=3 FACE=ARIAL&gt;&lt;B&gt;PANASONIC&lt;/B&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
    &lt;TD ALIGN=CENTER&gt;
      &lt;FONT SIZE=3 FACE=ARIAL&gt;&lt;B&gt;SPECTROL&lt;/B&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
    &lt;TD ALIGN=CENTER&gt;
      &lt;FONT SIZE=3 FACE=ARIAL&gt;&lt;B&gt;MILSPEC&lt;/B&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
  &lt;/TR&gt;
  &lt;TR&gt;
    &lt;TD BGCOLOR="#cccccc" ALIGN=CENTER&gt;&lt;FONT FACE=ARIAL SIZE=3&gt;
      3323P&lt;BR&gt;
      3323S&lt;BR&gt;
      3323W&lt;BR&gt;
      3329H&lt;BR&gt;
      3329P&lt;BR&gt;
      3329W&lt;BR&gt;
      3339H&lt;BR&gt;
      3339P&lt;BR&gt;
      3339W&lt;BR&gt;
      3352E&lt;BR&gt;
      3352H&lt;BR&gt;
      3352K&lt;BR&gt;
      3352P&lt;BR&gt;
      3352T&lt;BR&gt;
      3352V&lt;BR&gt;
      3352W&lt;BR&gt;
      3362H&lt;BR&gt;
      3362M&lt;BR&gt;
      3362P&lt;BR&gt;
      3362R&lt;BR&gt;
      3362S&lt;BR&gt;
      3362U&lt;BR&gt;
      3362W&lt;BR&gt;
      3362X&lt;BR&gt;
      3386B&lt;BR&gt;
      3386C&lt;BR&gt;
      3386F&lt;BR&gt;
      3386H&lt;BR&gt;
      3386K&lt;BR&gt;
      3386M&lt;BR&gt;
      3386P&lt;BR&gt;
      3386S&lt;BR&gt;
      3386W&lt;BR&gt;
      3386X&lt;BR&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
    &lt;TD BGCOLOR="#cccccc" ALIGN=CENTER&gt;&lt;FONT FACE=ARIAL SIZE=3&gt;
      25P&lt;BR&gt;
      25S&lt;BR&gt;
      25RX&lt;BR&gt;
      82P&lt;BR&gt;
      82M&lt;BR&gt;
      82PA&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      91E&lt;BR&gt;
      91X&lt;BR&gt;
      91T&lt;BR&gt;
      91B&lt;BR&gt;
      91A&lt;BR&gt;
      91V&lt;BR&gt;
      91W&lt;BR&gt;
      25W&lt;BR&gt;
      25V&lt;BR&gt;
      25P&lt;BR&gt;
      -&lt;BR&gt;
      25S&lt;BR&gt;
      25U&lt;BR&gt;
      25RX&lt;BR&gt;
      25X&lt;BR&gt;
      72XW&lt;BR&gt;
      72XL&lt;BR&gt;
      72PM&lt;BR&gt;
      72RX&lt;BR&gt;
      -&lt;BR&gt;
      72PX&lt;BR&gt;
      72P&lt;BR&gt;
      72RXW&lt;BR&gt;
      72RXL&lt;BR&gt;
      72X&lt;BR&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
    &lt;TD BGCOLOR="#cccccc" ALIGN=CENTER&gt;&lt;FONT FACE=ARIAL SIZE=3&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      T7YB&lt;BR&gt;
      T7YA&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      TXD&lt;BR&gt;
      TYA&lt;BR&gt;
      TYP&lt;BR&gt;
      -&lt;BR&gt;
      TYD&lt;BR&gt;
      TX&lt;BR&gt;
      -&lt;BR&gt;
      150SX&lt;BR&gt;
      100SX&lt;BR&gt;
      102T&lt;BR&gt;
      101S&lt;BR&gt;
      190T&lt;BR&gt;
      150TX&lt;BR&gt;
      101&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      101SX&lt;BR&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
    &lt;TD BGCOLOR="#cccccc" ALIGN=CENTER&gt;&lt;FONT FACE=ARIAL SIZE=3&gt;
      ET6P&lt;BR&gt;
      ET6S&lt;BR&gt;
      ET6X&lt;BR&gt;
      RJ-6W/8014EMW&lt;BR&gt;
      RJ-6P/8014EMP&lt;BR&gt;
      RJ-6X/8014EMX&lt;BR&gt;
      TM7W&lt;BR&gt;
      TM7P&lt;BR&gt;
      TM7X&lt;BR&gt;
      -&lt;BR&gt;
      8017SMS&lt;BR&gt;
      -&lt;BR&gt;
      8017SMB&lt;BR&gt;
      8017SMA&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      CT-6W&lt;BR&gt;
      CT-6H&lt;BR&gt;
      CT-6P&lt;BR&gt;
      CT-6R&lt;BR&gt;
      -&lt;BR&gt;
      CT-6V&lt;BR&gt;
      CT-6X&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      8038EKV&lt;BR&gt;
      -&lt;BR&gt;
      8038EKX&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      8038EKP&lt;BR&gt;
      8038EKZ&lt;BR&gt;
      8038EKW&lt;BR&gt;
      -&lt;BR&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
    &lt;TD BGCOLOR="#cccccc" ALIGN=CENTER&gt;&lt;FONT FACE=ARIAL SIZE=3&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      3321H&lt;BR&gt;
      3321P&lt;BR&gt;
      3321N&lt;BR&gt;
      1102H&lt;BR&gt;
      1102P&lt;BR&gt;
      1102T&lt;BR&gt;
      RVA0911V304A&lt;BR&gt;
      -&lt;BR&gt;
      RVA0911H413A&lt;BR&gt;
      RVG0707V100A&lt;BR&gt;
      RVA0607V(H)306A&lt;BR&gt;
      RVA1214H213A&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      3104B&lt;BR&gt;
      3104C&lt;BR&gt;
      3104F&lt;BR&gt;
      3104H&lt;BR&gt;
      -&lt;BR&gt;
      3104M&lt;BR&gt;
      3104P&lt;BR&gt;
      3104S&lt;BR&gt;
      3104W&lt;BR&gt;
      3104X&lt;BR&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
    &lt;TD BGCOLOR="#cccccc" ALIGN=CENTER&gt;&lt;FONT FACE=ARIAL SIZE=3&gt;
      EVMQ0G&lt;BR&gt;
      EVMQIG&lt;BR&gt;
      EVMQ3G&lt;BR&gt;
      EVMS0G&lt;BR&gt;
      EVMQ0G&lt;BR&gt;
      EVMG0G&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      EVMK4GA00B&lt;BR&gt;
      EVM30GA00B&lt;BR&gt;
      EVMK0GA00B&lt;BR&gt;
      EVM38GA00B&lt;BR&gt;
      EVMB6&lt;BR&gt;
      EVLQ0&lt;BR&gt;
      -&lt;BR&gt;
      EVMMSG&lt;BR&gt;
      EVMMBG&lt;BR&gt;
      EVMMAG&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      EVMMCS&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      EVMM1&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      EVMM0&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      EVMM3&lt;BR&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
    &lt;TD BGCOLOR="#cccccc" ALIGN=CENTER&gt;&lt;FONT FACE=ARIAL SIZE=3&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      62-3-1&lt;BR&gt;
      62-1-2&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      67R&lt;BR&gt;
      -&lt;BR&gt;
      67P&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      67X&lt;BR&gt;
      63V&lt;BR&gt;
      63S&lt;BR&gt;
      63M&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      63H&lt;BR&gt;
      63P&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      63X&lt;BR&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
    &lt;TD BGCOLOR="#cccccc" ALIGN=CENTER&gt;&lt;FONT FACE=ARIAL SIZE=3&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      RJ/RJR50&lt;BR&gt;
      RJ/RJR50&lt;BR&gt;
      RJ/RJR50&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
  &lt;/TR&gt;
&lt;/TABLE&gt;
&lt;P&gt;&amp;nbsp;&lt;P&gt;
&lt;TABLE BORDER=0 CELLSPACING=1 CELLPADDING=3&gt;
  &lt;TR&gt;
    &lt;TD COLSPAN=7&gt;
      &lt;FONT color="#0000FF" SIZE=4 FACE=ARIAL&gt;&lt;B&gt;SMD TRIM-POT CROSS REFERENCE&lt;/B&gt;&lt;/FONT&gt;
      &lt;P&gt;
      &lt;FONT SIZE=4 FACE=ARIAL&gt;&lt;B&gt;MULTI-TURN&lt;/B&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
  &lt;/TR&gt;
  &lt;TR&gt;
    &lt;TD&gt;
      &lt;FONT SIZE=3 FACE=ARIAL&gt;&lt;B&gt;BOURNS&lt;/B&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
    &lt;TD&gt;
      &lt;FONT SIZE=3 FACE=ARIAL&gt;&lt;B&gt;BI&amp;nbsp;TECH&lt;/B&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
    &lt;TD&gt;
      &lt;FONT SIZE=3 FACE=ARIAL&gt;&lt;B&gt;DALE-VISHAY&lt;/B&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
    &lt;TD&gt;
      &lt;FONT SIZE=3 FACE=ARIAL&gt;&lt;B&gt;PHILIPS/MEPCO&lt;/B&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
    &lt;TD&gt;
      &lt;FONT SIZE=3 FACE=ARIAL&gt;&lt;B&gt;PANASONIC&lt;/B&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
    &lt;TD&gt;
      &lt;FONT SIZE=3 FACE=ARIAL&gt;&lt;B&gt;TOCOS&lt;/B&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
    &lt;TD&gt;
      &lt;FONT SIZE=3 FACE=ARIAL&gt;&lt;B&gt;AUX/KYOCERA&lt;/B&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
  &lt;/TR&gt;
  &lt;TR&gt;
    &lt;TD BGCOLOR="#cccccc" ALIGN=CENTER&gt;&lt;FONT FACE=ARIAL SIZE=3&gt;
      3224G&lt;BR&gt;
      3224J&lt;BR&gt;
      3224W&lt;BR&gt;
      3269P&lt;BR&gt;
      3269W&lt;BR&gt;
      3269X&lt;BR&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
    &lt;TD BGCOLOR="#cccccc" ALIGN=CENTER&gt;&lt;FONT FACE=ARIAL SIZE=3&gt;
      44G&lt;BR&gt;
      44J&lt;BR&gt;
      44W&lt;BR&gt;
      84P&lt;BR&gt;
      84W&lt;BR&gt;
      84X&lt;BR&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
    &lt;TD BGCOLOR="#cccccc" ALIGN=CENTER&gt;&lt;FONT FACE=ARIAL SIZE=3&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      ST63Z&lt;BR&gt;
      ST63Y&lt;BR&gt;
      -&lt;BR&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
    &lt;TD BGCOLOR="#cccccc" ALIGN=CENTER&gt;&lt;FONT FACE=ARIAL SIZE=3&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      ST5P&lt;BR&gt;
      ST5W&lt;BR&gt;
      ST5X&lt;BR&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
    &lt;TD BGCOLOR="#cccccc" ALIGN=CENTER&gt;&lt;FONT FACE=ARIAL SIZE=3&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
    &lt;TD BGCOLOR="#cccccc" ALIGN=CENTER&gt;&lt;FONT FACE=ARIAL SIZE=3&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
    &lt;TD BGCOLOR="#cccccc" ALIGN=CENTER&gt;&lt;FONT FACE=ARIAL SIZE=3&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
  &lt;/TR&gt;
  &lt;TR&gt;
    &lt;TD COLSPAN=7&gt;&amp;nbsp;
    &lt;/TD&gt;
  &lt;/TR&gt;
  &lt;TR&gt;
    &lt;TD COLSPAN=7&gt;
      &lt;FONT SIZE=4 FACE=ARIAL&gt;&lt;B&gt;SINGLE TURN&lt;/B&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
  &lt;/TR&gt;
  &lt;TR&gt;
    &lt;TD&gt;
      &lt;FONT SIZE=3 FACE=ARIAL&gt;&lt;B&gt;BOURNS&lt;/B&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
    &lt;TD&gt;
      &lt;FONT SIZE=3 FACE=ARIAL&gt;&lt;B&gt;BI&amp;nbsp;TECH&lt;/B&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
    &lt;TD&gt;
      &lt;FONT SIZE=3 FACE=ARIAL&gt;&lt;B&gt;DALE-VISHAY&lt;/B&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
    &lt;TD&gt;
      &lt;FONT SIZE=3 FACE=ARIAL&gt;&lt;B&gt;PHILIPS/MEPCO&lt;/B&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
    &lt;TD&gt;
      &lt;FONT SIZE=3 FACE=ARIAL&gt;&lt;B&gt;PANASONIC&lt;/B&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
    &lt;TD&gt;
      &lt;FONT SIZE=3 FACE=ARIAL&gt;&lt;B&gt;TOCOS&lt;/B&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
    &lt;TD&gt;
      &lt;FONT SIZE=3 FACE=ARIAL&gt;&lt;B&gt;AUX/KYOCERA&lt;/B&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
  &lt;/TR&gt;
  &lt;TR&gt;
    &lt;TD BGCOLOR="#cccccc" ALIGN=CENTER&gt;&lt;FONT FACE=ARIAL SIZE=3&gt;
      3314G&lt;BR&gt;
      3314J&lt;BR&gt;
      3364A/B&lt;BR&gt;
      3364C/D&lt;BR&gt;
      3364W/X&lt;BR&gt;
      3313G&lt;BR&gt;
      3313J&lt;BR&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
    &lt;TD BGCOLOR="#cccccc" ALIGN=CENTER&gt;&lt;FONT FACE=ARIAL SIZE=3&gt;
      23B&lt;BR&gt;
      23A&lt;BR&gt;
      21X&lt;BR&gt;
      21W&lt;BR&gt;
      -&lt;BR&gt;
      22B&lt;BR&gt;
      22A&lt;BR&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
    &lt;TD BGCOLOR="#cccccc" ALIGN=CENTER&gt;&lt;FONT FACE=ARIAL SIZE=3&gt;
      ST5YL/ST53YL&lt;BR&gt;
      ST5YJ/5T53YJ&lt;BR&gt;
      ST-23A&lt;BR&gt;
      ST-22B&lt;BR&gt;
      ST-22&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
    &lt;TD BGCOLOR="#cccccc" ALIGN=CENTER&gt;&lt;FONT FACE=ARIAL SIZE=3&gt;
      ST-4B&lt;BR&gt;
      ST-4A&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      ST-3B&lt;BR&gt;
      ST-3A&lt;BR&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
    &lt;TD BGCOLOR="#cccccc" ALIGN=CENTER&gt;&lt;FONT FACE=ARIAL SIZE=3&gt;
      -&lt;BR&gt;
      EVM-6YS&lt;BR&gt;
      EVM-1E&lt;BR&gt;
      EVM-1G&lt;BR&gt;
      EVM-1D&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
    &lt;TD BGCOLOR="#cccccc" ALIGN=CENTER&gt;&lt;FONT FACE=ARIAL SIZE=3&gt;
      G4B&lt;BR&gt;
      G4A&lt;BR&gt;
      TR04-3S1&lt;BR&gt;
      TRG04-2S1&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
    &lt;TD BGCOLOR="#cccccc" ALIGN=CENTER&gt;&lt;FONT FACE=ARIAL SIZE=3&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;
      DVR-43A&lt;BR&gt;
      CVR-42C&lt;BR&gt;
      CVR-42A/C&lt;BR&gt;
      -&lt;BR&gt;
      -&lt;BR&gt;&lt;/FONT&gt;
    &lt;/TD&gt;
  &lt;/TR&gt;
&lt;/TABLE&gt;
&lt;P&gt;
&lt;FONT SIZE=4 FACE=ARIAL&gt;&lt;B&gt;ALT =&amp;nbsp;ALTERNATE&lt;/B&gt;&lt;/FONT&gt;
&lt;P&gt;

&amp;nbsp;
&lt;P&gt;
&lt;/td&gt;
&lt;/tr&gt;
&lt;/table&gt;
&lt;/BODY&gt;&lt;/HTML&gt;</description>
<packages>
<package name="R0402">
<description>&lt;b&gt;RESISTOR&lt;/b&gt;</description>
<wire x1="-0.245" y1="0.224" x2="0.245" y2="0.224" width="0.1524" layer="51"/>
<wire x1="0.245" y1="-0.224" x2="-0.245" y2="-0.224" width="0.1524" layer="51"/>
<wire x1="-1.473" y1="0.483" x2="1.473" y2="0.483" width="0.0508" layer="39"/>
<wire x1="1.473" y1="0.483" x2="1.473" y2="-0.483" width="0.0508" layer="39"/>
<wire x1="1.473" y1="-0.483" x2="-1.473" y2="-0.483" width="0.0508" layer="39"/>
<wire x1="-1.473" y1="-0.483" x2="-1.473" y2="0.483" width="0.0508" layer="39"/>
<smd name="1" x="-0.65" y="0" dx="0.7" dy="0.9" layer="1"/>
<smd name="2" x="0.65" y="0" dx="0.7" dy="0.9" layer="1"/>
<text x="-0.635" y="0.635" size="1.27" layer="25">&gt;NAME</text>
<text x="-0.635" y="-1.905" size="1.27" layer="27">&gt;VALUE</text>
<rectangle x1="-0.554" y1="-0.3048" x2="-0.254" y2="0.2951" layer="51"/>
<rectangle x1="0.2588" y1="-0.3048" x2="0.5588" y2="0.2951" layer="51"/>
<rectangle x1="-0.1999" y1="-0.4001" x2="0.1999" y2="0.4001" layer="35"/>
</package>
<package name="R0603">
<description>&lt;b&gt;RESISTOR&lt;/b&gt;</description>
<wire x1="-0.432" y1="-0.356" x2="0.432" y2="-0.356" width="0.1524" layer="51"/>
<wire x1="0.432" y1="0.356" x2="-0.432" y2="0.356" width="0.1524" layer="51"/>
<wire x1="-1.473" y1="0.983" x2="1.473" y2="0.983" width="0.0508" layer="39"/>
<wire x1="1.473" y1="0.983" x2="1.473" y2="-0.983" width="0.0508" layer="39"/>
<wire x1="1.473" y1="-0.983" x2="-1.473" y2="-0.983" width="0.0508" layer="39"/>
<wire x1="-1.473" y1="-0.983" x2="-1.473" y2="0.983" width="0.0508" layer="39"/>
<smd name="1" x="-0.85" y="0" dx="1" dy="1.1" layer="1"/>
<smd name="2" x="0.85" y="0" dx="1" dy="1.1" layer="1"/>
<text x="-0.635" y="0.635" size="1.27" layer="25">&gt;NAME</text>
<text x="-0.635" y="-1.905" size="1.27" layer="27">&gt;VALUE</text>
<rectangle x1="0.4318" y1="-0.4318" x2="0.8382" y2="0.4318" layer="51"/>
<rectangle x1="-0.8382" y1="-0.4318" x2="-0.4318" y2="0.4318" layer="51"/>
<rectangle x1="-0.1999" y1="-0.4001" x2="0.1999" y2="0.4001" layer="35"/>
</package>
<package name="R0805">
<description>&lt;b&gt;RESISTOR&lt;/b&gt;&lt;p&gt;</description>
<wire x1="-0.41" y1="0.635" x2="0.41" y2="0.635" width="0.1524" layer="51"/>
<wire x1="-0.41" y1="-0.635" x2="0.41" y2="-0.635" width="0.1524" layer="51"/>
<wire x1="-1.973" y1="0.983" x2="1.973" y2="0.983" width="0.0508" layer="39"/>
<wire x1="1.973" y1="0.983" x2="1.973" y2="-0.983" width="0.0508" layer="39"/>
<wire x1="1.973" y1="-0.983" x2="-1.973" y2="-0.983" width="0.0508" layer="39"/>
<wire x1="-1.973" y1="-0.983" x2="-1.973" y2="0.983" width="0.0508" layer="39"/>
<smd name="1" x="-0.95" y="0" dx="1.3" dy="1.5" layer="1"/>
<smd name="2" x="0.95" y="0" dx="1.3" dy="1.5" layer="1"/>
<text x="-0.635" y="1.27" size="1.27" layer="25">&gt;NAME</text>
<text x="-0.635" y="-2.54" size="1.27" layer="27">&gt;VALUE</text>
<rectangle x1="0.4064" y1="-0.6985" x2="1.0564" y2="0.7015" layer="51"/>
<rectangle x1="-1.0668" y1="-0.6985" x2="-0.4168" y2="0.7015" layer="51"/>
<rectangle x1="-0.1999" y1="-0.5001" x2="0.1999" y2="0.5001" layer="35"/>
</package>
<package name="R0805W">
<description>&lt;b&gt;RESISTOR&lt;/b&gt; wave soldering&lt;p&gt;</description>
<wire x1="-0.41" y1="0.635" x2="0.41" y2="0.635" width="0.1524" layer="51"/>
<wire x1="-0.41" y1="-0.635" x2="0.41" y2="-0.635" width="0.1524" layer="51"/>
<wire x1="-1.973" y1="0.983" x2="1.973" y2="0.983" width="0.0508" layer="39"/>
<wire x1="1.973" y1="0.983" x2="1.973" y2="-0.983" width="0.0508" layer="39"/>
<wire x1="1.973" y1="-0.983" x2="-1.973" y2="-0.983" width="0.0508" layer="39"/>
<wire x1="-1.973" y1="-0.983" x2="-1.973" y2="0.983" width="0.0508" layer="39"/>
<smd name="1" x="-1.0525" y="0" dx="1.5" dy="1" layer="1"/>
<smd name="2" x="1.0525" y="0" dx="1.5" dy="1" layer="1"/>
<text x="-0.635" y="1.27" size="1.27" layer="25">&gt;NAME</text>
<text x="-0.635" y="-2.54" size="1.27" layer="27">&gt;VALUE</text>
<rectangle x1="0.4064" y1="-0.6985" x2="1.0564" y2="0.7015" layer="51"/>
<rectangle x1="-1.0668" y1="-0.6985" x2="-0.4168" y2="0.7015" layer="51"/>
<rectangle x1="-0.1999" y1="-0.5001" x2="0.1999" y2="0.5001" layer="35"/>
</package>
<package name="R1206">
<description>&lt;b&gt;RESISTOR&lt;/b&gt;</description>
<wire x1="0.9525" y1="-0.8128" x2="-0.9652" y2="-0.8128" width="0.1524" layer="51"/>
<wire x1="0.9525" y1="0.8128" x2="-0.9652" y2="0.8128" width="0.1524" layer="51"/>
<wire x1="-2.473" y1="0.983" x2="2.473" y2="0.983" width="0.0508" layer="39"/>
<wire x1="2.473" y1="0.983" x2="2.473" y2="-0.983" width="0.0508" layer="39"/>
<wire x1="2.473" y1="-0.983" x2="-2.473" y2="-0.983" width="0.0508" layer="39"/>
<wire x1="-2.473" y1="-0.983" x2="-2.473" y2="0.983" width="0.0508" layer="39"/>
<smd name="2" x="1.422" y="0" dx="1.6" dy="1.803" layer="1"/>
<smd name="1" x="-1.422" y="0" dx="1.6" dy="1.803" layer="1"/>
<text x="-1.27" y="1.27" size="1.27" layer="25">&gt;NAME</text>
<text x="-1.27" y="-2.54" size="1.27" layer="27">&gt;VALUE</text>
<rectangle x1="-1.6891" y1="-0.8763" x2="-0.9525" y2="0.8763" layer="51"/>
<rectangle x1="0.9525" y1="-0.8763" x2="1.6891" y2="0.8763" layer="51"/>
<rectangle x1="-0.3" y1="-0.7" x2="0.3" y2="0.7" layer="35"/>
</package>
<package name="R1206W">
<description>&lt;b&gt;RESISTOR&lt;/b&gt;&lt;p&gt;
wave soldering</description>
<wire x1="-0.913" y1="0.8" x2="0.888" y2="0.8" width="0.1524" layer="51"/>
<wire x1="-0.913" y1="-0.8" x2="0.888" y2="-0.8" width="0.1524" layer="51"/>
<wire x1="-2.473" y1="0.983" x2="2.473" y2="0.983" width="0.0508" layer="39"/>
<wire x1="2.473" y1="0.983" x2="2.473" y2="-0.983" width="0.0508" layer="39"/>
<wire x1="2.473" y1="-0.983" x2="-2.473" y2="-0.983" width="0.0508" layer="39"/>
<wire x1="-2.473" y1="-0.983" x2="-2.473" y2="0.983" width="0.0508" layer="39"/>
<smd name="1" x="-1.499" y="0" dx="1.8" dy="1.2" layer="1"/>
<smd name="2" x="1.499" y="0" dx="1.8" dy="1.2" layer="1"/>
<text x="-1.905" y="1.27" size="1.27" layer="25">&gt;NAME</text>
<text x="-1.905" y="-2.54" size="1.27" layer="27">&gt;VALUE</text>
<rectangle x1="-1.651" y1="-0.8763" x2="-0.9009" y2="0.8738" layer="51"/>
<rectangle x1="0.889" y1="-0.8763" x2="1.6391" y2="0.8738" layer="51"/>
<rectangle x1="-0.3" y1="-0.7" x2="0.3" y2="0.7" layer="35"/>
</package>
<package name="R1210">
<description>&lt;b&gt;RESISTOR&lt;/b&gt;</description>
<wire x1="-0.913" y1="1.219" x2="0.939" y2="1.219" width="0.1524" layer="51"/>
<wire x1="-0.913" y1="-1.219" x2="0.939" y2="-1.219" width="0.1524" layer="51"/>
<wire x1="-2.473" y1="1.483" x2="2.473" y2="1.483" width="0.0508" layer="39"/>
<wire x1="2.473" y1="1.483" x2="2.473" y2="-1.483" width="0.0508" layer="39"/>
<wire x1="2.473" y1="-1.483" x2="-2.473" y2="-1.483" width="0.0508" layer="39"/>
<wire x1="-2.473" y1="-1.483" x2="-2.473" y2="1.483" width="0.0508" layer="39"/>
<smd name="1" x="-1.4" y="0" dx="1.6" dy="2.7" layer="1"/>
<smd name="2" x="1.4" y="0" dx="1.6" dy="2.7" layer="1"/>
<text x="-2.54" y="1.905" size="1.27" layer="25">&gt;NAME</text>
<text x="-2.54" y="-3.175" size="1.27" layer="27">&gt;VALUE</text>
<rectangle x1="-1.651" y1="-1.3081" x2="-0.9009" y2="1.2918" layer="51"/>
<rectangle x1="0.9144" y1="-1.3081" x2="1.6645" y2="1.2918" layer="51"/>
<rectangle x1="-0.3" y1="-0.8999" x2="0.3" y2="0.8999" layer="35"/>
</package>
<package name="R1210W">
<description>&lt;b&gt;RESISTOR&lt;/b&gt;&lt;p&gt;
wave soldering</description>
<wire x1="-0.913" y1="1.219" x2="0.939" y2="1.219" width="0.1524" layer="51"/>
<wire x1="-0.913" y1="-1.219" x2="0.939" y2="-1.219" width="0.1524" layer="51"/>
<wire x1="-2.473" y1="1.483" x2="2.473" y2="1.483" width="0.0508" layer="39"/>
<wire x1="2.473" y1="1.483" x2="2.473" y2="-1.483" width="0.0508" layer="39"/>
<wire x1="2.473" y1="-1.483" x2="-2.473" y2="-1.483" width="0.0508" layer="39"/>
<wire x1="-2.473" y1="-1.483" x2="-2.473" y2="1.483" width="0.0508" layer="39"/>
<smd name="1" x="-1.499" y="0" dx="1.8" dy="1.8" layer="1"/>
<smd name="2" x="1.499" y="0" dx="1.8" dy="1.8" layer="1"/>
<text x="-2.54" y="1.905" size="1.27" layer="25">&gt;NAME</text>
<text x="-2.54" y="-3.175" size="1.27" layer="27">&gt;VALUE</text>
<rectangle x1="-1.651" y1="-1.3081" x2="-0.9009" y2="1.2918" layer="51"/>
<rectangle x1="0.9144" y1="-1.3081" x2="1.6645" y2="1.2918" layer="51"/>
<rectangle x1="-0.3" y1="-0.8001" x2="0.3" y2="0.8001" layer="35"/>
</package>
<package name="R2010">
<description>&lt;b&gt;RESISTOR&lt;/b&gt;</description>
<wire x1="-1.662" y1="1.245" x2="1.662" y2="1.245" width="0.1524" layer="51"/>
<wire x1="-1.637" y1="-1.245" x2="1.687" y2="-1.245" width="0.1524" layer="51"/>
<wire x1="-3.473" y1="1.483" x2="3.473" y2="1.483" width="0.0508" layer="39"/>
<wire x1="3.473" y1="1.483" x2="3.473" y2="-1.483" width="0.0508" layer="39"/>
<wire x1="3.473" y1="-1.483" x2="-3.473" y2="-1.483" width="0.0508" layer="39"/>
<wire x1="-3.473" y1="-1.483" x2="-3.473" y2="1.483" width="0.0508" layer="39"/>
<smd name="1" x="-2.2" y="0" dx="1.8" dy="2.7" layer="1"/>
<smd name="2" x="2.2" y="0" dx="1.8" dy="2.7" layer="1"/>
<text x="-3.175" y="1.905" size="1.27" layer="25">&gt;NAME</text>
<text x="-3.175" y="-3.175" size="1.27" layer="27">&gt;VALUE</text>
<rectangle x1="-2.4892" y1="-1.3208" x2="-1.6393" y2="1.3292" layer="51"/>
<rectangle x1="1.651" y1="-1.3208" x2="2.5009" y2="1.3292" layer="51"/>
</package>
<package name="R2010W">
<description>&lt;b&gt;RESISTOR&lt;/b&gt;&lt;p&gt;
wave soldering</description>
<wire x1="-1.662" y1="1.245" x2="1.662" y2="1.245" width="0.1524" layer="51"/>
<wire x1="-1.637" y1="-1.245" x2="1.687" y2="-1.245" width="0.1524" layer="51"/>
<wire x1="-3.473" y1="1.483" x2="3.473" y2="1.483" width="0.0508" layer="39"/>
<wire x1="3.473" y1="1.483" x2="3.473" y2="-1.483" width="0.0508" layer="39"/>
<wire x1="3.473" y1="-1.483" x2="-3.473" y2="-1.483" width="0.0508" layer="39"/>
<wire x1="-3.473" y1="-1.483" x2="-3.473" y2="1.483" width="0.0508" layer="39"/>
<smd name="1" x="-2.311" y="0" dx="2" dy="1.8" layer="1"/>
<smd name="2" x="2.311" y="0" dx="2" dy="1.8" layer="1"/>
<text x="-2.54" y="1.905" size="1.27" layer="25">&gt;NAME</text>
<text x="-2.54" y="-3.175" size="1.27" layer="27">&gt;VALUE</text>
<rectangle x1="-2.4892" y1="-1.3208" x2="-1.6393" y2="1.3292" layer="51"/>
<rectangle x1="1.651" y1="-1.3208" x2="2.5009" y2="1.3292" layer="51"/>
</package>
<package name="R2012">
<description>&lt;b&gt;RESISTOR&lt;/b&gt;</description>
<wire x1="-0.41" y1="0.635" x2="0.41" y2="0.635" width="0.1524" layer="51"/>
<wire x1="-0.41" y1="-0.635" x2="0.41" y2="-0.635" width="0.1524" layer="51"/>
<wire x1="-1.973" y1="0.983" x2="1.973" y2="0.983" width="0.0508" layer="39"/>
<wire x1="1.973" y1="0.983" x2="1.973" y2="-0.983" width="0.0508" layer="39"/>
<wire x1="1.973" y1="-0.983" x2="-1.973" y2="-0.983" width="0.0508" layer="39"/>
<wire x1="-1.973" y1="-0.983" x2="-1.973" y2="0.983" width="0.0508" layer="39"/>
<smd name="1" x="-0.85" y="0" dx="1.3" dy="1.5" layer="1"/>
<smd name="2" x="0.85" y="0" dx="1.3" dy="1.5" layer="1"/>
<text x="-0.635" y="1.27" size="1.27" layer="25">&gt;NAME</text>
<text x="-0.635" y="-2.54" size="1.27" layer="27">&gt;VALUE</text>
<rectangle x1="0.4064" y1="-0.6985" x2="1.0564" y2="0.7015" layer="51"/>
<rectangle x1="-1.0668" y1="-0.6985" x2="-0.4168" y2="0.7015" layer="51"/>
<rectangle x1="-0.1001" y1="-0.5999" x2="0.1001" y2="0.5999" layer="35"/>
</package>
<package name="R2012W">
<description>&lt;b&gt;RESISTOR&lt;/b&gt;&lt;p&gt;
wave soldering</description>
<wire x1="-0.41" y1="0.635" x2="0.41" y2="0.635" width="0.1524" layer="51"/>
<wire x1="-0.41" y1="-0.635" x2="0.41" y2="-0.635" width="0.1524" layer="51"/>
<wire x1="-1.973" y1="0.983" x2="1.973" y2="0.983" width="0.0508" layer="39"/>
<wire x1="1.973" y1="0.983" x2="1.973" y2="-0.983" width="0.0508" layer="39"/>
<wire x1="1.973" y1="-0.983" x2="-1.973" y2="-0.983" width="0.0508" layer="39"/>
<wire x1="-1.973" y1="-0.983" x2="-1.973" y2="0.983" width="0.0508" layer="39"/>
<smd name="1" x="-0.94" y="0" dx="1.5" dy="1" layer="1"/>
<smd name="2" x="0.94" y="0" dx="1.5" dy="1" layer="1"/>
<text x="-0.635" y="1.27" size="1.27" layer="25">&gt;NAME</text>
<text x="-0.635" y="-2.54" size="1.27" layer="27">&gt;VALUE</text>
<rectangle x1="0.4064" y1="-0.6985" x2="1.0564" y2="0.7015" layer="51"/>
<rectangle x1="-1.0668" y1="-0.6985" x2="-0.4168" y2="0.7015" layer="51"/>
<rectangle x1="-0.1001" y1="-0.5999" x2="0.1001" y2="0.5999" layer="35"/>
</package>
<package name="R2512">
<description>&lt;b&gt;RESISTOR&lt;/b&gt;</description>
<wire x1="-2.362" y1="1.473" x2="2.387" y2="1.473" width="0.1524" layer="51"/>
<wire x1="-2.362" y1="-1.473" x2="2.387" y2="-1.473" width="0.1524" layer="51"/>
<wire x1="-3.973" y1="1.983" x2="3.973" y2="1.983" width="0.0508" layer="39"/>
<wire x1="3.973" y1="1.983" x2="3.973" y2="-1.983" width="0.0508" layer="39"/>
<wire x1="3.973" y1="-1.983" x2="-3.973" y2="-1.983" width="0.0508" layer="39"/>
<wire x1="-3.973" y1="-1.983" x2="-3.973" y2="1.983" width="0.0508" layer="39"/>
<smd name="1" x="-2.8" y="0" dx="1.8" dy="3.2" layer="1"/>
<smd name="2" x="2.8" y="0" dx="1.8" dy="3.2" layer="1"/>
<text x="-2.54" y="1.905" size="1.27" layer="25">&gt;NAME</text>
<text x="-2.54" y="-3.175" size="1.27" layer="27">&gt;VALUE</text>
<rectangle x1="-3.2004" y1="-1.5494" x2="-2.3505" y2="1.5507" layer="51"/>
<rectangle x1="2.3622" y1="-1.5494" x2="3.2121" y2="1.5507" layer="51"/>
<rectangle x1="-0.5001" y1="-1" x2="0.5001" y2="1" layer="35"/>
</package>
<package name="R2512W">
<description>&lt;b&gt;RESISTOR&lt;/b&gt;&lt;p&gt;
wave soldering</description>
<wire x1="-2.362" y1="1.473" x2="2.387" y2="1.473" width="0.1524" layer="51"/>
<wire x1="-2.362" y1="-1.473" x2="2.387" y2="-1.473" width="0.1524" layer="51"/>
<wire x1="-3.973" y1="1.983" x2="3.973" y2="1.983" width="0.0508" layer="39"/>
<wire x1="3.973" y1="1.983" x2="3.973" y2="-1.983" width="0.0508" layer="39"/>
<wire x1="3.973" y1="-1.983" x2="-3.973" y2="-1.983" width="0.0508" layer="39"/>
<wire x1="-3.973" y1="-1.983" x2="-3.973" y2="1.983" width="0.0508" layer="39"/>
<smd name="1" x="-2.896" y="0" dx="2" dy="2.1" layer="1"/>
<smd name="2" x="2.896" y="0" dx="2" dy="2.1" layer="1"/>
<text x="-1.905" y="1.905" size="1.27" layer="25">&gt;NAME</text>
<text x="-1.905" y="-3.175" size="1.27" layer="27">&gt;VALUE</text>
<rectangle x1="-3.2004" y1="-1.5494" x2="-2.3505" y2="1.5507" layer="51"/>
<rectangle x1="2.3622" y1="-1.5494" x2="3.2121" y2="1.5507" layer="51"/>
<rectangle x1="-0.5001" y1="-1" x2="0.5001" y2="1" layer="35"/>
</package>
<package name="R3216">
<description>&lt;b&gt;RESISTOR&lt;/b&gt;</description>
<wire x1="-0.913" y1="0.8" x2="0.888" y2="0.8" width="0.1524" layer="51"/>
<wire x1="-0.913" y1="-0.8" x2="0.888" y2="-0.8" width="0.1524" layer="51"/>
<wire x1="-2.473" y1="0.983" x2="2.473" y2="0.983" width="0.0508" layer="39"/>
<wire x1="2.473" y1="0.983" x2="2.473" y2="-0.983" width="0.0508" layer="39"/>
<wire x1="2.473" y1="-0.983" x2="-2.473" y2="-0.983" width="0.0508" layer="39"/>
<wire x1="-2.473" y1="-0.983" x2="-2.473" y2="0.983" width="0.0508" layer="39"/>
<smd name="1" x="-1.4" y="0" dx="1.6" dy="1.8" layer="1"/>
<smd name="2" x="1.4" y="0" dx="1.6" dy="1.8" layer="1"/>
<text x="-1.905" y="1.27" size="1.27" layer="25">&gt;NAME</text>
<text x="-1.905" y="-2.54" size="1.27" layer="27">&gt;VALUE</text>
<rectangle x1="-1.651" y1="-0.8763" x2="-0.9009" y2="0.8738" layer="51"/>
<rectangle x1="0.889" y1="-0.8763" x2="1.6391" y2="0.8738" layer="51"/>
<rectangle x1="-0.3" y1="-0.7" x2="0.3" y2="0.7" layer="35"/>
</package>
<package name="R3216W">
<description>&lt;b&gt;RESISTOR&lt;/b&gt;&lt;p&gt;
wave soldering</description>
<wire x1="-0.913" y1="0.8" x2="0.888" y2="0.8" width="0.1524" layer="51"/>
<wire x1="-0.913" y1="-0.8" x2="0.888" y2="-0.8" width="0.1524" layer="51"/>
<wire x1="-2.473" y1="0.983" x2="2.473" y2="0.983" width="0.0508" layer="39"/>
<wire x1="2.473" y1="0.983" x2="2.473" y2="-0.983" width="0.0508" layer="39"/>
<wire x1="2.473" y1="-0.983" x2="-2.473" y2="-0.983" width="0.0508" layer="39"/>
<wire x1="-2.473" y1="-0.983" x2="-2.473" y2="0.983" width="0.0508" layer="39"/>
<smd name="1" x="-1.499" y="0" dx="1.8" dy="1.2" layer="1"/>
<smd name="2" x="1.499" y="0" dx="1.8" dy="1.2" layer="1"/>
<text x="-1.905" y="1.27" size="1.27" layer="25">&gt;NAME</text>
<text x="-1.905" y="-2.54" size="1.27" layer="27">&gt;VALUE</text>
<rectangle x1="-1.651" y1="-0.8763" x2="-0.9009" y2="0.8738" layer="51"/>
<rectangle x1="0.889" y1="-0.8763" x2="1.6391" y2="0.8738" layer="51"/>
<rectangle x1="-0.3" y1="-0.7" x2="0.3" y2="0.7" layer="35"/>
</package>
<package name="R3225">
<description>&lt;b&gt;RESISTOR&lt;/b&gt;</description>
<wire x1="-0.913" y1="1.219" x2="0.939" y2="1.219" width="0.1524" layer="51"/>
<wire x1="-0.913" y1="-1.219" x2="0.939" y2="-1.219" width="0.1524" layer="51"/>
<wire x1="-2.473" y1="1.483" x2="2.473" y2="1.483" width="0.0508" layer="39"/>
<wire x1="2.473" y1="1.483" x2="2.473" y2="-1.483" width="0.0508" layer="39"/>
<wire x1="2.473" y1="-1.483" x2="-2.473" y2="-1.483" width="0.0508" layer="39"/>
<wire x1="-2.473" y1="-1.483" x2="-2.473" y2="1.483" width="0.0508" layer="39"/>
<smd name="1" x="-1.4" y="0" dx="1.6" dy="2.7" layer="1"/>
<smd name="2" x="1.4" y="0" dx="1.6" dy="2.7" layer="1"/>
<text x="-2.54" y="1.905" size="1.27" layer="25">&gt;NAME</text>
<text x="-2.54" y="-3.175" size="1.27" layer="27">&gt;VALUE</text>
<rectangle x1="-1.651" y1="-1.3081" x2="-0.9009" y2="1.2918" layer="51"/>
<rectangle x1="0.9144" y1="-1.3081" x2="1.6645" y2="1.2918" layer="51"/>
<rectangle x1="-0.3" y1="-1" x2="0.3" y2="1" layer="35"/>
</package>
<package name="R3225W">
<description>&lt;b&gt;RESISTOR&lt;/b&gt;&lt;p&gt;
wave soldering</description>
<wire x1="-0.913" y1="1.219" x2="0.939" y2="1.219" width="0.1524" layer="51"/>
<wire x1="-0.913" y1="-1.219" x2="0.939" y2="-1.219" width="0.1524" layer="51"/>
<wire x1="-2.473" y1="1.483" x2="2.473" y2="1.483" width="0.0508" layer="39"/>
<wire x1="2.473" y1="1.483" x2="2.473" y2="-1.483" width="0.0508" layer="39"/>
<wire x1="2.473" y1="-1.483" x2="-2.473" y2="-1.483" width="0.0508" layer="39"/>
<wire x1="-2.473" y1="-1.483" x2="-2.473" y2="1.483" width="0.0508" layer="39"/>
<smd name="1" x="-1.499" y="0" dx="1.8" dy="1.8" layer="1"/>
<smd name="2" x="1.499" y="0" dx="1.8" dy="1.8" layer="1"/>
<text x="-1.905" y="1.905" size="1.27" layer="25">&gt;NAME</text>
<text x="-1.905" y="-3.175" size="1.27" layer="27">&gt;VALUE</text>
<rectangle x1="-1.651" y1="-1.3081" x2="-0.9009" y2="1.2918" layer="51"/>
<rectangle x1="0.9144" y1="-1.3081" x2="1.6645" y2="1.2918" layer="51"/>
<rectangle x1="-0.3" y1="-1" x2="0.3" y2="1" layer="35"/>
</package>
<package name="R5025">
<description>&lt;b&gt;RESISTOR&lt;/b&gt;</description>
<wire x1="-1.662" y1="1.245" x2="1.662" y2="1.245" width="0.1524" layer="51"/>
<wire x1="-1.637" y1="-1.245" x2="1.687" y2="-1.245" width="0.1524" layer="51"/>
<wire x1="-3.473" y1="1.483" x2="3.473" y2="1.483" width="0.0508" layer="39"/>
<wire x1="3.473" y1="1.483" x2="3.473" y2="-1.483" width="0.0508" layer="39"/>
<wire x1="3.473" y1="-1.483" x2="-3.473" y2="-1.483" width="0.0508" layer="39"/>
<wire x1="-3.473" y1="-1.483" x2="-3.473" y2="1.483" width="0.0508" layer="39"/>
<smd name="1" x="-2.2" y="0" dx="1.8" dy="2.7" layer="1"/>
<smd name="2" x="2.2" y="0" dx="1.8" dy="2.7" layer="1"/>
<text x="-3.175" y="1.905" size="1.27" layer="25">&gt;NAME</text>
<text x="-3.175" y="-3.175" size="1.27" layer="27">&gt;VALUE</text>
<rectangle x1="-2.4892" y1="-1.3208" x2="-1.6393" y2="1.3292" layer="51"/>
<rectangle x1="1.651" y1="-1.3208" x2="2.5009" y2="1.3292" layer="51"/>
<rectangle x1="-0.5001" y1="-1" x2="0.5001" y2="1" layer="35"/>
</package>
<package name="R5025W">
<description>&lt;b&gt;RESISTOR&lt;/b&gt;&lt;p&gt;
wave soldering</description>
<wire x1="-1.662" y1="1.245" x2="1.662" y2="1.245" width="0.1524" layer="51"/>
<wire x1="-1.637" y1="-1.245" x2="1.687" y2="-1.245" width="0.1524" layer="51"/>
<wire x1="-3.473" y1="1.483" x2="3.473" y2="1.483" width="0.0508" layer="39"/>
<wire x1="3.473" y1="1.483" x2="3.473" y2="-1.483" width="0.0508" layer="39"/>
<wire x1="3.473" y1="-1.483" x2="-3.473" y2="-1.483" width="0.0508" layer="39"/>
<wire x1="-3.473" y1="-1.483" x2="-3.473" y2="1.483" width="0.0508" layer="39"/>
<smd name="1" x="-2.311" y="0" dx="2" dy="1.8" layer="1"/>
<smd name="2" x="2.311" y="0" dx="2" dy="1.8" layer="1"/>
<text x="-3.175" y="1.905" size="1.27" layer="25">&gt;NAME</text>
<text x="-3.175" y="-3.175" size="1.27" layer="27">&gt;VALUE</text>
<rectangle x1="-2.4892" y1="-1.3208" x2="-1.6393" y2="1.3292" layer="51"/>
<rectangle x1="1.651" y1="-1.3208" x2="2.5009" y2="1.3292" layer="51"/>
<rectangle x1="-0.5001" y1="-1" x2="0.5001" y2="1" layer="35"/>
</package>
<package name="R6332">
<description>&lt;b&gt;RESISTOR&lt;/b&gt;&lt;p&gt;
Source: http://download.siliconexpert.com/pdfs/2005/02/24/Semi_Ap/2/VSH/Resistor/dcrcwfre.pdf</description>
<wire x1="-2.362" y1="1.473" x2="2.387" y2="1.473" width="0.1524" layer="51"/>
<wire x1="-2.362" y1="-1.473" x2="2.387" y2="-1.473" width="0.1524" layer="51"/>
<wire x1="-3.973" y1="1.983" x2="3.973" y2="1.983" width="0.0508" layer="39"/>
<wire x1="3.973" y1="1.983" x2="3.973" y2="-1.983" width="0.0508" layer="39"/>
<wire x1="3.973" y1="-1.983" x2="-3.973" y2="-1.983" width="0.0508" layer="39"/>
<wire x1="-3.973" y1="-1.983" x2="-3.973" y2="1.983" width="0.0508" layer="39"/>
<smd name="1" x="-3.1" y="0" dx="1" dy="3.2" layer="1"/>
<smd name="2" x="3.1" y="0" dx="1" dy="3.2" layer="1"/>
<text x="-2.54" y="1.905" size="1.27" layer="25">&gt;NAME</text>
<text x="-2.54" y="-3.175" size="1.27" layer="27">&gt;VALUE</text>
<rectangle x1="-3.2004" y1="-1.5494" x2="-2.3505" y2="1.5507" layer="51"/>
<rectangle x1="2.3622" y1="-1.5494" x2="3.2121" y2="1.5507" layer="51"/>
<rectangle x1="-0.5001" y1="-1" x2="0.5001" y2="1" layer="35"/>
</package>
<package name="R6332W">
<description>&lt;b&gt;RESISTOR&lt;/b&gt; wave soldering&lt;p&gt;
Source: http://download.siliconexpert.com/pdfs/2005/02/24/Semi_Ap/2/VSH/Resistor/dcrcwfre.pdf</description>
<wire x1="-2.362" y1="1.473" x2="2.387" y2="1.473" width="0.1524" layer="51"/>
<wire x1="-2.362" y1="-1.473" x2="2.387" y2="-1.473" width="0.1524" layer="51"/>
<wire x1="-3.973" y1="1.983" x2="3.973" y2="1.983" width="0.0508" layer="39"/>
<wire x1="3.973" y1="1.983" x2="3.973" y2="-1.983" width="0.0508" layer="39"/>
<wire x1="3.973" y1="-1.983" x2="-3.973" y2="-1.983" width="0.0508" layer="39"/>
<wire x1="-3.973" y1="-1.983" x2="-3.973" y2="1.983" width="0.0508" layer="39"/>
<smd name="1" x="-3.196" y="0" dx="1.2" dy="3.2" layer="1"/>
<smd name="2" x="3.196" y="0" dx="1.2" dy="3.2" layer="1"/>
<text x="-2.54" y="1.905" size="1.27" layer="25">&gt;NAME</text>
<text x="-2.54" y="-3.175" size="1.27" layer="27">&gt;VALUE</text>
<rectangle x1="-3.2004" y1="-1.5494" x2="-2.3505" y2="1.5507" layer="51"/>
<rectangle x1="2.3622" y1="-1.5494" x2="3.2121" y2="1.5507" layer="51"/>
<rectangle x1="-0.5001" y1="-1" x2="0.5001" y2="1" layer="35"/>
</package>
<package name="M0805">
<description>&lt;b&gt;RESISTOR&lt;/b&gt;&lt;p&gt;
MELF 0.10 W</description>
<wire x1="-1.973" y1="0.983" x2="1.973" y2="0.983" width="0.0508" layer="39"/>
<wire x1="1.973" y1="-0.983" x2="-1.973" y2="-0.983" width="0.0508" layer="39"/>
<wire x1="-1.973" y1="-0.983" x2="-1.973" y2="0.983" width="0.0508" layer="39"/>
<wire x1="1.973" y1="0.983" x2="1.973" y2="-0.983" width="0.0508" layer="39"/>
<wire x1="0.7112" y1="0.635" x2="-0.7112" y2="0.635" width="0.1524" layer="51"/>
<wire x1="0.7112" y1="-0.635" x2="-0.7112" y2="-0.635" width="0.1524" layer="51"/>
<smd name="1" x="-0.95" y="0" dx="1.3" dy="1.6" layer="1"/>
<smd name="2" x="0.95" y="0" dx="1.3" dy="1.6" layer="1"/>
<text x="-1.27" y="1.27" size="1.27" layer="25">&gt;NAME</text>
<text x="-1.27" y="-2.54" size="1.27" layer="27">&gt;VALUE</text>
<rectangle x1="-1.0414" y1="-0.7112" x2="-0.6858" y2="0.7112" layer="51"/>
<rectangle x1="0.6858" y1="-0.7112" x2="1.0414" y2="0.7112" layer="51"/>
<rectangle x1="-0.1999" y1="-0.5999" x2="0.1999" y2="0.5999" layer="35"/>
</package>
<package name="M1206">
<description>&lt;b&gt;RESISTOR&lt;/b&gt;&lt;p&gt;
MELF 0.25 W</description>
<wire x1="-2.473" y1="1.483" x2="2.473" y2="1.483" width="0.0508" layer="39"/>
<wire x1="2.473" y1="-1.483" x2="-2.473" y2="-1.483" width="0.0508" layer="39"/>
<wire x1="-2.473" y1="-1.483" x2="-2.473" y2="1.483" width="0.0508" layer="39"/>
<wire x1="2.473" y1="1.483" x2="2.473" y2="-1.483" width="0.0508" layer="39"/>
<wire x1="1.143" y1="0.8382" x2="-1.143" y2="0.8382" width="0.1524" layer="51"/>
<wire x1="1.143" y1="-0.8382" x2="-1.143" y2="-0.8382" width="0.1524" layer="51"/>
<smd name="1" x="-1.4" y="0" dx="1.6" dy="2" layer="1"/>
<smd name="2" x="1.4" y="0" dx="1.6" dy="2" layer="1"/>
<text x="-1.27" y="1.27" size="1.27" layer="25">&gt;NAME</text>
<text x="-1.27" y="-2.54" size="1.27" layer="27">&gt;VALUE</text>
<rectangle x1="-1.7018" y1="-0.9144" x2="-1.1176" y2="0.9144" layer="51"/>
<rectangle x1="1.1176" y1="-0.9144" x2="1.7018" y2="0.9144" layer="51"/>
<rectangle x1="-0.3" y1="-0.8001" x2="0.3" y2="0.8001" layer="35"/>
</package>
<package name="M1406">
<description>&lt;b&gt;RESISTOR&lt;/b&gt;&lt;p&gt;
MELF 0.12 W</description>
<wire x1="-2.973" y1="0.983" x2="2.973" y2="0.983" width="0.0508" layer="39"/>
<wire x1="2.973" y1="-0.983" x2="-2.973" y2="-0.983" width="0.0508" layer="39"/>
<wire x1="-2.973" y1="-0.983" x2="-2.973" y2="0.983" width="0.0508" layer="39"/>
<wire x1="2.973" y1="0.983" x2="2.973" y2="-0.983" width="0.0508" layer="39"/>
<wire x1="1.3208" y1="0.762" x2="-1.3208" y2="0.762" width="0.1524" layer="51"/>
<wire x1="1.3208" y1="-0.762" x2="-1.3208" y2="-0.762" width="0.1524" layer="51"/>
<smd name="1" x="-1.7" y="0" dx="1.4" dy="1.8" layer="1"/>
<smd name="2" x="1.7" y="0" dx="1.4" dy="1.8" layer="1"/>
<text x="-1.27" y="1.27" size="1.27" layer="25">&gt;NAME</text>
<text x="-1.27" y="-2.54" size="1.27" layer="27">&gt;VALUE</text>
<rectangle x1="-1.8542" y1="-0.8382" x2="-1.2954" y2="0.8382" layer="51"/>
<rectangle x1="1.2954" y1="-0.8382" x2="1.8542" y2="0.8382" layer="51"/>
<rectangle x1="-0.3" y1="-0.7" x2="0.3" y2="0.7" layer="35"/>
</package>
<package name="M2012">
<description>&lt;b&gt;RESISTOR&lt;/b&gt;&lt;p&gt;
MELF 0.10 W</description>
<wire x1="-1.973" y1="0.983" x2="1.973" y2="0.983" width="0.0508" layer="39"/>
<wire x1="1.973" y1="-0.983" x2="-1.973" y2="-0.983" width="0.0508" layer="39"/>
<wire x1="-1.973" y1="-0.983" x2="-1.973" y2="0.983" width="0.0508" layer="39"/>
<wire x1="1.973" y1="0.983" x2="1.973" y2="-0.983" width="0.0508" layer="39"/>
<wire x1="0.7112" y1="0.635" x2="-0.7112" y2="0.635" width="0.1524" layer="51"/>
<wire x1="0.7112" y1="-0.635" x2="-0.7112" y2="-0.635" width="0.1524" layer="51"/>
<smd name="1" x="-0.95" y="0" dx="1.3" dy="1.6" layer="1"/>
<smd name="2" x="0.95" y="0" dx="1.3" dy="1.6" layer="1"/>
<text x="-1.27" y="1.27" size="1.27" layer="25">&gt;NAME</text>
<text x="-1.27" y="-2.54" size="1.27" layer="27">&gt;VALUE</text>
<rectangle x1="-1.0414" y1="-0.7112" x2="-0.6858" y2="0.7112" layer="51"/>
<rectangle x1="0.6858" y1="-0.7112" x2="1.0414" y2="0.7112" layer="51"/>
<rectangle x1="-0.1999" y1="-0.5999" x2="0.1999" y2="0.5999" layer="35"/>
</package>
<package name="M2309">
<description>&lt;b&gt;RESISTOR&lt;/b&gt;&lt;p&gt;
MELF 0.25 W</description>
<wire x1="-4.473" y1="1.483" x2="4.473" y2="1.483" width="0.0508" layer="39"/>
<wire x1="4.473" y1="-1.483" x2="-4.473" y2="-1.483" width="0.0508" layer="39"/>
<wire x1="-4.473" y1="-1.483" x2="-4.473" y2="1.483" width="0.0508" layer="39"/>
<wire x1="4.473" y1="1.483" x2="4.473" y2="-1.483" width="0.0508" layer="39"/>
<wire x1="2.413" y1="1.1684" x2="-2.4384" y2="1.1684" width="0.1524" layer="51"/>
<wire x1="2.413" y1="-1.1684" x2="-2.413" y2="-1.1684" width="0.1524" layer="51"/>
<smd name="1" x="-2.85" y="0" dx="1.5" dy="2.6" layer="1"/>
<smd name="2" x="2.85" y="0" dx="1.5" dy="2.6" layer="1"/>
<text x="-1.905" y="1.905" size="1.27" layer="25">&gt;NAME</text>
<text x="-2.54" y="-2.54" size="1.27" layer="27">&gt;VALUE</text>
<rectangle x1="-3.048" y1="-1.2446" x2="-2.3876" y2="1.2446" layer="51"/>
<rectangle x1="2.3876" y1="-1.2446" x2="3.048" y2="1.2446" layer="51"/>
<rectangle x1="-0.5001" y1="-1" x2="0.5001" y2="1" layer="35"/>
</package>
<package name="M3216">
<description>&lt;b&gt;RESISTOR&lt;/b&gt;&lt;p&gt;
MELF 0.25 W</description>
<wire x1="-2.473" y1="1.483" x2="2.473" y2="1.483" width="0.0508" layer="39"/>
<wire x1="2.473" y1="-1.483" x2="-2.473" y2="-1.483" width="0.0508" layer="39"/>
<wire x1="-2.473" y1="-1.483" x2="-2.473" y2="1.483" width="0.0508" layer="39"/>
<wire x1="2.473" y1="1.483" x2="2.473" y2="-1.483" width="0.0508" layer="39"/>
<wire x1="1.143" y1="0.8382" x2="-1.143" y2="0.8382" width="0.1524" layer="51"/>
<wire x1="1.143" y1="-0.8382" x2="-1.143" y2="-0.8382" width="0.1524" layer="51"/>
<smd name="1" x="-1.4" y="0" dx="1.6" dy="2" layer="1"/>
<smd name="2" x="1.4" y="0" dx="1.6" dy="2" layer="1"/>
<text x="-1.27" y="1.27" size="1.27" layer="25">&gt;NAME</text>
<text x="-1.27" y="-2.54" size="1.27" layer="27">&gt;VALUE</text>
<rectangle x1="-1.7018" y1="-0.9144" x2="-1.1176" y2="0.9144" layer="51"/>
<rectangle x1="1.1176" y1="-0.9144" x2="1.7018" y2="0.9144" layer="51"/>
<rectangle x1="-0.3" y1="-0.8001" x2="0.3" y2="0.8001" layer="35"/>
</package>
<package name="M3516">
<description>&lt;b&gt;RESISTOR&lt;/b&gt;&lt;p&gt;
MELF 0.12 W</description>
<wire x1="-2.973" y1="0.983" x2="2.973" y2="0.983" width="0.0508" layer="39"/>
<wire x1="2.973" y1="-0.983" x2="-2.973" y2="-0.983" width="0.0508" layer="39"/>
<wire x1="-2.973" y1="-0.983" x2="-2.973" y2="0.983" width="0.0508" layer="39"/>
<wire x1="2.973" y1="0.983" x2="2.973" y2="-0.983" width="0.0508" layer="39"/>
<wire x1="1.3208" y1="0.762" x2="-1.3208" y2="0.762" width="0.1524" layer="51"/>
<wire x1="1.3208" y1="-0.762" x2="-1.3208" y2="-0.762" width="0.1524" layer="51"/>
<smd name="1" x="-1.7" y="0" dx="1.4" dy="1.8" layer="1"/>
<smd name="2" x="1.7" y="0" dx="1.4" dy="1.8" layer="1"/>
<text x="-1.27" y="1.27" size="1.27" layer="25">&gt;NAME</text>
<text x="-1.27" y="-2.54" size="1.27" layer="27">&gt;VALUE</text>
<rectangle x1="-1.8542" y1="-0.8382" x2="-1.2954" y2="0.8382" layer="51"/>
<rectangle x1="1.2954" y1="-0.8382" x2="1.8542" y2="0.8382" layer="51"/>
<rectangle x1="-0.4001" y1="-0.7" x2="0.4001" y2="0.7" layer="35"/>
</package>
<package name="M5923">
<description>&lt;b&gt;RESISTOR&lt;/b&gt;&lt;p&gt;
MELF 0.25 W</description>
<wire x1="-4.473" y1="1.483" x2="4.473" y2="1.483" width="0.0508" layer="39"/>
<wire x1="4.473" y1="-1.483" x2="-4.473" y2="-1.483" width="0.0508" layer="39"/>
<wire x1="-4.473" y1="-1.483" x2="-4.473" y2="1.483" width="0.0508" layer="39"/>
<wire x1="4.473" y1="1.483" x2="4.473" y2="-1.483" width="0.0508" layer="39"/>
<wire x1="2.413" y1="1.1684" x2="-2.4384" y2="1.1684" width="0.1524" layer="51"/>
<wire x1="2.413" y1="-1.1684" x2="-2.413" y2="-1.1684" width="0.1524" layer="51"/>
<smd name="1" x="-2.85" y="0" dx="1.5" dy="2.6" layer="1"/>
<smd name="2" x="2.85" y="0" dx="1.5" dy="2.6" layer="1"/>
<text x="-1.905" y="1.905" size="1.27" layer="25">&gt;NAME</text>
<text x="-2.54" y="-2.54" size="1.27" layer="27">&gt;VALUE</text>
<rectangle x1="-3.048" y1="-1.2446" x2="-2.3876" y2="1.2446" layer="51"/>
<rectangle x1="2.3876" y1="-1.2446" x2="3.048" y2="1.2446" layer="51"/>
<rectangle x1="-0.5001" y1="-1" x2="0.5001" y2="1" layer="35"/>
</package>
<package name="0204/5">
<description>&lt;b&gt;RESISTOR&lt;/b&gt;&lt;p&gt;
type 0204, grid 5 mm</description>
<wire x1="2.54" y1="0" x2="2.032" y2="0" width="0.508" layer="51"/>
<wire x1="-2.54" y1="0" x2="-2.032" y2="0" width="0.508" layer="51"/>
<wire x1="-1.778" y1="0.635" x2="-1.524" y2="0.889" width="0.1524" layer="21" curve="-90"/>
<wire x1="-1.778" y1="-0.635" x2="-1.524" y2="-0.889" width="0.1524" layer="21" curve="90"/>
<wire x1="1.524" y1="-0.889" x2="1.778" y2="-0.635" width="0.1524" layer="21" curve="90"/>
<wire x1="1.524" y1="0.889" x2="1.778" y2="0.635" width="0.1524" layer="21" curve="-90"/>
<wire x1="-1.778" y1="-0.635" x2="-1.778" y2="0.635" width="0.1524" layer="51"/>
<wire x1="-1.524" y1="0.889" x2="-1.27" y2="0.889" width="0.1524" layer="21"/>
<wire x1="-1.143" y1="0.762" x2="-1.27" y2="0.889" width="0.1524" layer="21"/>
<wire x1="-1.524" y1="-0.889" x2="-1.27" y2="-0.889" width="0.1524" layer="21"/>
<wire x1="-1.143" y1="-0.762" x2="-1.27" y2="-0.889" width="0.1524" layer="21"/>
<wire x1="1.143" y1="0.762" x2="1.27" y2="0.889" width="0.1524" layer="21"/>
<wire x1="1.143" y1="0.762" x2="-1.143" y2="0.762" width="0.1524" layer="21"/>
<wire x1="1.143" y1="-0.762" x2="1.27" y2="-0.889" width="0.1524" layer="21"/>
<wire x1="1.143" y1="-0.762" x2="-1.143" y2="-0.762" width="0.1524" layer="21"/>
<wire x1="1.524" y1="0.889" x2="1.27" y2="0.889" width="0.1524" layer="21"/>
<wire x1="1.524" y1="-0.889" x2="1.27" y2="-0.889" width="0.1524" layer="21"/>
<wire x1="1.778" y1="-0.635" x2="1.778" y2="0.635" width="0.1524" layer="51"/>
<pad name="1" x="-2.54" y="0" drill="0.8128" shape="octagon"/>
<pad name="2" x="2.54" y="0" drill="0.8128" shape="octagon"/>
<text x="-2.0066" y="1.1684" size="0.9906" layer="25" ratio="10">&gt;NAME</text>
<text x="-2.1336" y="-2.3114" size="0.9906" layer="27" ratio="10">&gt;VALUE</text>
<rectangle x1="-2.032" y1="-0.254" x2="-1.778" y2="0.254" layer="51"/>
<rectangle x1="1.778" y1="-0.254" x2="2.032" y2="0.254" layer="51"/>
</package>
<package name="0204/7">
<description>&lt;b&gt;RESISTOR&lt;/b&gt;&lt;p&gt;
type 0204, grid 7.5 mm</description>
<wire x1="3.81" y1="0" x2="2.921" y2="0" width="0.508" layer="51"/>
<wire x1="-3.81" y1="0" x2="-2.921" y2="0" width="0.508" layer="51"/>
<wire x1="-2.54" y1="0.762" x2="-2.286" y2="1.016" width="0.1524" layer="21" curve="-90"/>
<wire x1="-2.54" y1="-0.762" x2="-2.286" y2="-1.016" width="0.1524" layer="21" curve="90"/>
<wire x1="2.286" y1="-1.016" x2="2.54" y2="-0.762" width="0.1524" layer="21" curve="90"/>
<wire x1="2.286" y1="1.016" x2="2.54" y2="0.762" width="0.1524" layer="21" curve="-90"/>
<wire x1="-2.54" y1="-0.762" x2="-2.54" y2="0.762" width="0.1524" layer="21"/>
<wire x1="-2.286" y1="1.016" x2="-1.905" y2="1.016" width="0.1524" layer="21"/>
<wire x1="-1.778" y1="0.889" x2="-1.905" y2="1.016" width="0.1524" layer="21"/>
<wire x1="-2.286" y1="-1.016" x2="-1.905" y2="-1.016" width="0.1524" layer="21"/>
<wire x1="-1.778" y1="-0.889" x2="-1.905" y2="-1.016" width="0.1524" layer="21"/>
<wire x1="1.778" y1="0.889" x2="1.905" y2="1.016" width="0.1524" layer="21"/>
<wire x1="1.778" y1="0.889" x2="-1.778" y2="0.889" width="0.1524" layer="21"/>
<wire x1="1.778" y1="-0.889" x2="1.905" y2="-1.016" width="0.1524" layer="21"/>
<wire x1="1.778" y1="-0.889" x2="-1.778" y2="-0.889" width="0.1524" layer="21"/>
<wire x1="2.286" y1="1.016" x2="1.905" y2="1.016" width="0.1524" layer="21"/>
<wire x1="2.286" y1="-1.016" x2="1.905" y2="-1.016" width="0.1524" layer="21"/>
<wire x1="2.54" y1="-0.762" x2="2.54" y2="0.762" width="0.1524" layer="21"/>
<pad name="1" x="-3.81" y="0" drill="0.8128" shape="octagon"/>
<pad name="2" x="3.81" y="0" drill="0.8128" shape="octagon"/>
<text x="-2.54" y="1.2954" size="0.9906" layer="25" ratio="10">&gt;NAME</text>
<text x="-1.6256" y="-0.4826" size="0.9906" layer="27" ratio="10">&gt;VALUE</text>
<rectangle x1="2.54" y1="-0.254" x2="2.921" y2="0.254" layer="21"/>
<rectangle x1="-2.921" y1="-0.254" x2="-2.54" y2="0.254" layer="21"/>
</package>
<package name="0204V">
<description>&lt;b&gt;RESISTOR&lt;/b&gt;&lt;p&gt;
type 0204, grid 2.5 mm</description>
<wire x1="-1.27" y1="0" x2="1.27" y2="0" width="0.508" layer="51"/>
<wire x1="-0.127" y1="0" x2="0.127" y2="0" width="0.508" layer="21"/>
<circle x="-1.27" y="0" radius="0.889" width="0.1524" layer="51"/>
<circle x="-1.27" y="0" radius="0.635" width="0.0508" layer="51"/>
<pad name="1" x="-1.27" y="0" drill="0.8128" shape="octagon"/>
<pad name="2" x="1.27" y="0" drill="0.8128" shape="octagon"/>
<text x="-2.1336" y="1.1684" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-2.1336" y="-2.3114" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
</package>
<package name="0207/10">
<description>&lt;b&gt;RESISTOR&lt;/b&gt;&lt;p&gt;
type 0207, grid 10 mm</description>
<wire x1="5.08" y1="0" x2="4.064" y2="0" width="0.6096" layer="51"/>
<wire x1="-5.08" y1="0" x2="-4.064" y2="0" width="0.6096" layer="51"/>
<wire x1="-3.175" y1="0.889" x2="-2.921" y2="1.143" width="0.1524" layer="21" curve="-90"/>
<wire x1="-3.175" y1="-0.889" x2="-2.921" y2="-1.143" width="0.1524" layer="21" curve="90"/>
<wire x1="2.921" y1="-1.143" x2="3.175" y2="-0.889" width="0.1524" layer="21" curve="90"/>
<wire x1="2.921" y1="1.143" x2="3.175" y2="0.889" width="0.1524" layer="21" curve="-90"/>
<wire x1="-3.175" y1="-0.889" x2="-3.175" y2="0.889" width="0.1524" layer="21"/>
<wire x1="-2.921" y1="1.143" x2="-2.54" y2="1.143" width="0.1524" layer="21"/>
<wire x1="-2.413" y1="1.016" x2="-2.54" y2="1.143" width="0.1524" layer="21"/>
<wire x1="-2.921" y1="-1.143" x2="-2.54" y2="-1.143" width="0.1524" layer="21"/>
<wire x1="-2.413" y1="-1.016" x2="-2.54" y2="-1.143" width="0.1524" layer="21"/>
<wire x1="2.413" y1="1.016" x2="2.54" y2="1.143" width="0.1524" layer="21"/>
<wire x1="2.413" y1="1.016" x2="-2.413" y2="1.016" width="0.1524" layer="21"/>
<wire x1="2.413" y1="-1.016" x2="2.54" y2="-1.143" width="0.1524" layer="21"/>
<wire x1="2.413" y1="-1.016" x2="-2.413" y2="-1.016" width="0.1524" layer="21"/>
<wire x1="2.921" y1="1.143" x2="2.54" y2="1.143" width="0.1524" layer="21"/>
<wire x1="2.921" y1="-1.143" x2="2.54" y2="-1.143" width="0.1524" layer="21"/>
<wire x1="3.175" y1="-0.889" x2="3.175" y2="0.889" width="0.1524" layer="21"/>
<pad name="1" x="-5.08" y="0" drill="0.8128" shape="octagon"/>
<pad name="2" x="5.08" y="0" drill="0.8128" shape="octagon"/>
<text x="-3.048" y="1.524" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-2.2606" y="-0.635" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
<rectangle x1="3.175" y1="-0.3048" x2="4.0386" y2="0.3048" layer="21"/>
<rectangle x1="-4.0386" y1="-0.3048" x2="-3.175" y2="0.3048" layer="21"/>
</package>
<package name="0207/12">
<description>&lt;b&gt;RESISTOR&lt;/b&gt;&lt;p&gt;
type 0207, grid 12 mm</description>
<wire x1="6.35" y1="0" x2="5.334" y2="0" width="0.6096" layer="51"/>
<wire x1="-6.35" y1="0" x2="-5.334" y2="0" width="0.6096" layer="51"/>
<wire x1="-3.175" y1="0.889" x2="-2.921" y2="1.143" width="0.1524" layer="21" curve="-90"/>
<wire x1="-3.175" y1="-0.889" x2="-2.921" y2="-1.143" width="0.1524" layer="21" curve="90"/>
<wire x1="2.921" y1="-1.143" x2="3.175" y2="-0.889" width="0.1524" layer="21" curve="90"/>
<wire x1="2.921" y1="1.143" x2="3.175" y2="0.889" width="0.1524" layer="21" curve="-90"/>
<wire x1="-3.175" y1="-0.889" x2="-3.175" y2="0.889" width="0.1524" layer="21"/>
<wire x1="-2.921" y1="1.143" x2="-2.54" y2="1.143" width="0.1524" layer="21"/>
<wire x1="-2.413" y1="1.016" x2="-2.54" y2="1.143" width="0.1524" layer="21"/>
<wire x1="-2.921" y1="-1.143" x2="-2.54" y2="-1.143" width="0.1524" layer="21"/>
<wire x1="-2.413" y1="-1.016" x2="-2.54" y2="-1.143" width="0.1524" layer="21"/>
<wire x1="2.413" y1="1.016" x2="2.54" y2="1.143" width="0.1524" layer="21"/>
<wire x1="2.413" y1="1.016" x2="-2.413" y2="1.016" width="0.1524" layer="21"/>
<wire x1="2.413" y1="-1.016" x2="2.54" y2="-1.143" width="0.1524" layer="21"/>
<wire x1="2.413" y1="-1.016" x2="-2.413" y2="-1.016" width="0.1524" layer="21"/>
<wire x1="2.921" y1="1.143" x2="2.54" y2="1.143" width="0.1524" layer="21"/>
<wire x1="2.921" y1="-1.143" x2="2.54" y2="-1.143" width="0.1524" layer="21"/>
<wire x1="3.175" y1="-0.889" x2="3.175" y2="0.889" width="0.1524" layer="21"/>
<wire x1="4.445" y1="0" x2="4.064" y2="0" width="0.6096" layer="21"/>
<wire x1="-4.445" y1="0" x2="-4.064" y2="0" width="0.6096" layer="21"/>
<pad name="1" x="-6.35" y="0" drill="0.8128" shape="octagon"/>
<pad name="2" x="6.35" y="0" drill="0.8128" shape="octagon"/>
<text x="-3.175" y="1.397" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-2.286" y="-0.6858" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
<rectangle x1="3.175" y1="-0.3048" x2="4.0386" y2="0.3048" layer="21"/>
<rectangle x1="-4.0386" y1="-0.3048" x2="-3.175" y2="0.3048" layer="21"/>
<rectangle x1="4.445" y1="-0.3048" x2="5.3086" y2="0.3048" layer="21"/>
<rectangle x1="-5.3086" y1="-0.3048" x2="-4.445" y2="0.3048" layer="21"/>
</package>
<package name="0207/15">
<description>&lt;b&gt;RESISTOR&lt;/b&gt;&lt;p&gt;
type 0207, grid 15mm</description>
<wire x1="7.62" y1="0" x2="6.604" y2="0" width="0.6096" layer="51"/>
<wire x1="-7.62" y1="0" x2="-6.604" y2="0" width="0.6096" layer="51"/>
<wire x1="-3.175" y1="0.889" x2="-2.921" y2="1.143" width="0.1524" layer="21" curve="-90"/>
<wire x1="-3.175" y1="-0.889" x2="-2.921" y2="-1.143" width="0.1524" layer="21" curve="90"/>
<wire x1="2.921" y1="-1.143" x2="3.175" y2="-0.889" width="0.1524" layer="21" curve="90"/>
<wire x1="2.921" y1="1.143" x2="3.175" y2="0.889" width="0.1524" layer="21" curve="-90"/>
<wire x1="-3.175" y1="-0.889" x2="-3.175" y2="0.889" width="0.1524" layer="21"/>
<wire x1="-2.921" y1="1.143" x2="-2.54" y2="1.143" width="0.1524" layer="21"/>
<wire x1="-2.413" y1="1.016" x2="-2.54" y2="1.143" width="0.1524" layer="21"/>
<wire x1="-2.921" y1="-1.143" x2="-2.54" y2="-1.143" width="0.1524" layer="21"/>
<wire x1="-2.413" y1="-1.016" x2="-2.54" y2="-1.143" width="0.1524" layer="21"/>
<wire x1="2.413" y1="1.016" x2="2.54" y2="1.143" width="0.1524" layer="21"/>
<wire x1="2.413" y1="1.016" x2="-2.413" y2="1.016" width="0.1524" layer="21"/>
<wire x1="2.413" y1="-1.016" x2="2.54" y2="-1.143" width="0.1524" layer="21"/>
<wire x1="2.413" y1="-1.016" x2="-2.413" y2="-1.016" width="0.1524" layer="21"/>
<wire x1="2.921" y1="1.143" x2="2.54" y2="1.143" width="0.1524" layer="21"/>
<wire x1="2.921" y1="-1.143" x2="2.54" y2="-1.143" width="0.1524" layer="21"/>
<wire x1="3.175" y1="-0.889" x2="3.175" y2="0.889" width="0.1524" layer="21"/>
<wire x1="5.715" y1="0" x2="4.064" y2="0" width="0.6096" layer="21"/>
<wire x1="-5.715" y1="0" x2="-4.064" y2="0" width="0.6096" layer="21"/>
<pad name="1" x="-7.62" y="0" drill="0.8128" shape="octagon"/>
<pad name="2" x="7.62" y="0" drill="0.8128" shape="octagon"/>
<text x="-3.175" y="1.397" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-2.286" y="-0.6858" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
<rectangle x1="3.175" y1="-0.3048" x2="4.0386" y2="0.3048" layer="21"/>
<rectangle x1="-4.0386" y1="-0.3048" x2="-3.175" y2="0.3048" layer="21"/>
<rectangle x1="5.715" y1="-0.3048" x2="6.5786" y2="0.3048" layer="21"/>
<rectangle x1="-6.5786" y1="-0.3048" x2="-5.715" y2="0.3048" layer="21"/>
</package>
<package name="0207/2V">
<description>&lt;b&gt;RESISTOR&lt;/b&gt;&lt;p&gt;
type 0207, grid 2.5 mm</description>
<wire x1="-1.27" y1="0" x2="-0.381" y2="0" width="0.6096" layer="51"/>
<wire x1="-0.254" y1="0" x2="0.254" y2="0" width="0.6096" layer="21"/>
<wire x1="0.381" y1="0" x2="1.27" y2="0" width="0.6096" layer="51"/>
<circle x="-1.27" y="0" radius="1.27" width="0.1524" layer="21"/>
<circle x="-1.27" y="0" radius="1.016" width="0.1524" layer="51"/>
<pad name="1" x="-1.27" y="0" drill="0.8128" shape="octagon"/>
<pad name="2" x="1.27" y="0" drill="0.8128" shape="octagon"/>
<text x="-0.0508" y="1.016" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-0.0508" y="-2.2352" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
</package>
<package name="0207/5V">
<description>&lt;b&gt;RESISTOR&lt;/b&gt;&lt;p&gt;
type 0207, grid 5 mm</description>
<wire x1="-2.54" y1="0" x2="-0.889" y2="0" width="0.6096" layer="51"/>
<wire x1="-0.762" y1="0" x2="0.762" y2="0" width="0.6096" layer="21"/>
<wire x1="0.889" y1="0" x2="2.54" y2="0" width="0.6096" layer="51"/>
<circle x="-2.54" y="0" radius="1.27" width="0.1016" layer="21"/>
<circle x="-2.54" y="0" radius="1.016" width="0.1524" layer="51"/>
<pad name="1" x="-2.54" y="0" drill="0.8128" shape="octagon"/>
<pad name="2" x="2.54" y="0" drill="0.8128" shape="octagon"/>
<text x="-1.143" y="0.889" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-1.143" y="-2.159" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
</package>
<package name="0207/7">
<description>&lt;b&gt;RESISTOR&lt;/b&gt;&lt;p&gt;
type 0207, grid 7.5 mm</description>
<wire x1="-3.81" y1="0" x2="-3.429" y2="0" width="0.6096" layer="51"/>
<wire x1="-3.175" y1="0.889" x2="-2.921" y2="1.143" width="0.1524" layer="21" curve="-90"/>
<wire x1="-3.175" y1="-0.889" x2="-2.921" y2="-1.143" width="0.1524" layer="21" curve="90"/>
<wire x1="2.921" y1="-1.143" x2="3.175" y2="-0.889" width="0.1524" layer="21" curve="90"/>
<wire x1="2.921" y1="1.143" x2="3.175" y2="0.889" width="0.1524" layer="21" curve="-90"/>
<wire x1="-3.175" y1="-0.889" x2="-3.175" y2="0.889" width="0.1524" layer="51"/>
<wire x1="-2.921" y1="1.143" x2="-2.54" y2="1.143" width="0.1524" layer="21"/>
<wire x1="-2.413" y1="1.016" x2="-2.54" y2="1.143" width="0.1524" layer="21"/>
<wire x1="-2.921" y1="-1.143" x2="-2.54" y2="-1.143" width="0.1524" layer="21"/>
<wire x1="-2.413" y1="-1.016" x2="-2.54" y2="-1.143" width="0.1524" layer="21"/>
<wire x1="2.413" y1="1.016" x2="2.54" y2="1.143" width="0.1524" layer="21"/>
<wire x1="2.413" y1="1.016" x2="-2.413" y2="1.016" width="0.1524" layer="21"/>
<wire x1="2.413" y1="-1.016" x2="2.54" y2="-1.143" width="0.1524" layer="21"/>
<wire x1="2.413" y1="-1.016" x2="-2.413" y2="-1.016" width="0.1524" layer="21"/>
<wire x1="2.921" y1="1.143" x2="2.54" y2="1.143" width="0.1524" layer="21"/>
<wire x1="2.921" y1="-1.143" x2="2.54" y2="-1.143" width="0.1524" layer="21"/>
<wire x1="3.175" y1="-0.889" x2="3.175" y2="0.889" width="0.1524" layer="51"/>
<wire x1="3.429" y1="0" x2="3.81" y2="0" width="0.6096" layer="51"/>
<pad name="1" x="-3.81" y="0" drill="0.8128" shape="octagon"/>
<pad name="2" x="3.81" y="0" drill="0.8128" shape="octagon"/>
<text x="-2.54" y="1.397" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-2.286" y="-0.5588" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
<rectangle x1="-3.429" y1="-0.3048" x2="-3.175" y2="0.3048" layer="51"/>
<rectangle x1="3.175" y1="-0.3048" x2="3.429" y2="0.3048" layer="51"/>
</package>
<package name="0309/10">
<description>&lt;b&gt;RESISTOR&lt;/b&gt;&lt;p&gt;
type 0309, grid 10mm</description>
<wire x1="-4.699" y1="0" x2="-5.08" y2="0" width="0.6096" layer="51"/>
<wire x1="-4.318" y1="1.27" x2="-4.064" y2="1.524" width="0.1524" layer="21" curve="-90"/>
<wire x1="-4.318" y1="-1.27" x2="-4.064" y2="-1.524" width="0.1524" layer="21" curve="90"/>
<wire x1="4.064" y1="-1.524" x2="4.318" y2="-1.27" width="0.1524" layer="21" curve="90"/>
<wire x1="4.064" y1="1.524" x2="4.318" y2="1.27" width="0.1524" layer="21" curve="-90"/>
<wire x1="-4.318" y1="-1.27" x2="-4.318" y2="1.27" width="0.1524" layer="51"/>
<wire x1="-4.064" y1="1.524" x2="-3.429" y2="1.524" width="0.1524" layer="21"/>
<wire x1="-3.302" y1="1.397" x2="-3.429" y2="1.524" width="0.1524" layer="21"/>
<wire x1="-4.064" y1="-1.524" x2="-3.429" y2="-1.524" width="0.1524" layer="21"/>
<wire x1="-3.302" y1="-1.397" x2="-3.429" y2="-1.524" width="0.1524" layer="21"/>
<wire x1="3.302" y1="1.397" x2="3.429" y2="1.524" width="0.1524" layer="21"/>
<wire x1="3.302" y1="1.397" x2="-3.302" y2="1.397" width="0.1524" layer="21"/>
<wire x1="3.302" y1="-1.397" x2="3.429" y2="-1.524" width="0.1524" layer="21"/>
<wire x1="3.302" y1="-1.397" x2="-3.302" y2="-1.397" width="0.1524" layer="21"/>
<wire x1="4.064" y1="1.524" x2="3.429" y2="1.524" width="0.1524" layer="21"/>
<wire x1="4.064" y1="-1.524" x2="3.429" y2="-1.524" width="0.1524" layer="21"/>
<wire x1="4.318" y1="-1.27" x2="4.318" y2="1.27" width="0.1524" layer="51"/>
<wire x1="5.08" y1="0" x2="4.699" y2="0" width="0.6096" layer="51"/>
<pad name="1" x="-5.08" y="0" drill="0.8128" shape="octagon"/>
<pad name="2" x="5.08" y="0" drill="0.8128" shape="octagon"/>
<text x="-4.191" y="1.905" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-3.175" y="-0.6858" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
<rectangle x1="-4.6228" y1="-0.3048" x2="-4.318" y2="0.3048" layer="51"/>
<rectangle x1="4.318" y1="-0.3048" x2="4.6228" y2="0.3048" layer="51"/>
</package>
<package name="0309/12">
<description>&lt;b&gt;RESISTOR&lt;/b&gt;&lt;p&gt;
type 0309, grid 12.5 mm</description>
<wire x1="6.35" y1="0" x2="5.08" y2="0" width="0.6096" layer="51"/>
<wire x1="-6.35" y1="0" x2="-5.08" y2="0" width="0.6096" layer="51"/>
<wire x1="-4.318" y1="1.27" x2="-4.064" y2="1.524" width="0.1524" layer="21" curve="-90"/>
<wire x1="-4.318" y1="-1.27" x2="-4.064" y2="-1.524" width="0.1524" layer="21" curve="90"/>
<wire x1="4.064" y1="-1.524" x2="4.318" y2="-1.27" width="0.1524" layer="21" curve="90"/>
<wire x1="4.064" y1="1.524" x2="4.318" y2="1.27" width="0.1524" layer="21" curve="-90"/>
<wire x1="-4.318" y1="-1.27" x2="-4.318" y2="1.27" width="0.1524" layer="21"/>
<wire x1="-4.064" y1="1.524" x2="-3.429" y2="1.524" width="0.1524" layer="21"/>
<wire x1="-3.302" y1="1.397" x2="-3.429" y2="1.524" width="0.1524" layer="21"/>
<wire x1="-4.064" y1="-1.524" x2="-3.429" y2="-1.524" width="0.1524" layer="21"/>
<wire x1="-3.302" y1="-1.397" x2="-3.429" y2="-1.524" width="0.1524" layer="21"/>
<wire x1="3.302" y1="1.397" x2="3.429" y2="1.524" width="0.1524" layer="21"/>
<wire x1="3.302" y1="1.397" x2="-3.302" y2="1.397" width="0.1524" layer="21"/>
<wire x1="3.302" y1="-1.397" x2="3.429" y2="-1.524" width="0.1524" layer="21"/>
<wire x1="3.302" y1="-1.397" x2="-3.302" y2="-1.397" width="0.1524" layer="21"/>
<wire x1="4.064" y1="1.524" x2="3.429" y2="1.524" width="0.1524" layer="21"/>
<wire x1="4.064" y1="-1.524" x2="3.429" y2="-1.524" width="0.1524" layer="21"/>
<wire x1="4.318" y1="-1.27" x2="4.318" y2="1.27" width="0.1524" layer="21"/>
<pad name="1" x="-6.35" y="0" drill="0.8128" shape="octagon"/>
<pad name="2" x="6.35" y="0" drill="0.8128" shape="octagon"/>
<text x="-4.191" y="1.905" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-3.175" y="-0.6858" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
<rectangle x1="4.318" y1="-0.3048" x2="5.1816" y2="0.3048" layer="21"/>
<rectangle x1="-5.1816" y1="-0.3048" x2="-4.318" y2="0.3048" layer="21"/>
</package>
<package name="0309V">
<description>&lt;b&gt;RESISTOR&lt;/b&gt;&lt;p&gt;
type 0309, grid 2.5 mm</description>
<wire x1="1.27" y1="0" x2="0.635" y2="0" width="0.6096" layer="51"/>
<wire x1="-0.635" y1="0" x2="-1.27" y2="0" width="0.6096" layer="51"/>
<circle x="-1.27" y="0" radius="1.524" width="0.1524" layer="21"/>
<circle x="-1.27" y="0" radius="0.762" width="0.1524" layer="51"/>
<pad name="1" x="-1.27" y="0" drill="0.8128" shape="octagon"/>
<pad name="2" x="1.27" y="0" drill="0.8128" shape="octagon"/>
<text x="0.254" y="1.016" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="0.254" y="-2.2098" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
<rectangle x1="0.254" y1="-0.3048" x2="0.5588" y2="0.3048" layer="51"/>
<rectangle x1="-0.635" y1="-0.3048" x2="-0.3302" y2="0.3048" layer="51"/>
<rectangle x1="-0.3302" y1="-0.3048" x2="0.254" y2="0.3048" layer="21"/>
</package>
<package name="0411/12">
<description>&lt;b&gt;RESISTOR&lt;/b&gt;&lt;p&gt;
type 0411, grid 12.5 mm</description>
<wire x1="6.35" y1="0" x2="5.461" y2="0" width="0.762" layer="51"/>
<wire x1="-6.35" y1="0" x2="-5.461" y2="0" width="0.762" layer="51"/>
<wire x1="5.08" y1="-1.651" x2="5.08" y2="1.651" width="0.1524" layer="21"/>
<wire x1="4.699" y1="2.032" x2="5.08" y2="1.651" width="0.1524" layer="21" curve="-90"/>
<wire x1="-5.08" y1="-1.651" x2="-4.699" y2="-2.032" width="0.1524" layer="21" curve="90"/>
<wire x1="4.699" y1="-2.032" x2="5.08" y2="-1.651" width="0.1524" layer="21" curve="90"/>
<wire x1="-5.08" y1="1.651" x2="-4.699" y2="2.032" width="0.1524" layer="21" curve="-90"/>
<wire x1="4.699" y1="2.032" x2="4.064" y2="2.032" width="0.1524" layer="21"/>
<wire x1="3.937" y1="1.905" x2="4.064" y2="2.032" width="0.1524" layer="21"/>
<wire x1="4.699" y1="-2.032" x2="4.064" y2="-2.032" width="0.1524" layer="21"/>
<wire x1="3.937" y1="-1.905" x2="4.064" y2="-2.032" width="0.1524" layer="21"/>
<wire x1="-3.937" y1="1.905" x2="-4.064" y2="2.032" width="0.1524" layer="21"/>
<wire x1="-3.937" y1="1.905" x2="3.937" y2="1.905" width="0.1524" layer="21"/>
<wire x1="-3.937" y1="-1.905" x2="-4.064" y2="-2.032" width="0.1524" layer="21"/>
<wire x1="-3.937" y1="-1.905" x2="3.937" y2="-1.905" width="0.1524" layer="21"/>
<wire x1="-5.08" y1="1.651" x2="-5.08" y2="-1.651" width="0.1524" layer="21"/>
<wire x1="-4.699" y1="2.032" x2="-4.064" y2="2.032" width="0.1524" layer="21"/>
<wire x1="-4.699" y1="-2.032" x2="-4.064" y2="-2.032" width="0.1524" layer="21"/>
<pad name="1" x="-6.35" y="0" drill="0.9144" shape="octagon"/>
<pad name="2" x="6.35" y="0" drill="0.9144" shape="octagon"/>
<text x="-5.08" y="2.413" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-3.5814" y="-0.635" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
<rectangle x1="-5.3594" y1="-0.381" x2="-5.08" y2="0.381" layer="21"/>
<rectangle x1="5.08" y1="-0.381" x2="5.3594" y2="0.381" layer="21"/>
</package>
<package name="0411/15">
<description>&lt;b&gt;RESISTOR&lt;/b&gt;&lt;p&gt;
type 0411, grid 15 mm</description>
<wire x1="5.08" y1="-1.651" x2="5.08" y2="1.651" width="0.1524" layer="21"/>
<wire x1="4.699" y1="2.032" x2="5.08" y2="1.651" width="0.1524" layer="21" curve="-90"/>
<wire x1="-5.08" y1="-1.651" x2="-4.699" y2="-2.032" width="0.1524" layer="21" curve="90"/>
<wire x1="4.699" y1="-2.032" x2="5.08" y2="-1.651" width="0.1524" layer="21" curve="90"/>
<wire x1="-5.08" y1="1.651" x2="-4.699" y2="2.032" width="0.1524" layer="21" curve="-90"/>
<wire x1="4.699" y1="2.032" x2="4.064" y2="2.032" width="0.1524" layer="21"/>
<wire x1="3.937" y1="1.905" x2="4.064" y2="2.032" width="0.1524" layer="21"/>
<wire x1="4.699" y1="-2.032" x2="4.064" y2="-2.032" width="0.1524" layer="21"/>
<wire x1="3.937" y1="-1.905" x2="4.064" y2="-2.032" width="0.1524" layer="21"/>
<wire x1="-3.937" y1="1.905" x2="-4.064" y2="2.032" width="0.1524" layer="21"/>
<wire x1="-3.937" y1="1.905" x2="3.937" y2="1.905" width="0.1524" layer="21"/>
<wire x1="-3.937" y1="-1.905" x2="-4.064" y2="-2.032" width="0.1524" layer="21"/>
<wire x1="-3.937" y1="-1.905" x2="3.937" y2="-1.905" width="0.1524" layer="21"/>
<wire x1="-5.08" y1="1.651" x2="-5.08" y2="-1.651" width="0.1524" layer="21"/>
<wire x1="-4.699" y1="2.032" x2="-4.064" y2="2.032" width="0.1524" layer="21"/>
<wire x1="-4.699" y1="-2.032" x2="-4.064" y2="-2.032" width="0.1524" layer="21"/>
<wire x1="-7.62" y1="0" x2="-6.35" y2="0" width="0.762" layer="51"/>
<wire x1="6.35" y1="0" x2="7.62" y2="0" width="0.762" layer="51"/>
<pad name="1" x="-7.62" y="0" drill="0.9144" shape="octagon"/>
<pad name="2" x="7.62" y="0" drill="0.9144" shape="octagon"/>
<text x="-5.08" y="2.413" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-3.5814" y="-0.635" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
<rectangle x1="5.08" y1="-0.381" x2="6.477" y2="0.381" layer="21"/>
<rectangle x1="-6.477" y1="-0.381" x2="-5.08" y2="0.381" layer="21"/>
</package>
<package name="0411V">
<description>&lt;b&gt;RESISTOR&lt;/b&gt;&lt;p&gt;
type 0411, grid 3.81 mm</description>
<wire x1="1.27" y1="0" x2="0.3048" y2="0" width="0.762" layer="51"/>
<wire x1="-1.5748" y1="0" x2="-2.54" y2="0" width="0.762" layer="51"/>
<circle x="-2.54" y="0" radius="2.032" width="0.1524" layer="21"/>
<circle x="-2.54" y="0" radius="1.016" width="0.1524" layer="51"/>
<pad name="1" x="-2.54" y="0" drill="0.9144" shape="octagon"/>
<pad name="2" x="1.27" y="0" drill="0.9144" shape="octagon"/>
<text x="-0.508" y="1.143" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-0.5334" y="-2.413" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
<rectangle x1="-1.4732" y1="-0.381" x2="0.2032" y2="0.381" layer="21"/>
</package>
<package name="0414/15">
<description>&lt;b&gt;RESISTOR&lt;/b&gt;&lt;p&gt;
type 0414, grid 15 mm</description>
<wire x1="7.62" y1="0" x2="6.604" y2="0" width="0.8128" layer="51"/>
<wire x1="-7.62" y1="0" x2="-6.604" y2="0" width="0.8128" layer="51"/>
<wire x1="-6.096" y1="1.905" x2="-5.842" y2="2.159" width="0.1524" layer="21" curve="-90"/>
<wire x1="-6.096" y1="-1.905" x2="-5.842" y2="-2.159" width="0.1524" layer="21" curve="90"/>
<wire x1="5.842" y1="-2.159" x2="6.096" y2="-1.905" width="0.1524" layer="21" curve="90"/>
<wire x1="5.842" y1="2.159" x2="6.096" y2="1.905" width="0.1524" layer="21" curve="-90"/>
<wire x1="-6.096" y1="-1.905" x2="-6.096" y2="1.905" width="0.1524" layer="21"/>
<wire x1="-5.842" y1="2.159" x2="-4.953" y2="2.159" width="0.1524" layer="21"/>
<wire x1="-4.826" y1="2.032" x2="-4.953" y2="2.159" width="0.1524" layer="21"/>
<wire x1="-5.842" y1="-2.159" x2="-4.953" y2="-2.159" width="0.1524" layer="21"/>
<wire x1="-4.826" y1="-2.032" x2="-4.953" y2="-2.159" width="0.1524" layer="21"/>
<wire x1="4.826" y1="2.032" x2="4.953" y2="2.159" width="0.1524" layer="21"/>
<wire x1="4.826" y1="2.032" x2="-4.826" y2="2.032" width="0.1524" layer="21"/>
<wire x1="4.826" y1="-2.032" x2="4.953" y2="-2.159" width="0.1524" layer="21"/>
<wire x1="4.826" y1="-2.032" x2="-4.826" y2="-2.032" width="0.1524" layer="21"/>
<wire x1="5.842" y1="2.159" x2="4.953" y2="2.159" width="0.1524" layer="21"/>
<wire x1="5.842" y1="-2.159" x2="4.953" y2="-2.159" width="0.1524" layer="21"/>
<wire x1="6.096" y1="-1.905" x2="6.096" y2="1.905" width="0.1524" layer="21"/>
<pad name="1" x="-7.62" y="0" drill="1.016" shape="octagon"/>
<pad name="2" x="7.62" y="0" drill="1.016" shape="octagon"/>
<text x="-6.096" y="2.5654" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-4.318" y="-0.5842" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
<rectangle x1="6.096" y1="-0.4064" x2="6.5024" y2="0.4064" layer="21"/>
<rectangle x1="-6.5024" y1="-0.4064" x2="-6.096" y2="0.4064" layer="21"/>
</package>
<package name="0414V">
<description>&lt;b&gt;RESISTOR&lt;/b&gt;&lt;p&gt;
type 0414, grid 5 mm</description>
<wire x1="2.54" y1="0" x2="1.397" y2="0" width="0.8128" layer="51"/>
<wire x1="-2.54" y1="0" x2="-1.397" y2="0" width="0.8128" layer="51"/>
<circle x="-2.54" y="0" radius="2.159" width="0.1524" layer="21"/>
<circle x="-2.54" y="0" radius="1.143" width="0.1524" layer="51"/>
<pad name="1" x="-2.54" y="0" drill="1.016" shape="octagon"/>
<pad name="2" x="2.54" y="0" drill="1.016" shape="octagon"/>
<text x="-0.381" y="1.1684" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-0.381" y="-2.3622" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
<rectangle x1="-1.2954" y1="-0.4064" x2="1.2954" y2="0.4064" layer="21"/>
</package>
<package name="0617/17">
<description>&lt;b&gt;RESISTOR&lt;/b&gt;&lt;p&gt;
type 0617, grid 17.5 mm</description>
<wire x1="-8.89" y1="0" x2="-8.636" y2="0" width="0.8128" layer="51"/>
<wire x1="-7.874" y1="3.048" x2="-6.985" y2="3.048" width="0.1524" layer="21"/>
<wire x1="-6.731" y1="2.794" x2="-6.985" y2="3.048" width="0.1524" layer="21"/>
<wire x1="-7.874" y1="-3.048" x2="-6.985" y2="-3.048" width="0.1524" layer="21"/>
<wire x1="-6.731" y1="-2.794" x2="-6.985" y2="-3.048" width="0.1524" layer="21"/>
<wire x1="6.731" y1="2.794" x2="6.985" y2="3.048" width="0.1524" layer="21"/>
<wire x1="6.731" y1="2.794" x2="-6.731" y2="2.794" width="0.1524" layer="21"/>
<wire x1="6.731" y1="-2.794" x2="6.985" y2="-3.048" width="0.1524" layer="21"/>
<wire x1="6.731" y1="-2.794" x2="-6.731" y2="-2.794" width="0.1524" layer="21"/>
<wire x1="7.874" y1="3.048" x2="6.985" y2="3.048" width="0.1524" layer="21"/>
<wire x1="7.874" y1="-3.048" x2="6.985" y2="-3.048" width="0.1524" layer="21"/>
<wire x1="-8.255" y1="-2.667" x2="-8.255" y2="-1.016" width="0.1524" layer="21"/>
<wire x1="-8.255" y1="1.016" x2="-8.255" y2="-1.016" width="0.1524" layer="51"/>
<wire x1="-8.255" y1="1.016" x2="-8.255" y2="2.667" width="0.1524" layer="21"/>
<wire x1="8.255" y1="-2.667" x2="8.255" y2="-1.016" width="0.1524" layer="21"/>
<wire x1="8.255" y1="1.016" x2="8.255" y2="-1.016" width="0.1524" layer="51"/>
<wire x1="8.255" y1="1.016" x2="8.255" y2="2.667" width="0.1524" layer="21"/>
<wire x1="8.636" y1="0" x2="8.89" y2="0" width="0.8128" layer="51"/>
<wire x1="-8.255" y1="2.667" x2="-7.874" y2="3.048" width="0.1524" layer="21" curve="-90"/>
<wire x1="7.874" y1="3.048" x2="8.255" y2="2.667" width="0.1524" layer="21" curve="-90"/>
<wire x1="-8.255" y1="-2.667" x2="-7.874" y2="-3.048" width="0.1524" layer="21" curve="90"/>
<wire x1="7.874" y1="-3.048" x2="8.255" y2="-2.667" width="0.1524" layer="21" curve="90"/>
<pad name="1" x="-8.89" y="0" drill="1.016" shape="octagon"/>
<pad name="2" x="8.89" y="0" drill="1.016" shape="octagon"/>
<text x="-8.128" y="3.4544" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-6.096" y="-0.7112" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
<rectangle x1="-8.5344" y1="-0.4064" x2="-8.2296" y2="0.4064" layer="51"/>
<rectangle x1="8.2296" y1="-0.4064" x2="8.5344" y2="0.4064" layer="51"/>
</package>
<package name="0617/22">
<description>&lt;b&gt;RESISTOR&lt;/b&gt;&lt;p&gt;
type 0617, grid 22.5 mm</description>
<wire x1="-10.287" y1="0" x2="-11.43" y2="0" width="0.8128" layer="51"/>
<wire x1="-8.255" y1="-2.667" x2="-8.255" y2="2.667" width="0.1524" layer="21"/>
<wire x1="-7.874" y1="3.048" x2="-6.985" y2="3.048" width="0.1524" layer="21"/>
<wire x1="-6.731" y1="2.794" x2="-6.985" y2="3.048" width="0.1524" layer="21"/>
<wire x1="-7.874" y1="-3.048" x2="-6.985" y2="-3.048" width="0.1524" layer="21"/>
<wire x1="-6.731" y1="-2.794" x2="-6.985" y2="-3.048" width="0.1524" layer="21"/>
<wire x1="6.731" y1="2.794" x2="6.985" y2="3.048" width="0.1524" layer="21"/>
<wire x1="6.731" y1="2.794" x2="-6.731" y2="2.794" width="0.1524" layer="21"/>
<wire x1="6.731" y1="-2.794" x2="6.985" y2="-3.048" width="0.1524" layer="21"/>
<wire x1="6.731" y1="-2.794" x2="-6.731" y2="-2.794" width="0.1524" layer="21"/>
<wire x1="7.874" y1="3.048" x2="6.985" y2="3.048" width="0.1524" layer="21"/>
<wire x1="7.874" y1="-3.048" x2="6.985" y2="-3.048" width="0.1524" layer="21"/>
<wire x1="8.255" y1="-2.667" x2="8.255" y2="2.667" width="0.1524" layer="21"/>
<wire x1="11.43" y1="0" x2="10.287" y2="0" width="0.8128" layer="51"/>
<wire x1="-8.255" y1="2.667" x2="-7.874" y2="3.048" width="0.1524" layer="21" curve="-90"/>
<wire x1="-8.255" y1="-2.667" x2="-7.874" y2="-3.048" width="0.1524" layer="21" curve="90"/>
<wire x1="7.874" y1="3.048" x2="8.255" y2="2.667" width="0.1524" layer="21" curve="-90"/>
<wire x1="7.874" y1="-3.048" x2="8.255" y2="-2.667" width="0.1524" layer="21" curve="90"/>
<pad name="1" x="-11.43" y="0" drill="1.016" shape="octagon"/>
<pad name="2" x="11.43" y="0" drill="1.016" shape="octagon"/>
<text x="-8.255" y="3.4544" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-6.477" y="-0.5842" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
<rectangle x1="-10.1854" y1="-0.4064" x2="-8.255" y2="0.4064" layer="21"/>
<rectangle x1="8.255" y1="-0.4064" x2="10.1854" y2="0.4064" layer="21"/>
</package>
<package name="0617V">
<description>&lt;b&gt;RESISTOR&lt;/b&gt;&lt;p&gt;
type 0617, grid 5 mm</description>
<wire x1="-2.54" y1="0" x2="-1.27" y2="0" width="0.8128" layer="51"/>
<wire x1="1.27" y1="0" x2="2.54" y2="0" width="0.8128" layer="51"/>
<circle x="-2.54" y="0" radius="3.048" width="0.1524" layer="21"/>
<circle x="-2.54" y="0" radius="1.143" width="0.1524" layer="51"/>
<pad name="1" x="-2.54" y="0" drill="1.016" shape="octagon"/>
<pad name="2" x="2.54" y="0" drill="1.016" shape="octagon"/>
<text x="0.635" y="1.4224" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="0.635" y="-2.6162" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
<rectangle x1="-1.3208" y1="-0.4064" x2="1.3208" y2="0.4064" layer="21"/>
</package>
<package name="0922/22">
<description>&lt;b&gt;RESISTOR&lt;/b&gt;&lt;p&gt;
type 0922, grid 22.5 mm</description>
<wire x1="11.43" y1="0" x2="10.795" y2="0" width="0.8128" layer="51"/>
<wire x1="-11.43" y1="0" x2="-10.795" y2="0" width="0.8128" layer="51"/>
<wire x1="-10.16" y1="-4.191" x2="-10.16" y2="4.191" width="0.1524" layer="21"/>
<wire x1="-9.779" y1="4.572" x2="-8.89" y2="4.572" width="0.1524" layer="21"/>
<wire x1="-8.636" y1="4.318" x2="-8.89" y2="4.572" width="0.1524" layer="21"/>
<wire x1="-9.779" y1="-4.572" x2="-8.89" y2="-4.572" width="0.1524" layer="21"/>
<wire x1="-8.636" y1="-4.318" x2="-8.89" y2="-4.572" width="0.1524" layer="21"/>
<wire x1="8.636" y1="4.318" x2="8.89" y2="4.572" width="0.1524" layer="21"/>
<wire x1="8.636" y1="4.318" x2="-8.636" y2="4.318" width="0.1524" layer="21"/>
<wire x1="8.636" y1="-4.318" x2="8.89" y2="-4.572" width="0.1524" layer="21"/>
<wire x1="8.636" y1="-4.318" x2="-8.636" y2="-4.318" width="0.1524" layer="21"/>
<wire x1="9.779" y1="4.572" x2="8.89" y2="4.572" width="0.1524" layer="21"/>
<wire x1="9.779" y1="-4.572" x2="8.89" y2="-4.572" width="0.1524" layer="21"/>
<wire x1="10.16" y1="-4.191" x2="10.16" y2="4.191" width="0.1524" layer="21"/>
<wire x1="-10.16" y1="-4.191" x2="-9.779" y2="-4.572" width="0.1524" layer="21" curve="90"/>
<wire x1="-10.16" y1="4.191" x2="-9.779" y2="4.572" width="0.1524" layer="21" curve="-90"/>
<wire x1="9.779" y1="-4.572" x2="10.16" y2="-4.191" width="0.1524" layer="21" curve="90"/>
<wire x1="9.779" y1="4.572" x2="10.16" y2="4.191" width="0.1524" layer="21" curve="-90"/>
<pad name="1" x="-11.43" y="0" drill="1.016" shape="octagon"/>
<pad name="2" x="11.43" y="0" drill="1.016" shape="octagon"/>
<text x="-10.16" y="5.1054" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-6.477" y="-0.5842" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
<rectangle x1="-10.7188" y1="-0.4064" x2="-10.16" y2="0.4064" layer="51"/>
<rectangle x1="10.16" y1="-0.4064" x2="10.3124" y2="0.4064" layer="21"/>
<rectangle x1="-10.3124" y1="-0.4064" x2="-10.16" y2="0.4064" layer="21"/>
<rectangle x1="10.16" y1="-0.4064" x2="10.7188" y2="0.4064" layer="51"/>
</package>
<package name="P0613V">
<description>&lt;b&gt;RESISTOR&lt;/b&gt;&lt;p&gt;
type 0613, grid 5 mm</description>
<wire x1="2.54" y1="0" x2="1.397" y2="0" width="0.8128" layer="51"/>
<wire x1="-2.54" y1="0" x2="-1.397" y2="0" width="0.8128" layer="51"/>
<circle x="-2.54" y="0" radius="2.286" width="0.1524" layer="21"/>
<circle x="-2.54" y="0" radius="1.143" width="0.1524" layer="51"/>
<pad name="1" x="-2.54" y="0" drill="1.016" shape="octagon"/>
<pad name="2" x="2.54" y="0" drill="1.016" shape="octagon"/>
<text x="-0.254" y="1.143" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-0.254" y="-2.413" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
<rectangle x1="-1.2954" y1="-0.4064" x2="1.3208" y2="0.4064" layer="21"/>
</package>
<package name="P0613/15">
<description>&lt;b&gt;RESISTOR&lt;/b&gt;&lt;p&gt;
type 0613, grid 15 mm</description>
<wire x1="7.62" y1="0" x2="6.985" y2="0" width="0.8128" layer="51"/>
<wire x1="-7.62" y1="0" x2="-6.985" y2="0" width="0.8128" layer="51"/>
<wire x1="-6.477" y1="2.032" x2="-6.223" y2="2.286" width="0.1524" layer="21" curve="-90"/>
<wire x1="-6.477" y1="-2.032" x2="-6.223" y2="-2.286" width="0.1524" layer="21" curve="90"/>
<wire x1="6.223" y1="-2.286" x2="6.477" y2="-2.032" width="0.1524" layer="21" curve="90"/>
<wire x1="6.223" y1="2.286" x2="6.477" y2="2.032" width="0.1524" layer="21" curve="-90"/>
<wire x1="-6.223" y1="2.286" x2="-5.334" y2="2.286" width="0.1524" layer="21"/>
<wire x1="-5.207" y1="2.159" x2="-5.334" y2="2.286" width="0.1524" layer="21"/>
<wire x1="-6.223" y1="-2.286" x2="-5.334" y2="-2.286" width="0.1524" layer="21"/>
<wire x1="-5.207" y1="-2.159" x2="-5.334" y2="-2.286" width="0.1524" layer="21"/>
<wire x1="5.207" y1="2.159" x2="5.334" y2="2.286" width="0.1524" layer="21"/>
<wire x1="5.207" y1="2.159" x2="-5.207" y2="2.159" width="0.1524" layer="21"/>
<wire x1="5.207" y1="-2.159" x2="5.334" y2="-2.286" width="0.1524" layer="21"/>
<wire x1="5.207" y1="-2.159" x2="-5.207" y2="-2.159" width="0.1524" layer="21"/>
<wire x1="6.223" y1="2.286" x2="5.334" y2="2.286" width="0.1524" layer="21"/>
<wire x1="6.223" y1="-2.286" x2="5.334" y2="-2.286" width="0.1524" layer="21"/>
<wire x1="6.477" y1="-0.635" x2="6.477" y2="-2.032" width="0.1524" layer="21"/>
<wire x1="6.477" y1="-0.635" x2="6.477" y2="0.635" width="0.1524" layer="51"/>
<wire x1="6.477" y1="2.032" x2="6.477" y2="0.635" width="0.1524" layer="21"/>
<wire x1="-6.477" y1="-2.032" x2="-6.477" y2="-0.635" width="0.1524" layer="21"/>
<wire x1="-6.477" y1="0.635" x2="-6.477" y2="-0.635" width="0.1524" layer="51"/>
<wire x1="-6.477" y1="0.635" x2="-6.477" y2="2.032" width="0.1524" layer="21"/>
<pad name="1" x="-7.62" y="0" drill="1.016" shape="octagon"/>
<pad name="2" x="7.62" y="0" drill="1.016" shape="octagon"/>
<text x="-6.477" y="2.6924" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-4.318" y="-0.7112" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
<rectangle x1="-7.0358" y1="-0.4064" x2="-6.477" y2="0.4064" layer="51"/>
<rectangle x1="6.477" y1="-0.4064" x2="7.0358" y2="0.4064" layer="51"/>
</package>
<package name="P0817/22">
<description>&lt;b&gt;RESISTOR&lt;/b&gt;&lt;p&gt;
type 0817, grid 22.5 mm</description>
<wire x1="-10.414" y1="0" x2="-11.43" y2="0" width="0.8128" layer="51"/>
<wire x1="-8.509" y1="-3.429" x2="-8.509" y2="3.429" width="0.1524" layer="21"/>
<wire x1="-8.128" y1="3.81" x2="-7.239" y2="3.81" width="0.1524" layer="21"/>
<wire x1="-6.985" y1="3.556" x2="-7.239" y2="3.81" width="0.1524" layer="21"/>
<wire x1="-8.128" y1="-3.81" x2="-7.239" y2="-3.81" width="0.1524" layer="21"/>
<wire x1="-6.985" y1="-3.556" x2="-7.239" y2="-3.81" width="0.1524" layer="21"/>
<wire x1="6.985" y1="3.556" x2="7.239" y2="3.81" width="0.1524" layer="21"/>
<wire x1="6.985" y1="3.556" x2="-6.985" y2="3.556" width="0.1524" layer="21"/>
<wire x1="6.985" y1="-3.556" x2="7.239" y2="-3.81" width="0.1524" layer="21"/>
<wire x1="6.985" y1="-3.556" x2="-6.985" y2="-3.556" width="0.1524" layer="21"/>
<wire x1="8.128" y1="3.81" x2="7.239" y2="3.81" width="0.1524" layer="21"/>
<wire x1="8.128" y1="-3.81" x2="7.239" y2="-3.81" width="0.1524" layer="21"/>
<wire x1="8.509" y1="-3.429" x2="8.509" y2="3.429" width="0.1524" layer="21"/>
<wire x1="11.43" y1="0" x2="10.414" y2="0" width="0.8128" layer="51"/>
<wire x1="-8.509" y1="3.429" x2="-8.128" y2="3.81" width="0.1524" layer="21" curve="-90"/>
<wire x1="-8.509" y1="-3.429" x2="-8.128" y2="-3.81" width="0.1524" layer="21" curve="90"/>
<wire x1="8.128" y1="3.81" x2="8.509" y2="3.429" width="0.1524" layer="21" curve="-90"/>
<wire x1="8.128" y1="-3.81" x2="8.509" y2="-3.429" width="0.1524" layer="21" curve="90"/>
<pad name="1" x="-11.43" y="0" drill="1.016" shape="octagon"/>
<pad name="2" x="11.43" y="0" drill="1.016" shape="octagon"/>
<text x="-8.382" y="4.2164" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-6.223" y="-0.5842" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
<text x="6.604" y="-2.2606" size="1.27" layer="51" ratio="10" rot="R90">0817</text>
<rectangle x1="8.509" y1="-0.4064" x2="10.3124" y2="0.4064" layer="21"/>
<rectangle x1="-10.3124" y1="-0.4064" x2="-8.509" y2="0.4064" layer="21"/>
</package>
<package name="P0817V">
<description>&lt;b&gt;RESISTOR&lt;/b&gt;&lt;p&gt;
type 0817, grid 6.35 mm</description>
<wire x1="-3.81" y1="0" x2="-5.08" y2="0" width="0.8128" layer="51"/>
<wire x1="1.27" y1="0" x2="0" y2="0" width="0.8128" layer="51"/>
<circle x="-5.08" y="0" radius="3.81" width="0.1524" layer="21"/>
<circle x="-5.08" y="0" radius="1.27" width="0.1524" layer="51"/>
<pad name="1" x="-5.08" y="0" drill="1.016" shape="octagon"/>
<pad name="2" x="1.27" y="0" drill="1.016" shape="octagon"/>
<text x="-1.016" y="1.27" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-1.016" y="-2.54" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
<text x="-6.858" y="2.032" size="1.016" layer="21" ratio="12">0817</text>
<rectangle x1="-3.81" y1="-0.4064" x2="0" y2="0.4064" layer="21"/>
</package>
<package name="V234/12">
<description>&lt;b&gt;RESISTOR&lt;/b&gt;&lt;p&gt;
type V234, grid 12.5 mm</description>
<wire x1="-4.953" y1="1.524" x2="-4.699" y2="1.778" width="0.1524" layer="21" curve="-90"/>
<wire x1="4.699" y1="1.778" x2="4.953" y2="1.524" width="0.1524" layer="21" curve="-90"/>
<wire x1="4.699" y1="-1.778" x2="4.953" y2="-1.524" width="0.1524" layer="21" curve="90"/>
<wire x1="-4.953" y1="-1.524" x2="-4.699" y2="-1.778" width="0.1524" layer="21" curve="90"/>
<wire x1="-4.699" y1="1.778" x2="4.699" y2="1.778" width="0.1524" layer="21"/>
<wire x1="-4.953" y1="1.524" x2="-4.953" y2="-1.524" width="0.1524" layer="21"/>
<wire x1="4.699" y1="-1.778" x2="-4.699" y2="-1.778" width="0.1524" layer="21"/>
<wire x1="4.953" y1="1.524" x2="4.953" y2="-1.524" width="0.1524" layer="21"/>
<wire x1="6.35" y1="0" x2="5.461" y2="0" width="0.8128" layer="51"/>
<wire x1="-6.35" y1="0" x2="-5.461" y2="0" width="0.8128" layer="51"/>
<pad name="1" x="-6.35" y="0" drill="1.016" shape="octagon"/>
<pad name="2" x="6.35" y="0" drill="1.016" shape="octagon"/>
<text x="-4.953" y="2.159" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-3.81" y="-0.635" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
<rectangle x1="4.953" y1="-0.4064" x2="5.4102" y2="0.4064" layer="21"/>
<rectangle x1="-5.4102" y1="-0.4064" x2="-4.953" y2="0.4064" layer="21"/>
</package>
<package name="V235/17">
<description>&lt;b&gt;RESISTOR&lt;/b&gt;&lt;p&gt;
type V235, grid 17.78 mm</description>
<wire x1="-6.731" y1="2.921" x2="6.731" y2="2.921" width="0.1524" layer="21"/>
<wire x1="-7.112" y1="2.54" x2="-7.112" y2="-2.54" width="0.1524" layer="21"/>
<wire x1="6.731" y1="-2.921" x2="-6.731" y2="-2.921" width="0.1524" layer="21"/>
<wire x1="7.112" y1="2.54" x2="7.112" y2="-2.54" width="0.1524" layer="21"/>
<wire x1="8.89" y1="0" x2="7.874" y2="0" width="1.016" layer="51"/>
<wire x1="-7.874" y1="0" x2="-8.89" y2="0" width="1.016" layer="51"/>
<wire x1="-7.112" y1="-2.54" x2="-6.731" y2="-2.921" width="0.1524" layer="21" curve="90"/>
<wire x1="6.731" y1="2.921" x2="7.112" y2="2.54" width="0.1524" layer="21" curve="-90"/>
<wire x1="6.731" y1="-2.921" x2="7.112" y2="-2.54" width="0.1524" layer="21" curve="90"/>
<wire x1="-7.112" y1="2.54" x2="-6.731" y2="2.921" width="0.1524" layer="21" curve="-90"/>
<pad name="1" x="-8.89" y="0" drill="1.1938" shape="octagon"/>
<pad name="2" x="8.89" y="0" drill="1.1938" shape="octagon"/>
<text x="-6.858" y="3.302" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-5.842" y="-0.635" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
<rectangle x1="7.112" y1="-0.508" x2="7.747" y2="0.508" layer="21"/>
<rectangle x1="-7.747" y1="-0.508" x2="-7.112" y2="0.508" layer="21"/>
</package>
<package name="V526-0">
<description>&lt;b&gt;RESISTOR&lt;/b&gt;&lt;p&gt;
type V526-0, grid 2.5 mm</description>
<wire x1="-2.54" y1="1.016" x2="-2.286" y2="1.27" width="0.1524" layer="21" curve="-90"/>
<wire x1="2.286" y1="1.27" x2="2.54" y2="1.016" width="0.1524" layer="21" curve="-90"/>
<wire x1="2.286" y1="-1.27" x2="2.54" y2="-1.016" width="0.1524" layer="21" curve="90"/>
<wire x1="-2.54" y1="-1.016" x2="-2.286" y2="-1.27" width="0.1524" layer="21" curve="90"/>
<wire x1="2.286" y1="1.27" x2="-2.286" y2="1.27" width="0.1524" layer="21"/>
<wire x1="2.54" y1="-1.016" x2="2.54" y2="1.016" width="0.1524" layer="21"/>
<wire x1="-2.286" y1="-1.27" x2="2.286" y2="-1.27" width="0.1524" layer="21"/>
<wire x1="-2.54" y1="1.016" x2="-2.54" y2="-1.016" width="0.1524" layer="21"/>
<pad name="1" x="-1.27" y="0" drill="0.8128" shape="octagon"/>
<pad name="2" x="1.27" y="0" drill="0.8128" shape="octagon"/>
<text x="-2.413" y="1.651" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-2.413" y="-2.794" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
</package>
<package name="MINI_MELF-0102R">
<description>&lt;b&gt;CECC Size RC2211&lt;/b&gt; Reflow Soldering&lt;p&gt;
source Beyschlag</description>
<wire x1="-1" y1="-0.5" x2="1" y2="-0.5" width="0.2032" layer="51"/>
<wire x1="1" y1="-0.5" x2="1" y2="0.5" width="0.2032" layer="51"/>
<wire x1="1" y1="0.5" x2="-1" y2="0.5" width="0.2032" layer="51"/>
<wire x1="-1" y1="0.5" x2="-1" y2="-0.5" width="0.2032" layer="51"/>
<smd name="1" x="-0.9" y="0" dx="0.5" dy="1.3" layer="1"/>
<smd name="2" x="0.9" y="0" dx="0.5" dy="1.3" layer="1"/>
<text x="-1.27" y="0.9525" size="1.27" layer="25">&gt;NAME</text>
<text x="-1.27" y="-2.2225" size="1.27" layer="27">&gt;VALUE</text>
</package>
<package name="MINI_MELF-0102W">
<description>&lt;b&gt;CECC Size RC2211&lt;/b&gt; Wave Soldering&lt;p&gt;
source Beyschlag</description>
<wire x1="-1" y1="-0.5" x2="1" y2="-0.5" width="0.2032" layer="51"/>
<wire x1="1" y1="-0.5" x2="1" y2="0.5" width="0.2032" layer="51"/>
<wire x1="1" y1="0.5" x2="-1" y2="0.5" width="0.2032" layer="51"/>
<wire x1="-1" y1="0.5" x2="-1" y2="-0.5" width="0.2032" layer="51"/>
<smd name="1" x="-0.95" y="0" dx="0.6" dy="1.3" layer="1"/>
<smd name="2" x="0.95" y="0" dx="0.6" dy="1.3" layer="1"/>
<text x="-1.27" y="0.9525" size="1.27" layer="25">&gt;NAME</text>
<text x="-1.27" y="-2.2225" size="1.27" layer="27">&gt;VALUE</text>
</package>
<package name="MINI_MELF-0204R">
<description>&lt;b&gt;CECC Size RC3715&lt;/b&gt; Reflow Soldering&lt;p&gt;
source Beyschlag</description>
<wire x1="-1.7" y1="-0.6" x2="1.7" y2="-0.6" width="0.2032" layer="51"/>
<wire x1="1.7" y1="-0.6" x2="1.7" y2="0.6" width="0.2032" layer="51"/>
<wire x1="1.7" y1="0.6" x2="-1.7" y2="0.6" width="0.2032" layer="51"/>
<wire x1="-1.7" y1="0.6" x2="-1.7" y2="-0.6" width="0.2032" layer="51"/>
<wire x1="0.938" y1="0.6" x2="-0.938" y2="0.6" width="0.2032" layer="21"/>
<wire x1="-0.938" y1="-0.6" x2="0.938" y2="-0.6" width="0.2032" layer="21"/>
<smd name="1" x="-1.5" y="0" dx="0.8" dy="1.6" layer="1"/>
<smd name="2" x="1.5" y="0" dx="0.8" dy="1.6" layer="1"/>
<text x="-1.27" y="0.9525" size="1.27" layer="25">&gt;NAME</text>
<text x="-1.27" y="-2.2225" size="1.27" layer="27">&gt;VALUE</text>
</package>
<package name="MINI_MELF-0204W">
<description>&lt;b&gt;CECC Size RC3715&lt;/b&gt; Wave Soldering&lt;p&gt;
source Beyschlag</description>
<wire x1="-1.7" y1="-0.6" x2="1.7" y2="-0.6" width="0.2032" layer="51"/>
<wire x1="1.7" y1="-0.6" x2="1.7" y2="0.6" width="0.2032" layer="51"/>
<wire x1="1.7" y1="0.6" x2="-1.7" y2="0.6" width="0.2032" layer="51"/>
<wire x1="-1.7" y1="0.6" x2="-1.7" y2="-0.6" width="0.2032" layer="51"/>
<wire x1="0.684" y1="0.6" x2="-0.684" y2="0.6" width="0.2032" layer="21"/>
<wire x1="-0.684" y1="-0.6" x2="0.684" y2="-0.6" width="0.2032" layer="21"/>
<smd name="1" x="-1.5" y="0" dx="1.2" dy="1.6" layer="1"/>
<smd name="2" x="1.5" y="0" dx="1.2" dy="1.6" layer="1"/>
<text x="-1.27" y="0.9525" size="1.27" layer="25">&gt;NAME</text>
<text x="-1.27" y="-2.2225" size="1.27" layer="27">&gt;VALUE</text>
</package>
<package name="MINI_MELF-0207R">
<description>&lt;b&gt;CECC Size RC6123&lt;/b&gt; Reflow Soldering&lt;p&gt;
source Beyschlag</description>
<wire x1="-2.8" y1="-1" x2="2.8" y2="-1" width="0.2032" layer="51"/>
<wire x1="2.8" y1="-1" x2="2.8" y2="1" width="0.2032" layer="51"/>
<wire x1="2.8" y1="1" x2="-2.8" y2="1" width="0.2032" layer="51"/>
<wire x1="-2.8" y1="1" x2="-2.8" y2="-1" width="0.2032" layer="51"/>
<wire x1="1.2125" y1="1" x2="-1.2125" y2="1" width="0.2032" layer="21"/>
<wire x1="-1.2125" y1="-1" x2="1.2125" y2="-1" width="0.2032" layer="21"/>
<smd name="1" x="-2.25" y="0" dx="1.6" dy="2.5" layer="1"/>
<smd name="2" x="2.25" y="0" dx="1.6" dy="2.5" layer="1"/>
<text x="-2.2225" y="1.5875" size="1.27" layer="25">&gt;NAME</text>
<text x="-2.2225" y="-2.54" size="1.27" layer="27">&gt;VALUE</text>
</package>
<package name="MINI_MELF-0207W">
<description>&lt;b&gt;CECC Size RC6123&lt;/b&gt; Wave Soldering&lt;p&gt;
source Beyschlag</description>
<wire x1="-2.8" y1="-1" x2="2.8" y2="-1" width="0.2032" layer="51"/>
<wire x1="2.8" y1="-1" x2="2.8" y2="1" width="0.2032" layer="51"/>
<wire x1="2.8" y1="1" x2="-2.8" y2="1" width="0.2032" layer="51"/>
<wire x1="-2.8" y1="1" x2="-2.8" y2="-1" width="0.2032" layer="51"/>
<wire x1="1.149" y1="1" x2="-1.149" y2="1" width="0.2032" layer="21"/>
<wire x1="-1.149" y1="-1" x2="1.149" y2="-1" width="0.2032" layer="21"/>
<smd name="1" x="-2.6" y="0" dx="2.4" dy="2.5" layer="1"/>
<smd name="2" x="2.6" y="0" dx="2.4" dy="2.5" layer="1"/>
<text x="-2.54" y="1.5875" size="1.27" layer="25">&gt;NAME</text>
<text x="-2.54" y="-2.54" size="1.27" layer="27">&gt;VALUE</text>
</package>
<package name="0922V">
<description>&lt;b&gt;RESISTOR&lt;/b&gt;&lt;p&gt;
type 0922, grid 7.5 mm</description>
<wire x1="2.54" y1="0" x2="1.397" y2="0" width="0.8128" layer="51"/>
<wire x1="-5.08" y1="0" x2="-3.81" y2="0" width="0.8128" layer="51"/>
<circle x="-5.08" y="0" radius="4.572" width="0.1524" layer="21"/>
<circle x="-5.08" y="0" radius="1.905" width="0.1524" layer="21"/>
<pad name="1" x="-5.08" y="0" drill="1.016" shape="octagon"/>
<pad name="2" x="2.54" y="0" drill="1.016" shape="octagon"/>
<text x="-0.508" y="1.6764" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-0.508" y="-2.9972" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
<text x="-6.858" y="2.54" size="1.016" layer="21" ratio="12">0922</text>
<rectangle x1="-3.81" y1="-0.4064" x2="1.3208" y2="0.4064" layer="21"/>
</package>
<package name="RDH/15">
<description>&lt;b&gt;RESISTOR&lt;/b&gt;&lt;p&gt;
type RDH, grid 15 mm</description>
<wire x1="-7.62" y1="0" x2="-6.858" y2="0" width="0.8128" layer="51"/>
<wire x1="-6.096" y1="3.048" x2="-5.207" y2="3.048" width="0.1524" layer="21"/>
<wire x1="-4.953" y1="2.794" x2="-5.207" y2="3.048" width="0.1524" layer="21"/>
<wire x1="-6.096" y1="-3.048" x2="-5.207" y2="-3.048" width="0.1524" layer="21"/>
<wire x1="-4.953" y1="-2.794" x2="-5.207" y2="-3.048" width="0.1524" layer="21"/>
<wire x1="4.953" y1="2.794" x2="5.207" y2="3.048" width="0.1524" layer="21"/>
<wire x1="4.953" y1="2.794" x2="-4.953" y2="2.794" width="0.1524" layer="21"/>
<wire x1="4.953" y1="-2.794" x2="5.207" y2="-3.048" width="0.1524" layer="21"/>
<wire x1="4.953" y1="-2.794" x2="-4.953" y2="-2.794" width="0.1524" layer="21"/>
<wire x1="6.096" y1="3.048" x2="5.207" y2="3.048" width="0.1524" layer="21"/>
<wire x1="6.096" y1="-3.048" x2="5.207" y2="-3.048" width="0.1524" layer="21"/>
<wire x1="-6.477" y1="-2.667" x2="-6.477" y2="-1.016" width="0.1524" layer="21"/>
<wire x1="-6.477" y1="1.016" x2="-6.477" y2="-1.016" width="0.1524" layer="51"/>
<wire x1="-6.477" y1="1.016" x2="-6.477" y2="2.667" width="0.1524" layer="21"/>
<wire x1="6.477" y1="-2.667" x2="6.477" y2="-1.016" width="0.1524" layer="21"/>
<wire x1="6.477" y1="1.016" x2="6.477" y2="-1.016" width="0.1524" layer="51"/>
<wire x1="6.477" y1="1.016" x2="6.477" y2="2.667" width="0.1524" layer="21"/>
<wire x1="6.858" y1="0" x2="7.62" y2="0" width="0.8128" layer="51"/>
<wire x1="-6.477" y1="2.667" x2="-6.096" y2="3.048" width="0.1524" layer="21" curve="-90"/>
<wire x1="6.096" y1="3.048" x2="6.477" y2="2.667" width="0.1524" layer="21" curve="-90"/>
<wire x1="-6.477" y1="-2.667" x2="-6.096" y2="-3.048" width="0.1524" layer="21" curve="90"/>
<wire x1="6.096" y1="-3.048" x2="6.477" y2="-2.667" width="0.1524" layer="21" curve="90"/>
<pad name="1" x="-7.62" y="0" drill="1.016" shape="octagon"/>
<pad name="2" x="7.62" y="0" drill="1.016" shape="octagon"/>
<text x="-6.35" y="3.4544" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-4.318" y="-0.5842" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
<text x="4.572" y="-1.7272" size="1.27" layer="51" ratio="10" rot="R90">RDH</text>
<rectangle x1="-6.7564" y1="-0.4064" x2="-6.4516" y2="0.4064" layer="51"/>
<rectangle x1="6.4516" y1="-0.4064" x2="6.7564" y2="0.4064" layer="51"/>
</package>
<package name="MINI_MELF-0102AX">
<description>&lt;b&gt;Mini MELF 0102 Axial&lt;/b&gt;</description>
<circle x="0" y="0" radius="0.6" width="0" layer="51"/>
<circle x="0" y="0" radius="0.6" width="0" layer="52"/>
<smd name="1" x="0" y="0" dx="1.9" dy="1.9" layer="1" roundness="100"/>
<smd name="2" x="0" y="0" dx="1.9" dy="1.9" layer="16" roundness="100"/>
<text x="-1.27" y="0.9525" size="1.27" layer="25">&gt;NAME</text>
<text x="-1.27" y="-2.2225" size="1.27" layer="27">&gt;VALUE</text>
<hole x="0" y="0" drill="1.3"/>
</package>
<package name="R0201">
<description>&lt;b&gt;RESISTOR&lt;/b&gt; chip&lt;p&gt;
Source: http://www.vishay.com/docs/20008/dcrcw.pdf</description>
<smd name="1" x="-0.255" y="0" dx="0.28" dy="0.43" layer="1"/>
<smd name="2" x="0.255" y="0" dx="0.28" dy="0.43" layer="1"/>
<text x="-0.635" y="0.635" size="1.27" layer="25">&gt;NAME</text>
<text x="-0.635" y="-1.905" size="1.27" layer="27">&gt;VALUE</text>
<rectangle x1="-0.3" y1="-0.15" x2="-0.15" y2="0.15" layer="51"/>
<rectangle x1="0.15" y1="-0.15" x2="0.3" y2="0.15" layer="51"/>
<rectangle x1="-0.15" y1="-0.15" x2="0.15" y2="0.15" layer="21"/>
</package>
<package name="VTA52">
<description>&lt;b&gt;Bulk Metal® Foil Technology&lt;/b&gt;, Tubular Axial Lead Resistors, Meets or Exceeds MIL-R-39005 Requirements&lt;p&gt;
MIL SIZE RBR52&lt;br&gt;
Source: VISHAY .. vta56.pdf</description>
<wire x1="-15.24" y1="0" x2="-13.97" y2="0" width="0.6096" layer="51"/>
<wire x1="12.6225" y1="0.025" x2="12.6225" y2="4.725" width="0.1524" layer="21"/>
<wire x1="12.6225" y1="4.725" x2="-12.6225" y2="4.725" width="0.1524" layer="21"/>
<wire x1="-12.6225" y1="4.725" x2="-12.6225" y2="0.025" width="0.1524" layer="21"/>
<wire x1="-12.6225" y1="0.025" x2="-12.6225" y2="-4.65" width="0.1524" layer="21"/>
<wire x1="-12.6225" y1="-4.65" x2="12.6225" y2="-4.65" width="0.1524" layer="21"/>
<wire x1="12.6225" y1="-4.65" x2="12.6225" y2="0.025" width="0.1524" layer="21"/>
<wire x1="13.97" y1="0" x2="15.24" y2="0" width="0.6096" layer="51"/>
<pad name="1" x="-15.24" y="0" drill="1.1" shape="octagon"/>
<pad name="2" x="15.24" y="0" drill="1.1" shape="octagon"/>
<text x="-3.81" y="5.08" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-3.175" y="-0.635" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
<rectangle x1="-13.97" y1="-0.3048" x2="-12.5675" y2="0.3048" layer="21"/>
<rectangle x1="12.5675" y1="-0.3048" x2="13.97" y2="0.3048" layer="21"/>
</package>
<package name="VTA53">
<description>&lt;b&gt;Bulk Metal® Foil Technology&lt;/b&gt;, Tubular Axial Lead Resistors, Meets or Exceeds MIL-R-39005 Requirements&lt;p&gt;
MIL SIZE RBR53&lt;br&gt;
Source: VISHAY .. vta56.pdf</description>
<wire x1="-12.065" y1="0" x2="-10.795" y2="0" width="0.6096" layer="51"/>
<wire x1="9.8975" y1="0" x2="9.8975" y2="4.7" width="0.1524" layer="21"/>
<wire x1="9.8975" y1="4.7" x2="-9.8975" y2="4.7" width="0.1524" layer="21"/>
<wire x1="-9.8975" y1="4.7" x2="-9.8975" y2="0" width="0.1524" layer="21"/>
<wire x1="-9.8975" y1="0" x2="-9.8975" y2="-4.675" width="0.1524" layer="21"/>
<wire x1="-9.8975" y1="-4.675" x2="9.8975" y2="-4.675" width="0.1524" layer="21"/>
<wire x1="9.8975" y1="-4.675" x2="9.8975" y2="0" width="0.1524" layer="21"/>
<wire x1="10.795" y1="0" x2="12.065" y2="0" width="0.6096" layer="51"/>
<pad name="1" x="-12.065" y="0" drill="1.1" shape="octagon"/>
<pad name="2" x="12.065" y="0" drill="1.1" shape="octagon"/>
<text x="-3.81" y="5.08" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-3.175" y="-0.635" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
<rectangle x1="-10.795" y1="-0.3048" x2="-9.8425" y2="0.3048" layer="21"/>
<rectangle x1="9.8425" y1="-0.3048" x2="10.795" y2="0.3048" layer="21"/>
</package>
<package name="VTA54">
<description>&lt;b&gt;Bulk Metal® Foil Technology&lt;/b&gt;, Tubular Axial Lead Resistors, Meets or Exceeds MIL-R-39005 Requirements&lt;p&gt;
MIL SIZE RBR54&lt;br&gt;
Source: VISHAY .. vta56.pdf</description>
<wire x1="-12.065" y1="0" x2="-10.795" y2="0" width="0.6096" layer="51"/>
<wire x1="9.8975" y1="0" x2="9.8975" y2="3.3" width="0.1524" layer="21"/>
<wire x1="9.8975" y1="3.3" x2="-9.8975" y2="3.3" width="0.1524" layer="21"/>
<wire x1="-9.8975" y1="3.3" x2="-9.8975" y2="0" width="0.1524" layer="21"/>
<wire x1="-9.8975" y1="0" x2="-9.8975" y2="-3.3" width="0.1524" layer="21"/>
<wire x1="-9.8975" y1="-3.3" x2="9.8975" y2="-3.3" width="0.1524" layer="21"/>
<wire x1="9.8975" y1="-3.3" x2="9.8975" y2="0" width="0.1524" layer="21"/>
<wire x1="10.795" y1="0" x2="12.065" y2="0" width="0.6096" layer="51"/>
<pad name="1" x="-12.065" y="0" drill="1.1" shape="octagon"/>
<pad name="2" x="12.065" y="0" drill="1.1" shape="octagon"/>
<text x="-3.81" y="3.81" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-3.175" y="-0.635" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
<rectangle x1="-10.795" y1="-0.3048" x2="-9.8425" y2="0.3048" layer="21"/>
<rectangle x1="9.8425" y1="-0.3048" x2="10.795" y2="0.3048" layer="21"/>
</package>
<package name="VTA55">
<description>&lt;b&gt;Bulk Metal® Foil Technology&lt;/b&gt;, Tubular Axial Lead Resistors, Meets or Exceeds MIL-R-39005 Requirements&lt;p&gt;
MIL SIZE RBR55&lt;br&gt;
Source: VISHAY .. vta56.pdf</description>
<wire x1="-8.255" y1="0" x2="-6.985" y2="0" width="0.6096" layer="51"/>
<wire x1="6.405" y1="0" x2="6.405" y2="3.3" width="0.1524" layer="21"/>
<wire x1="6.405" y1="3.3" x2="-6.405" y2="3.3" width="0.1524" layer="21"/>
<wire x1="-6.405" y1="3.3" x2="-6.405" y2="0" width="0.1524" layer="21"/>
<wire x1="-6.405" y1="0" x2="-6.405" y2="-3.3" width="0.1524" layer="21"/>
<wire x1="-6.405" y1="-3.3" x2="6.405" y2="-3.3" width="0.1524" layer="21"/>
<wire x1="6.405" y1="-3.3" x2="6.405" y2="0" width="0.1524" layer="21"/>
<wire x1="6.985" y1="0" x2="8.255" y2="0" width="0.6096" layer="51"/>
<pad name="1" x="-8.255" y="0" drill="1.1" shape="octagon"/>
<pad name="2" x="8.255" y="0" drill="1.1" shape="octagon"/>
<text x="-3.81" y="3.81" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-3.175" y="-0.635" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
<rectangle x1="-6.985" y1="-0.3048" x2="-6.35" y2="0.3048" layer="21"/>
<rectangle x1="6.35" y1="-0.3048" x2="6.985" y2="0.3048" layer="21"/>
</package>
<package name="VTA56">
<description>&lt;b&gt;Bulk Metal® Foil Technology&lt;/b&gt;, Tubular Axial Lead Resistors, Meets or Exceeds MIL-R-39005 Requirements&lt;p&gt;
MIL SIZE RBR56&lt;br&gt;
Source: VISHAY .. vta56.pdf</description>
<wire x1="-6.35" y1="0" x2="-5.08" y2="0" width="0.6096" layer="51"/>
<wire x1="4.5" y1="0" x2="4.5" y2="3.3" width="0.1524" layer="21"/>
<wire x1="4.5" y1="3.3" x2="-4.5" y2="3.3" width="0.1524" layer="21"/>
<wire x1="-4.5" y1="3.3" x2="-4.5" y2="0" width="0.1524" layer="21"/>
<wire x1="-4.5" y1="0" x2="-4.5" y2="-3.3" width="0.1524" layer="21"/>
<wire x1="-4.5" y1="-3.3" x2="4.5" y2="-3.3" width="0.1524" layer="21"/>
<wire x1="4.5" y1="-3.3" x2="4.5" y2="0" width="0.1524" layer="21"/>
<wire x1="5.08" y1="0" x2="6.35" y2="0" width="0.6096" layer="51"/>
<pad name="1" x="-6.35" y="0" drill="1.1" shape="octagon"/>
<pad name="2" x="6.35" y="0" drill="1.1" shape="octagon"/>
<text x="-3.81" y="3.81" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-3.175" y="-0.635" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
<rectangle x1="-5.08" y1="-0.3048" x2="-4.445" y2="0.3048" layer="21"/>
<rectangle x1="4.445" y1="-0.3048" x2="5.08" y2="0.3048" layer="21"/>
</package>
<package name="VMTA55">
<description>&lt;b&gt;Bulk Metal® Foil Technology&lt;/b&gt;, Tubular Axial Lead Resistors, Meets or Exceeds MIL-R-39005 Requirements&lt;p&gt;
MIL SIZE RNC55&lt;br&gt;
Source: VISHAY .. vta56.pdf</description>
<wire x1="-5.08" y1="0" x2="-4.26" y2="0" width="0.6096" layer="51"/>
<wire x1="3.3375" y1="-1.45" x2="3.3375" y2="1.45" width="0.1524" layer="21"/>
<wire x1="3.3375" y1="1.45" x2="-3.3625" y2="1.45" width="0.1524" layer="21"/>
<wire x1="-3.3625" y1="1.45" x2="-3.3625" y2="-1.45" width="0.1524" layer="21"/>
<wire x1="-3.3625" y1="-1.45" x2="3.3375" y2="-1.45" width="0.1524" layer="21"/>
<wire x1="4.235" y1="0" x2="5.08" y2="0" width="0.6096" layer="51"/>
<pad name="1" x="-5.08" y="0" drill="1.1" shape="octagon"/>
<pad name="2" x="5.08" y="0" drill="1.1" shape="octagon"/>
<text x="-3.175" y="1.905" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-3.175" y="-0.635" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
<rectangle x1="-4.26" y1="-0.3048" x2="-3.3075" y2="0.3048" layer="21"/>
<rectangle x1="3.2825" y1="-0.3048" x2="4.235" y2="0.3048" layer="21"/>
</package>
<package name="VMTB60">
<description>&lt;b&gt;Bulk Metal® Foil Technology&lt;/b&gt;, Tubular Axial Lead Resistors, Meets or Exceeds MIL-R-39005 Requirements&lt;p&gt;
MIL SIZE RNC60&lt;br&gt;
Source: VISHAY .. vta56.pdf</description>
<wire x1="-6.35" y1="0" x2="-5.585" y2="0" width="0.6096" layer="51"/>
<wire x1="4.6875" y1="-1.95" x2="4.6875" y2="1.95" width="0.1524" layer="21"/>
<wire x1="4.6875" y1="1.95" x2="-4.6875" y2="1.95" width="0.1524" layer="21"/>
<wire x1="-4.6875" y1="1.95" x2="-4.6875" y2="-1.95" width="0.1524" layer="21"/>
<wire x1="-4.6875" y1="-1.95" x2="4.6875" y2="-1.95" width="0.1524" layer="21"/>
<wire x1="5.585" y1="0" x2="6.35" y2="0" width="0.6096" layer="51"/>
<pad name="1" x="-6.35" y="0" drill="1.1" shape="octagon"/>
<pad name="2" x="6.35" y="0" drill="1.1" shape="octagon"/>
<text x="-4.445" y="2.54" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-4.445" y="-0.635" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
<rectangle x1="-5.585" y1="-0.3048" x2="-4.6325" y2="0.3048" layer="21"/>
<rectangle x1="4.6325" y1="-0.3048" x2="5.585" y2="0.3048" layer="21"/>
</package>
<package name="R4527">
<description>&lt;b&gt;Package 4527&lt;/b&gt;&lt;p&gt;
Source: http://www.vishay.com/docs/31059/wsrhigh.pdf</description>
<wire x1="-5.675" y1="-3.375" x2="5.65" y2="-3.375" width="0.2032" layer="21"/>
<wire x1="5.65" y1="-3.375" x2="5.65" y2="3.375" width="0.2032" layer="51"/>
<wire x1="5.65" y1="3.375" x2="-5.675" y2="3.375" width="0.2032" layer="21"/>
<wire x1="-5.675" y1="3.375" x2="-5.675" y2="-3.375" width="0.2032" layer="51"/>
<smd name="1" x="-4.575" y="0" dx="3.94" dy="5.84" layer="1"/>
<smd name="2" x="4.575" y="0" dx="3.94" dy="5.84" layer="1"/>
<text x="-5.715" y="3.81" size="1.27" layer="25">&gt;NAME</text>
<text x="-5.715" y="-5.08" size="1.27" layer="27">&gt;VALUE</text>
</package>
<package name="WSC0001">
<description>&lt;b&gt;Wirewound Resistors, Precision Power&lt;/b&gt;&lt;p&gt;
Source: VISHAY wscwsn.pdf</description>
<wire x1="-3.075" y1="1.8" x2="-3.075" y2="-1.8" width="0.2032" layer="51"/>
<wire x1="-3.075" y1="-1.8" x2="3.075" y2="-1.8" width="0.2032" layer="21"/>
<wire x1="3.075" y1="-1.8" x2="3.075" y2="1.8" width="0.2032" layer="51"/>
<wire x1="3.075" y1="1.8" x2="-3.075" y2="1.8" width="0.2032" layer="21"/>
<wire x1="-3.075" y1="1.8" x2="-3.075" y2="1.606" width="0.2032" layer="21"/>
<wire x1="-3.075" y1="-1.606" x2="-3.075" y2="-1.8" width="0.2032" layer="21"/>
<wire x1="3.075" y1="1.606" x2="3.075" y2="1.8" width="0.2032" layer="21"/>
<wire x1="3.075" y1="-1.8" x2="3.075" y2="-1.606" width="0.2032" layer="21"/>
<smd name="1" x="-2.675" y="0" dx="2.29" dy="2.92" layer="1"/>
<smd name="2" x="2.675" y="0" dx="2.29" dy="2.92" layer="1"/>
<text x="-2.544" y="2.229" size="1.27" layer="25">&gt;NAME</text>
<text x="-2.544" y="-3.501" size="1.27" layer="27">&gt;VALUE</text>
</package>
<package name="WSC0002">
<description>&lt;b&gt;Wirewound Resistors, Precision Power&lt;/b&gt;&lt;p&gt;
Source: VISHAY wscwsn.pdf</description>
<wire x1="-5.55" y1="3.375" x2="-5.55" y2="-3.375" width="0.2032" layer="51"/>
<wire x1="-5.55" y1="-3.375" x2="5.55" y2="-3.375" width="0.2032" layer="21"/>
<wire x1="5.55" y1="-3.375" x2="5.55" y2="3.375" width="0.2032" layer="51"/>
<wire x1="5.55" y1="3.375" x2="-5.55" y2="3.375" width="0.2032" layer="21"/>
<smd name="1" x="-4.575" y="0.025" dx="3.94" dy="5.84" layer="1"/>
<smd name="2" x="4.575" y="0" dx="3.94" dy="5.84" layer="1"/>
<text x="-5.65" y="3.9" size="1.27" layer="25">&gt;NAME</text>
<text x="-5.65" y="-5.15" size="1.27" layer="27">&gt;VALUE</text>
</package>
<package name="WSC01/2">
<description>&lt;b&gt;Wirewound Resistors, Precision Power&lt;/b&gt;&lt;p&gt;
Source: VISHAY wscwsn.pdf</description>
<wire x1="-2.45" y1="1.475" x2="-2.45" y2="-1.475" width="0.2032" layer="51"/>
<wire x1="-2.45" y1="-1.475" x2="2.45" y2="-1.475" width="0.2032" layer="21"/>
<wire x1="2.45" y1="-1.475" x2="2.45" y2="1.475" width="0.2032" layer="51"/>
<wire x1="2.45" y1="1.475" x2="-2.45" y2="1.475" width="0.2032" layer="21"/>
<wire x1="-2.45" y1="1.475" x2="-2.45" y2="1.106" width="0.2032" layer="21"/>
<wire x1="-2.45" y1="-1.106" x2="-2.45" y2="-1.475" width="0.2032" layer="21"/>
<wire x1="2.45" y1="1.106" x2="2.45" y2="1.475" width="0.2032" layer="21"/>
<wire x1="2.45" y1="-1.475" x2="2.45" y2="-1.106" width="0.2032" layer="21"/>
<smd name="1" x="-2.1" y="0" dx="2.16" dy="1.78" layer="1"/>
<smd name="2" x="2.1" y="0" dx="2.16" dy="1.78" layer="1"/>
<text x="-2.544" y="1.904" size="1.27" layer="25">&gt;NAME</text>
<text x="-2.544" y="-3.176" size="1.27" layer="27">&gt;VALUE</text>
</package>
<package name="WSC2515">
<description>&lt;b&gt;Wirewound Resistors, Precision Power&lt;/b&gt;&lt;p&gt;
Source: VISHAY wscwsn.pdf</description>
<wire x1="-3.075" y1="1.8" x2="-3.075" y2="-1.8" width="0.2032" layer="51"/>
<wire x1="-3.075" y1="-1.8" x2="3.05" y2="-1.8" width="0.2032" layer="21"/>
<wire x1="3.05" y1="-1.8" x2="3.05" y2="1.8" width="0.2032" layer="51"/>
<wire x1="3.05" y1="1.8" x2="-3.075" y2="1.8" width="0.2032" layer="21"/>
<wire x1="-3.075" y1="1.8" x2="-3.075" y2="1.606" width="0.2032" layer="21"/>
<wire x1="-3.075" y1="-1.606" x2="-3.075" y2="-1.8" width="0.2032" layer="21"/>
<wire x1="3.05" y1="1.606" x2="3.05" y2="1.8" width="0.2032" layer="21"/>
<wire x1="3.05" y1="-1.8" x2="3.05" y2="-1.606" width="0.2032" layer="21"/>
<smd name="1" x="-2.675" y="0" dx="2.29" dy="2.92" layer="1"/>
<smd name="2" x="2.675" y="0" dx="2.29" dy="2.92" layer="1"/>
<text x="-3.2" y="2.15" size="1.27" layer="25">&gt;NAME</text>
<text x="-3.2" y="-3.4" size="1.27" layer="27">&gt;VALUE</text>
</package>
<package name="WSC4527">
<description>&lt;b&gt;Wirewound Resistors, Precision Power&lt;/b&gt;&lt;p&gt;
Source: VISHAY wscwsn.pdf</description>
<wire x1="-5.675" y1="3.4" x2="-5.675" y2="-3.375" width="0.2032" layer="51"/>
<wire x1="-5.675" y1="-3.375" x2="5.675" y2="-3.375" width="0.2032" layer="21"/>
<wire x1="5.675" y1="-3.375" x2="5.675" y2="3.4" width="0.2032" layer="51"/>
<wire x1="5.675" y1="3.4" x2="-5.675" y2="3.4" width="0.2032" layer="21"/>
<smd name="1" x="-4.575" y="0.025" dx="3.94" dy="5.84" layer="1"/>
<smd name="2" x="4.575" y="0" dx="3.94" dy="5.84" layer="1"/>
<text x="-5.775" y="3.925" size="1.27" layer="25">&gt;NAME</text>
<text x="-5.775" y="-5.15" size="1.27" layer="27">&gt;VALUE</text>
</package>
<package name="WSC6927">
<description>&lt;b&gt;Wirewound Resistors, Precision Power&lt;/b&gt;&lt;p&gt;
Source: VISHAY wscwsn.pdf</description>
<wire x1="-8.65" y1="3.375" x2="-8.65" y2="-3.375" width="0.2032" layer="51"/>
<wire x1="-8.65" y1="-3.375" x2="8.65" y2="-3.375" width="0.2032" layer="21"/>
<wire x1="8.65" y1="-3.375" x2="8.65" y2="3.375" width="0.2032" layer="51"/>
<wire x1="8.65" y1="3.375" x2="-8.65" y2="3.375" width="0.2032" layer="21"/>
<smd name="1" x="-7.95" y="0.025" dx="3.94" dy="5.97" layer="1"/>
<smd name="2" x="7.95" y="0" dx="3.94" dy="5.97" layer="1"/>
<text x="-8.75" y="3.9" size="1.27" layer="25">&gt;NAME</text>
<text x="-8.75" y="-5.15" size="1.27" layer="27">&gt;VALUE</text>
</package>
<package name="R1218">
<description>&lt;b&gt;CRCW1218 Thick Film, Rectangular Chip Resistors&lt;/b&gt;&lt;p&gt;
Source: http://www.vishay.com .. dcrcw.pdf</description>
<wire x1="-0.913" y1="-2.219" x2="0.939" y2="-2.219" width="0.1524" layer="51"/>
<wire x1="0.913" y1="2.219" x2="-0.939" y2="2.219" width="0.1524" layer="51"/>
<smd name="1" x="-1.475" y="0" dx="1.05" dy="4.9" layer="1"/>
<smd name="2" x="1.475" y="0" dx="1.05" dy="4.9" layer="1"/>
<text x="-2.54" y="2.54" size="1.27" layer="25">&gt;NAME</text>
<text x="-2.54" y="-3.81" size="1.27" layer="27">&gt;VALUE</text>
<rectangle x1="-1.651" y1="-2.3" x2="-0.9009" y2="2.3" layer="51"/>
<rectangle x1="0.9144" y1="-2.3" x2="1.6645" y2="2.3" layer="51"/>
</package>
<package name="1812X7R">
<description>&lt;b&gt;Chip Monolithic Ceramic Capacitors&lt;/b&gt; Medium Voltage High Capacitance for General Use&lt;p&gt;
Source: http://www.murata.com .. GRM43DR72E224KW01.pdf</description>
<wire x1="-1.1" y1="1.5" x2="1.1" y2="1.5" width="0.2032" layer="51"/>
<wire x1="1.1" y1="-1.5" x2="-1.1" y2="-1.5" width="0.2032" layer="51"/>
<wire x1="-0.6" y1="1.5" x2="0.6" y2="1.5" width="0.2032" layer="21"/>
<wire x1="0.6" y1="-1.5" x2="-0.6" y2="-1.5" width="0.2032" layer="21"/>
<smd name="1" x="-1.425" y="0" dx="0.8" dy="3.5" layer="1"/>
<smd name="2" x="1.425" y="0" dx="0.8" dy="3.5" layer="1" rot="R180"/>
<text x="-1.9456" y="1.9958" size="1.27" layer="25">&gt;NAME</text>
<text x="-1.9456" y="-3.7738" size="1.27" layer="27">&gt;VALUE</text>
<rectangle x1="-1.4" y1="-1.6" x2="-1.1" y2="1.6" layer="51"/>
<rectangle x1="1.1" y1="-1.6" x2="1.4" y2="1.6" layer="51" rot="R180"/>
</package>
<package name="PRL1632">
<description>&lt;b&gt;PRL1632 are realized as 1W for 3.2 × 1.6mm(1206)&lt;/b&gt;&lt;p&gt;
Source: http://www.mouser.com/ds/2/392/products_18-2245.pdf</description>
<wire x1="0.7275" y1="-1.5228" x2="-0.7277" y2="-1.5228" width="0.1524" layer="51"/>
<wire x1="0.7275" y1="1.5228" x2="-0.7152" y2="1.5228" width="0.1524" layer="51"/>
<smd name="2" x="0.822" y="0" dx="1" dy="3.2" layer="1"/>
<smd name="1" x="-0.822" y="0" dx="1" dy="3.2" layer="1"/>
<text x="-1.4" y="1.8" size="1.27" layer="25">&gt;NAME</text>
<text x="-1.4" y="-3" size="1.27" layer="27">&gt;VALUE</text>
<rectangle x1="-0.8" y1="-1.6" x2="-0.4" y2="1.6" layer="51"/>
<rectangle x1="0.4" y1="-1.6" x2="0.8" y2="1.6" layer="51"/>
</package>
<package name="R01005">
<smd name="1" x="-0.1625" y="0" dx="0.2" dy="0.25" layer="1"/>
<smd name="2" x="0.1625" y="0" dx="0.2" dy="0.25" layer="1"/>
<text x="-0.4" y="0.3" size="1.27" layer="25">&gt;NAME</text>
<text x="-0.4" y="-1.6" size="1.27" layer="27">&gt;VALUE</text>
<rectangle x1="-0.2" y1="-0.1" x2="-0.075" y2="0.1" layer="51"/>
<rectangle x1="0.075" y1="-0.1" x2="0.2" y2="0.1" layer="51"/>
<rectangle x1="-0.15" y1="0.05" x2="0.15" y2="0.1" layer="51"/>
<rectangle x1="-0.15" y1="-0.1" x2="0.15" y2="-0.05" layer="51"/>
</package>
<package name="C0402">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;</description>
<wire x1="-0.245" y1="0.224" x2="0.245" y2="0.224" width="0.1524" layer="51"/>
<wire x1="0.245" y1="-0.224" x2="-0.245" y2="-0.224" width="0.1524" layer="51"/>
<wire x1="-1.473" y1="0.483" x2="1.473" y2="0.483" width="0.0508" layer="39"/>
<wire x1="1.473" y1="0.483" x2="1.473" y2="-0.483" width="0.0508" layer="39"/>
<wire x1="1.473" y1="-0.483" x2="-1.473" y2="-0.483" width="0.0508" layer="39"/>
<wire x1="-1.473" y1="-0.483" x2="-1.473" y2="0.483" width="0.0508" layer="39"/>
<smd name="1" x="-0.65" y="0" dx="0.7" dy="0.9" layer="1"/>
<smd name="2" x="0.65" y="0" dx="0.7" dy="0.9" layer="1"/>
<text x="-0.635" y="0.635" size="1.27" layer="25">&gt;NAME</text>
<text x="-0.635" y="-1.905" size="1.27" layer="27">&gt;VALUE</text>
<rectangle x1="-0.554" y1="-0.3048" x2="-0.254" y2="0.2951" layer="51"/>
<rectangle x1="0.2588" y1="-0.3048" x2="0.5588" y2="0.2951" layer="51"/>
<rectangle x1="-0.1999" y1="-0.3" x2="0.1999" y2="0.3" layer="35"/>
</package>
<package name="C0504">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;</description>
<wire x1="-1.473" y1="0.983" x2="1.473" y2="0.983" width="0.0508" layer="39"/>
<wire x1="1.473" y1="0.983" x2="1.473" y2="-0.983" width="0.0508" layer="39"/>
<wire x1="1.473" y1="-0.983" x2="-1.473" y2="-0.983" width="0.0508" layer="39"/>
<wire x1="-1.473" y1="-0.983" x2="-1.473" y2="0.983" width="0.0508" layer="39"/>
<wire x1="-0.294" y1="0.559" x2="0.294" y2="0.559" width="0.1016" layer="51"/>
<wire x1="-0.294" y1="-0.559" x2="0.294" y2="-0.559" width="0.1016" layer="51"/>
<smd name="1" x="-0.7" y="0" dx="1" dy="1.3" layer="1"/>
<smd name="2" x="0.7" y="0" dx="1" dy="1.3" layer="1"/>
<text x="-0.635" y="1.27" size="1.27" layer="25">&gt;NAME</text>
<text x="-0.635" y="-2.54" size="1.27" layer="27">&gt;VALUE</text>
<rectangle x1="-0.6604" y1="-0.6223" x2="-0.2804" y2="0.6276" layer="51"/>
<rectangle x1="0.2794" y1="-0.6223" x2="0.6594" y2="0.6276" layer="51"/>
<rectangle x1="-0.1001" y1="-0.4001" x2="0.1001" y2="0.4001" layer="35"/>
</package>
<package name="C0603">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;</description>
<wire x1="-1.473" y1="0.983" x2="1.473" y2="0.983" width="0.0508" layer="39"/>
<wire x1="1.473" y1="0.983" x2="1.473" y2="-0.983" width="0.0508" layer="39"/>
<wire x1="1.473" y1="-0.983" x2="-1.473" y2="-0.983" width="0.0508" layer="39"/>
<wire x1="-1.473" y1="-0.983" x2="-1.473" y2="0.983" width="0.0508" layer="39"/>
<wire x1="-0.356" y1="0.432" x2="0.356" y2="0.432" width="0.1016" layer="51"/>
<wire x1="-0.356" y1="-0.419" x2="0.356" y2="-0.419" width="0.1016" layer="51"/>
<smd name="1" x="-0.85" y="0" dx="1.1" dy="1" layer="1"/>
<smd name="2" x="0.85" y="0" dx="1.1" dy="1" layer="1"/>
<text x="-0.635" y="0.635" size="1.27" layer="25">&gt;NAME</text>
<text x="-0.635" y="-1.905" size="1.27" layer="27">&gt;VALUE</text>
<rectangle x1="-0.8382" y1="-0.4699" x2="-0.3381" y2="0.4801" layer="51"/>
<rectangle x1="0.3302" y1="-0.4699" x2="0.8303" y2="0.4801" layer="51"/>
<rectangle x1="-0.1999" y1="-0.3" x2="0.1999" y2="0.3" layer="35"/>
</package>
<package name="C0805">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;&lt;p&gt;</description>
<wire x1="-1.973" y1="0.983" x2="1.973" y2="0.983" width="0.0508" layer="39"/>
<wire x1="1.973" y1="-0.983" x2="-1.973" y2="-0.983" width="0.0508" layer="39"/>
<wire x1="-1.973" y1="-0.983" x2="-1.973" y2="0.983" width="0.0508" layer="39"/>
<wire x1="-0.381" y1="0.66" x2="0.381" y2="0.66" width="0.1016" layer="51"/>
<wire x1="-0.356" y1="-0.66" x2="0.381" y2="-0.66" width="0.1016" layer="51"/>
<wire x1="1.973" y1="0.983" x2="1.973" y2="-0.983" width="0.0508" layer="39"/>
<smd name="1" x="-0.95" y="0" dx="1.3" dy="1.5" layer="1"/>
<smd name="2" x="0.95" y="0" dx="1.3" dy="1.5" layer="1"/>
<text x="-1.27" y="1.27" size="1.27" layer="25">&gt;NAME</text>
<text x="-1.27" y="-2.54" size="1.27" layer="27">&gt;VALUE</text>
<rectangle x1="-1.0922" y1="-0.7239" x2="-0.3421" y2="0.7262" layer="51"/>
<rectangle x1="0.3556" y1="-0.7239" x2="1.1057" y2="0.7262" layer="51"/>
<rectangle x1="-0.1001" y1="-0.4001" x2="0.1001" y2="0.4001" layer="35"/>
</package>
<package name="C1206">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;</description>
<wire x1="-2.473" y1="0.983" x2="2.473" y2="0.983" width="0.0508" layer="39"/>
<wire x1="2.473" y1="-0.983" x2="-2.473" y2="-0.983" width="0.0508" layer="39"/>
<wire x1="-2.473" y1="-0.983" x2="-2.473" y2="0.983" width="0.0508" layer="39"/>
<wire x1="2.473" y1="0.983" x2="2.473" y2="-0.983" width="0.0508" layer="39"/>
<wire x1="-0.965" y1="0.787" x2="0.965" y2="0.787" width="0.1016" layer="51"/>
<wire x1="-0.965" y1="-0.787" x2="0.965" y2="-0.787" width="0.1016" layer="51"/>
<smd name="1" x="-1.4" y="0" dx="1.6" dy="1.8" layer="1"/>
<smd name="2" x="1.4" y="0" dx="1.6" dy="1.8" layer="1"/>
<text x="-1.27" y="1.27" size="1.27" layer="25">&gt;NAME</text>
<text x="-1.27" y="-2.54" size="1.27" layer="27">&gt;VALUE</text>
<rectangle x1="-1.7018" y1="-0.8509" x2="-0.9517" y2="0.8491" layer="51"/>
<rectangle x1="0.9517" y1="-0.8491" x2="1.7018" y2="0.8509" layer="51"/>
<rectangle x1="-0.1999" y1="-0.4001" x2="0.1999" y2="0.4001" layer="35"/>
</package>
<package name="C1210">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;</description>
<wire x1="-2.473" y1="1.483" x2="2.473" y2="1.483" width="0.0508" layer="39"/>
<wire x1="2.473" y1="-1.483" x2="-2.473" y2="-1.483" width="0.0508" layer="39"/>
<wire x1="-2.473" y1="-1.483" x2="-2.473" y2="1.483" width="0.0508" layer="39"/>
<wire x1="-0.9652" y1="1.2446" x2="0.9652" y2="1.2446" width="0.1016" layer="51"/>
<wire x1="-0.9652" y1="-1.2446" x2="0.9652" y2="-1.2446" width="0.1016" layer="51"/>
<wire x1="2.473" y1="1.483" x2="2.473" y2="-1.483" width="0.0508" layer="39"/>
<smd name="1" x="-1.4" y="0" dx="1.6" dy="2.7" layer="1"/>
<smd name="2" x="1.4" y="0" dx="1.6" dy="2.7" layer="1"/>
<text x="-1.905" y="1.905" size="1.27" layer="25">&gt;NAME</text>
<text x="-1.905" y="-3.175" size="1.27" layer="27">&gt;VALUE</text>
<rectangle x1="-1.7018" y1="-1.2954" x2="-0.9517" y2="1.3045" layer="51"/>
<rectangle x1="0.9517" y1="-1.3045" x2="1.7018" y2="1.2954" layer="51"/>
<rectangle x1="-0.1999" y1="-0.4001" x2="0.1999" y2="0.4001" layer="35"/>
</package>
<package name="C1310">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;</description>
<wire x1="-1.473" y1="0.983" x2="1.473" y2="0.983" width="0.0508" layer="39"/>
<wire x1="1.473" y1="0.983" x2="1.473" y2="-0.983" width="0.0508" layer="39"/>
<wire x1="1.473" y1="-0.983" x2="-1.473" y2="-0.983" width="0.0508" layer="39"/>
<wire x1="-1.473" y1="-0.983" x2="-1.473" y2="0.983" width="0.0508" layer="39"/>
<wire x1="-0.294" y1="0.559" x2="0.294" y2="0.559" width="0.1016" layer="51"/>
<wire x1="-0.294" y1="-0.559" x2="0.294" y2="-0.559" width="0.1016" layer="51"/>
<smd name="1" x="-0.7" y="0" dx="1" dy="1.3" layer="1"/>
<smd name="2" x="0.7" y="0" dx="1" dy="1.3" layer="1"/>
<text x="-0.635" y="1.27" size="1.27" layer="25">&gt;NAME</text>
<text x="-0.635" y="-2.54" size="1.27" layer="27">&gt;VALUE</text>
<rectangle x1="-0.6604" y1="-0.6223" x2="-0.2804" y2="0.6276" layer="51"/>
<rectangle x1="0.2794" y1="-0.6223" x2="0.6594" y2="0.6276" layer="51"/>
<rectangle x1="-0.1001" y1="-0.3" x2="0.1001" y2="0.3" layer="35"/>
</package>
<package name="C1608">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;</description>
<wire x1="-1.473" y1="0.983" x2="1.473" y2="0.983" width="0.0508" layer="39"/>
<wire x1="1.473" y1="0.983" x2="1.473" y2="-0.983" width="0.0508" layer="39"/>
<wire x1="1.473" y1="-0.983" x2="-1.473" y2="-0.983" width="0.0508" layer="39"/>
<wire x1="-1.473" y1="-0.983" x2="-1.473" y2="0.983" width="0.0508" layer="39"/>
<wire x1="-0.356" y1="0.432" x2="0.356" y2="0.432" width="0.1016" layer="51"/>
<wire x1="-0.356" y1="-0.419" x2="0.356" y2="-0.419" width="0.1016" layer="51"/>
<smd name="1" x="-0.85" y="0" dx="1.1" dy="1" layer="1"/>
<smd name="2" x="0.85" y="0" dx="1.1" dy="1" layer="1"/>
<text x="-0.635" y="0.635" size="1.27" layer="25">&gt;NAME</text>
<text x="-0.635" y="-1.905" size="1.27" layer="27">&gt;VALUE</text>
<rectangle x1="-0.8382" y1="-0.4699" x2="-0.3381" y2="0.4801" layer="51"/>
<rectangle x1="0.3302" y1="-0.4699" x2="0.8303" y2="0.4801" layer="51"/>
<rectangle x1="-0.1999" y1="-0.3" x2="0.1999" y2="0.3" layer="35"/>
</package>
<package name="C1812">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;</description>
<wire x1="-2.973" y1="1.983" x2="2.973" y2="1.983" width="0.0508" layer="39"/>
<wire x1="2.973" y1="-1.983" x2="-2.973" y2="-1.983" width="0.0508" layer="39"/>
<wire x1="-2.973" y1="-1.983" x2="-2.973" y2="1.983" width="0.0508" layer="39"/>
<wire x1="-1.4732" y1="1.6002" x2="1.4732" y2="1.6002" width="0.1016" layer="51"/>
<wire x1="-1.4478" y1="-1.6002" x2="1.4732" y2="-1.6002" width="0.1016" layer="51"/>
<wire x1="2.973" y1="1.983" x2="2.973" y2="-1.983" width="0.0508" layer="39"/>
<smd name="1" x="-1.95" y="0" dx="1.9" dy="3.4" layer="1"/>
<smd name="2" x="1.95" y="0" dx="1.9" dy="3.4" layer="1"/>
<text x="-1.905" y="2.54" size="1.27" layer="25">&gt;NAME</text>
<text x="-1.905" y="-3.81" size="1.27" layer="27">&gt;VALUE</text>
<rectangle x1="-2.3876" y1="-1.651" x2="-1.4376" y2="1.649" layer="51"/>
<rectangle x1="1.4478" y1="-1.651" x2="2.3978" y2="1.649" layer="51"/>
<rectangle x1="-0.3" y1="-0.4001" x2="0.3" y2="0.4001" layer="35"/>
</package>
<package name="C1825">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;</description>
<wire x1="-2.973" y1="3.483" x2="2.973" y2="3.483" width="0.0508" layer="39"/>
<wire x1="2.973" y1="-3.483" x2="-2.973" y2="-3.483" width="0.0508" layer="39"/>
<wire x1="-2.973" y1="-3.483" x2="-2.973" y2="3.483" width="0.0508" layer="39"/>
<wire x1="-1.4986" y1="3.2766" x2="1.4732" y2="3.2766" width="0.1016" layer="51"/>
<wire x1="-1.4732" y1="-3.2766" x2="1.4986" y2="-3.2766" width="0.1016" layer="51"/>
<wire x1="2.973" y1="3.483" x2="2.973" y2="-3.483" width="0.0508" layer="39"/>
<smd name="1" x="-1.95" y="0" dx="1.9" dy="6.8" layer="1"/>
<smd name="2" x="1.95" y="0" dx="1.9" dy="6.8" layer="1"/>
<text x="-1.905" y="3.81" size="1.27" layer="25">&gt;NAME</text>
<text x="-1.905" y="-5.08" size="1.27" layer="27">&gt;VALUE</text>
<rectangle x1="-2.413" y1="-3.3528" x2="-1.463" y2="3.3472" layer="51"/>
<rectangle x1="1.4478" y1="-3.3528" x2="2.3978" y2="3.3472" layer="51"/>
<rectangle x1="-0.7" y1="-0.7" x2="0.7" y2="0.7" layer="35"/>
</package>
<package name="C2012">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;</description>
<wire x1="-1.973" y1="0.983" x2="1.973" y2="0.983" width="0.0508" layer="39"/>
<wire x1="1.973" y1="0.983" x2="1.973" y2="-0.983" width="0.0508" layer="39"/>
<wire x1="1.973" y1="-0.983" x2="-1.973" y2="-0.983" width="0.0508" layer="39"/>
<wire x1="-1.973" y1="-0.983" x2="-1.973" y2="0.983" width="0.0508" layer="39"/>
<wire x1="-0.381" y1="0.66" x2="0.381" y2="0.66" width="0.1016" layer="51"/>
<wire x1="-0.356" y1="-0.66" x2="0.381" y2="-0.66" width="0.1016" layer="51"/>
<smd name="1" x="-0.85" y="0" dx="1.3" dy="1.5" layer="1"/>
<smd name="2" x="0.85" y="0" dx="1.3" dy="1.5" layer="1"/>
<text x="-1.27" y="1.27" size="1.27" layer="25">&gt;NAME</text>
<text x="-1.27" y="-2.54" size="1.27" layer="27">&gt;VALUE</text>
<rectangle x1="-1.0922" y1="-0.7239" x2="-0.3421" y2="0.7262" layer="51"/>
<rectangle x1="0.3556" y1="-0.7239" x2="1.1057" y2="0.7262" layer="51"/>
<rectangle x1="-0.1001" y1="-0.4001" x2="0.1001" y2="0.4001" layer="35"/>
</package>
<package name="C3216">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;</description>
<wire x1="-2.473" y1="0.983" x2="2.473" y2="0.983" width="0.0508" layer="39"/>
<wire x1="2.473" y1="-0.983" x2="-2.473" y2="-0.983" width="0.0508" layer="39"/>
<wire x1="-2.473" y1="-0.983" x2="-2.473" y2="0.983" width="0.0508" layer="39"/>
<wire x1="2.473" y1="0.983" x2="2.473" y2="-0.983" width="0.0508" layer="39"/>
<wire x1="-0.965" y1="0.787" x2="0.965" y2="0.787" width="0.1016" layer="51"/>
<wire x1="-0.965" y1="-0.787" x2="0.965" y2="-0.787" width="0.1016" layer="51"/>
<smd name="1" x="-1.4" y="0" dx="1.6" dy="1.8" layer="1"/>
<smd name="2" x="1.4" y="0" dx="1.6" dy="1.8" layer="1"/>
<text x="-1.27" y="1.27" size="1.27" layer="25">&gt;NAME</text>
<text x="-1.27" y="-2.54" size="1.27" layer="27">&gt;VALUE</text>
<rectangle x1="-1.7018" y1="-0.8509" x2="-0.9517" y2="0.8491" layer="51"/>
<rectangle x1="0.9517" y1="-0.8491" x2="1.7018" y2="0.8509" layer="51"/>
<rectangle x1="-0.3" y1="-0.5001" x2="0.3" y2="0.5001" layer="35"/>
</package>
<package name="C3225">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;</description>
<wire x1="-2.473" y1="1.483" x2="2.473" y2="1.483" width="0.0508" layer="39"/>
<wire x1="2.473" y1="-1.483" x2="-2.473" y2="-1.483" width="0.0508" layer="39"/>
<wire x1="-2.473" y1="-1.483" x2="-2.473" y2="1.483" width="0.0508" layer="39"/>
<wire x1="-0.9652" y1="1.2446" x2="0.9652" y2="1.2446" width="0.1016" layer="51"/>
<wire x1="-0.9652" y1="-1.2446" x2="0.9652" y2="-1.2446" width="0.1016" layer="51"/>
<wire x1="2.473" y1="1.483" x2="2.473" y2="-1.483" width="0.0508" layer="39"/>
<smd name="1" x="-1.4" y="0" dx="1.6" dy="2.7" layer="1"/>
<smd name="2" x="1.4" y="0" dx="1.6" dy="2.7" layer="1"/>
<text x="-1.905" y="1.905" size="1.27" layer="25">&gt;NAME</text>
<text x="-1.905" y="-3.175" size="1.27" layer="27">&gt;VALUE</text>
<rectangle x1="-1.7018" y1="-1.2954" x2="-0.9517" y2="1.3045" layer="51"/>
<rectangle x1="0.9517" y1="-1.3045" x2="1.7018" y2="1.2954" layer="51"/>
<rectangle x1="-0.1999" y1="-0.5001" x2="0.1999" y2="0.5001" layer="35"/>
</package>
<package name="C4532">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;</description>
<wire x1="-2.973" y1="1.983" x2="2.973" y2="1.983" width="0.0508" layer="39"/>
<wire x1="2.973" y1="-1.983" x2="-2.973" y2="-1.983" width="0.0508" layer="39"/>
<wire x1="-2.973" y1="-1.983" x2="-2.973" y2="1.983" width="0.0508" layer="39"/>
<wire x1="-1.4732" y1="1.6002" x2="1.4732" y2="1.6002" width="0.1016" layer="51"/>
<wire x1="-1.4478" y1="-1.6002" x2="1.4732" y2="-1.6002" width="0.1016" layer="51"/>
<wire x1="2.973" y1="1.983" x2="2.973" y2="-1.983" width="0.0508" layer="39"/>
<smd name="1" x="-1.95" y="0" dx="1.9" dy="3.4" layer="1"/>
<smd name="2" x="1.95" y="0" dx="1.9" dy="3.4" layer="1"/>
<text x="-1.905" y="2.54" size="1.27" layer="25">&gt;NAME</text>
<text x="-1.905" y="-3.81" size="1.27" layer="27">&gt;VALUE</text>
<rectangle x1="-2.3876" y1="-1.651" x2="-1.4376" y2="1.649" layer="51"/>
<rectangle x1="1.4478" y1="-1.651" x2="2.3978" y2="1.649" layer="51"/>
<rectangle x1="-0.4001" y1="-0.7" x2="0.4001" y2="0.7" layer="35"/>
</package>
<package name="C4564">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;</description>
<wire x1="-2.973" y1="3.483" x2="2.973" y2="3.483" width="0.0508" layer="39"/>
<wire x1="2.973" y1="-3.483" x2="-2.973" y2="-3.483" width="0.0508" layer="39"/>
<wire x1="-2.973" y1="-3.483" x2="-2.973" y2="3.483" width="0.0508" layer="39"/>
<wire x1="-1.4986" y1="3.2766" x2="1.4732" y2="3.2766" width="0.1016" layer="51"/>
<wire x1="-1.4732" y1="-3.2766" x2="1.4986" y2="-3.2766" width="0.1016" layer="51"/>
<wire x1="2.973" y1="3.483" x2="2.973" y2="-3.483" width="0.0508" layer="39"/>
<smd name="1" x="-1.95" y="0" dx="1.9" dy="6.8" layer="1"/>
<smd name="2" x="1.95" y="0" dx="1.9" dy="6.8" layer="1"/>
<text x="-1.905" y="3.81" size="1.27" layer="25">&gt;NAME</text>
<text x="-1.905" y="-5.08" size="1.27" layer="27">&gt;VALUE</text>
<rectangle x1="-2.413" y1="-3.3528" x2="-1.463" y2="3.3472" layer="51"/>
<rectangle x1="1.4478" y1="-3.3528" x2="2.3978" y2="3.3472" layer="51"/>
<rectangle x1="-0.5001" y1="-1" x2="0.5001" y2="1" layer="35"/>
</package>
<package name="C025-024X044">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;&lt;p&gt;
grid 2.5 mm, outline 2.4 x 4.4 mm</description>
<wire x1="-2.159" y1="-0.635" x2="-2.159" y2="0.635" width="0.1524" layer="21"/>
<wire x1="-2.159" y1="0.635" x2="-1.651" y2="1.143" width="0.1524" layer="21" curve="-90"/>
<wire x1="-2.159" y1="-0.635" x2="-1.651" y2="-1.143" width="0.1524" layer="21" curve="90"/>
<wire x1="1.651" y1="1.143" x2="-1.651" y2="1.143" width="0.1524" layer="21"/>
<wire x1="2.159" y1="-0.635" x2="2.159" y2="0.635" width="0.1524" layer="21"/>
<wire x1="1.651" y1="-1.143" x2="-1.651" y2="-1.143" width="0.1524" layer="21"/>
<wire x1="1.651" y1="1.143" x2="2.159" y2="0.635" width="0.1524" layer="21" curve="-90"/>
<wire x1="1.651" y1="-1.143" x2="2.159" y2="-0.635" width="0.1524" layer="21" curve="90"/>
<wire x1="-0.3048" y1="0.762" x2="-0.3048" y2="-0.762" width="0.3048" layer="21"/>
<wire x1="0.3302" y1="0.762" x2="0.3302" y2="-0.762" width="0.3048" layer="21"/>
<wire x1="1.27" y1="0" x2="0.3302" y2="0" width="0.1524" layer="51"/>
<wire x1="-1.27" y1="0" x2="-0.3048" y2="0" width="0.1524" layer="51"/>
<pad name="1" x="-1.27" y="0" drill="0.8128" shape="octagon"/>
<pad name="2" x="1.27" y="0" drill="0.8128" shape="octagon"/>
<text x="-1.778" y="1.397" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-1.778" y="-2.667" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
</package>
<package name="C025-025X050">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;&lt;p&gt;
grid 2.5 mm, outline 2.5 x 5 mm</description>
<wire x1="-2.159" y1="1.27" x2="2.159" y2="1.27" width="0.1524" layer="21"/>
<wire x1="2.159" y1="-1.27" x2="-2.159" y2="-1.27" width="0.1524" layer="21"/>
<wire x1="2.413" y1="1.016" x2="2.413" y2="-1.016" width="0.1524" layer="21"/>
<wire x1="-2.413" y1="1.016" x2="-2.413" y2="-1.016" width="0.1524" layer="21"/>
<wire x1="2.159" y1="1.27" x2="2.413" y2="1.016" width="0.1524" layer="21" curve="-90"/>
<wire x1="-2.413" y1="1.016" x2="-2.159" y2="1.27" width="0.1524" layer="21" curve="-90"/>
<wire x1="2.159" y1="-1.27" x2="2.413" y2="-1.016" width="0.1524" layer="21" curve="90"/>
<wire x1="-2.413" y1="-1.016" x2="-2.159" y2="-1.27" width="0.1524" layer="21" curve="90"/>
<wire x1="0.762" y1="0" x2="0.381" y2="0" width="0.1524" layer="51"/>
<wire x1="0.381" y1="0" x2="0.254" y2="0" width="0.1524" layer="21"/>
<wire x1="0.254" y1="0" x2="0.254" y2="0.762" width="0.254" layer="21"/>
<wire x1="0.254" y1="0" x2="0.254" y2="-0.762" width="0.254" layer="21"/>
<wire x1="-0.254" y1="0.762" x2="-0.254" y2="0" width="0.254" layer="21"/>
<wire x1="-0.254" y1="0" x2="-0.254" y2="-0.762" width="0.254" layer="21"/>
<wire x1="-0.254" y1="0" x2="-0.381" y2="0" width="0.1524" layer="21"/>
<wire x1="-0.381" y1="0" x2="-0.762" y2="0" width="0.1524" layer="51"/>
<pad name="1" x="-1.27" y="0" drill="0.8128" shape="octagon"/>
<pad name="2" x="1.27" y="0" drill="0.8128" shape="octagon"/>
<text x="-2.286" y="1.524" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-2.286" y="-2.794" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
</package>
<package name="C025-030X050">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;&lt;p&gt;
grid 2.5 mm, outline 3 x 5 mm</description>
<wire x1="-2.159" y1="1.524" x2="2.159" y2="1.524" width="0.1524" layer="21"/>
<wire x1="2.159" y1="-1.524" x2="-2.159" y2="-1.524" width="0.1524" layer="21"/>
<wire x1="2.413" y1="1.27" x2="2.413" y2="-1.27" width="0.1524" layer="21"/>
<wire x1="-2.413" y1="1.27" x2="-2.413" y2="-1.27" width="0.1524" layer="21"/>
<wire x1="2.159" y1="1.524" x2="2.413" y2="1.27" width="0.1524" layer="21" curve="-90"/>
<wire x1="-2.413" y1="1.27" x2="-2.159" y2="1.524" width="0.1524" layer="21" curve="-90"/>
<wire x1="2.159" y1="-1.524" x2="2.413" y2="-1.27" width="0.1524" layer="21" curve="90"/>
<wire x1="-2.413" y1="-1.27" x2="-2.159" y2="-1.524" width="0.1524" layer="21" curve="90"/>
<wire x1="0.762" y1="0" x2="0.381" y2="0" width="0.1524" layer="51"/>
<wire x1="0.381" y1="0" x2="0.254" y2="0" width="0.1524" layer="21"/>
<wire x1="0.254" y1="0" x2="0.254" y2="0.762" width="0.254" layer="21"/>
<wire x1="0.254" y1="0" x2="0.254" y2="-0.762" width="0.254" layer="21"/>
<wire x1="-0.254" y1="0.762" x2="-0.254" y2="0" width="0.254" layer="21"/>
<wire x1="-0.254" y1="0" x2="-0.254" y2="-0.762" width="0.254" layer="21"/>
<wire x1="-0.254" y1="0" x2="-0.381" y2="0" width="0.1524" layer="21"/>
<wire x1="-0.381" y1="0" x2="-0.762" y2="0" width="0.1524" layer="51"/>
<pad name="1" x="-1.27" y="0" drill="0.8128" shape="octagon"/>
<pad name="2" x="1.27" y="0" drill="0.8128" shape="octagon"/>
<text x="-2.286" y="1.905" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-2.286" y="-3.048" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
</package>
<package name="C025-040X050">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;&lt;p&gt;
grid 2.5 mm, outline 4 x 5 mm</description>
<wire x1="-2.159" y1="1.905" x2="2.159" y2="1.905" width="0.1524" layer="21"/>
<wire x1="2.159" y1="-1.905" x2="-2.159" y2="-1.905" width="0.1524" layer="21"/>
<wire x1="2.413" y1="1.651" x2="2.413" y2="-1.651" width="0.1524" layer="21"/>
<wire x1="-2.413" y1="1.651" x2="-2.413" y2="-1.651" width="0.1524" layer="21"/>
<wire x1="2.159" y1="1.905" x2="2.413" y2="1.651" width="0.1524" layer="21" curve="-90"/>
<wire x1="-2.413" y1="1.651" x2="-2.159" y2="1.905" width="0.1524" layer="21" curve="-90"/>
<wire x1="2.159" y1="-1.905" x2="2.413" y2="-1.651" width="0.1524" layer="21" curve="90"/>
<wire x1="-2.413" y1="-1.651" x2="-2.159" y2="-1.905" width="0.1524" layer="21" curve="90"/>
<wire x1="0.762" y1="0" x2="0.381" y2="0" width="0.1524" layer="51"/>
<wire x1="0.381" y1="0" x2="0.254" y2="0" width="0.1524" layer="21"/>
<wire x1="0.254" y1="0" x2="0.254" y2="0.762" width="0.254" layer="21"/>
<wire x1="0.254" y1="0" x2="0.254" y2="-0.762" width="0.254" layer="21"/>
<wire x1="-0.254" y1="0.762" x2="-0.254" y2="0" width="0.254" layer="21"/>
<wire x1="-0.254" y1="0" x2="-0.254" y2="-0.762" width="0.254" layer="21"/>
<wire x1="-0.254" y1="0" x2="-0.381" y2="0" width="0.1524" layer="21"/>
<wire x1="-0.381" y1="0" x2="-0.762" y2="0" width="0.1524" layer="51"/>
<pad name="1" x="-1.27" y="0" drill="0.8128" shape="octagon"/>
<pad name="2" x="1.27" y="0" drill="0.8128" shape="octagon"/>
<text x="-2.286" y="2.159" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-2.286" y="-3.429" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
</package>
<package name="C025-050X050">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;&lt;p&gt;
grid 2.5 mm, outline 5 x 5 mm</description>
<wire x1="-2.159" y1="2.286" x2="2.159" y2="2.286" width="0.1524" layer="21"/>
<wire x1="2.159" y1="-2.286" x2="-2.159" y2="-2.286" width="0.1524" layer="21"/>
<wire x1="2.413" y1="2.032" x2="2.413" y2="-2.032" width="0.1524" layer="21"/>
<wire x1="-2.413" y1="2.032" x2="-2.413" y2="-2.032" width="0.1524" layer="21"/>
<wire x1="2.159" y1="2.286" x2="2.413" y2="2.032" width="0.1524" layer="21" curve="-90"/>
<wire x1="-2.413" y1="2.032" x2="-2.159" y2="2.286" width="0.1524" layer="21" curve="-90"/>
<wire x1="2.159" y1="-2.286" x2="2.413" y2="-2.032" width="0.1524" layer="21" curve="90"/>
<wire x1="-2.413" y1="-2.032" x2="-2.159" y2="-2.286" width="0.1524" layer="21" curve="90"/>
<wire x1="0.762" y1="0" x2="0.381" y2="0" width="0.1524" layer="51"/>
<wire x1="0.381" y1="0" x2="0.254" y2="0" width="0.1524" layer="21"/>
<wire x1="0.254" y1="0" x2="0.254" y2="0.762" width="0.254" layer="21"/>
<wire x1="0.254" y1="0" x2="0.254" y2="-0.762" width="0.254" layer="21"/>
<wire x1="-0.254" y1="0.762" x2="-0.254" y2="0" width="0.254" layer="21"/>
<wire x1="-0.254" y1="0" x2="-0.254" y2="-0.762" width="0.254" layer="21"/>
<wire x1="-0.254" y1="0" x2="-0.381" y2="0" width="0.1524" layer="21"/>
<wire x1="-0.381" y1="0" x2="-0.762" y2="0" width="0.1524" layer="51"/>
<pad name="1" x="-1.27" y="0" drill="0.8128" shape="octagon"/>
<pad name="2" x="1.27" y="0" drill="0.8128" shape="octagon"/>
<text x="-2.286" y="2.54" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-2.286" y="-3.81" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
</package>
<package name="C025-060X050">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;&lt;p&gt;
grid 2.5 mm, outline 6 x 5 mm</description>
<wire x1="-2.159" y1="2.794" x2="2.159" y2="2.794" width="0.1524" layer="21"/>
<wire x1="2.159" y1="-2.794" x2="-2.159" y2="-2.794" width="0.1524" layer="21"/>
<wire x1="2.413" y1="2.54" x2="2.413" y2="-2.54" width="0.1524" layer="21"/>
<wire x1="-2.413" y1="2.54" x2="-2.413" y2="-2.54" width="0.1524" layer="21"/>
<wire x1="2.159" y1="2.794" x2="2.413" y2="2.54" width="0.1524" layer="21" curve="-90"/>
<wire x1="-2.413" y1="2.54" x2="-2.159" y2="2.794" width="0.1524" layer="21" curve="-90"/>
<wire x1="2.159" y1="-2.794" x2="2.413" y2="-2.54" width="0.1524" layer="21" curve="90"/>
<wire x1="-2.413" y1="-2.54" x2="-2.159" y2="-2.794" width="0.1524" layer="21" curve="90"/>
<wire x1="0.762" y1="0" x2="0.381" y2="0" width="0.1524" layer="51"/>
<wire x1="0.381" y1="0" x2="0.254" y2="0" width="0.1524" layer="21"/>
<wire x1="0.254" y1="0" x2="0.254" y2="0.762" width="0.254" layer="21"/>
<wire x1="0.254" y1="0" x2="0.254" y2="-0.762" width="0.254" layer="21"/>
<wire x1="-0.254" y1="0.762" x2="-0.254" y2="0" width="0.254" layer="21"/>
<wire x1="-0.254" y1="0" x2="-0.254" y2="-0.762" width="0.254" layer="21"/>
<wire x1="-0.254" y1="0" x2="-0.381" y2="0" width="0.1524" layer="21"/>
<wire x1="-0.381" y1="0" x2="-0.762" y2="0" width="0.1524" layer="51"/>
<pad name="1" x="-1.27" y="0" drill="0.8128" shape="octagon"/>
<pad name="2" x="1.27" y="0" drill="0.8128" shape="octagon"/>
<text x="-2.286" y="3.048" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-2.032" y="-2.413" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
</package>
<package name="C025_050-024X070">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;&lt;p&gt;
grid 2.5 mm + 5 mm, outline 2.4 x 7 mm</description>
<wire x1="-2.159" y1="-0.635" x2="-2.159" y2="0.635" width="0.1524" layer="51"/>
<wire x1="-2.159" y1="0.635" x2="-1.651" y2="1.143" width="0.1524" layer="21" curve="-90"/>
<wire x1="-2.159" y1="-0.635" x2="-1.651" y2="-1.143" width="0.1524" layer="21" curve="90"/>
<wire x1="1.651" y1="1.143" x2="-1.651" y2="1.143" width="0.1524" layer="21"/>
<wire x1="2.159" y1="-0.635" x2="2.159" y2="0.635" width="0.1524" layer="51"/>
<wire x1="1.651" y1="-1.143" x2="-1.651" y2="-1.143" width="0.1524" layer="21"/>
<wire x1="1.651" y1="1.143" x2="2.159" y2="0.635" width="0.1524" layer="21" curve="-90"/>
<wire x1="-4.191" y1="-1.143" x2="-3.9624" y2="-1.143" width="0.1524" layer="21"/>
<wire x1="-4.191" y1="1.143" x2="-3.9624" y2="1.143" width="0.1524" layer="21"/>
<wire x1="-4.699" y1="-0.635" x2="-4.191" y2="-1.143" width="0.1524" layer="21" curve="90"/>
<wire x1="1.651" y1="-1.143" x2="2.159" y2="-0.635" width="0.1524" layer="21" curve="90"/>
<wire x1="-4.699" y1="0.635" x2="-4.191" y2="1.143" width="0.1524" layer="21" curve="-90"/>
<wire x1="-4.699" y1="-0.635" x2="-4.699" y2="0.635" width="0.1524" layer="21"/>
<wire x1="-3.429" y1="1.143" x2="-2.5654" y2="1.143" width="0.1524" layer="21"/>
<wire x1="-3.429" y1="-1.143" x2="-2.5654" y2="-1.143" width="0.1524" layer="21"/>
<wire x1="-0.3048" y1="0.762" x2="-0.3048" y2="-0.762" width="0.3048" layer="21"/>
<wire x1="0.3302" y1="0.762" x2="0.3302" y2="-0.762" width="0.3048" layer="21"/>
<wire x1="1.27" y1="0" x2="0.3302" y2="0" width="0.1524" layer="51"/>
<wire x1="-1.27" y1="0" x2="-0.3048" y2="0" width="0.1524" layer="51"/>
<pad name="1" x="-3.81" y="0" drill="0.8128" shape="octagon"/>
<pad name="2" x="-1.27" y="0" drill="0.8128" shape="octagon"/>
<pad name="3" x="1.27" y="0" drill="0.8128" shape="octagon"/>
<text x="-3.81" y="1.397" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-3.81" y="-2.667" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
</package>
<package name="C025_050-025X075">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;&lt;p&gt;
grid 2.5 + 5 mm, outline 2.5 x 7.5 mm</description>
<wire x1="-2.159" y1="1.27" x2="2.159" y2="1.27" width="0.1524" layer="21"/>
<wire x1="2.159" y1="-1.27" x2="-2.159" y2="-1.27" width="0.1524" layer="21"/>
<wire x1="-2.413" y1="1.016" x2="-2.413" y2="-1.016" width="0.1524" layer="21"/>
<wire x1="2.159" y1="1.27" x2="2.413" y2="1.016" width="0.1524" layer="21" curve="-90"/>
<wire x1="-2.413" y1="1.016" x2="-2.159" y2="1.27" width="0.1524" layer="21" curve="-90"/>
<wire x1="2.159" y1="-1.27" x2="2.413" y2="-1.016" width="0.1524" layer="21" curve="90"/>
<wire x1="-2.413" y1="-1.016" x2="-2.159" y2="-1.27" width="0.1524" layer="21" curve="90"/>
<wire x1="0.381" y1="0" x2="0.254" y2="0" width="0.1524" layer="21"/>
<wire x1="0.254" y1="0" x2="0.254" y2="0.762" width="0.254" layer="21"/>
<wire x1="0.254" y1="0" x2="0.254" y2="-0.762" width="0.254" layer="21"/>
<wire x1="-0.254" y1="0.762" x2="-0.254" y2="0" width="0.254" layer="21"/>
<wire x1="-0.254" y1="0" x2="-0.254" y2="-0.762" width="0.254" layer="21"/>
<wire x1="-0.254" y1="0" x2="-0.381" y2="0" width="0.1524" layer="21"/>
<wire x1="-0.381" y1="0" x2="-0.762" y2="0" width="0.1524" layer="51"/>
<wire x1="4.953" y1="1.016" x2="4.953" y2="-1.016" width="0.1524" layer="21"/>
<wire x1="4.699" y1="1.27" x2="4.953" y2="1.016" width="0.1524" layer="21" curve="-90"/>
<wire x1="4.699" y1="-1.27" x2="4.953" y2="-1.016" width="0.1524" layer="21" curve="90"/>
<wire x1="2.794" y1="1.27" x2="4.699" y2="1.27" width="0.1524" layer="21"/>
<wire x1="4.699" y1="-1.27" x2="2.794" y2="-1.27" width="0.1524" layer="21"/>
<wire x1="2.413" y1="1.016" x2="2.413" y2="0.762" width="0.1524" layer="21"/>
<wire x1="2.413" y1="-0.762" x2="2.413" y2="-1.016" width="0.1524" layer="21"/>
<wire x1="2.413" y1="0.254" x2="2.413" y2="-0.254" width="0.1524" layer="21"/>
<wire x1="1.778" y1="0" x2="2.286" y2="0" width="0.1524" layer="51"/>
<wire x1="2.286" y1="0" x2="2.794" y2="0" width="0.1524" layer="21"/>
<wire x1="2.794" y1="0" x2="3.302" y2="0" width="0.1524" layer="51"/>
<wire x1="0.762" y1="0" x2="0.381" y2="0" width="0.1524" layer="51"/>
<pad name="1" x="-1.27" y="0" drill="0.8128" shape="octagon"/>
<pad name="3" x="3.81" y="0" drill="0.8128" shape="octagon"/>
<pad name="2" x="1.27" y="0" drill="0.8128" shape="octagon"/>
<text x="-2.159" y="1.651" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-2.159" y="-2.794" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
</package>
<package name="C025_050-035X075">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;&lt;p&gt;
grid 2.5 + 5 mm, outline 3.5 x 7.5 mm</description>
<wire x1="-2.159" y1="1.778" x2="2.159" y2="1.778" width="0.1524" layer="21"/>
<wire x1="2.159" y1="-1.778" x2="-2.159" y2="-1.778" width="0.1524" layer="21"/>
<wire x1="-2.413" y1="1.524" x2="-2.413" y2="-1.524" width="0.1524" layer="21"/>
<wire x1="2.159" y1="1.778" x2="2.413" y2="1.524" width="0.1524" layer="21" curve="-90"/>
<wire x1="-2.413" y1="1.524" x2="-2.159" y2="1.778" width="0.1524" layer="21" curve="-90"/>
<wire x1="2.159" y1="-1.778" x2="2.413" y2="-1.524" width="0.1524" layer="21" curve="90"/>
<wire x1="-2.413" y1="-1.524" x2="-2.159" y2="-1.778" width="0.1524" layer="21" curve="90"/>
<wire x1="0.381" y1="0" x2="0.254" y2="0" width="0.1524" layer="21"/>
<wire x1="0.254" y1="0" x2="0.254" y2="0.762" width="0.254" layer="21"/>
<wire x1="0.254" y1="0" x2="0.254" y2="-0.762" width="0.254" layer="21"/>
<wire x1="-0.254" y1="0.762" x2="-0.254" y2="0" width="0.254" layer="21"/>
<wire x1="-0.254" y1="0" x2="-0.254" y2="-0.762" width="0.254" layer="21"/>
<wire x1="-0.254" y1="0" x2="-0.381" y2="0" width="0.1524" layer="21"/>
<wire x1="-0.381" y1="0" x2="-0.762" y2="0" width="0.1524" layer="51"/>
<wire x1="4.953" y1="1.524" x2="4.953" y2="-1.524" width="0.1524" layer="21"/>
<wire x1="4.699" y1="1.778" x2="4.953" y2="1.524" width="0.1524" layer="21" curve="-90"/>
<wire x1="4.699" y1="-1.778" x2="4.953" y2="-1.524" width="0.1524" layer="21" curve="90"/>
<wire x1="2.794" y1="1.778" x2="4.699" y2="1.778" width="0.1524" layer="21"/>
<wire x1="4.699" y1="-1.778" x2="2.794" y2="-1.778" width="0.1524" layer="21"/>
<wire x1="2.413" y1="1.524" x2="2.413" y2="1.016" width="0.1524" layer="21"/>
<wire x1="2.413" y1="-1.016" x2="2.413" y2="-1.524" width="0.1524" layer="21"/>
<wire x1="2.413" y1="0.508" x2="2.413" y2="-0.508" width="0.1524" layer="21"/>
<wire x1="0.381" y1="0" x2="0.762" y2="0" width="0.1524" layer="51"/>
<wire x1="2.286" y1="0" x2="2.794" y2="0" width="0.1524" layer="21"/>
<wire x1="2.794" y1="0" x2="3.302" y2="0" width="0.1524" layer="51"/>
<wire x1="2.286" y1="0" x2="1.778" y2="0" width="0.1524" layer="51"/>
<pad name="1" x="-1.27" y="0" drill="0.8128" shape="octagon"/>
<pad name="3" x="3.81" y="0" drill="0.8128" shape="octagon"/>
<pad name="2" x="1.27" y="0" drill="0.8128" shape="octagon"/>
<text x="-2.286" y="2.159" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-2.286" y="-3.302" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
</package>
<package name="C025_050-045X075">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;&lt;p&gt;
grid 2.5 + 5 mm, outline 4.5 x 7.5 mm</description>
<wire x1="-2.159" y1="2.286" x2="2.159" y2="2.286" width="0.1524" layer="21"/>
<wire x1="2.159" y1="-2.286" x2="-2.159" y2="-2.286" width="0.1524" layer="21"/>
<wire x1="-2.413" y1="2.032" x2="-2.413" y2="-2.032" width="0.1524" layer="21"/>
<wire x1="2.159" y1="2.286" x2="2.413" y2="2.032" width="0.1524" layer="21" curve="-90"/>
<wire x1="-2.413" y1="2.032" x2="-2.159" y2="2.286" width="0.1524" layer="21" curve="-90"/>
<wire x1="2.159" y1="-2.286" x2="2.413" y2="-2.032" width="0.1524" layer="21" curve="90"/>
<wire x1="-2.413" y1="-2.032" x2="-2.159" y2="-2.286" width="0.1524" layer="21" curve="90"/>
<wire x1="0.381" y1="0" x2="0.254" y2="0" width="0.1524" layer="21"/>
<wire x1="0.254" y1="0" x2="0.254" y2="0.762" width="0.254" layer="21"/>
<wire x1="0.254" y1="0" x2="0.254" y2="-0.762" width="0.254" layer="21"/>
<wire x1="-0.254" y1="0.762" x2="-0.254" y2="0" width="0.254" layer="21"/>
<wire x1="-0.254" y1="0" x2="-0.254" y2="-0.762" width="0.254" layer="21"/>
<wire x1="-0.254" y1="0" x2="-0.381" y2="0" width="0.1524" layer="21"/>
<wire x1="-0.381" y1="0" x2="-0.762" y2="0" width="0.1524" layer="51"/>
<wire x1="4.953" y1="2.032" x2="4.953" y2="-2.032" width="0.1524" layer="21"/>
<wire x1="4.699" y1="2.286" x2="4.953" y2="2.032" width="0.1524" layer="21" curve="-90"/>
<wire x1="4.699" y1="-2.286" x2="4.953" y2="-2.032" width="0.1524" layer="21" curve="90"/>
<wire x1="2.794" y1="2.286" x2="4.699" y2="2.286" width="0.1524" layer="21"/>
<wire x1="4.699" y1="-2.286" x2="2.794" y2="-2.286" width="0.1524" layer="21"/>
<wire x1="2.413" y1="2.032" x2="2.413" y2="1.397" width="0.1524" layer="21"/>
<wire x1="2.413" y1="-1.397" x2="2.413" y2="-2.032" width="0.1524" layer="21"/>
<wire x1="2.413" y1="0.762" x2="2.413" y2="-0.762" width="0.1524" layer="21"/>
<wire x1="2.286" y1="0" x2="2.794" y2="0" width="0.1524" layer="21"/>
<wire x1="2.794" y1="0" x2="3.302" y2="0" width="0.1524" layer="51"/>
<wire x1="0.381" y1="0" x2="0.762" y2="0" width="0.1524" layer="51"/>
<wire x1="2.286" y1="0" x2="1.778" y2="0" width="0.1524" layer="51"/>
<pad name="1" x="-1.27" y="0" drill="0.8128" shape="octagon"/>
<pad name="3" x="3.81" y="0" drill="0.8128" shape="octagon"/>
<pad name="2" x="1.27" y="0" drill="0.8128" shape="octagon"/>
<text x="-2.286" y="2.667" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-2.286" y="-3.81" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
</package>
<package name="C025_050-055X075">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;&lt;p&gt;
grid 2.5 + 5 mm, outline 5.5 x 7.5 mm</description>
<wire x1="-2.159" y1="2.794" x2="2.159" y2="2.794" width="0.1524" layer="21"/>
<wire x1="2.159" y1="-2.794" x2="-2.159" y2="-2.794" width="0.1524" layer="21"/>
<wire x1="-2.413" y1="2.54" x2="-2.413" y2="-2.54" width="0.1524" layer="21"/>
<wire x1="2.159" y1="2.794" x2="2.413" y2="2.54" width="0.1524" layer="21" curve="-90"/>
<wire x1="-2.413" y1="2.54" x2="-2.159" y2="2.794" width="0.1524" layer="21" curve="-90"/>
<wire x1="2.159" y1="-2.794" x2="2.413" y2="-2.54" width="0.1524" layer="21" curve="90"/>
<wire x1="-2.413" y1="-2.54" x2="-2.159" y2="-2.794" width="0.1524" layer="21" curve="90"/>
<wire x1="0.381" y1="0" x2="0.254" y2="0" width="0.1524" layer="21"/>
<wire x1="0.254" y1="0" x2="0.254" y2="0.762" width="0.254" layer="21"/>
<wire x1="0.254" y1="0" x2="0.254" y2="-0.762" width="0.254" layer="21"/>
<wire x1="-0.254" y1="0.762" x2="-0.254" y2="0" width="0.254" layer="21"/>
<wire x1="-0.254" y1="0" x2="-0.254" y2="-0.762" width="0.254" layer="21"/>
<wire x1="-0.254" y1="0" x2="-0.381" y2="0" width="0.1524" layer="21"/>
<wire x1="-0.381" y1="0" x2="-0.762" y2="0" width="0.1524" layer="51"/>
<wire x1="4.953" y1="2.54" x2="4.953" y2="-2.54" width="0.1524" layer="21"/>
<wire x1="4.699" y1="2.794" x2="4.953" y2="2.54" width="0.1524" layer="21" curve="-90"/>
<wire x1="4.699" y1="-2.794" x2="4.953" y2="-2.54" width="0.1524" layer="21" curve="90"/>
<wire x1="2.794" y1="2.794" x2="4.699" y2="2.794" width="0.1524" layer="21"/>
<wire x1="4.699" y1="-2.794" x2="2.794" y2="-2.794" width="0.1524" layer="21"/>
<wire x1="2.413" y1="2.54" x2="2.413" y2="2.032" width="0.1524" layer="21"/>
<wire x1="2.413" y1="-2.032" x2="2.413" y2="-2.54" width="0.1524" layer="21"/>
<wire x1="2.413" y1="0.762" x2="2.413" y2="-0.762" width="0.1524" layer="21"/>
<wire x1="1.778" y1="0" x2="2.286" y2="0" width="0.1524" layer="51"/>
<wire x1="2.286" y1="0" x2="2.794" y2="0" width="0.1524" layer="21"/>
<wire x1="2.794" y1="0" x2="3.302" y2="0" width="0.1524" layer="51"/>
<wire x1="0.381" y1="0" x2="0.762" y2="0" width="0.1524" layer="51"/>
<pad name="1" x="-1.27" y="0" drill="0.8128" shape="octagon"/>
<pad name="3" x="3.81" y="0" drill="0.8128" shape="octagon"/>
<pad name="2" x="1.27" y="0" drill="0.8128" shape="octagon"/>
<text x="-2.286" y="3.175" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-2.032" y="-2.286" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
</package>
<package name="C050-024X044">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;&lt;p&gt;
grid 5 mm, outline 2.4 x 4.4 mm</description>
<wire x1="-2.159" y1="-0.635" x2="-2.159" y2="0.635" width="0.1524" layer="51"/>
<wire x1="-2.159" y1="0.635" x2="-1.651" y2="1.143" width="0.1524" layer="21" curve="-90"/>
<wire x1="-2.159" y1="-0.635" x2="-1.651" y2="-1.143" width="0.1524" layer="21" curve="90"/>
<wire x1="1.651" y1="1.143" x2="-1.651" y2="1.143" width="0.1524" layer="21"/>
<wire x1="2.159" y1="-0.635" x2="2.159" y2="0.635" width="0.1524" layer="51"/>
<wire x1="1.651" y1="-1.143" x2="-1.651" y2="-1.143" width="0.1524" layer="21"/>
<wire x1="1.651" y1="1.143" x2="2.159" y2="0.635" width="0.1524" layer="21" curve="-90"/>
<wire x1="1.651" y1="-1.143" x2="2.159" y2="-0.635" width="0.1524" layer="21" curve="90"/>
<wire x1="-0.3048" y1="0.762" x2="-0.3048" y2="0" width="0.3048" layer="21"/>
<wire x1="-0.3048" y1="0" x2="-0.3048" y2="-0.762" width="0.3048" layer="21"/>
<wire x1="0.3302" y1="0.762" x2="0.3302" y2="0" width="0.3048" layer="21"/>
<wire x1="0.3302" y1="0" x2="0.3302" y2="-0.762" width="0.3048" layer="21"/>
<wire x1="1.27" y1="0" x2="0.3302" y2="0" width="0.1524" layer="21"/>
<wire x1="-1.27" y1="0" x2="-0.3048" y2="0" width="0.1524" layer="21"/>
<pad name="1" x="-2.54" y="0" drill="0.8128" shape="octagon"/>
<pad name="2" x="2.54" y="0" drill="0.8128" shape="octagon"/>
<text x="-2.159" y="1.397" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-2.159" y="-2.667" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
<rectangle x1="2.159" y1="-0.381" x2="2.54" y2="0.381" layer="51"/>
<rectangle x1="-2.54" y1="-0.381" x2="-2.159" y2="0.381" layer="51"/>
</package>
<package name="C050-025X075">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;&lt;p&gt;
grid 5 mm, outline 2.5 x 7.5 mm</description>
<wire x1="-0.3048" y1="0.635" x2="-0.3048" y2="0" width="0.3048" layer="21"/>
<wire x1="-0.3048" y1="0" x2="-0.3048" y2="-0.635" width="0.3048" layer="21"/>
<wire x1="-0.3048" y1="0" x2="-1.524" y2="0" width="0.1524" layer="21"/>
<wire x1="0.3302" y1="0.635" x2="0.3302" y2="0" width="0.3048" layer="21"/>
<wire x1="0.3302" y1="0" x2="0.3302" y2="-0.635" width="0.3048" layer="21"/>
<wire x1="0.3302" y1="0" x2="1.524" y2="0" width="0.1524" layer="21"/>
<wire x1="-3.683" y1="1.016" x2="-3.683" y2="-1.016" width="0.1524" layer="21"/>
<wire x1="-3.429" y1="-1.27" x2="3.429" y2="-1.27" width="0.1524" layer="21"/>
<wire x1="3.683" y1="-1.016" x2="3.683" y2="1.016" width="0.1524" layer="21"/>
<wire x1="3.429" y1="1.27" x2="-3.429" y2="1.27" width="0.1524" layer="21"/>
<wire x1="3.429" y1="1.27" x2="3.683" y2="1.016" width="0.1524" layer="21" curve="-90"/>
<wire x1="3.429" y1="-1.27" x2="3.683" y2="-1.016" width="0.1524" layer="21" curve="90"/>
<wire x1="-3.683" y1="-1.016" x2="-3.429" y2="-1.27" width="0.1524" layer="21" curve="90"/>
<wire x1="-3.683" y1="1.016" x2="-3.429" y2="1.27" width="0.1524" layer="21" curve="-90"/>
<pad name="1" x="-2.54" y="0" drill="0.8128" shape="octagon"/>
<pad name="2" x="2.54" y="0" drill="0.8128" shape="octagon"/>
<text x="-3.429" y="1.651" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-3.429" y="-2.794" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
</package>
<package name="C050-045X075">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;&lt;p&gt;
grid 5 mm, outline 4.5 x 7.5 mm</description>
<wire x1="-0.3048" y1="0.635" x2="-0.3048" y2="0" width="0.3048" layer="21"/>
<wire x1="-0.3048" y1="0" x2="-0.3048" y2="-0.635" width="0.3048" layer="21"/>
<wire x1="-0.3048" y1="0" x2="-1.524" y2="0" width="0.1524" layer="21"/>
<wire x1="0.3302" y1="0.635" x2="0.3302" y2="0" width="0.3048" layer="21"/>
<wire x1="0.3302" y1="0" x2="0.3302" y2="-0.635" width="0.3048" layer="21"/>
<wire x1="0.3302" y1="0" x2="1.524" y2="0" width="0.1524" layer="21"/>
<wire x1="-3.683" y1="2.032" x2="-3.683" y2="-2.032" width="0.1524" layer="21"/>
<wire x1="-3.429" y1="-2.286" x2="3.429" y2="-2.286" width="0.1524" layer="21"/>
<wire x1="3.683" y1="-2.032" x2="3.683" y2="2.032" width="0.1524" layer="21"/>
<wire x1="3.429" y1="2.286" x2="-3.429" y2="2.286" width="0.1524" layer="21"/>
<wire x1="3.429" y1="2.286" x2="3.683" y2="2.032" width="0.1524" layer="21" curve="-90"/>
<wire x1="3.429" y1="-2.286" x2="3.683" y2="-2.032" width="0.1524" layer="21" curve="90"/>
<wire x1="-3.683" y1="-2.032" x2="-3.429" y2="-2.286" width="0.1524" layer="21" curve="90"/>
<wire x1="-3.683" y1="2.032" x2="-3.429" y2="2.286" width="0.1524" layer="21" curve="-90"/>
<pad name="1" x="-2.54" y="0" drill="0.8128" shape="octagon"/>
<pad name="2" x="2.54" y="0" drill="0.8128" shape="octagon"/>
<text x="-3.556" y="2.667" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-3.556" y="-3.81" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
</package>
<package name="C050-030X075">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;&lt;p&gt;
grid 5 mm, outline 3 x 7.5 mm</description>
<wire x1="-0.3048" y1="0.635" x2="-0.3048" y2="0" width="0.3048" layer="21"/>
<wire x1="-0.3048" y1="0" x2="-0.3048" y2="-0.635" width="0.3048" layer="21"/>
<wire x1="-0.3048" y1="0" x2="-1.524" y2="0" width="0.1524" layer="21"/>
<wire x1="0.3302" y1="0.635" x2="0.3302" y2="0" width="0.3048" layer="21"/>
<wire x1="0.3302" y1="0" x2="0.3302" y2="-0.635" width="0.3048" layer="21"/>
<wire x1="0.3302" y1="0" x2="1.524" y2="0" width="0.1524" layer="21"/>
<wire x1="-3.683" y1="1.27" x2="-3.683" y2="-1.27" width="0.1524" layer="21"/>
<wire x1="-3.429" y1="-1.524" x2="3.429" y2="-1.524" width="0.1524" layer="21"/>
<wire x1="3.683" y1="-1.27" x2="3.683" y2="1.27" width="0.1524" layer="21"/>
<wire x1="3.429" y1="1.524" x2="-3.429" y2="1.524" width="0.1524" layer="21"/>
<wire x1="3.429" y1="1.524" x2="3.683" y2="1.27" width="0.1524" layer="21" curve="-90"/>
<wire x1="3.429" y1="-1.524" x2="3.683" y2="-1.27" width="0.1524" layer="21" curve="90"/>
<wire x1="-3.683" y1="-1.27" x2="-3.429" y2="-1.524" width="0.1524" layer="21" curve="90"/>
<wire x1="-3.683" y1="1.27" x2="-3.429" y2="1.524" width="0.1524" layer="21" curve="-90"/>
<pad name="1" x="-2.54" y="0" drill="0.8128" shape="octagon"/>
<pad name="2" x="2.54" y="0" drill="0.8128" shape="octagon"/>
<text x="-3.556" y="1.905" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-3.556" y="-3.048" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
</package>
<package name="C050-050X075">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;&lt;p&gt;
grid 5 mm, outline 5 x 7.5 mm</description>
<wire x1="-0.3048" y1="0.635" x2="-0.3048" y2="0" width="0.3048" layer="21"/>
<wire x1="-0.3048" y1="0" x2="-0.3048" y2="-0.635" width="0.3048" layer="21"/>
<wire x1="-0.3048" y1="0" x2="-1.524" y2="0" width="0.1524" layer="21"/>
<wire x1="0.3302" y1="0.635" x2="0.3302" y2="0" width="0.3048" layer="21"/>
<wire x1="0.3302" y1="0" x2="0.3302" y2="-0.635" width="0.3048" layer="21"/>
<wire x1="0.3302" y1="0" x2="1.524" y2="0" width="0.1524" layer="21"/>
<wire x1="-3.683" y1="2.286" x2="-3.683" y2="-2.286" width="0.1524" layer="21"/>
<wire x1="-3.429" y1="-2.54" x2="3.429" y2="-2.54" width="0.1524" layer="21"/>
<wire x1="3.683" y1="-2.286" x2="3.683" y2="2.286" width="0.1524" layer="21"/>
<wire x1="3.429" y1="2.54" x2="-3.429" y2="2.54" width="0.1524" layer="21"/>
<wire x1="3.429" y1="2.54" x2="3.683" y2="2.286" width="0.1524" layer="21" curve="-90"/>
<wire x1="3.429" y1="-2.54" x2="3.683" y2="-2.286" width="0.1524" layer="21" curve="90"/>
<wire x1="-3.683" y1="-2.286" x2="-3.429" y2="-2.54" width="0.1524" layer="21" curve="90"/>
<wire x1="-3.683" y1="2.286" x2="-3.429" y2="2.54" width="0.1524" layer="21" curve="-90"/>
<pad name="1" x="-2.54" y="0" drill="0.8128" shape="octagon"/>
<pad name="2" x="2.54" y="0" drill="0.8128" shape="octagon"/>
<text x="-3.429" y="2.921" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-3.175" y="-2.159" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
</package>
<package name="C050-055X075">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;&lt;p&gt;
grid 5 mm, outline 5.5 x 7.5 mm</description>
<wire x1="-0.3048" y1="0.635" x2="-0.3048" y2="0" width="0.3048" layer="21"/>
<wire x1="-0.3048" y1="0" x2="-0.3048" y2="-0.635" width="0.3048" layer="21"/>
<wire x1="-0.3048" y1="0" x2="-1.524" y2="0" width="0.1524" layer="21"/>
<wire x1="0.3302" y1="0.635" x2="0.3302" y2="0" width="0.3048" layer="21"/>
<wire x1="0.3302" y1="0" x2="0.3302" y2="-0.635" width="0.3048" layer="21"/>
<wire x1="0.3302" y1="0" x2="1.524" y2="0" width="0.1524" layer="21"/>
<wire x1="-3.683" y1="2.54" x2="-3.683" y2="-2.54" width="0.1524" layer="21"/>
<wire x1="-3.429" y1="-2.794" x2="3.429" y2="-2.794" width="0.1524" layer="21"/>
<wire x1="3.683" y1="-2.54" x2="3.683" y2="2.54" width="0.1524" layer="21"/>
<wire x1="3.429" y1="2.794" x2="-3.429" y2="2.794" width="0.1524" layer="21"/>
<wire x1="3.429" y1="2.794" x2="3.683" y2="2.54" width="0.1524" layer="21" curve="-90"/>
<wire x1="3.429" y1="-2.794" x2="3.683" y2="-2.54" width="0.1524" layer="21" curve="90"/>
<wire x1="-3.683" y1="-2.54" x2="-3.429" y2="-2.794" width="0.1524" layer="21" curve="90"/>
<wire x1="-3.683" y1="2.54" x2="-3.429" y2="2.794" width="0.1524" layer="21" curve="-90"/>
<pad name="1" x="-2.54" y="0" drill="0.8128" shape="octagon"/>
<pad name="2" x="2.54" y="0" drill="0.8128" shape="octagon"/>
<text x="-3.429" y="3.175" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-3.302" y="-2.286" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
</package>
<package name="C050-075X075">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;&lt;p&gt;
grid 5 mm, outline 7.5 x 7.5 mm</description>
<wire x1="-1.524" y1="0" x2="-0.4572" y2="0" width="0.1524" layer="21"/>
<wire x1="-0.4572" y1="0" x2="-0.4572" y2="0.762" width="0.4064" layer="21"/>
<wire x1="-0.4572" y1="0" x2="-0.4572" y2="-0.762" width="0.4064" layer="21"/>
<wire x1="0.4318" y1="0.762" x2="0.4318" y2="0" width="0.4064" layer="21"/>
<wire x1="0.4318" y1="0" x2="1.524" y2="0" width="0.1524" layer="21"/>
<wire x1="0.4318" y1="0" x2="0.4318" y2="-0.762" width="0.4064" layer="21"/>
<wire x1="-3.683" y1="3.429" x2="-3.683" y2="-3.429" width="0.1524" layer="21"/>
<wire x1="-3.429" y1="-3.683" x2="3.429" y2="-3.683" width="0.1524" layer="21"/>
<wire x1="3.683" y1="-3.429" x2="3.683" y2="3.429" width="0.1524" layer="21"/>
<wire x1="3.429" y1="3.683" x2="-3.429" y2="3.683" width="0.1524" layer="21"/>
<wire x1="3.429" y1="3.683" x2="3.683" y2="3.429" width="0.1524" layer="21" curve="-90"/>
<wire x1="3.429" y1="-3.683" x2="3.683" y2="-3.429" width="0.1524" layer="21" curve="90"/>
<wire x1="-3.683" y1="-3.429" x2="-3.429" y2="-3.683" width="0.1524" layer="21" curve="90"/>
<wire x1="-3.683" y1="3.429" x2="-3.429" y2="3.683" width="0.1524" layer="21" curve="-90"/>
<pad name="1" x="-2.54" y="0" drill="0.8128" shape="octagon"/>
<pad name="2" x="2.54" y="0" drill="0.8128" shape="octagon"/>
<text x="-3.429" y="4.064" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-3.175" y="-2.921" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
</package>
<package name="C050H075X075">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;&lt;p&gt;
Horizontal, grid 5 mm, outline 7.5 x 7.5 mm</description>
<wire x1="-3.683" y1="7.112" x2="-3.683" y2="0.508" width="0.1524" layer="21"/>
<wire x1="-3.683" y1="0.508" x2="-3.302" y2="0.508" width="0.1524" layer="21"/>
<wire x1="-3.302" y1="0.508" x2="-1.778" y2="0.508" width="0.1524" layer="51"/>
<wire x1="-1.778" y1="0.508" x2="1.778" y2="0.508" width="0.1524" layer="21"/>
<wire x1="1.778" y1="0.508" x2="3.302" y2="0.508" width="0.1524" layer="51"/>
<wire x1="3.302" y1="0.508" x2="3.683" y2="0.508" width="0.1524" layer="21"/>
<wire x1="3.683" y1="0.508" x2="3.683" y2="7.112" width="0.1524" layer="21"/>
<wire x1="3.175" y1="7.62" x2="-3.175" y2="7.62" width="0.1524" layer="21"/>
<wire x1="-0.3048" y1="2.413" x2="-0.3048" y2="1.778" width="0.3048" layer="21"/>
<wire x1="-0.3048" y1="1.778" x2="-0.3048" y2="1.143" width="0.3048" layer="21"/>
<wire x1="-0.3048" y1="1.778" x2="-1.651" y2="1.778" width="0.1524" layer="21"/>
<wire x1="0.3302" y1="2.413" x2="0.3302" y2="1.778" width="0.3048" layer="21"/>
<wire x1="0.3302" y1="1.778" x2="0.3302" y2="1.143" width="0.3048" layer="21"/>
<wire x1="0.3302" y1="1.778" x2="1.651" y2="1.778" width="0.1524" layer="21"/>
<wire x1="-3.683" y1="7.112" x2="-3.175" y2="7.62" width="0.1524" layer="21" curve="-90"/>
<wire x1="3.175" y1="7.62" x2="3.683" y2="7.112" width="0.1524" layer="21" curve="-90"/>
<wire x1="-2.54" y1="0" x2="-2.54" y2="0.254" width="0.508" layer="51"/>
<wire x1="2.54" y1="0" x2="2.54" y2="0.254" width="0.508" layer="51"/>
<pad name="1" x="-2.54" y="0" drill="0.8128" shape="octagon"/>
<pad name="2" x="2.54" y="0" drill="0.8128" shape="octagon"/>
<text x="-3.302" y="8.001" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-3.175" y="3.175" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
<rectangle x1="-2.794" y1="0.127" x2="-2.286" y2="0.508" layer="51"/>
<rectangle x1="2.286" y1="0.127" x2="2.794" y2="0.508" layer="51"/>
</package>
<package name="C075-032X103">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;&lt;p&gt;
grid 7.5 mm, outline 3.2 x 10.3 mm</description>
<wire x1="4.826" y1="1.524" x2="-4.826" y2="1.524" width="0.1524" layer="21"/>
<wire x1="-5.08" y1="1.27" x2="-5.08" y2="-1.27" width="0.1524" layer="21"/>
<wire x1="-4.826" y1="-1.524" x2="4.826" y2="-1.524" width="0.1524" layer="21"/>
<wire x1="5.08" y1="-1.27" x2="5.08" y2="1.27" width="0.1524" layer="21"/>
<wire x1="4.826" y1="1.524" x2="5.08" y2="1.27" width="0.1524" layer="21" curve="-90"/>
<wire x1="4.826" y1="-1.524" x2="5.08" y2="-1.27" width="0.1524" layer="21" curve="90"/>
<wire x1="-5.08" y1="-1.27" x2="-4.826" y2="-1.524" width="0.1524" layer="21" curve="90"/>
<wire x1="-5.08" y1="1.27" x2="-4.826" y2="1.524" width="0.1524" layer="21" curve="-90"/>
<wire x1="0.508" y1="0" x2="2.54" y2="0" width="0.1524" layer="21"/>
<wire x1="-2.54" y1="0" x2="-0.508" y2="0" width="0.1524" layer="21"/>
<wire x1="-0.508" y1="0.889" x2="-0.508" y2="0" width="0.4064" layer="21"/>
<wire x1="-0.508" y1="0" x2="-0.508" y2="-0.889" width="0.4064" layer="21"/>
<wire x1="0.508" y1="0.889" x2="0.508" y2="0" width="0.4064" layer="21"/>
<wire x1="0.508" y1="0" x2="0.508" y2="-0.889" width="0.4064" layer="21"/>
<pad name="1" x="-3.81" y="0" drill="0.9144" shape="octagon"/>
<pad name="2" x="3.81" y="0" drill="0.9144" shape="octagon"/>
<text x="-4.826" y="1.905" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-4.826" y="-3.048" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
</package>
<package name="C075-042X103">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;&lt;p&gt;
grid 7.5 mm, outline 4.2 x 10.3 mm</description>
<wire x1="4.826" y1="2.032" x2="-4.826" y2="2.032" width="0.1524" layer="21"/>
<wire x1="-5.08" y1="1.778" x2="-5.08" y2="-1.778" width="0.1524" layer="21"/>
<wire x1="-4.826" y1="-2.032" x2="4.826" y2="-2.032" width="0.1524" layer="21"/>
<wire x1="5.08" y1="-1.778" x2="5.08" y2="1.778" width="0.1524" layer="21"/>
<wire x1="4.826" y1="2.032" x2="5.08" y2="1.778" width="0.1524" layer="21" curve="-90"/>
<wire x1="4.826" y1="-2.032" x2="5.08" y2="-1.778" width="0.1524" layer="21" curve="90"/>
<wire x1="-5.08" y1="-1.778" x2="-4.826" y2="-2.032" width="0.1524" layer="21" curve="90"/>
<wire x1="-5.08" y1="1.778" x2="-4.826" y2="2.032" width="0.1524" layer="21" curve="-90"/>
<wire x1="-1.27" y1="0" x2="2.667" y2="0" width="0.1524" layer="21"/>
<wire x1="-2.667" y1="0" x2="-2.159" y2="0" width="0.1524" layer="21"/>
<wire x1="-2.159" y1="1.27" x2="-2.159" y2="0" width="0.4064" layer="21"/>
<wire x1="-2.159" y1="0" x2="-2.159" y2="-1.27" width="0.4064" layer="21"/>
<wire x1="-1.27" y1="1.27" x2="-1.27" y2="0" width="0.4064" layer="21"/>
<wire x1="-1.27" y1="0" x2="-1.27" y2="-1.27" width="0.4064" layer="21"/>
<pad name="1" x="-3.81" y="0" drill="0.9144" shape="octagon"/>
<pad name="2" x="3.81" y="0" drill="0.9144" shape="octagon"/>
<text x="-4.699" y="2.413" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-0.635" y="-1.651" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
</package>
<package name="C075-052X106">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;&lt;p&gt;
grid 7.5 mm, outline 5.2 x 10.6 mm</description>
<wire x1="4.953" y1="2.54" x2="-4.953" y2="2.54" width="0.1524" layer="21"/>
<wire x1="-5.207" y1="2.286" x2="-5.207" y2="-2.286" width="0.1524" layer="21"/>
<wire x1="-4.953" y1="-2.54" x2="4.953" y2="-2.54" width="0.1524" layer="21"/>
<wire x1="5.207" y1="-2.286" x2="5.207" y2="2.286" width="0.1524" layer="21"/>
<wire x1="4.953" y1="2.54" x2="5.207" y2="2.286" width="0.1524" layer="21" curve="-90"/>
<wire x1="4.953" y1="-2.54" x2="5.207" y2="-2.286" width="0.1524" layer="21" curve="90"/>
<wire x1="-5.207" y1="-2.286" x2="-4.953" y2="-2.54" width="0.1524" layer="21" curve="90"/>
<wire x1="-5.207" y1="2.286" x2="-4.953" y2="2.54" width="0.1524" layer="21" curve="-90"/>
<wire x1="-1.27" y1="0" x2="2.667" y2="0" width="0.1524" layer="21"/>
<wire x1="-2.667" y1="0" x2="-2.159" y2="0" width="0.1524" layer="21"/>
<wire x1="-2.159" y1="1.27" x2="-2.159" y2="0" width="0.4064" layer="21"/>
<wire x1="-2.159" y1="0" x2="-2.159" y2="-1.27" width="0.4064" layer="21"/>
<wire x1="-1.27" y1="1.27" x2="-1.27" y2="0" width="0.4064" layer="21"/>
<wire x1="-1.27" y1="0" x2="-1.27" y2="-1.27" width="0.4064" layer="21"/>
<pad name="1" x="-3.81" y="0" drill="0.9144" shape="octagon"/>
<pad name="2" x="3.81" y="0" drill="0.9144" shape="octagon"/>
<text x="-4.826" y="2.921" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-0.635" y="-2.032" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
</package>
<package name="C102-043X133">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;&lt;p&gt;
grid 10.2 mm, outline 4.3 x 13.3 mm</description>
<wire x1="-3.175" y1="1.27" x2="-3.175" y2="0" width="0.4064" layer="21"/>
<wire x1="-2.286" y1="1.27" x2="-2.286" y2="0" width="0.4064" layer="21"/>
<wire x1="3.81" y1="0" x2="-2.286" y2="0" width="0.1524" layer="21"/>
<wire x1="-2.286" y1="0" x2="-2.286" y2="-1.27" width="0.4064" layer="21"/>
<wire x1="-3.81" y1="0" x2="-3.175" y2="0" width="0.1524" layer="21"/>
<wire x1="-3.175" y1="0" x2="-3.175" y2="-1.27" width="0.4064" layer="21"/>
<wire x1="-6.096" y1="2.032" x2="6.096" y2="2.032" width="0.1524" layer="21"/>
<wire x1="6.604" y1="1.524" x2="6.604" y2="-1.524" width="0.1524" layer="21"/>
<wire x1="6.096" y1="-2.032" x2="-6.096" y2="-2.032" width="0.1524" layer="21"/>
<wire x1="-6.604" y1="-1.524" x2="-6.604" y2="1.524" width="0.1524" layer="21"/>
<wire x1="6.096" y1="2.032" x2="6.604" y2="1.524" width="0.1524" layer="21" curve="-90"/>
<wire x1="6.096" y1="-2.032" x2="6.604" y2="-1.524" width="0.1524" layer="21" curve="90"/>
<wire x1="-6.604" y1="-1.524" x2="-6.096" y2="-2.032" width="0.1524" layer="21" curve="90"/>
<wire x1="-6.604" y1="1.524" x2="-6.096" y2="2.032" width="0.1524" layer="21" curve="-90"/>
<pad name="1" x="-5.08" y="0" drill="1.016" shape="octagon"/>
<pad name="2" x="5.08" y="0" drill="1.016" shape="octagon"/>
<text x="-6.096" y="2.413" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-1.524" y="-1.651" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
</package>
<package name="C102-054X133">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;&lt;p&gt;
grid 10.2 mm, outline 5.4 x 13.3 mm</description>
<wire x1="-3.175" y1="1.27" x2="-3.175" y2="0" width="0.4064" layer="21"/>
<wire x1="-2.286" y1="1.27" x2="-2.286" y2="0" width="0.4064" layer="21"/>
<wire x1="3.81" y1="0" x2="-2.286" y2="0" width="0.1524" layer="21"/>
<wire x1="-2.286" y1="0" x2="-2.286" y2="-1.27" width="0.4064" layer="21"/>
<wire x1="-3.81" y1="0" x2="-3.175" y2="0" width="0.1524" layer="21"/>
<wire x1="-3.175" y1="0" x2="-3.175" y2="-1.27" width="0.4064" layer="21"/>
<wire x1="-6.096" y1="2.54" x2="6.096" y2="2.54" width="0.1524" layer="21"/>
<wire x1="6.604" y1="2.032" x2="6.604" y2="-2.032" width="0.1524" layer="21"/>
<wire x1="6.096" y1="-2.54" x2="-6.096" y2="-2.54" width="0.1524" layer="21"/>
<wire x1="-6.604" y1="-2.032" x2="-6.604" y2="2.032" width="0.1524" layer="21"/>
<wire x1="6.096" y1="2.54" x2="6.604" y2="2.032" width="0.1524" layer="21" curve="-90"/>
<wire x1="6.096" y1="-2.54" x2="6.604" y2="-2.032" width="0.1524" layer="21" curve="90"/>
<wire x1="-6.604" y1="-2.032" x2="-6.096" y2="-2.54" width="0.1524" layer="21" curve="90"/>
<wire x1="-6.604" y1="2.032" x2="-6.096" y2="2.54" width="0.1524" layer="21" curve="-90"/>
<pad name="1" x="-5.08" y="0" drill="1.016" shape="octagon"/>
<pad name="2" x="5.08" y="0" drill="1.016" shape="octagon"/>
<text x="-6.096" y="2.921" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-1.524" y="-1.905" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
</package>
<package name="C102-064X133">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;&lt;p&gt;
grid 10.2 mm, outline 6.4 x 13.3 mm</description>
<wire x1="-3.175" y1="1.27" x2="-3.175" y2="0" width="0.4064" layer="21"/>
<wire x1="-2.286" y1="1.27" x2="-2.286" y2="0" width="0.4064" layer="21"/>
<wire x1="3.81" y1="0" x2="-2.286" y2="0" width="0.1524" layer="21"/>
<wire x1="-2.286" y1="0" x2="-2.286" y2="-1.27" width="0.4064" layer="21"/>
<wire x1="-3.81" y1="0" x2="-3.175" y2="0" width="0.1524" layer="21"/>
<wire x1="-3.175" y1="0" x2="-3.175" y2="-1.27" width="0.4064" layer="21"/>
<wire x1="-6.096" y1="3.048" x2="6.096" y2="3.048" width="0.1524" layer="21"/>
<wire x1="6.604" y1="2.54" x2="6.604" y2="-2.54" width="0.1524" layer="21"/>
<wire x1="6.096" y1="-3.048" x2="-6.096" y2="-3.048" width="0.1524" layer="21"/>
<wire x1="-6.604" y1="-2.54" x2="-6.604" y2="2.54" width="0.1524" layer="21"/>
<wire x1="6.096" y1="3.048" x2="6.604" y2="2.54" width="0.1524" layer="21" curve="-90"/>
<wire x1="6.096" y1="-3.048" x2="6.604" y2="-2.54" width="0.1524" layer="21" curve="90"/>
<wire x1="-6.604" y1="-2.54" x2="-6.096" y2="-3.048" width="0.1524" layer="21" curve="90"/>
<wire x1="-6.604" y1="2.54" x2="-6.096" y2="3.048" width="0.1524" layer="21" curve="-90"/>
<pad name="1" x="-5.08" y="0" drill="1.016" shape="octagon"/>
<pad name="2" x="5.08" y="0" drill="1.016" shape="octagon"/>
<text x="-6.096" y="3.429" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-1.524" y="-2.032" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
</package>
<package name="C102_152-062X184">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;&lt;p&gt;
grid 10.2 mm + 15.2 mm, outline 6.2 x 18.4 mm</description>
<wire x1="-2.286" y1="1.27" x2="-2.286" y2="0" width="0.4064" layer="21"/>
<wire x1="-2.286" y1="0" x2="-2.286" y2="-1.27" width="0.4064" layer="21"/>
<wire x1="-3.175" y1="1.27" x2="-3.175" y2="0" width="0.4064" layer="21"/>
<wire x1="-3.175" y1="0" x2="-3.175" y2="-1.27" width="0.4064" layer="21"/>
<wire x1="-3.683" y1="0" x2="-3.175" y2="0" width="0.1524" layer="21"/>
<wire x1="-2.286" y1="0" x2="3.683" y2="0" width="0.1524" layer="21"/>
<wire x1="6.477" y1="0" x2="8.636" y2="0" width="0.1524" layer="21"/>
<wire x1="-6.096" y1="3.048" x2="6.223" y2="3.048" width="0.1524" layer="21"/>
<wire x1="6.223" y1="-3.048" x2="-6.096" y2="-3.048" width="0.1524" layer="21"/>
<wire x1="-6.604" y1="-2.54" x2="-6.604" y2="2.54" width="0.1524" layer="21"/>
<wire x1="6.223" y1="3.048" x2="6.731" y2="2.54" width="0.1524" layer="21" curve="-90"/>
<wire x1="6.223" y1="-3.048" x2="6.731" y2="-2.54" width="0.1524" layer="21" curve="90"/>
<wire x1="-6.604" y1="-2.54" x2="-6.096" y2="-3.048" width="0.1524" layer="21" curve="90"/>
<wire x1="-6.604" y1="2.54" x2="-6.096" y2="3.048" width="0.1524" layer="21" curve="-90"/>
<wire x1="6.731" y1="2.54" x2="6.731" y2="-2.54" width="0.1524" layer="21"/>
<wire x1="11.176" y1="3.048" x2="11.684" y2="2.54" width="0.1524" layer="21" curve="-90"/>
<wire x1="11.176" y1="-3.048" x2="11.684" y2="-2.54" width="0.1524" layer="21" curve="90"/>
<wire x1="11.176" y1="-3.048" x2="7.112" y2="-3.048" width="0.1524" layer="21"/>
<wire x1="7.112" y1="3.048" x2="11.176" y2="3.048" width="0.1524" layer="21"/>
<wire x1="11.684" y1="2.54" x2="11.684" y2="-2.54" width="0.1524" layer="21"/>
<pad name="1" x="-5.08" y="0" drill="1.016" shape="octagon"/>
<pad name="2" x="5.08" y="0" drill="1.016" shape="octagon"/>
<pad name="3" x="10.033" y="0" drill="1.016" shape="octagon"/>
<text x="-5.969" y="3.429" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-1.524" y="-2.286" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
</package>
<package name="C150-054X183">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;&lt;p&gt;
grid 15 mm, outline 5.4 x 18.3 mm</description>
<wire x1="-5.08" y1="1.27" x2="-5.08" y2="0" width="0.4064" layer="21"/>
<wire x1="-5.08" y1="0" x2="-5.08" y2="-1.27" width="0.4064" layer="21"/>
<wire x1="-4.191" y1="1.27" x2="-4.191" y2="0" width="0.4064" layer="21"/>
<wire x1="-4.191" y1="0" x2="-4.191" y2="-1.27" width="0.4064" layer="21"/>
<wire x1="-4.191" y1="0" x2="6.096" y2="0" width="0.1524" layer="21"/>
<wire x1="-5.08" y1="0" x2="-6.096" y2="0" width="0.1524" layer="21"/>
<wire x1="9.017" y1="2.032" x2="9.017" y2="-2.032" width="0.1524" layer="21"/>
<wire x1="8.509" y1="-2.54" x2="-8.509" y2="-2.54" width="0.1524" layer="21"/>
<wire x1="-9.017" y1="-2.032" x2="-9.017" y2="2.032" width="0.1524" layer="21"/>
<wire x1="-8.509" y1="2.54" x2="8.509" y2="2.54" width="0.1524" layer="21"/>
<wire x1="8.509" y1="2.54" x2="9.017" y2="2.032" width="0.1524" layer="21" curve="-90"/>
<wire x1="8.509" y1="-2.54" x2="9.017" y2="-2.032" width="0.1524" layer="21" curve="90"/>
<wire x1="-9.017" y1="-2.032" x2="-8.509" y2="-2.54" width="0.1524" layer="21" curve="90"/>
<wire x1="-9.017" y1="2.032" x2="-8.509" y2="2.54" width="0.1524" layer="21" curve="-90"/>
<pad name="1" x="-7.493" y="0" drill="1.016" shape="octagon"/>
<pad name="2" x="7.493" y="0" drill="1.016" shape="octagon"/>
<text x="-8.382" y="2.921" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-3.429" y="-2.032" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
</package>
<package name="C150-064X183">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;&lt;p&gt;
grid 15 mm, outline 6.4 x 18.3 mm</description>
<wire x1="-5.08" y1="1.27" x2="-5.08" y2="0" width="0.4064" layer="21"/>
<wire x1="-5.08" y1="0" x2="-5.08" y2="-1.27" width="0.4064" layer="21"/>
<wire x1="-4.191" y1="1.27" x2="-4.191" y2="0" width="0.4064" layer="21"/>
<wire x1="-4.191" y1="0" x2="-4.191" y2="-1.27" width="0.4064" layer="21"/>
<wire x1="-4.191" y1="0" x2="6.096" y2="0" width="0.1524" layer="21"/>
<wire x1="-5.08" y1="0" x2="-6.096" y2="0" width="0.1524" layer="21"/>
<wire x1="9.017" y1="2.54" x2="9.017" y2="-2.54" width="0.1524" layer="21"/>
<wire x1="8.509" y1="-3.048" x2="-8.509" y2="-3.048" width="0.1524" layer="21"/>
<wire x1="-9.017" y1="-2.54" x2="-9.017" y2="2.54" width="0.1524" layer="21"/>
<wire x1="-8.509" y1="3.048" x2="8.509" y2="3.048" width="0.1524" layer="21"/>
<wire x1="8.509" y1="3.048" x2="9.017" y2="2.54" width="0.1524" layer="21" curve="-90"/>
<wire x1="8.509" y1="-3.048" x2="9.017" y2="-2.54" width="0.1524" layer="21" curve="90"/>
<wire x1="-9.017" y1="-2.54" x2="-8.509" y2="-3.048" width="0.1524" layer="21" curve="90"/>
<wire x1="-9.017" y1="2.54" x2="-8.509" y2="3.048" width="0.1524" layer="21" curve="-90"/>
<pad name="1" x="-7.493" y="0" drill="1.016" shape="octagon"/>
<pad name="2" x="7.493" y="0" drill="1.016" shape="octagon"/>
<text x="-8.509" y="3.429" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-3.429" y="-2.032" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
</package>
<package name="C150-072X183">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;&lt;p&gt;
grid 15 mm, outline 7.2 x 18.3 mm</description>
<wire x1="-5.08" y1="1.27" x2="-5.08" y2="0" width="0.4064" layer="21"/>
<wire x1="-5.08" y1="0" x2="-5.08" y2="-1.27" width="0.4064" layer="21"/>
<wire x1="-4.191" y1="1.27" x2="-4.191" y2="0" width="0.4064" layer="21"/>
<wire x1="-4.191" y1="0" x2="-4.191" y2="-1.27" width="0.4064" layer="21"/>
<wire x1="-4.191" y1="0" x2="6.096" y2="0" width="0.1524" layer="21"/>
<wire x1="-5.08" y1="0" x2="-6.096" y2="0" width="0.1524" layer="21"/>
<wire x1="9.017" y1="3.048" x2="9.017" y2="-3.048" width="0.1524" layer="21"/>
<wire x1="8.509" y1="-3.556" x2="-8.509" y2="-3.556" width="0.1524" layer="21"/>
<wire x1="-9.017" y1="-3.048" x2="-9.017" y2="3.048" width="0.1524" layer="21"/>
<wire x1="-8.509" y1="3.556" x2="8.509" y2="3.556" width="0.1524" layer="21"/>
<wire x1="8.509" y1="3.556" x2="9.017" y2="3.048" width="0.1524" layer="21" curve="-90"/>
<wire x1="8.509" y1="-3.556" x2="9.017" y2="-3.048" width="0.1524" layer="21" curve="90"/>
<wire x1="-9.017" y1="-3.048" x2="-8.509" y2="-3.556" width="0.1524" layer="21" curve="90"/>
<wire x1="-9.017" y1="3.048" x2="-8.509" y2="3.556" width="0.1524" layer="21" curve="-90"/>
<pad name="1" x="-7.493" y="0" drill="1.016" shape="octagon"/>
<pad name="2" x="7.493" y="0" drill="1.016" shape="octagon"/>
<text x="-8.509" y="3.937" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-3.429" y="-2.286" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
</package>
<package name="C150-084X183">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;&lt;p&gt;
grid 15 mm, outline 8.4 x 18.3 mm</description>
<wire x1="-5.08" y1="1.27" x2="-5.08" y2="0" width="0.4064" layer="21"/>
<wire x1="-5.08" y1="0" x2="-5.08" y2="-1.27" width="0.4064" layer="21"/>
<wire x1="-4.191" y1="1.27" x2="-4.191" y2="0" width="0.4064" layer="21"/>
<wire x1="-4.191" y1="0" x2="-4.191" y2="-1.27" width="0.4064" layer="21"/>
<wire x1="-4.191" y1="0" x2="6.096" y2="0" width="0.1524" layer="21"/>
<wire x1="-5.08" y1="0" x2="-6.096" y2="0" width="0.1524" layer="21"/>
<wire x1="9.017" y1="3.556" x2="9.017" y2="-3.556" width="0.1524" layer="21"/>
<wire x1="8.509" y1="-4.064" x2="-8.509" y2="-4.064" width="0.1524" layer="21"/>
<wire x1="-9.017" y1="-3.556" x2="-9.017" y2="3.556" width="0.1524" layer="21"/>
<wire x1="-8.509" y1="4.064" x2="8.509" y2="4.064" width="0.1524" layer="21"/>
<wire x1="8.509" y1="4.064" x2="9.017" y2="3.556" width="0.1524" layer="21" curve="-90"/>
<wire x1="8.509" y1="-4.064" x2="9.017" y2="-3.556" width="0.1524" layer="21" curve="90"/>
<wire x1="-9.017" y1="-3.556" x2="-8.509" y2="-4.064" width="0.1524" layer="21" curve="90"/>
<wire x1="-9.017" y1="3.556" x2="-8.509" y2="4.064" width="0.1524" layer="21" curve="-90"/>
<pad name="1" x="-7.493" y="0" drill="1.016" shape="octagon"/>
<pad name="2" x="7.493" y="0" drill="1.016" shape="octagon"/>
<text x="-8.509" y="4.445" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-3.429" y="-2.54" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
</package>
<package name="C150-091X182">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;&lt;p&gt;
grid 15 mm, outline 9.1 x 18.2 mm</description>
<wire x1="-5.08" y1="1.27" x2="-5.08" y2="0" width="0.4064" layer="21"/>
<wire x1="-5.08" y1="0" x2="-5.08" y2="-1.27" width="0.4064" layer="21"/>
<wire x1="-4.191" y1="1.27" x2="-4.191" y2="0" width="0.4064" layer="21"/>
<wire x1="-4.191" y1="0" x2="-4.191" y2="-1.27" width="0.4064" layer="21"/>
<wire x1="-4.191" y1="0" x2="6.096" y2="0" width="0.1524" layer="21"/>
<wire x1="-5.08" y1="0" x2="-6.096" y2="0" width="0.1524" layer="21"/>
<wire x1="9.017" y1="3.937" x2="9.017" y2="-3.937" width="0.1524" layer="21"/>
<wire x1="8.509" y1="-4.445" x2="-8.509" y2="-4.445" width="0.1524" layer="21"/>
<wire x1="-9.017" y1="-3.937" x2="-9.017" y2="3.937" width="0.1524" layer="21"/>
<wire x1="-8.509" y1="4.445" x2="8.509" y2="4.445" width="0.1524" layer="21"/>
<wire x1="8.509" y1="4.445" x2="9.017" y2="3.937" width="0.1524" layer="21" curve="-90"/>
<wire x1="8.509" y1="-4.445" x2="9.017" y2="-3.937" width="0.1524" layer="21" curve="90"/>
<wire x1="-9.017" y1="-3.937" x2="-8.509" y2="-4.445" width="0.1524" layer="21" curve="90"/>
<wire x1="-9.017" y1="3.937" x2="-8.509" y2="4.445" width="0.1524" layer="21" curve="-90"/>
<pad name="1" x="-7.493" y="0" drill="1.016" shape="octagon"/>
<pad name="2" x="7.493" y="0" drill="1.016" shape="octagon"/>
<text x="-8.509" y="4.826" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-3.429" y="-2.54" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
</package>
<package name="C225-062X268">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;&lt;p&gt;
grid 22.5 mm, outline 6.2 x 26.8 mm</description>
<wire x1="-12.827" y1="3.048" x2="12.827" y2="3.048" width="0.1524" layer="21"/>
<wire x1="13.335" y1="2.54" x2="13.335" y2="-2.54" width="0.1524" layer="21"/>
<wire x1="12.827" y1="-3.048" x2="-12.827" y2="-3.048" width="0.1524" layer="21"/>
<wire x1="-13.335" y1="-2.54" x2="-13.335" y2="2.54" width="0.1524" layer="21"/>
<wire x1="-6.731" y1="1.905" x2="-6.731" y2="0" width="0.4064" layer="21"/>
<wire x1="-6.731" y1="0" x2="-6.731" y2="-1.905" width="0.4064" layer="21"/>
<wire x1="-7.62" y1="1.905" x2="-7.62" y2="0" width="0.4064" layer="21"/>
<wire x1="-7.62" y1="0" x2="-7.62" y2="-1.905" width="0.4064" layer="21"/>
<wire x1="12.827" y1="3.048" x2="13.335" y2="2.54" width="0.1524" layer="21" curve="-90"/>
<wire x1="12.827" y1="-3.048" x2="13.335" y2="-2.54" width="0.1524" layer="21" curve="90"/>
<wire x1="-13.335" y1="-2.54" x2="-12.827" y2="-3.048" width="0.1524" layer="21" curve="90"/>
<wire x1="-13.335" y1="2.54" x2="-12.827" y2="3.048" width="0.1524" layer="21" curve="-90"/>
<wire x1="-9.652" y1="0" x2="-7.62" y2="0" width="0.1524" layer="21"/>
<wire x1="-6.731" y1="0" x2="9.652" y2="0" width="0.1524" layer="21"/>
<pad name="1" x="-11.303" y="0" drill="1.016" shape="octagon"/>
<pad name="2" x="11.303" y="0" drill="1.016" shape="octagon"/>
<text x="-12.7" y="3.429" size="1.778" layer="25" ratio="10">&gt;NAME</text>
<text x="-5.08" y="-2.54" size="1.778" layer="27" ratio="10">&gt;VALUE</text>
</package>
<package name="C225-074X268">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;&lt;p&gt;
grid 22.5 mm, outline 7.4 x 26.8 mm</description>
<wire x1="-12.827" y1="3.556" x2="12.827" y2="3.556" width="0.1524" layer="21"/>
<wire x1="13.335" y1="3.048" x2="13.335" y2="-3.048" width="0.1524" layer="21"/>
<wire x1="12.827" y1="-3.556" x2="-12.827" y2="-3.556" width="0.1524" layer="21"/>
<wire x1="-13.335" y1="-3.048" x2="-13.335" y2="3.048" width="0.1524" layer="21"/>
<wire x1="-6.731" y1="1.905" x2="-6.731" y2="0" width="0.4064" layer="21"/>
<wire x1="-6.731" y1="0" x2="-6.731" y2="-1.905" width="0.4064" layer="21"/>
<wire x1="-7.62" y1="1.905" x2="-7.62" y2="0" width="0.4064" layer="21"/>
<wire x1="-7.62" y1="0" x2="-7.62" y2="-1.905" width="0.4064" layer="21"/>
<wire x1="12.827" y1="3.556" x2="13.335" y2="3.048" width="0.1524" layer="21" curve="-90"/>
<wire x1="12.827" y1="-3.556" x2="13.335" y2="-3.048" width="0.1524" layer="21" curve="90"/>
<wire x1="-13.335" y1="-3.048" x2="-12.827" y2="-3.556" width="0.1524" layer="21" curve="90"/>
<wire x1="-13.335" y1="3.048" x2="-12.827" y2="3.556" width="0.1524" layer="21" curve="-90"/>
<wire x1="-9.652" y1="0" x2="-7.62" y2="0" width="0.1524" layer="21"/>
<wire x1="-6.731" y1="0" x2="9.652" y2="0" width="0.1524" layer="21"/>
<pad name="1" x="-11.303" y="0" drill="1.016" shape="octagon"/>
<pad name="2" x="11.303" y="0" drill="1.016" shape="octagon"/>
<text x="-12.827" y="3.937" size="1.778" layer="25" ratio="10">&gt;NAME</text>
<text x="-5.08" y="-2.54" size="1.778" layer="27" ratio="10">&gt;VALUE</text>
</package>
<package name="C225-087X268">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;&lt;p&gt;
grid 22.5 mm, outline 8.7 x 26.8 mm</description>
<wire x1="-12.827" y1="4.318" x2="12.827" y2="4.318" width="0.1524" layer="21"/>
<wire x1="13.335" y1="3.81" x2="13.335" y2="-3.81" width="0.1524" layer="21"/>
<wire x1="12.827" y1="-4.318" x2="-12.827" y2="-4.318" width="0.1524" layer="21"/>
<wire x1="-13.335" y1="-3.81" x2="-13.335" y2="3.81" width="0.1524" layer="21"/>
<wire x1="-6.731" y1="1.905" x2="-6.731" y2="0" width="0.4064" layer="21"/>
<wire x1="-6.731" y1="0" x2="-6.731" y2="-1.905" width="0.4064" layer="21"/>
<wire x1="-7.62" y1="1.905" x2="-7.62" y2="0" width="0.4064" layer="21"/>
<wire x1="-7.62" y1="0" x2="-7.62" y2="-1.905" width="0.4064" layer="21"/>
<wire x1="12.827" y1="4.318" x2="13.335" y2="3.81" width="0.1524" layer="21" curve="-90"/>
<wire x1="12.827" y1="-4.318" x2="13.335" y2="-3.81" width="0.1524" layer="21" curve="90"/>
<wire x1="-13.335" y1="-3.81" x2="-12.827" y2="-4.318" width="0.1524" layer="21" curve="90"/>
<wire x1="-13.335" y1="3.81" x2="-12.827" y2="4.318" width="0.1524" layer="21" curve="-90"/>
<wire x1="-9.652" y1="0" x2="-7.62" y2="0" width="0.1524" layer="21"/>
<wire x1="-6.731" y1="0" x2="9.652" y2="0" width="0.1524" layer="21"/>
<pad name="1" x="-11.303" y="0" drill="1.016" shape="octagon"/>
<pad name="2" x="11.303" y="0" drill="1.016" shape="octagon"/>
<text x="-12.827" y="4.699" size="1.778" layer="25" ratio="10">&gt;NAME</text>
<text x="-5.08" y="-2.54" size="1.778" layer="27" ratio="10">&gt;VALUE</text>
</package>
<package name="C225-108X268">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;&lt;p&gt;
grid 22.5 mm, outline 10.8 x 26.8 mm</description>
<wire x1="-12.827" y1="5.334" x2="12.827" y2="5.334" width="0.1524" layer="21"/>
<wire x1="13.335" y1="4.826" x2="13.335" y2="-4.826" width="0.1524" layer="21"/>
<wire x1="12.827" y1="-5.334" x2="-12.827" y2="-5.334" width="0.1524" layer="21"/>
<wire x1="-13.335" y1="-4.826" x2="-13.335" y2="4.826" width="0.1524" layer="21"/>
<wire x1="-6.731" y1="1.905" x2="-6.731" y2="0" width="0.4064" layer="21"/>
<wire x1="-6.731" y1="0" x2="-6.731" y2="-1.905" width="0.4064" layer="21"/>
<wire x1="-7.62" y1="1.905" x2="-7.62" y2="0" width="0.4064" layer="21"/>
<wire x1="-7.62" y1="0" x2="-7.62" y2="-1.905" width="0.4064" layer="21"/>
<wire x1="12.827" y1="5.334" x2="13.335" y2="4.826" width="0.1524" layer="21" curve="-90"/>
<wire x1="12.827" y1="-5.334" x2="13.335" y2="-4.826" width="0.1524" layer="21" curve="90"/>
<wire x1="-13.335" y1="-4.826" x2="-12.827" y2="-5.334" width="0.1524" layer="21" curve="90"/>
<wire x1="-13.335" y1="4.826" x2="-12.827" y2="5.334" width="0.1524" layer="21" curve="-90"/>
<wire x1="-9.652" y1="0" x2="-7.62" y2="0" width="0.1524" layer="21"/>
<wire x1="-6.731" y1="0" x2="9.652" y2="0" width="0.1524" layer="21"/>
<pad name="1" x="-11.303" y="0" drill="1.016" shape="octagon"/>
<pad name="2" x="11.303" y="0" drill="1.016" shape="octagon"/>
<text x="-12.954" y="5.715" size="1.778" layer="25" ratio="10">&gt;NAME</text>
<text x="-5.08" y="-2.54" size="1.778" layer="27" ratio="10">&gt;VALUE</text>
</package>
<package name="C225-113X268">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;&lt;p&gt;
grid 22.5 mm, outline 11.3 x 26.8 mm</description>
<wire x1="-12.827" y1="5.588" x2="12.827" y2="5.588" width="0.1524" layer="21"/>
<wire x1="13.335" y1="5.08" x2="13.335" y2="-5.08" width="0.1524" layer="21"/>
<wire x1="12.827" y1="-5.588" x2="-12.827" y2="-5.588" width="0.1524" layer="21"/>
<wire x1="-13.335" y1="-5.08" x2="-13.335" y2="5.08" width="0.1524" layer="21"/>
<wire x1="-6.731" y1="1.905" x2="-6.731" y2="0" width="0.4064" layer="21"/>
<wire x1="-6.731" y1="0" x2="-6.731" y2="-1.905" width="0.4064" layer="21"/>
<wire x1="-7.62" y1="1.905" x2="-7.62" y2="0" width="0.4064" layer="21"/>
<wire x1="-7.62" y1="0" x2="-7.62" y2="-1.905" width="0.4064" layer="21"/>
<wire x1="12.827" y1="5.588" x2="13.335" y2="5.08" width="0.1524" layer="21" curve="-90"/>
<wire x1="12.827" y1="-5.588" x2="13.335" y2="-5.08" width="0.1524" layer="21" curve="90"/>
<wire x1="-13.335" y1="-5.08" x2="-12.827" y2="-5.588" width="0.1524" layer="21" curve="90"/>
<wire x1="-13.335" y1="5.08" x2="-12.827" y2="5.588" width="0.1524" layer="21" curve="-90"/>
<wire x1="-9.652" y1="0" x2="-7.62" y2="0" width="0.1524" layer="21"/>
<wire x1="-6.731" y1="0" x2="9.652" y2="0" width="0.1524" layer="21"/>
<pad name="1" x="-11.303" y="0" drill="1.016" shape="octagon"/>
<pad name="2" x="11.303" y="0" drill="1.016" shape="octagon"/>
<text x="-12.954" y="5.969" size="1.778" layer="25" ratio="10">&gt;NAME</text>
<text x="-5.08" y="-2.54" size="1.778" layer="27" ratio="10">&gt;VALUE</text>
</package>
<package name="C275-093X316">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;&lt;p&gt;
grid 27.5 mm, outline 9.3 x 31.6 mm</description>
<wire x1="-15.24" y1="4.572" x2="15.24" y2="4.572" width="0.1524" layer="21"/>
<wire x1="15.748" y1="4.064" x2="15.748" y2="-4.064" width="0.1524" layer="21"/>
<wire x1="15.24" y1="-4.572" x2="-15.24" y2="-4.572" width="0.1524" layer="21"/>
<wire x1="-15.748" y1="-4.064" x2="-15.748" y2="4.064" width="0.1524" layer="21"/>
<wire x1="-6.731" y1="1.905" x2="-6.731" y2="0" width="0.4064" layer="21"/>
<wire x1="-6.731" y1="0" x2="-6.731" y2="-1.905" width="0.4064" layer="21"/>
<wire x1="-7.62" y1="1.905" x2="-7.62" y2="0" width="0.4064" layer="21"/>
<wire x1="-7.62" y1="0" x2="-7.62" y2="-1.905" width="0.4064" layer="21"/>
<wire x1="15.24" y1="4.572" x2="15.748" y2="4.064" width="0.1524" layer="21" curve="-90"/>
<wire x1="15.24" y1="-4.572" x2="15.748" y2="-4.064" width="0.1524" layer="21" curve="90"/>
<wire x1="-15.748" y1="-4.064" x2="-15.24" y2="-4.572" width="0.1524" layer="21" curve="90"/>
<wire x1="-15.748" y1="4.064" x2="-15.24" y2="4.572" width="0.1524" layer="21" curve="-90"/>
<wire x1="-11.557" y1="0" x2="-7.62" y2="0" width="0.1524" layer="21"/>
<wire x1="-6.731" y1="0" x2="11.557" y2="0" width="0.1524" layer="21"/>
<pad name="1" x="-13.716" y="0" drill="1.1938" shape="octagon"/>
<pad name="2" x="13.716" y="0" drill="1.1938" shape="octagon"/>
<text x="-15.24" y="4.953" size="1.778" layer="25" ratio="10">&gt;NAME</text>
<text x="-5.08" y="-2.54" size="1.778" layer="27" ratio="10">&gt;VALUE</text>
</package>
<package name="C275-113X316">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;&lt;p&gt;
grid 27.5 mm, outline 11.3 x 31.6 mm</description>
<wire x1="-15.24" y1="5.588" x2="15.24" y2="5.588" width="0.1524" layer="21"/>
<wire x1="15.748" y1="5.08" x2="15.748" y2="-5.08" width="0.1524" layer="21"/>
<wire x1="15.24" y1="-5.588" x2="-15.24" y2="-5.588" width="0.1524" layer="21"/>
<wire x1="-15.748" y1="-5.08" x2="-15.748" y2="5.08" width="0.1524" layer="21"/>
<wire x1="-6.731" y1="1.905" x2="-6.731" y2="0" width="0.4064" layer="21"/>
<wire x1="-6.731" y1="0" x2="-6.731" y2="-1.905" width="0.4064" layer="21"/>
<wire x1="-7.62" y1="1.905" x2="-7.62" y2="0" width="0.4064" layer="21"/>
<wire x1="-7.62" y1="0" x2="-7.62" y2="-1.905" width="0.4064" layer="21"/>
<wire x1="15.24" y1="5.588" x2="15.748" y2="5.08" width="0.1524" layer="21" curve="-90"/>
<wire x1="15.24" y1="-5.588" x2="15.748" y2="-5.08" width="0.1524" layer="21" curve="90"/>
<wire x1="-15.748" y1="-5.08" x2="-15.24" y2="-5.588" width="0.1524" layer="21" curve="90"/>
<wire x1="-15.748" y1="5.08" x2="-15.24" y2="5.588" width="0.1524" layer="21" curve="-90"/>
<wire x1="-11.557" y1="0" x2="-7.62" y2="0" width="0.1524" layer="21"/>
<wire x1="-6.731" y1="0" x2="11.557" y2="0" width="0.1524" layer="21"/>
<pad name="1" x="-13.716" y="0" drill="1.1938" shape="octagon"/>
<pad name="2" x="13.716" y="0" drill="1.1938" shape="octagon"/>
<text x="-15.24" y="5.969" size="1.778" layer="25" ratio="10">&gt;NAME</text>
<text x="-5.08" y="-2.54" size="1.778" layer="27" ratio="10">&gt;VALUE</text>
</package>
<package name="C275-134X316">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;&lt;p&gt;
grid 27.5 mm, outline 13.4 x 31.6 mm</description>
<wire x1="-15.24" y1="6.604" x2="15.24" y2="6.604" width="0.1524" layer="21"/>
<wire x1="15.748" y1="6.096" x2="15.748" y2="-6.096" width="0.1524" layer="21"/>
<wire x1="15.24" y1="-6.604" x2="-15.24" y2="-6.604" width="0.1524" layer="21"/>
<wire x1="-15.748" y1="-6.096" x2="-15.748" y2="6.096" width="0.1524" layer="21"/>
<wire x1="-6.731" y1="1.905" x2="-6.731" y2="0" width="0.4064" layer="21"/>
<wire x1="-6.731" y1="0" x2="-6.731" y2="-1.905" width="0.4064" layer="21"/>
<wire x1="-7.62" y1="1.905" x2="-7.62" y2="0" width="0.4064" layer="21"/>
<wire x1="-7.62" y1="0" x2="-7.62" y2="-1.905" width="0.4064" layer="21"/>
<wire x1="15.24" y1="6.604" x2="15.748" y2="6.096" width="0.1524" layer="21" curve="-90"/>
<wire x1="15.24" y1="-6.604" x2="15.748" y2="-6.096" width="0.1524" layer="21" curve="90"/>
<wire x1="-15.748" y1="-6.096" x2="-15.24" y2="-6.604" width="0.1524" layer="21" curve="90"/>
<wire x1="-15.748" y1="6.096" x2="-15.24" y2="6.604" width="0.1524" layer="21" curve="-90"/>
<wire x1="-11.557" y1="0" x2="-7.62" y2="0" width="0.1524" layer="21"/>
<wire x1="-6.731" y1="0" x2="11.557" y2="0" width="0.1524" layer="21"/>
<pad name="1" x="-13.716" y="0" drill="1.1938" shape="octagon"/>
<pad name="2" x="13.716" y="0" drill="1.1938" shape="octagon"/>
<text x="-15.24" y="6.985" size="1.778" layer="25" ratio="10">&gt;NAME</text>
<text x="-5.08" y="-2.54" size="1.778" layer="27" ratio="10">&gt;VALUE</text>
</package>
<package name="C275-205X316">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;&lt;p&gt;
grid 27.5 mm, outline 20.5 x 31.6 mm</description>
<wire x1="-15.24" y1="10.16" x2="15.24" y2="10.16" width="0.1524" layer="21"/>
<wire x1="15.748" y1="9.652" x2="15.748" y2="-9.652" width="0.1524" layer="21"/>
<wire x1="15.24" y1="-10.16" x2="-15.24" y2="-10.16" width="0.1524" layer="21"/>
<wire x1="-15.748" y1="-9.652" x2="-15.748" y2="9.652" width="0.1524" layer="21"/>
<wire x1="-6.731" y1="1.905" x2="-6.731" y2="0" width="0.4064" layer="21"/>
<wire x1="-6.731" y1="0" x2="-6.731" y2="-1.905" width="0.4064" layer="21"/>
<wire x1="-7.62" y1="1.905" x2="-7.62" y2="0" width="0.4064" layer="21"/>
<wire x1="-7.62" y1="0" x2="-7.62" y2="-1.905" width="0.4064" layer="21"/>
<wire x1="15.24" y1="10.16" x2="15.748" y2="9.652" width="0.1524" layer="21" curve="-90"/>
<wire x1="15.24" y1="-10.16" x2="15.748" y2="-9.652" width="0.1524" layer="21" curve="90"/>
<wire x1="-15.748" y1="-9.652" x2="-15.24" y2="-10.16" width="0.1524" layer="21" curve="90"/>
<wire x1="-15.748" y1="9.652" x2="-15.24" y2="10.16" width="0.1524" layer="21" curve="-90"/>
<wire x1="-11.557" y1="0" x2="-7.62" y2="0" width="0.1524" layer="21"/>
<wire x1="-6.731" y1="0" x2="11.557" y2="0" width="0.1524" layer="21"/>
<pad name="1" x="-13.716" y="0" drill="1.1938" shape="octagon"/>
<pad name="2" x="13.716" y="0" drill="1.1938" shape="octagon"/>
<text x="-15.24" y="10.541" size="1.778" layer="25" ratio="10">&gt;NAME</text>
<text x="-5.08" y="-4.318" size="1.778" layer="27" ratio="10">&gt;VALUE</text>
</package>
<package name="C325-137X374">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;&lt;p&gt;
grid 32.5 mm, outline 13.7 x 37.4 mm</description>
<wire x1="-14.2748" y1="0" x2="-12.7" y2="0" width="0.1524" layer="21"/>
<wire x1="-12.7" y1="1.905" x2="-12.7" y2="0" width="0.4064" layer="21"/>
<wire x1="-11.811" y1="1.905" x2="-11.811" y2="0" width="0.4064" layer="21"/>
<wire x1="-11.811" y1="0" x2="14.2748" y2="0" width="0.1524" layer="21"/>
<wire x1="-11.811" y1="0" x2="-11.811" y2="-1.905" width="0.4064" layer="21"/>
<wire x1="-12.7" y1="0" x2="-12.7" y2="-1.905" width="0.4064" layer="21"/>
<wire x1="18.542" y1="6.731" x2="18.542" y2="-6.731" width="0.1524" layer="21"/>
<wire x1="-18.542" y1="6.731" x2="-18.542" y2="-6.731" width="0.1524" layer="21"/>
<wire x1="-18.542" y1="-6.731" x2="18.542" y2="-6.731" width="0.1524" layer="21"/>
<wire x1="18.542" y1="6.731" x2="-18.542" y2="6.731" width="0.1524" layer="21"/>
<pad name="1" x="-16.256" y="0" drill="1.1938" shape="octagon"/>
<pad name="2" x="16.256" y="0" drill="1.1938" shape="octagon"/>
<text x="-18.2372" y="7.0612" size="1.778" layer="25" ratio="10">&gt;NAME</text>
<text x="-10.8458" y="-2.8702" size="1.778" layer="27" ratio="10">&gt;VALUE</text>
</package>
<package name="C325-162X374">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;&lt;p&gt;
grid 32.5 mm, outline 16.2 x 37.4 mm</description>
<wire x1="-14.2748" y1="0" x2="-12.7" y2="0" width="0.1524" layer="21"/>
<wire x1="-12.7" y1="1.905" x2="-12.7" y2="0" width="0.4064" layer="21"/>
<wire x1="-11.811" y1="1.905" x2="-11.811" y2="0" width="0.4064" layer="21"/>
<wire x1="-11.811" y1="0" x2="14.2748" y2="0" width="0.1524" layer="21"/>
<wire x1="-11.811" y1="0" x2="-11.811" y2="-1.905" width="0.4064" layer="21"/>
<wire x1="-12.7" y1="0" x2="-12.7" y2="-1.905" width="0.4064" layer="21"/>
<wire x1="18.542" y1="8.001" x2="18.542" y2="-8.001" width="0.1524" layer="21"/>
<wire x1="-18.542" y1="8.001" x2="-18.542" y2="-8.001" width="0.1524" layer="21"/>
<wire x1="-18.542" y1="-8.001" x2="18.542" y2="-8.001" width="0.1524" layer="21"/>
<wire x1="18.542" y1="8.001" x2="-18.542" y2="8.001" width="0.1524" layer="21"/>
<pad name="1" x="-16.256" y="0" drill="1.1938" shape="octagon"/>
<pad name="2" x="16.256" y="0" drill="1.1938" shape="octagon"/>
<text x="-18.3642" y="8.3312" size="1.778" layer="25" ratio="10">&gt;NAME</text>
<text x="-10.8458" y="-2.8702" size="1.778" layer="27" ratio="10">&gt;VALUE</text>
</package>
<package name="C325-182X374">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;&lt;p&gt;
grid 32.5 mm, outline 18.2 x 37.4 mm</description>
<wire x1="-14.2748" y1="0" x2="-12.7" y2="0" width="0.1524" layer="21"/>
<wire x1="-12.7" y1="1.905" x2="-12.7" y2="0" width="0.4064" layer="21"/>
<wire x1="-11.811" y1="1.905" x2="-11.811" y2="0" width="0.4064" layer="21"/>
<wire x1="-11.811" y1="0" x2="14.2748" y2="0" width="0.1524" layer="21"/>
<wire x1="-11.811" y1="0" x2="-11.811" y2="-1.905" width="0.4064" layer="21"/>
<wire x1="-12.7" y1="0" x2="-12.7" y2="-1.905" width="0.4064" layer="21"/>
<wire x1="18.542" y1="9.017" x2="18.542" y2="-9.017" width="0.1524" layer="21"/>
<wire x1="-18.542" y1="9.017" x2="-18.542" y2="-9.017" width="0.1524" layer="21"/>
<wire x1="-18.542" y1="-9.017" x2="18.542" y2="-9.017" width="0.1524" layer="21"/>
<wire x1="18.542" y1="9.017" x2="-18.542" y2="9.017" width="0.1524" layer="21"/>
<pad name="1" x="-16.256" y="0" drill="1.1938" shape="octagon"/>
<pad name="2" x="16.256" y="0" drill="1.1938" shape="octagon"/>
<text x="-18.3642" y="9.3472" size="1.778" layer="25" ratio="10">&gt;NAME</text>
<text x="-10.8458" y="-2.8702" size="1.778" layer="27" ratio="10">&gt;VALUE</text>
</package>
<package name="C375-192X418">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;&lt;p&gt;
grid 37.5 mm, outline 19.2 x 41.8 mm</description>
<wire x1="-20.32" y1="8.509" x2="20.32" y2="8.509" width="0.1524" layer="21"/>
<wire x1="20.828" y1="8.001" x2="20.828" y2="-8.001" width="0.1524" layer="21"/>
<wire x1="20.32" y1="-8.509" x2="-20.32" y2="-8.509" width="0.1524" layer="21"/>
<wire x1="-20.828" y1="-8.001" x2="-20.828" y2="8.001" width="0.1524" layer="21"/>
<wire x1="-6.731" y1="1.905" x2="-6.731" y2="0" width="0.4064" layer="21"/>
<wire x1="-6.731" y1="0" x2="-6.731" y2="-1.905" width="0.4064" layer="21"/>
<wire x1="-7.62" y1="1.905" x2="-7.62" y2="0" width="0.4064" layer="21"/>
<wire x1="-7.62" y1="0" x2="-7.62" y2="-1.905" width="0.4064" layer="21"/>
<wire x1="20.32" y1="8.509" x2="20.828" y2="8.001" width="0.1524" layer="21" curve="-90"/>
<wire x1="20.32" y1="-8.509" x2="20.828" y2="-8.001" width="0.1524" layer="21" curve="90"/>
<wire x1="-20.828" y1="-8.001" x2="-20.32" y2="-8.509" width="0.1524" layer="21" curve="90"/>
<wire x1="-20.828" y1="8.001" x2="-20.32" y2="8.509" width="0.1524" layer="21" curve="-90"/>
<wire x1="-16.002" y1="0" x2="-7.62" y2="0" width="0.1524" layer="21"/>
<wire x1="-6.731" y1="0" x2="16.002" y2="0" width="0.1524" layer="21"/>
<pad name="1" x="-18.796" y="0" drill="1.3208" shape="octagon"/>
<pad name="2" x="18.796" y="0" drill="1.3208" shape="octagon"/>
<text x="-20.447" y="8.89" size="1.778" layer="25" ratio="10">&gt;NAME</text>
<text x="-5.08" y="-2.54" size="1.778" layer="27" ratio="10">&gt;VALUE</text>
</package>
<package name="C375-203X418">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;&lt;p&gt;
grid 37.5 mm, outline 20.3 x 41.8 mm</description>
<wire x1="-20.32" y1="10.16" x2="20.32" y2="10.16" width="0.1524" layer="21"/>
<wire x1="20.828" y1="9.652" x2="20.828" y2="-9.652" width="0.1524" layer="21"/>
<wire x1="20.32" y1="-10.16" x2="-20.32" y2="-10.16" width="0.1524" layer="21"/>
<wire x1="-20.828" y1="-9.652" x2="-20.828" y2="9.652" width="0.1524" layer="21"/>
<wire x1="-6.731" y1="1.905" x2="-6.731" y2="0" width="0.4064" layer="21"/>
<wire x1="-6.731" y1="0" x2="-6.731" y2="-1.905" width="0.4064" layer="21"/>
<wire x1="-7.62" y1="1.905" x2="-7.62" y2="0" width="0.4064" layer="21"/>
<wire x1="-7.62" y1="0" x2="-7.62" y2="-1.905" width="0.4064" layer="21"/>
<wire x1="20.32" y1="10.16" x2="20.828" y2="9.652" width="0.1524" layer="21" curve="-90"/>
<wire x1="20.32" y1="-10.16" x2="20.828" y2="-9.652" width="0.1524" layer="21" curve="90"/>
<wire x1="-20.828" y1="-9.652" x2="-20.32" y2="-10.16" width="0.1524" layer="21" curve="90"/>
<wire x1="-20.828" y1="9.652" x2="-20.32" y2="10.16" width="0.1524" layer="21" curve="-90"/>
<wire x1="-16.002" y1="0" x2="-7.62" y2="0" width="0.1524" layer="21"/>
<wire x1="-6.731" y1="0" x2="16.002" y2="0" width="0.1524" layer="21"/>
<pad name="1" x="-18.796" y="0" drill="1.3208" shape="octagon"/>
<pad name="2" x="18.796" y="0" drill="1.3208" shape="octagon"/>
<text x="-20.32" y="10.541" size="1.778" layer="25" ratio="10">&gt;NAME</text>
<text x="-5.08" y="-2.54" size="1.778" layer="27" ratio="10">&gt;VALUE</text>
</package>
<package name="C050-035X075">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;&lt;p&gt;
grid 5 mm, outline 3.5 x 7.5 mm</description>
<wire x1="-0.3048" y1="0.635" x2="-0.3048" y2="0" width="0.3048" layer="21"/>
<wire x1="-0.3048" y1="0" x2="-0.3048" y2="-0.635" width="0.3048" layer="21"/>
<wire x1="-0.3048" y1="0" x2="-1.524" y2="0" width="0.1524" layer="21"/>
<wire x1="0.3302" y1="0.635" x2="0.3302" y2="0" width="0.3048" layer="21"/>
<wire x1="0.3302" y1="0" x2="0.3302" y2="-0.635" width="0.3048" layer="21"/>
<wire x1="0.3302" y1="0" x2="1.524" y2="0" width="0.1524" layer="21"/>
<wire x1="-3.683" y1="1.524" x2="-3.683" y2="-1.524" width="0.1524" layer="21"/>
<wire x1="-3.429" y1="-1.778" x2="3.429" y2="-1.778" width="0.1524" layer="21"/>
<wire x1="3.683" y1="-1.524" x2="3.683" y2="1.524" width="0.1524" layer="21"/>
<wire x1="3.429" y1="1.778" x2="-3.429" y2="1.778" width="0.1524" layer="21"/>
<wire x1="3.429" y1="1.778" x2="3.683" y2="1.524" width="0.1524" layer="21" curve="-90"/>
<wire x1="3.429" y1="-1.778" x2="3.683" y2="-1.524" width="0.1524" layer="21" curve="90"/>
<wire x1="-3.683" y1="-1.524" x2="-3.429" y2="-1.778" width="0.1524" layer="21" curve="90"/>
<wire x1="-3.683" y1="1.524" x2="-3.429" y2="1.778" width="0.1524" layer="21" curve="-90"/>
<pad name="1" x="-2.54" y="0" drill="0.8128" shape="octagon"/>
<pad name="2" x="2.54" y="0" drill="0.8128" shape="octagon"/>
<text x="-3.556" y="2.159" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-3.556" y="-3.429" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
</package>
<package name="C375-155X418">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;&lt;p&gt;
grid 37.5 mm, outline 15.5 x 41.8 mm</description>
<wire x1="-20.32" y1="7.62" x2="20.32" y2="7.62" width="0.1524" layer="21"/>
<wire x1="20.828" y1="7.112" x2="20.828" y2="-7.112" width="0.1524" layer="21"/>
<wire x1="20.32" y1="-7.62" x2="-20.32" y2="-7.62" width="0.1524" layer="21"/>
<wire x1="-20.828" y1="-7.112" x2="-20.828" y2="7.112" width="0.1524" layer="21"/>
<wire x1="-6.731" y1="1.905" x2="-6.731" y2="0" width="0.4064" layer="21"/>
<wire x1="-6.731" y1="0" x2="-6.731" y2="-1.905" width="0.4064" layer="21"/>
<wire x1="-7.62" y1="1.905" x2="-7.62" y2="0" width="0.4064" layer="21"/>
<wire x1="-7.62" y1="0" x2="-7.62" y2="-1.905" width="0.4064" layer="21"/>
<wire x1="20.32" y1="7.62" x2="20.828" y2="7.112" width="0.1524" layer="21" curve="-90"/>
<wire x1="20.32" y1="-7.62" x2="20.828" y2="-7.112" width="0.1524" layer="21" curve="90"/>
<wire x1="-20.828" y1="-7.112" x2="-20.32" y2="-7.62" width="0.1524" layer="21" curve="90"/>
<wire x1="-20.828" y1="7.112" x2="-20.32" y2="7.62" width="0.1524" layer="21" curve="-90"/>
<wire x1="-16.002" y1="0" x2="-7.62" y2="0" width="0.1524" layer="21"/>
<wire x1="-6.731" y1="0" x2="16.002" y2="0" width="0.1524" layer="21"/>
<pad name="1" x="-18.796" y="0" drill="1.3208" shape="octagon"/>
<pad name="2" x="18.796" y="0" drill="1.3208" shape="octagon"/>
<text x="-20.447" y="8.001" size="1.778" layer="25" ratio="10">&gt;NAME</text>
<text x="-5.08" y="-2.54" size="1.778" layer="27" ratio="10">&gt;VALUE</text>
</package>
<package name="C075-063X106">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;&lt;p&gt;
grid 7.5 mm, outline 6.3 x 10.6 mm</description>
<wire x1="4.953" y1="3.048" x2="-4.953" y2="3.048" width="0.1524" layer="21"/>
<wire x1="-5.207" y1="2.794" x2="-5.207" y2="-2.794" width="0.1524" layer="21"/>
<wire x1="-4.953" y1="-3.048" x2="4.953" y2="-3.048" width="0.1524" layer="21"/>
<wire x1="5.207" y1="-2.794" x2="5.207" y2="2.794" width="0.1524" layer="21"/>
<wire x1="4.953" y1="3.048" x2="5.207" y2="2.794" width="0.1524" layer="21" curve="-90"/>
<wire x1="4.953" y1="-3.048" x2="5.207" y2="-2.794" width="0.1524" layer="21" curve="90"/>
<wire x1="-5.207" y1="-2.794" x2="-4.953" y2="-3.048" width="0.1524" layer="21" curve="90"/>
<wire x1="-5.207" y1="2.794" x2="-4.953" y2="3.048" width="0.1524" layer="21" curve="-90"/>
<wire x1="-1.27" y1="0" x2="2.667" y2="0" width="0.1524" layer="21"/>
<wire x1="-2.667" y1="0" x2="-2.159" y2="0" width="0.1524" layer="21"/>
<wire x1="-2.159" y1="1.27" x2="-2.159" y2="0" width="0.4064" layer="21"/>
<wire x1="-2.159" y1="0" x2="-2.159" y2="-1.27" width="0.4064" layer="21"/>
<wire x1="-1.27" y1="1.27" x2="-1.27" y2="0" width="0.4064" layer="21"/>
<wire x1="-1.27" y1="0" x2="-1.27" y2="-1.27" width="0.4064" layer="21"/>
<pad name="1" x="-3.81" y="0" drill="0.9144" shape="octagon"/>
<pad name="2" x="3.81" y="0" drill="0.9144" shape="octagon"/>
<text x="-4.826" y="3.429" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-0.635" y="-2.54" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
</package>
<package name="C275-154X316">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;&lt;p&gt;
grid 27.5 mm, outline 15.4 x 31.6 mm</description>
<wire x1="-15.24" y1="7.62" x2="15.24" y2="7.62" width="0.1524" layer="21"/>
<wire x1="15.748" y1="7.112" x2="15.748" y2="-7.112" width="0.1524" layer="21"/>
<wire x1="15.24" y1="-7.62" x2="-15.24" y2="-7.62" width="0.1524" layer="21"/>
<wire x1="-15.748" y1="-7.112" x2="-15.748" y2="7.112" width="0.1524" layer="21"/>
<wire x1="-6.731" y1="1.905" x2="-6.731" y2="0" width="0.4064" layer="21"/>
<wire x1="-6.731" y1="0" x2="-6.731" y2="-1.905" width="0.4064" layer="21"/>
<wire x1="-7.62" y1="1.905" x2="-7.62" y2="0" width="0.4064" layer="21"/>
<wire x1="-7.62" y1="0" x2="-7.62" y2="-1.905" width="0.4064" layer="21"/>
<wire x1="15.24" y1="7.62" x2="15.748" y2="7.112" width="0.1524" layer="21" curve="-90"/>
<wire x1="15.24" y1="-7.62" x2="15.748" y2="-7.112" width="0.1524" layer="21" curve="90"/>
<wire x1="-15.748" y1="-7.112" x2="-15.24" y2="-7.62" width="0.1524" layer="21" curve="90"/>
<wire x1="-15.748" y1="7.112" x2="-15.24" y2="7.62" width="0.1524" layer="21" curve="-90"/>
<wire x1="-11.557" y1="0" x2="-7.62" y2="0" width="0.1524" layer="21"/>
<wire x1="-6.731" y1="0" x2="11.557" y2="0" width="0.1524" layer="21"/>
<pad name="1" x="-13.716" y="0" drill="1.1938" shape="octagon"/>
<pad name="2" x="13.716" y="0" drill="1.1938" shape="octagon"/>
<text x="-15.24" y="8.001" size="1.778" layer="25" ratio="10">&gt;NAME</text>
<text x="-5.08" y="-2.54" size="1.778" layer="27" ratio="10">&gt;VALUE</text>
</package>
<package name="C275-173X316">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;&lt;p&gt;
grid 27.5 mm, outline 17.3 x 31.6 mm</description>
<wire x1="-15.24" y1="8.509" x2="15.24" y2="8.509" width="0.1524" layer="21"/>
<wire x1="15.748" y1="8.001" x2="15.748" y2="-8.001" width="0.1524" layer="21"/>
<wire x1="15.24" y1="-8.509" x2="-15.24" y2="-8.509" width="0.1524" layer="21"/>
<wire x1="-15.748" y1="-8.001" x2="-15.748" y2="8.001" width="0.1524" layer="21"/>
<wire x1="-6.731" y1="1.905" x2="-6.731" y2="0" width="0.4064" layer="21"/>
<wire x1="-6.731" y1="0" x2="-6.731" y2="-1.905" width="0.4064" layer="21"/>
<wire x1="-7.62" y1="1.905" x2="-7.62" y2="0" width="0.4064" layer="21"/>
<wire x1="-7.62" y1="0" x2="-7.62" y2="-1.905" width="0.4064" layer="21"/>
<wire x1="15.24" y1="8.509" x2="15.748" y2="8.001" width="0.1524" layer="21" curve="-90"/>
<wire x1="15.24" y1="-8.509" x2="15.748" y2="-8.001" width="0.1524" layer="21" curve="90"/>
<wire x1="-15.748" y1="-8.001" x2="-15.24" y2="-8.509" width="0.1524" layer="21" curve="90"/>
<wire x1="-15.748" y1="8.001" x2="-15.24" y2="8.509" width="0.1524" layer="21" curve="-90"/>
<wire x1="-11.557" y1="0" x2="-7.62" y2="0" width="0.1524" layer="21"/>
<wire x1="-6.731" y1="0" x2="11.557" y2="0" width="0.1524" layer="21"/>
<pad name="1" x="-13.716" y="0" drill="1.1938" shape="octagon"/>
<pad name="2" x="13.716" y="0" drill="1.1938" shape="octagon"/>
<text x="-15.24" y="8.89" size="1.778" layer="25" ratio="10">&gt;NAME</text>
<text x="-5.08" y="-2.54" size="1.778" layer="27" ratio="10">&gt;VALUE</text>
</package>
<package name="C0402K">
<description>&lt;b&gt;Ceramic Chip Capacitor KEMET 0204 reflow solder&lt;/b&gt;&lt;p&gt;
Metric Code Size 1005</description>
<wire x1="-0.425" y1="0.2" x2="0.425" y2="0.2" width="0.1016" layer="51"/>
<wire x1="0.425" y1="-0.2" x2="-0.425" y2="-0.2" width="0.1016" layer="51"/>
<smd name="1" x="-0.6" y="0" dx="0.925" dy="0.74" layer="1"/>
<smd name="2" x="0.6" y="0" dx="0.925" dy="0.74" layer="1"/>
<text x="-0.5" y="0.425" size="1.016" layer="25">&gt;NAME</text>
<text x="-0.5" y="-1.45" size="1.016" layer="27">&gt;VALUE</text>
<rectangle x1="-0.5" y1="-0.25" x2="-0.225" y2="0.25" layer="51"/>
<rectangle x1="0.225" y1="-0.25" x2="0.5" y2="0.25" layer="51"/>
</package>
<package name="C0603K">
<description>&lt;b&gt;Ceramic Chip Capacitor KEMET 0603 reflow solder&lt;/b&gt;&lt;p&gt;
Metric Code Size 1608</description>
<wire x1="-0.725" y1="0.35" x2="0.725" y2="0.35" width="0.1016" layer="51"/>
<wire x1="0.725" y1="-0.35" x2="-0.725" y2="-0.35" width="0.1016" layer="51"/>
<smd name="1" x="-0.875" y="0" dx="1.05" dy="1.08" layer="1"/>
<smd name="2" x="0.875" y="0" dx="1.05" dy="1.08" layer="1"/>
<text x="-0.8" y="0.65" size="1.016" layer="25">&gt;NAME</text>
<text x="-0.8" y="-1.65" size="1.016" layer="27">&gt;VALUE</text>
<rectangle x1="-0.8" y1="-0.4" x2="-0.45" y2="0.4" layer="51"/>
<rectangle x1="0.45" y1="-0.4" x2="0.8" y2="0.4" layer="51"/>
</package>
<package name="C0805K">
<description>&lt;b&gt;Ceramic Chip Capacitor KEMET 0805 reflow solder&lt;/b&gt;&lt;p&gt;
Metric Code Size 2012</description>
<wire x1="-0.925" y1="0.6" x2="0.925" y2="0.6" width="0.1016" layer="51"/>
<wire x1="0.925" y1="-0.6" x2="-0.925" y2="-0.6" width="0.1016" layer="51"/>
<smd name="1" x="-1" y="0" dx="1.3" dy="1.6" layer="1"/>
<smd name="2" x="1" y="0" dx="1.3" dy="1.6" layer="1"/>
<text x="-1" y="0.875" size="1.016" layer="25">&gt;NAME</text>
<text x="-1" y="-1.9" size="1.016" layer="27">&gt;VALUE</text>
<rectangle x1="-1" y1="-0.65" x2="-0.5" y2="0.65" layer="51"/>
<rectangle x1="0.5" y1="-0.65" x2="1" y2="0.65" layer="51"/>
</package>
<package name="C1206K">
<description>&lt;b&gt;Ceramic Chip Capacitor KEMET 1206 reflow solder&lt;/b&gt;&lt;p&gt;
Metric Code Size 3216</description>
<wire x1="-1.525" y1="0.75" x2="1.525" y2="0.75" width="0.1016" layer="51"/>
<wire x1="1.525" y1="-0.75" x2="-1.525" y2="-0.75" width="0.1016" layer="51"/>
<smd name="1" x="-1.5" y="0" dx="1.5" dy="2" layer="1"/>
<smd name="2" x="1.5" y="0" dx="1.5" dy="2" layer="1"/>
<text x="-1.6" y="1.1" size="1.016" layer="25">&gt;NAME</text>
<text x="-1.6" y="-2.1" size="1.016" layer="27">&gt;VALUE</text>
<rectangle x1="-1.6" y1="-0.8" x2="-1.1" y2="0.8" layer="51"/>
<rectangle x1="1.1" y1="-0.8" x2="1.6" y2="0.8" layer="51"/>
</package>
<package name="C1210K">
<description>&lt;b&gt;Ceramic Chip Capacitor KEMET 1210 reflow solder&lt;/b&gt;&lt;p&gt;
Metric Code Size 3225</description>
<wire x1="-1.525" y1="1.175" x2="1.525" y2="1.175" width="0.1016" layer="51"/>
<wire x1="1.525" y1="-1.175" x2="-1.525" y2="-1.175" width="0.1016" layer="51"/>
<smd name="1" x="-1.5" y="0" dx="1.5" dy="2.9" layer="1"/>
<smd name="2" x="1.5" y="0" dx="1.5" dy="2.9" layer="1"/>
<text x="-1.6" y="1.55" size="1.016" layer="25">&gt;NAME</text>
<text x="-1.6" y="-2.575" size="1.016" layer="27">&gt;VALUE</text>
<rectangle x1="-1.6" y1="-1.25" x2="-1.1" y2="1.25" layer="51"/>
<rectangle x1="1.1" y1="-1.25" x2="1.6" y2="1.25" layer="51"/>
</package>
<package name="C1812K">
<description>&lt;b&gt;Ceramic Chip Capacitor KEMET 1812 reflow solder&lt;/b&gt;&lt;p&gt;
Metric Code Size 4532</description>
<wire x1="-2.175" y1="1.525" x2="2.175" y2="1.525" width="0.1016" layer="51"/>
<wire x1="2.175" y1="-1.525" x2="-2.175" y2="-1.525" width="0.1016" layer="51"/>
<smd name="1" x="-2.05" y="0" dx="1.8" dy="3.7" layer="1"/>
<smd name="2" x="2.05" y="0" dx="1.8" dy="3.7" layer="1"/>
<text x="-2.25" y="1.95" size="1.016" layer="25">&gt;NAME</text>
<text x="-2.25" y="-2.975" size="1.016" layer="27">&gt;VALUE</text>
<rectangle x1="-2.25" y1="-1.6" x2="-1.65" y2="1.6" layer="51"/>
<rectangle x1="1.65" y1="-1.6" x2="2.25" y2="1.6" layer="51"/>
</package>
<package name="C1825K">
<description>&lt;b&gt;Ceramic Chip Capacitor KEMET 1825 reflow solder&lt;/b&gt;&lt;p&gt;
Metric Code Size 4564</description>
<wire x1="-1.525" y1="3.125" x2="1.525" y2="3.125" width="0.1016" layer="51"/>
<wire x1="1.525" y1="-3.125" x2="-1.525" y2="-3.125" width="0.1016" layer="51"/>
<smd name="1" x="-1.5" y="0" dx="1.8" dy="6.9" layer="1"/>
<smd name="2" x="1.5" y="0" dx="1.8" dy="6.9" layer="1"/>
<text x="-1.6" y="3.55" size="1.016" layer="25">&gt;NAME</text>
<text x="-1.6" y="-4.625" size="1.016" layer="27">&gt;VALUE</text>
<rectangle x1="-1.6" y1="-3.2" x2="-1.1" y2="3.2" layer="51"/>
<rectangle x1="1.1" y1="-3.2" x2="1.6" y2="3.2" layer="51"/>
</package>
<package name="C2220K">
<description>&lt;b&gt;Ceramic Chip Capacitor KEMET 2220 reflow solder&lt;/b&gt;&lt;p&gt;Metric Code Size 5650</description>
<wire x1="-2.725" y1="2.425" x2="2.725" y2="2.425" width="0.1016" layer="51"/>
<wire x1="2.725" y1="-2.425" x2="-2.725" y2="-2.425" width="0.1016" layer="51"/>
<smd name="1" x="-2.55" y="0" dx="1.85" dy="5.5" layer="1"/>
<smd name="2" x="2.55" y="0" dx="1.85" dy="5.5" layer="1"/>
<text x="-2.8" y="2.95" size="1.016" layer="25">&gt;NAME</text>
<text x="-2.8" y="-3.975" size="1.016" layer="27">&gt;VALUE</text>
<rectangle x1="-2.8" y1="-2.5" x2="-2.2" y2="2.5" layer="51"/>
<rectangle x1="2.2" y1="-2.5" x2="2.8" y2="2.5" layer="51"/>
</package>
<package name="C2225K">
<description>&lt;b&gt;Ceramic Chip Capacitor KEMET 2225 reflow solder&lt;/b&gt;&lt;p&gt;Metric Code Size 5664</description>
<wire x1="-2.725" y1="3.075" x2="2.725" y2="3.075" width="0.1016" layer="51"/>
<wire x1="2.725" y1="-3.075" x2="-2.725" y2="-3.075" width="0.1016" layer="51"/>
<smd name="1" x="-2.55" y="0" dx="1.85" dy="6.8" layer="1"/>
<smd name="2" x="2.55" y="0" dx="1.85" dy="6.8" layer="1"/>
<text x="-2.8" y="3.6" size="1.016" layer="25">&gt;NAME</text>
<text x="-2.8" y="-4.575" size="1.016" layer="27">&gt;VALUE</text>
<rectangle x1="-2.8" y1="-3.15" x2="-2.2" y2="3.15" layer="51"/>
<rectangle x1="2.2" y1="-3.15" x2="2.8" y2="3.15" layer="51"/>
</package>
<package name="HPC0201">
<description>&lt;b&gt; &lt;/b&gt;&lt;p&gt;
Source: http://www.vishay.com/docs/10129/hpc0201a.pdf</description>
<smd name="1" x="-0.18" y="0" dx="0.2" dy="0.35" layer="1"/>
<smd name="2" x="0.18" y="0" dx="0.2" dy="0.35" layer="1"/>
<text x="-0.75" y="0.74" size="1.27" layer="25">&gt;NAME</text>
<text x="-0.785" y="-1.865" size="1.27" layer="27">&gt;VALUE</text>
<rectangle x1="-0.305" y1="-0.15" x2="0.305" y2="0.15" layer="51"/>
</package>
<package name="C0201">
<description>Source: http://www.avxcorp.com/docs/catalogs/cx5r.pdf</description>
<smd name="1" x="-0.25" y="0" dx="0.25" dy="0.35" layer="1"/>
<smd name="2" x="0.25" y="0" dx="0.25" dy="0.35" layer="1"/>
<text x="-0.635" y="0.635" size="1.27" layer="25">&gt;NAME</text>
<text x="-0.635" y="-1.905" size="1.27" layer="27">&gt;VALUE</text>
<rectangle x1="-0.3" y1="-0.15" x2="-0.15" y2="0.15" layer="51"/>
<rectangle x1="0.15" y1="-0.15" x2="0.3" y2="0.15" layer="51"/>
<rectangle x1="-0.15" y1="0.1" x2="0.15" y2="0.15" layer="51"/>
<rectangle x1="-0.15" y1="-0.15" x2="0.15" y2="-0.1" layer="51"/>
</package>
<package name="C1808">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;&lt;p&gt;
Source: AVX .. aphvc.pdf</description>
<wire x1="-1.4732" y1="0.9502" x2="1.4732" y2="0.9502" width="0.1016" layer="51"/>
<wire x1="-1.4478" y1="-0.9502" x2="1.4732" y2="-0.9502" width="0.1016" layer="51"/>
<smd name="1" x="-1.95" y="0" dx="1.6" dy="2.2" layer="1"/>
<smd name="2" x="1.95" y="0" dx="1.6" dy="2.2" layer="1"/>
<text x="-2.233" y="1.827" size="1.27" layer="25">&gt;NAME</text>
<text x="-2.233" y="-2.842" size="1.27" layer="27">&gt;VALUE</text>
<rectangle x1="-2.275" y1="-1.015" x2="-1.225" y2="1.015" layer="51"/>
<rectangle x1="1.225" y1="-1.015" x2="2.275" y2="1.015" layer="51"/>
</package>
<package name="C3640">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;&lt;p&gt;
Source: AVX .. aphvc.pdf</description>
<wire x1="-3.8322" y1="5.0496" x2="3.8322" y2="5.0496" width="0.1016" layer="51"/>
<wire x1="-3.8322" y1="-5.0496" x2="3.8322" y2="-5.0496" width="0.1016" layer="51"/>
<smd name="1" x="-4.267" y="0" dx="2.6" dy="10.7" layer="1"/>
<smd name="2" x="4.267" y="0" dx="2.6" dy="10.7" layer="1"/>
<text x="-4.647" y="6.465" size="1.27" layer="25">&gt;NAME</text>
<text x="-4.647" y="-7.255" size="1.27" layer="27">&gt;VALUE</text>
<rectangle x1="-4.57" y1="-5.1" x2="-3.05" y2="5.1" layer="51"/>
<rectangle x1="3.05" y1="-5.1" x2="4.5688" y2="5.1" layer="51"/>
</package>
<package name="C01005">
<description>&lt;b&gt;CAPACITOR&lt;/b&gt;</description>
<wire x1="-1.473" y1="0.483" x2="1.473" y2="0.483" width="0.0508" layer="39"/>
<wire x1="1.473" y1="0.483" x2="1.473" y2="-0.483" width="0.0508" layer="39"/>
<wire x1="1.473" y1="-0.483" x2="-1.473" y2="-0.483" width="0.0508" layer="39"/>
<wire x1="-1.473" y1="-0.483" x2="-1.473" y2="0.483" width="0.0508" layer="39"/>
<rectangle x1="-0.1999" y1="-0.3" x2="0.1999" y2="0.3" layer="35"/>
<smd name="1" x="-0.1625" y="0" dx="0.2" dy="0.25" layer="1"/>
<smd name="2" x="0.1625" y="0" dx="0.2" dy="0.25" layer="1"/>
<text x="-0.4" y="0.3" size="1.27" layer="25">&gt;NAME</text>
<text x="-0.4" y="-1.6" size="1.27" layer="27">&gt;VALUE</text>
<rectangle x1="-0.2" y1="-0.1" x2="-0.075" y2="0.1" layer="51"/>
<rectangle x1="0.075" y1="-0.1" x2="0.2" y2="0.1" layer="51"/>
<rectangle x1="-0.15" y1="0.05" x2="0.15" y2="0.1" layer="51"/>
<rectangle x1="-0.15" y1="-0.1" x2="0.15" y2="-0.05" layer="51"/>
</package>
</packages>
<symbols>
<symbol name="R-EU-1">
<wire x1="-2.54" y1="-0.889" x2="2.54" y2="-0.889" width="0.254" layer="94"/>
<wire x1="2.54" y1="0.889" x2="-2.54" y2="0.889" width="0.254" layer="94"/>
<wire x1="2.54" y1="-0.889" x2="2.54" y2="0.889" width="0.254" layer="94"/>
<wire x1="-2.54" y1="-0.889" x2="-2.54" y2="0.889" width="0.254" layer="94"/>
<text x="-3.81" y="1.4986" size="1.778" layer="95">&gt;NAME</text>
<text x="-3.81" y="-3.302" size="1.778" layer="96">&gt;VALUE</text>
<pin name="2" x="5.08" y="0" visible="off" length="short" direction="pas" swaplevel="1" rot="R180"/>
<pin name="1" x="-5.08" y="0" visible="off" length="short" direction="pas" swaplevel="1"/>
</symbol>
<symbol name="C-EU-1">
<wire x1="0" y1="0" x2="0" y2="-0.508" width="0.1524" layer="94"/>
<wire x1="0" y1="-2.54" x2="0" y2="-2.032" width="0.1524" layer="94"/>
<text x="1.524" y="0.381" size="1.778" layer="95">&gt;NAME</text>
<text x="1.524" y="-4.699" size="1.778" layer="96">&gt;VALUE</text>
<rectangle x1="-2.032" y1="-2.032" x2="2.032" y2="-1.524" layer="94"/>
<rectangle x1="-2.032" y1="-1.016" x2="2.032" y2="-0.508" layer="94"/>
<pin name="1" x="0" y="2.54" visible="off" length="short" direction="pas" swaplevel="1" rot="R270"/>
<pin name="2" x="0" y="-5.08" visible="off" length="short" direction="pas" swaplevel="1" rot="R90"/>
</symbol>
</symbols>
<devicesets>
<deviceset name="R-EU_" prefix="R" uservalue="yes">
<description>&lt;B&gt;RESISTOR&lt;/B&gt;, European symbol</description>
<gates>
<gate name="G$1" symbol="R-EU-1" x="0" y="0"/>
</gates>
<devices>
<device name="R0402" package="R0402">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="R0603" package="R0603">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="R0805" package="R0805">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="R0805W" package="R0805W">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="R1206" package="R1206">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="R1206W" package="R1206W">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="R1210" package="R1210">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="R1210W" package="R1210W">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="R2010" package="R2010">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="R2010W" package="R2010W">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="R2012" package="R2012">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="R2012W" package="R2012W">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="R2512" package="R2512">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="R2512W" package="R2512W">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="R3216" package="R3216">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="R3216W" package="R3216W">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="R3225" package="R3225">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="R3225W" package="R3225W">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="R5025" package="R5025">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="R5025W" package="R5025W">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="R6332" package="R6332">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="R6332W" package="R6332W">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="M0805" package="M0805">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="M1206" package="M1206">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="M1406" package="M1406">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="M2012" package="M2012">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="M2309" package="M2309">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="M3216" package="M3216">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="M3516" package="M3516">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="M5923" package="M5923">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="0204/5" package="0204/5">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="0204/7" package="0204/7">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="0204/2V" package="0204V">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="0207/10" package="0207/10">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="0207/12" package="0207/12">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="0207/15" package="0207/15">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="0207/2V" package="0207/2V">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="0207/5V" package="0207/5V">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="0207/7" package="0207/7">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="0309/10" package="0309/10">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="0309/12" package="0309/12">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="0309/V" package="0309V">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="0411/12" package="0411/12">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="0411/15" package="0411/15">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="0411/3V" package="0411V">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="0414/15" package="0414/15">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="0414/5V" package="0414V">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="0617/17" package="0617/17">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="0617/22" package="0617/22">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="0617/5V" package="0617V">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="0922/22" package="0922/22">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="0613/5V" package="P0613V">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="0613/15" package="P0613/15">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="0817/22" package="P0817/22">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="0817/7V" package="P0817V">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="V234/12" package="V234/12">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="V235/17" package="V235/17">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="V526-0" package="V526-0">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="MELF0102R" package="MINI_MELF-0102R">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="MELF0102W" package="MINI_MELF-0102W">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="MELF0204R" package="MINI_MELF-0204R">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="MELF0204W" package="MINI_MELF-0204W">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="MELF0207R" package="MINI_MELF-0207R">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="MELF0207W" package="MINI_MELF-0207W">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="0922V" package="0922V">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="RDH/15" package="RDH/15">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="MELF0102AX" package="MINI_MELF-0102AX">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="R0201" package="R0201">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="VTA52" package="VTA52">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="VTA53" package="VTA53">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="VTA54" package="VTA54">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="VTA55" package="VTA55">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="VTA56" package="VTA56">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="VMTA55" package="VMTA55">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="VMTB60" package="VMTB60">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="R4527" package="R4527">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="WSC0001" package="WSC0001">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="WSC0002" package="WSC0002">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="WSC01/2" package="WSC01/2">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="WSC2515" package="WSC2515">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="WSC4527" package="WSC4527">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="WSC6927" package="WSC6927">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="R1218" package="R1218">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="1812X7R" package="1812X7R">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="PRL1632" package="PRL1632">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="01005" package="R01005">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="C-EU" prefix="C" uservalue="yes">
<description>&lt;B&gt;CAPACITOR&lt;/B&gt;, European symbol</description>
<gates>
<gate name="G$1" symbol="C-EU-1" x="0" y="0"/>
</gates>
<devices>
<device name="C0402" package="C0402">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="C0504" package="C0504">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="C0603" package="C0603">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="C0805" package="C0805">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="C1206" package="C1206">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="C1210" package="C1210">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="C1310" package="C1310">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="C1608" package="C1608">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="C1812" package="C1812">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="C1825" package="C1825">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="C2012" package="C2012">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="C3216" package="C3216">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="C3225" package="C3225">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="C4532" package="C4532">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="C4564" package="C4564">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="025-024X044" package="C025-024X044">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="025-025X050" package="C025-025X050">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="025-030X050" package="C025-030X050">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="025-040X050" package="C025-040X050">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="025-050X050" package="C025-050X050">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="025-060X050" package="C025-060X050">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="C025_050-024X070" package="C025_050-024X070">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="025_050-025X075" package="C025_050-025X075">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="025_050-035X075" package="C025_050-035X075">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="025_050-045X075" package="C025_050-045X075">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="025_050-055X075" package="C025_050-055X075">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="050-024X044" package="C050-024X044">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="050-025X075" package="C050-025X075">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="050-045X075" package="C050-045X075">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="050-030X075" package="C050-030X075">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="050-050X075" package="C050-050X075">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="050-055X075" package="C050-055X075">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="050-075X075" package="C050-075X075">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="050H075X075" package="C050H075X075">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="075-032X103" package="C075-032X103">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="075-042X103" package="C075-042X103">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="075-052X106" package="C075-052X106">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="102-043X133" package="C102-043X133">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="102-054X133" package="C102-054X133">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="102-064X133" package="C102-064X133">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="102_152-062X184" package="C102_152-062X184">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="150-054X183" package="C150-054X183">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="150-064X183" package="C150-064X183">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="150-072X183" package="C150-072X183">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="150-084X183" package="C150-084X183">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="150-091X182" package="C150-091X182">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="225-062X268" package="C225-062X268">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="225-074X268" package="C225-074X268">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="225-087X268" package="C225-087X268">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="225-108X268" package="C225-108X268">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="225-113X268" package="C225-113X268">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="275-093X316" package="C275-093X316">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="275-113X316" package="C275-113X316">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="275-134X316" package="C275-134X316">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="275-205X316" package="C275-205X316">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="325-137X374" package="C325-137X374">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="325-162X374" package="C325-162X374">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="325-182X374" package="C325-182X374">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="375-192X418" package="C375-192X418">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="375-203X418" package="C375-203X418">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="050-035X075" package="C050-035X075">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="375-155X418" package="C375-155X418">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="075-063X106" package="C075-063X106">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="275-154X316" package="C275-154X316">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="275-173X316" package="C275-173X316">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="C0402K" package="C0402K">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="C0603K" package="C0603K">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="C0805K" package="C0805K">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="C1206K" package="C1206K">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="C1210K" package="C1210K">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="C1812K" package="C1812K">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="C1825K" package="C1825K">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="C2220K" package="C2220K">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="C2225K" package="C2225K">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="HPC0201" package="HPC0201">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="C0201" package="C0201">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="C1808" package="C1808">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="C3640" package="C3640">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="01005" package="C01005">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
</devicesets>
</library>
<library name="fdn327n">
<description>&lt;b&gt;Fairchild FDN327N Field Effect Transistor&lt;/b&gt;&lt;br&gt;
&lt;br&gt;
Version 1.0&lt;br&gt;
&amp;copy; 2018 Samuel Lourenço</description>
<packages>
<package name="SOT23">
<description>&lt;b&gt;SOT-23 Plastic Small Outline&lt;/b&gt;</description>
<wire x1="1.45" y1="0.65" x2="1.45" y2="-0.37" width="0.1524" layer="21"/>
<wire x1="1.45" y1="-0.37" x2="1.45" y2="-0.65" width="0.1524" layer="51"/>
<wire x1="-0.37" y1="-0.65" x2="0.37" y2="-0.65" width="0.1524" layer="21"/>
<wire x1="-1.45" y1="-0.65" x2="-1.45" y2="-0.37" width="0.1524" layer="51"/>
<wire x1="-1.45" y1="-0.37" x2="-1.45" y2="0.65" width="0.1524" layer="21"/>
<wire x1="-1.45" y1="0.65" x2="-0.58" y2="0.65" width="0.1524" layer="21"/>
<wire x1="0.58" y1="0.65" x2="1.45" y2="0.65" width="0.1524" layer="21"/>
<smd name="1" x="-0.95" y="-1" dx="0.8" dy="0.9" layer="1"/>
<smd name="2" x="0.95" y="-1" dx="0.8" dy="0.9" layer="1"/>
<smd name="3" x="0" y="1" dx="0.8" dy="0.9" layer="1"/>
<text x="-1.85" y="-0.6" size="1.27" layer="25" rot="R90">&gt;NAME</text>
<text x="3.15" y="-0.6" size="1.27" layer="27" rot="R90">&gt;VALUE</text>
<rectangle x1="-1.15" y1="-1.2" x2="-0.75" y2="-0.65" layer="51"/>
<rectangle x1="-0.2" y1="0.65" x2="0.2" y2="1.2" layer="51"/>
<rectangle x1="0.75" y1="-1.2" x2="1.15" y2="-0.65" layer="51"/>
<wire x1="-1.45" y1="-0.65" x2="-0.37" y2="-0.65" width="0.1524" layer="51"/>
<wire x1="0.37" y1="-0.65" x2="1.45" y2="-0.65" width="0.1524" layer="51"/>
<wire x1="-0.58" y1="0.65" x2="0.58" y2="0.65" width="0.1524" layer="51"/>
<rectangle x1="-0.6" y1="-0.4" x2="0.6" y2="0.4" layer="35"/>
</package>
</packages>
<symbols>
<symbol name="N-MOSFET">
<wire x1="0.762" y1="0.762" x2="0.762" y2="0" width="0.254" layer="94"/>
<wire x1="0.762" y1="0" x2="0.762" y2="-0.762" width="0.254" layer="94"/>
<wire x1="0.762" y1="3.175" x2="0.762" y2="2.54" width="0.254" layer="94"/>
<wire x1="0.762" y1="2.54" x2="0.762" y2="1.905" width="0.254" layer="94"/>
<wire x1="0.762" y1="0" x2="2.54" y2="0" width="0.1524" layer="94"/>
<wire x1="2.54" y1="0" x2="2.54" y2="-2.54" width="0.1524" layer="94"/>
<wire x1="0.762" y1="-1.905" x2="0.762" y2="-2.54" width="0.254" layer="94"/>
<wire x1="0.762" y1="-2.54" x2="0.762" y2="-3.175" width="0.254" layer="94"/>
<wire x1="0" y1="2.54" x2="0" y2="-2.54" width="0.254" layer="94"/>
<wire x1="2.54" y1="-2.54" x2="0.762" y2="-2.54" width="0.1524" layer="94"/>
<wire x1="3.81" y1="2.54" x2="3.81" y2="0.508" width="0.1524" layer="94"/>
<wire x1="3.81" y1="0.508" x2="3.81" y2="-2.54" width="0.1524" layer="94"/>
<wire x1="2.54" y1="-2.54" x2="3.81" y2="-2.54" width="0.1524" layer="94"/>
<wire x1="0.762" y1="2.54" x2="3.81" y2="2.54" width="0.1524" layer="94"/>
<wire x1="4.572" y1="0.762" x2="4.318" y2="0.508" width="0.1524" layer="94"/>
<wire x1="4.318" y1="0.508" x2="3.81" y2="0.508" width="0.1524" layer="94"/>
<wire x1="3.81" y1="0.508" x2="3.302" y2="0.508" width="0.1524" layer="94"/>
<wire x1="3.302" y1="0.508" x2="3.048" y2="0.254" width="0.1524" layer="94"/>
<circle x="2.54" y="-2.54" radius="0.3592" width="0" layer="94"/>
<circle x="2.54" y="2.54" radius="0.3592" width="0" layer="94"/>
<text x="-11.43" y="0" size="1.778" layer="96">&gt;VALUE</text>
<text x="-11.43" y="2.54" size="1.778" layer="95">&gt;NAME</text>
<pin name="S" x="2.54" y="-5.08" visible="off" length="short" direction="pas" rot="R90"/>
<pin name="G" x="-2.54" y="-2.54" visible="off" length="short" direction="pas"/>
<pin name="D" x="2.54" y="5.08" visible="off" length="short" direction="pas" rot="R270"/>
<polygon width="0.1524" layer="94">
<vertex x="3.81" y="0.508"/>
<vertex x="3.302" y="-0.254"/>
<vertex x="4.318" y="-0.254"/>
</polygon>
<polygon width="0.1524" layer="94">
<vertex x="1.016" y="0"/>
<vertex x="2.032" y="0.762"/>
<vertex x="2.032" y="-0.762"/>
</polygon>
</symbol>
</symbols>
<devicesets>
<deviceset name="FDN327N" prefix="Q">
<description>&lt;b&gt;FDN327N&lt;/b&gt; N-Channel 1.8 Vgs Specified PowerTrench&amp;reg; MOSFET&lt;br&gt;
&lt;br&gt;
Source: &lt;a href="http://www.fairchildsemi.com/datasheets/FD/FDN327N.pdf"&gt;http://www.fairchildsemi.com/datasheets/FD/FDN327N.pdf&lt;/a&gt;</description>
<gates>
<gate name="G$1" symbol="N-MOSFET" x="0" y="0"/>
</gates>
<devices>
<device name="" package="SOT23">
<connects>
<connect gate="G$1" pin="D" pad="3"/>
<connect gate="G$1" pin="G" pad="1"/>
<connect gate="G$1" pin="S" pad="2"/>
</connects>
<technologies>
<technology name="">
<attribute name="MF" value="Fairchild" constant="no"/>
<attribute name="MPN" value="FDN327N" constant="no"/>
<attribute name="OC_FARNELL" value="1471048" constant="no"/>
<attribute name="OC_NEWARK" value="82C2523" constant="no"/>
</technology>
</technologies>
</device>
</devices>
</deviceset>
</devicesets>
</library>
<library name="pin-headers">
<description>&lt;b&gt;Pin headers&lt;/b&gt;&lt;br&gt;
&lt;br&gt;
Version 1.0&lt;br&gt;
&amp;copy; 2025 Samuel Lourenço</description>
<packages>
<package name="PINHDR-3X1P90">
<description>&lt;b&gt;3-pin header&lt;/b&gt; - Single row, 90 degrees</description>
<pad name="1" x="-2.54" y="-3.556" drill="0.9" shape="long" rot="R90"/>
<pad name="2" x="0" y="-3.556" drill="0.9" shape="long" rot="R90"/>
<pad name="3" x="2.54" y="-3.556" drill="0.9" shape="long" rot="R90"/>
<wire x1="-3.81" y1="0" x2="-3.175" y2="0" width="0.1524" layer="21"/>
<wire x1="-3.175" y1="0" x2="-2.86" y2="0" width="0.1524" layer="21"/>
<wire x1="-2.86" y1="0" x2="-2.22" y2="0" width="0.1524" layer="21"/>
<wire x1="-2.22" y1="0" x2="-1.905" y2="0" width="0.1524" layer="21"/>
<wire x1="-1.905" y1="0" x2="-1.27" y2="0" width="0.1524" layer="21"/>
<wire x1="-1.27" y1="0" x2="-0.635" y2="0" width="0.1524" layer="21"/>
<wire x1="-0.635" y1="0" x2="-0.32" y2="0" width="0.1524" layer="21"/>
<wire x1="-0.32" y1="0" x2="0.32" y2="0" width="0.1524" layer="21"/>
<wire x1="0.32" y1="0" x2="0.635" y2="0" width="0.1524" layer="21"/>
<wire x1="0.635" y1="0" x2="1.27" y2="0" width="0.1524" layer="21"/>
<wire x1="1.27" y1="0" x2="1.905" y2="0" width="0.1524" layer="21"/>
<wire x1="1.905" y1="0" x2="2.22" y2="0" width="0.1524" layer="21"/>
<wire x1="3.175" y1="0" x2="3.81" y2="0" width="0.1524" layer="21"/>
<wire x1="2.22" y1="0" x2="2.86" y2="0" width="0.1524" layer="21"/>
<wire x1="2.86" y1="0" x2="3.175" y2="0" width="0.1524" layer="21"/>
<wire x1="3.81" y1="0" x2="3.81" y2="-2.286" width="0.1524" layer="21"/>
<wire x1="3.81" y1="-2.286" x2="3.22" y2="-2.286" width="0.1524" layer="21"/>
<wire x1="1.76" y1="-2.286" x2="1.27" y2="-2.286" width="0.1524" layer="21"/>
<wire x1="1.27" y1="-2.286" x2="0.78" y2="-2.286" width="0.1524" layer="21"/>
<wire x1="-0.78" y1="-2.286" x2="-1.27" y2="-2.286" width="0.1524" layer="21"/>
<wire x1="-1.27" y1="-2.286" x2="-1.76" y2="-2.286" width="0.1524" layer="21"/>
<wire x1="-3.22" y1="-2.286" x2="-3.81" y2="-2.286" width="0.1524" layer="21"/>
<wire x1="-3.81" y1="-2.286" x2="-3.81" y2="0" width="0.1524" layer="21"/>
<wire x1="-1.27" y1="0" x2="-1.27" y2="-2.286" width="0.1016" layer="21"/>
<wire x1="1.27" y1="0" x2="1.27" y2="-2.286" width="0.1016" layer="21"/>
<wire x1="-2.86" y1="0" x2="-2.86" y2="5.6" width="0.1524" layer="21"/>
<wire x1="-2.86" y1="5.6" x2="-2.22" y2="5.6" width="0.1016" layer="21"/>
<wire x1="-2.22" y1="5.6" x2="-2.22" y2="0" width="0.1524" layer="21"/>
<wire x1="-2.86" y1="5.6" x2="-2.73" y2="6" width="0.1524" layer="21"/>
<wire x1="-2.73" y1="6" x2="-2.35" y2="6" width="0.1524" layer="21"/>
<wire x1="-2.35" y1="6" x2="-2.22" y2="5.6" width="0.1524" layer="21"/>
<wire x1="-0.32" y1="0" x2="-0.32" y2="5.6" width="0.1524" layer="21"/>
<wire x1="-0.32" y1="5.6" x2="0.32" y2="5.6" width="0.1016" layer="21"/>
<wire x1="0.32" y1="5.6" x2="0.32" y2="0" width="0.1524" layer="21"/>
<wire x1="-0.32" y1="5.6" x2="-0.19" y2="6" width="0.1524" layer="21"/>
<wire x1="-0.19" y1="6" x2="0.19" y2="6" width="0.1524" layer="21"/>
<wire x1="0.19" y1="6" x2="0.32" y2="5.6" width="0.1524" layer="21"/>
<wire x1="2.22" y1="0" x2="2.22" y2="5.6" width="0.1524" layer="21"/>
<wire x1="2.22" y1="5.6" x2="2.86" y2="5.6" width="0.1016" layer="21"/>
<wire x1="2.86" y1="5.6" x2="2.86" y2="0" width="0.1524" layer="21"/>
<wire x1="2.22" y1="5.6" x2="2.35" y2="6" width="0.1524" layer="21"/>
<wire x1="2.35" y1="6" x2="2.73" y2="6" width="0.1524" layer="21"/>
<wire x1="2.73" y1="6" x2="2.86" y2="5.6" width="0.1524" layer="21"/>
<wire x1="-3.175" y1="0" x2="-3.175" y2="-2.27" width="0.1016" layer="21"/>
<wire x1="-1.905" y1="0" x2="-1.905" y2="-2.27" width="0.1016" layer="21"/>
<wire x1="-0.635" y1="0" x2="-0.635" y2="-2.27" width="0.1016" layer="21"/>
<wire x1="0.635" y1="0" x2="0.635" y2="-2.27" width="0.1016" layer="21"/>
<wire x1="1.905" y1="0" x2="1.905" y2="-2.27" width="0.1016" layer="21"/>
<wire x1="3.175" y1="0" x2="3.175" y2="-2.27" width="0.1016" layer="21"/>
<wire x1="-3.22" y1="-2.286" x2="-3.175" y2="-2.286" width="0.1524" layer="51"/>
<wire x1="-3.175" y1="-2.286" x2="-2.86" y2="-2.286" width="0.1524" layer="51"/>
<wire x1="-2.86" y1="-2.286" x2="-2.86" y2="-3.876" width="0.1524" layer="51"/>
<wire x1="-2.86" y1="-3.876" x2="-2.22" y2="-3.876" width="0.1524" layer="51"/>
<wire x1="-2.22" y1="-3.876" x2="-2.22" y2="-2.286" width="0.1524" layer="51"/>
<wire x1="-2.22" y1="-2.286" x2="-1.905" y2="-2.286" width="0.1524" layer="51"/>
<wire x1="-1.905" y1="-2.286" x2="-1.76" y2="-2.286" width="0.1524" layer="51"/>
<wire x1="-2.86" y1="-2.286" x2="-2.22" y2="-2.286" width="0.1524" layer="51"/>
<wire x1="-3.175" y1="-2.27" x2="-3.175" y2="-2.286" width="0.1016" layer="51"/>
<wire x1="-1.905" y1="-2.27" x2="-1.905" y2="-2.286" width="0.1016" layer="51"/>
<wire x1="-0.78" y1="-2.286" x2="-0.635" y2="-2.286" width="0.1524" layer="51"/>
<wire x1="-0.635" y1="-2.286" x2="-0.32" y2="-2.286" width="0.1524" layer="51"/>
<wire x1="-0.32" y1="-2.286" x2="-0.32" y2="-3.876" width="0.1524" layer="51"/>
<wire x1="-0.32" y1="-3.876" x2="0.32" y2="-3.876" width="0.1524" layer="51"/>
<wire x1="0.32" y1="-3.876" x2="0.32" y2="-2.286" width="0.1524" layer="51"/>
<wire x1="0.32" y1="-2.286" x2="0.635" y2="-2.286" width="0.1524" layer="51"/>
<wire x1="0.635" y1="-2.286" x2="0.78" y2="-2.286" width="0.1524" layer="51"/>
<wire x1="-0.32" y1="-2.286" x2="0.32" y2="-2.286" width="0.1524" layer="51"/>
<wire x1="-0.635" y1="-2.27" x2="-0.635" y2="-2.286" width="0.1016" layer="51"/>
<wire x1="0.635" y1="-2.27" x2="0.635" y2="-2.286" width="0.1016" layer="51"/>
<wire x1="1.76" y1="-2.286" x2="1.905" y2="-2.286" width="0.1524" layer="51"/>
<wire x1="1.905" y1="-2.286" x2="2.22" y2="-2.286" width="0.1524" layer="51"/>
<wire x1="2.22" y1="-2.286" x2="2.22" y2="-3.876" width="0.1524" layer="51"/>
<wire x1="2.22" y1="-3.876" x2="2.86" y2="-3.876" width="0.1524" layer="51"/>
<wire x1="2.86" y1="-3.876" x2="2.86" y2="-2.286" width="0.1524" layer="51"/>
<wire x1="2.86" y1="-2.286" x2="3.175" y2="-2.286" width="0.1524" layer="51"/>
<wire x1="3.175" y1="-2.286" x2="3.22" y2="-2.286" width="0.1524" layer="51"/>
<wire x1="2.22" y1="-2.286" x2="2.86" y2="-2.286" width="0.1524" layer="51"/>
<wire x1="1.905" y1="-2.27" x2="1.905" y2="-2.286" width="0.1016" layer="51"/>
<wire x1="3.175" y1="-2.27" x2="3.175" y2="-2.286" width="0.1016" layer="51"/>
<text x="-3.81" y="-6.985" size="1.27" layer="25">&gt;NAME</text>
</package>
<package name="PINHDR-3X1P">
<description>&lt;b&gt;3-pin header&lt;/b&gt; - Single row</description>
<pad name="1" x="-2.54" y="0" drill="0.9" shape="long" rot="R90"/>
<pad name="2" x="0" y="0" drill="0.9" shape="long" rot="R90"/>
<pad name="3" x="2.54" y="0" drill="0.9" shape="long" rot="R90"/>
<wire x1="-3.81" y1="0.635" x2="-3.81" y2="-0.635" width="0.1524" layer="21"/>
<wire x1="-3.81" y1="-0.635" x2="-3.315" y2="-1.13" width="0.1524" layer="21"/>
<wire x1="-1.765" y1="-1.13" x2="-1.27" y2="-0.635" width="0.1524" layer="21"/>
<wire x1="-1.27" y1="-0.635" x2="-0.775" y2="-1.13" width="0.1524" layer="21"/>
<wire x1="0.775" y1="-1.13" x2="1.27" y2="-0.635" width="0.1524" layer="21"/>
<wire x1="1.27" y1="-0.635" x2="1.765" y2="-1.13" width="0.1524" layer="21"/>
<wire x1="3.315" y1="-1.13" x2="3.81" y2="-0.635" width="0.1524" layer="21"/>
<wire x1="3.81" y1="-0.635" x2="3.81" y2="0.635" width="0.1524" layer="21"/>
<wire x1="3.81" y1="0.635" x2="3.315" y2="1.13" width="0.1524" layer="21"/>
<wire x1="1.765" y1="1.13" x2="1.27" y2="0.635" width="0.1524" layer="21"/>
<wire x1="1.27" y1="0.635" x2="0.775" y2="1.13" width="0.1524" layer="21"/>
<wire x1="-0.775" y1="1.13" x2="-1.27" y2="0.635" width="0.1524" layer="21"/>
<wire x1="-1.27" y1="0.635" x2="-1.765" y2="1.13" width="0.1524" layer="21"/>
<wire x1="-3.315" y1="1.13" x2="-3.81" y2="0.635" width="0.1524" layer="21"/>
<wire x1="-1.27" y1="-0.635" x2="-1.27" y2="0.635" width="0.1016" layer="21"/>
<wire x1="1.27" y1="-0.635" x2="1.27" y2="0.635" width="0.1016" layer="21"/>
<wire x1="3.315" y1="1.13" x2="3.175" y2="1.27" width="0.1524" layer="51"/>
<wire x1="3.175" y1="1.27" x2="1.905" y2="1.27" width="0.1524" layer="51"/>
<wire x1="1.905" y1="1.27" x2="1.765" y2="1.13" width="0.1524" layer="51"/>
<wire x1="0.775" y1="1.13" x2="0.635" y2="1.27" width="0.1524" layer="51"/>
<wire x1="0.635" y1="1.27" x2="-0.635" y2="1.27" width="0.1524" layer="51"/>
<wire x1="-0.635" y1="1.27" x2="-0.775" y2="1.13" width="0.1524" layer="51"/>
<wire x1="-1.765" y1="1.13" x2="-1.905" y2="1.27" width="0.1524" layer="51"/>
<wire x1="-1.905" y1="1.27" x2="-3.175" y2="1.27" width="0.1524" layer="51"/>
<wire x1="-3.175" y1="1.27" x2="-3.315" y2="1.13" width="0.1524" layer="51"/>
<wire x1="-3.315" y1="-1.13" x2="-3.175" y2="-1.27" width="0.1524" layer="51"/>
<wire x1="-3.175" y1="-1.27" x2="-1.905" y2="-1.27" width="0.1524" layer="51"/>
<wire x1="-1.905" y1="-1.27" x2="-1.765" y2="-1.13" width="0.1524" layer="51"/>
<wire x1="-0.775" y1="-1.13" x2="-0.635" y2="-1.27" width="0.1524" layer="51"/>
<wire x1="-0.635" y1="-1.27" x2="0.635" y2="-1.27" width="0.1524" layer="51"/>
<wire x1="0.635" y1="-1.27" x2="0.775" y2="-1.13" width="0.1524" layer="51"/>
<wire x1="1.765" y1="-1.13" x2="1.905" y2="-1.27" width="0.1524" layer="51"/>
<wire x1="1.905" y1="-1.27" x2="3.175" y2="-1.27" width="0.1524" layer="51"/>
<wire x1="3.175" y1="-1.27" x2="3.315" y2="-1.13" width="0.1524" layer="51"/>
<text x="-3.81" y="1.905" size="1.27" layer="25">&gt;NAME</text>
</package>
<package name="PINHDR-5X2P">
<description>&lt;b&gt;10-pin header&lt;/b&gt; - Two rows</description>
<pad name="1" x="-5.08" y="-1.27" drill="0.9" diameter="1.8" shape="octagon"/>
<pad name="2" x="-5.08" y="1.27" drill="0.9" diameter="1.8" shape="octagon"/>
<pad name="3" x="-2.54" y="-1.27" drill="0.9" diameter="1.8" shape="octagon"/>
<pad name="4" x="-2.54" y="1.27" drill="0.9" diameter="1.8" shape="octagon"/>
<pad name="5" x="0" y="-1.27" drill="0.9" diameter="1.8" shape="octagon"/>
<pad name="6" x="0" y="1.27" drill="0.9" diameter="1.8" shape="octagon"/>
<pad name="7" x="2.54" y="-1.27" drill="0.9" diameter="1.8" shape="octagon"/>
<pad name="8" x="2.54" y="1.27" drill="0.9" diameter="1.8" shape="octagon"/>
<pad name="9" x="5.08" y="-1.27" drill="0.9" diameter="1.8" shape="octagon"/>
<pad name="10" x="5.08" y="1.27" drill="0.9" diameter="1.8" shape="octagon"/>
<wire x1="-6.35" y1="-1.905" x2="-6.35" y2="1.905" width="0.1524" layer="21"/>
<wire x1="-6.35" y1="1.905" x2="-5.715" y2="2.54" width="0.1524" layer="21"/>
<wire x1="-5.715" y1="2.54" x2="-4.445" y2="2.54" width="0.1524" layer="21"/>
<wire x1="-4.445" y1="2.54" x2="-3.81" y2="1.905" width="0.1524" layer="21"/>
<wire x1="-3.81" y1="1.905" x2="-3.81" y2="-1.905" width="0.1016" layer="21"/>
<wire x1="-3.81" y1="-1.905" x2="-4.445" y2="-2.54" width="0.1524" layer="21"/>
<wire x1="-4.445" y1="-2.54" x2="-5.715" y2="-2.54" width="0.1524" layer="21"/>
<wire x1="-5.715" y1="-2.54" x2="-6.35" y2="-1.905" width="0.1524" layer="21"/>
<wire x1="-3.81" y1="1.905" x2="-3.175" y2="2.54" width="0.1524" layer="21"/>
<wire x1="-3.175" y1="2.54" x2="-1.905" y2="2.54" width="0.1524" layer="21"/>
<wire x1="-1.905" y1="2.54" x2="-1.27" y2="1.905" width="0.1524" layer="21"/>
<wire x1="-1.27" y1="1.905" x2="-1.27" y2="-1.905" width="0.1016" layer="21"/>
<wire x1="-1.27" y1="-1.905" x2="-1.905" y2="-2.54" width="0.1524" layer="21"/>
<wire x1="-1.905" y1="-2.54" x2="-3.175" y2="-2.54" width="0.1524" layer="21"/>
<wire x1="-3.175" y1="-2.54" x2="-3.81" y2="-1.905" width="0.1524" layer="21"/>
<wire x1="-1.27" y1="1.905" x2="-0.635" y2="2.54" width="0.1524" layer="21"/>
<wire x1="-0.635" y1="2.54" x2="0.635" y2="2.54" width="0.1524" layer="21"/>
<wire x1="0.635" y1="2.54" x2="1.27" y2="1.905" width="0.1524" layer="21"/>
<wire x1="1.27" y1="1.905" x2="1.27" y2="-1.905" width="0.1016" layer="21"/>
<wire x1="1.27" y1="-1.905" x2="0.635" y2="-2.54" width="0.1524" layer="21"/>
<wire x1="0.635" y1="-2.54" x2="-0.635" y2="-2.54" width="0.1524" layer="21"/>
<wire x1="-0.635" y1="-2.54" x2="-1.27" y2="-1.905" width="0.1524" layer="21"/>
<wire x1="1.27" y1="1.905" x2="1.905" y2="2.54" width="0.1524" layer="21"/>
<wire x1="1.905" y1="2.54" x2="3.175" y2="2.54" width="0.1524" layer="21"/>
<wire x1="3.175" y1="2.54" x2="3.81" y2="1.905" width="0.1524" layer="21"/>
<wire x1="3.81" y1="1.905" x2="3.81" y2="-1.905" width="0.1016" layer="21"/>
<wire x1="3.81" y1="-1.905" x2="3.175" y2="-2.54" width="0.1524" layer="21"/>
<wire x1="3.175" y1="-2.54" x2="1.905" y2="-2.54" width="0.1524" layer="21"/>
<wire x1="1.905" y1="-2.54" x2="1.27" y2="-1.905" width="0.1524" layer="21"/>
<wire x1="3.81" y1="1.905" x2="4.445" y2="2.54" width="0.1524" layer="21"/>
<wire x1="4.445" y1="2.54" x2="5.715" y2="2.54" width="0.1524" layer="21"/>
<wire x1="5.715" y1="2.54" x2="6.35" y2="1.905" width="0.1524" layer="21"/>
<wire x1="6.35" y1="1.905" x2="6.35" y2="-1.905" width="0.1524" layer="21"/>
<wire x1="6.35" y1="-1.905" x2="5.715" y2="-2.54" width="0.1524" layer="21"/>
<wire x1="5.715" y1="-2.54" x2="4.445" y2="-2.54" width="0.1524" layer="21"/>
<wire x1="4.445" y1="-2.54" x2="3.81" y2="-1.905" width="0.1524" layer="21"/>
<text x="-6.35" y="3.175" size="1.27" layer="25">&gt;NAME</text>
</package>
<package name="PINHDR-5X2P90">
<description>&lt;b&gt;10-pin header&lt;/b&gt; - Two rows, 90 degrees</description>
<pad name="1" x="-5.08" y="-6.096" drill="0.9" diameter="1.8" shape="octagon"/>
<pad name="2" x="-5.08" y="-3.556" drill="0.9" diameter="1.8" shape="octagon"/>
<pad name="3" x="-2.54" y="-6.096" drill="0.9" diameter="1.8" shape="octagon"/>
<pad name="4" x="-2.54" y="-3.556" drill="0.9" diameter="1.8" shape="octagon"/>
<pad name="5" x="0" y="-6.096" drill="0.9" diameter="1.8" shape="octagon"/>
<pad name="6" x="0" y="-3.556" drill="0.9" diameter="1.8" shape="octagon"/>
<pad name="7" x="2.54" y="-6.096" drill="0.9" diameter="1.8" shape="octagon"/>
<pad name="8" x="2.54" y="-3.556" drill="0.9" diameter="1.8" shape="octagon"/>
<pad name="9" x="5.08" y="-6.096" drill="0.9" diameter="1.8" shape="octagon"/>
<pad name="10" x="5.08" y="-3.556" drill="0.9" diameter="1.8" shape="octagon"/>
<wire x1="-6.35" y1="0" x2="-5.715" y2="0" width="0.1524" layer="21"/>
<wire x1="-5.715" y1="0" x2="-5.4" y2="0" width="0.1524" layer="21"/>
<wire x1="-5.4" y1="0" x2="-4.76" y2="0" width="0.1524" layer="21"/>
<wire x1="-4.76" y1="0" x2="-4.445" y2="0" width="0.1524" layer="21"/>
<wire x1="-4.445" y1="0" x2="-3.81" y2="0" width="0.1524" layer="21"/>
<wire x1="-3.81" y1="0" x2="-3.175" y2="0" width="0.1524" layer="21"/>
<wire x1="-3.175" y1="0" x2="-2.86" y2="0" width="0.1524" layer="21"/>
<wire x1="-2.86" y1="0" x2="-2.22" y2="0" width="0.1524" layer="21"/>
<wire x1="-2.22" y1="0" x2="-1.905" y2="0" width="0.1524" layer="21"/>
<wire x1="-1.905" y1="0" x2="-1.27" y2="0" width="0.1524" layer="21"/>
<wire x1="-1.27" y1="0" x2="-0.635" y2="0" width="0.1524" layer="21"/>
<wire x1="-0.635" y1="0" x2="-0.32" y2="0" width="0.1524" layer="21"/>
<wire x1="-0.32" y1="0" x2="0.32" y2="0" width="0.1524" layer="21"/>
<wire x1="0.32" y1="0" x2="0.635" y2="0" width="0.1524" layer="21"/>
<wire x1="0.635" y1="0" x2="1.27" y2="0" width="0.1524" layer="21"/>
<wire x1="1.27" y1="0" x2="1.905" y2="0" width="0.1524" layer="21"/>
<wire x1="1.905" y1="0" x2="2.22" y2="0" width="0.1524" layer="21"/>
<wire x1="2.22" y1="0" x2="2.86" y2="0" width="0.1524" layer="21"/>
<wire x1="2.86" y1="0" x2="3.175" y2="0" width="0.1524" layer="21"/>
<wire x1="3.175" y1="0" x2="3.81" y2="0" width="0.1524" layer="21"/>
<wire x1="3.81" y1="0" x2="4.445" y2="0" width="0.1524" layer="21"/>
<wire x1="4.445" y1="0" x2="4.76" y2="0" width="0.1524" layer="21"/>
<wire x1="4.76" y1="0" x2="5.4" y2="0" width="0.1524" layer="21"/>
<wire x1="5.4" y1="0" x2="5.715" y2="0" width="0.1524" layer="21"/>
<wire x1="5.715" y1="0" x2="6.35" y2="0" width="0.1524" layer="21"/>
<wire x1="6.35" y1="0" x2="6.35" y2="-2.286" width="0.1524" layer="21"/>
<wire x1="6.35" y1="-2.286" x2="5.715" y2="-2.286" width="0.1524" layer="21"/>
<wire x1="5.715" y1="-2.286" x2="5.4" y2="-2.286" width="0.1524" layer="21"/>
<wire x1="5.4" y1="-2.286" x2="4.76" y2="-2.286" width="0.1524" layer="21"/>
<wire x1="4.76" y1="-2.286" x2="4.445" y2="-2.286" width="0.1524" layer="21"/>
<wire x1="4.445" y1="-2.286" x2="3.81" y2="-2.286" width="0.1524" layer="21"/>
<wire x1="3.81" y1="-2.286" x2="3.175" y2="-2.286" width="0.1524" layer="21"/>
<wire x1="3.175" y1="-2.286" x2="2.86" y2="-2.286" width="0.1524" layer="21"/>
<wire x1="2.86" y1="-2.286" x2="2.22" y2="-2.286" width="0.1524" layer="21"/>
<wire x1="2.22" y1="-2.286" x2="1.905" y2="-2.286" width="0.1524" layer="21"/>
<wire x1="1.905" y1="-2.286" x2="1.27" y2="-2.286" width="0.1524" layer="21"/>
<wire x1="1.27" y1="-2.286" x2="0.635" y2="-2.286" width="0.1524" layer="21"/>
<wire x1="0.635" y1="-2.286" x2="0.32" y2="-2.286" width="0.1524" layer="21"/>
<wire x1="0.32" y1="-2.286" x2="-0.32" y2="-2.286" width="0.1524" layer="21"/>
<wire x1="-0.32" y1="-2.286" x2="-0.635" y2="-2.286" width="0.1524" layer="21"/>
<wire x1="-0.635" y1="-2.286" x2="-1.27" y2="-2.286" width="0.1524" layer="21"/>
<wire x1="-1.27" y1="-2.286" x2="-1.905" y2="-2.286" width="0.1524" layer="21"/>
<wire x1="-1.905" y1="-2.286" x2="-2.22" y2="-2.286" width="0.1524" layer="21"/>
<wire x1="-2.22" y1="-2.286" x2="-2.86" y2="-2.286" width="0.1524" layer="21"/>
<wire x1="-2.86" y1="-2.286" x2="-3.175" y2="-2.286" width="0.1524" layer="21"/>
<wire x1="-3.175" y1="-2.286" x2="-3.81" y2="-2.286" width="0.1524" layer="21"/>
<wire x1="-3.81" y1="-2.286" x2="-4.445" y2="-2.286" width="0.1524" layer="21"/>
<wire x1="-4.445" y1="-2.286" x2="-4.76" y2="-2.286" width="0.1524" layer="21"/>
<wire x1="-4.76" y1="-2.286" x2="-5.4" y2="-2.286" width="0.1524" layer="21"/>
<wire x1="-5.4" y1="-2.286" x2="-5.715" y2="-2.286" width="0.1524" layer="21"/>
<wire x1="-5.715" y1="-2.286" x2="-6.35" y2="-2.286" width="0.1524" layer="21"/>
<wire x1="-6.35" y1="-2.286" x2="-6.35" y2="0" width="0.1524" layer="21"/>
<wire x1="-5.715" y1="-2.286" x2="-5.715" y2="0" width="0.1016" layer="21"/>
<wire x1="-4.445" y1="-2.286" x2="-4.445" y2="0" width="0.1016" layer="21"/>
<wire x1="-3.81" y1="-2.286" x2="-3.81" y2="0" width="0.1016" layer="21"/>
<wire x1="-3.175" y1="-2.286" x2="-3.175" y2="0" width="0.1016" layer="21"/>
<wire x1="-1.905" y1="-2.286" x2="-1.905" y2="0" width="0.1016" layer="21"/>
<wire x1="-1.27" y1="-2.286" x2="-1.27" y2="0" width="0.1016" layer="21"/>
<wire x1="-0.635" y1="-2.286" x2="-0.635" y2="0" width="0.1016" layer="21"/>
<wire x1="0.635" y1="-2.286" x2="0.635" y2="0" width="0.1016" layer="21"/>
<wire x1="1.27" y1="-2.286" x2="1.27" y2="0" width="0.1016" layer="21"/>
<wire x1="1.905" y1="-2.286" x2="1.905" y2="0" width="0.1016" layer="21"/>
<wire x1="3.175" y1="-2.286" x2="3.175" y2="0" width="0.1016" layer="21"/>
<wire x1="3.81" y1="-2.286" x2="3.81" y2="0" width="0.1016" layer="21"/>
<wire x1="4.445" y1="-2.286" x2="4.445" y2="0" width="0.1016" layer="21"/>
<wire x1="5.715" y1="-2.286" x2="5.715" y2="0" width="0.1016" layer="21"/>
<wire x1="-5.4" y1="0" x2="-5.4" y2="5.6" width="0.1524" layer="21"/>
<wire x1="-5.4" y1="5.6" x2="-4.76" y2="5.6" width="0.1016" layer="21"/>
<wire x1="-4.76" y1="5.6" x2="-4.76" y2="0" width="0.1524" layer="21"/>
<wire x1="-5.4" y1="5.6" x2="-5.27" y2="6" width="0.1524" layer="21"/>
<wire x1="-5.27" y1="6" x2="-4.89" y2="6" width="0.1524" layer="21"/>
<wire x1="-4.89" y1="6" x2="-4.76" y2="5.6" width="0.1524" layer="21"/>
<wire x1="-2.86" y1="0" x2="-2.86" y2="5.6" width="0.1524" layer="21"/>
<wire x1="-2.86" y1="5.6" x2="-2.22" y2="5.6" width="0.1016" layer="21"/>
<wire x1="-2.22" y1="5.6" x2="-2.22" y2="0" width="0.1524" layer="21"/>
<wire x1="-2.86" y1="5.6" x2="-2.73" y2="6" width="0.1524" layer="21"/>
<wire x1="-2.73" y1="6" x2="-2.35" y2="6" width="0.1524" layer="21"/>
<wire x1="-2.35" y1="6" x2="-2.22" y2="5.6" width="0.1524" layer="21"/>
<wire x1="-0.32" y1="0" x2="-0.32" y2="5.6" width="0.1524" layer="21"/>
<wire x1="-0.32" y1="5.6" x2="0.32" y2="5.6" width="0.1016" layer="21"/>
<wire x1="0.32" y1="5.6" x2="0.32" y2="0" width="0.1524" layer="21"/>
<wire x1="-0.32" y1="5.6" x2="-0.19" y2="6" width="0.1524" layer="21"/>
<wire x1="-0.19" y1="6" x2="0.19" y2="6" width="0.1524" layer="21"/>
<wire x1="0.19" y1="6" x2="0.32" y2="5.6" width="0.1524" layer="21"/>
<wire x1="2.22" y1="0" x2="2.22" y2="5.6" width="0.1524" layer="21"/>
<wire x1="2.22" y1="5.6" x2="2.86" y2="5.6" width="0.1016" layer="21"/>
<wire x1="2.86" y1="5.6" x2="2.86" y2="0" width="0.1524" layer="21"/>
<wire x1="2.22" y1="5.6" x2="2.35" y2="6" width="0.1524" layer="21"/>
<wire x1="2.35" y1="6" x2="2.73" y2="6" width="0.1524" layer="21"/>
<wire x1="2.73" y1="6" x2="2.86" y2="5.6" width="0.1524" layer="21"/>
<wire x1="4.76" y1="0" x2="4.76" y2="5.6" width="0.1524" layer="21"/>
<wire x1="4.76" y1="5.6" x2="5.4" y2="5.6" width="0.1016" layer="21"/>
<wire x1="5.4" y1="5.6" x2="5.4" y2="0" width="0.1524" layer="21"/>
<wire x1="4.76" y1="5.6" x2="4.89" y2="6" width="0.1524" layer="21"/>
<wire x1="4.89" y1="6" x2="5.27" y2="6" width="0.1524" layer="21"/>
<wire x1="5.27" y1="6" x2="5.4" y2="5.6" width="0.1524" layer="21"/>
<wire x1="-5.4" y1="-2.286" x2="-5.4" y2="-2.47" width="0.1524" layer="21"/>
<wire x1="-4.76" y1="-2.286" x2="-4.76" y2="-2.47" width="0.1524" layer="21"/>
<wire x1="-2.86" y1="-2.286" x2="-2.86" y2="-2.47" width="0.1524" layer="21"/>
<wire x1="-2.22" y1="-2.286" x2="-2.22" y2="-2.47" width="0.1524" layer="21"/>
<wire x1="-0.32" y1="-2.286" x2="-0.32" y2="-2.47" width="0.1524" layer="21"/>
<wire x1="0.32" y1="-2.286" x2="0.32" y2="-2.47" width="0.1524" layer="21"/>
<wire x1="2.22" y1="-2.286" x2="2.22" y2="-2.47" width="0.1524" layer="21"/>
<wire x1="2.86" y1="-2.286" x2="2.86" y2="-2.47" width="0.1524" layer="21"/>
<wire x1="4.76" y1="-2.286" x2="4.76" y2="-2.47" width="0.1524" layer="21"/>
<wire x1="5.4" y1="-2.286" x2="5.4" y2="-2.47" width="0.1524" layer="21"/>
<wire x1="-5.4" y1="-4.64" x2="-5.4" y2="-5.01" width="0.1524" layer="21"/>
<wire x1="-4.76" y1="-4.64" x2="-4.76" y2="-5.01" width="0.1524" layer="21"/>
<wire x1="-2.86" y1="-4.64" x2="-2.86" y2="-5.01" width="0.1524" layer="21"/>
<wire x1="-2.22" y1="-4.64" x2="-2.22" y2="-5.01" width="0.1524" layer="21"/>
<wire x1="-0.32" y1="-4.64" x2="-0.32" y2="-5.01" width="0.1524" layer="21"/>
<wire x1="0.32" y1="-4.64" x2="0.32" y2="-5.01" width="0.1524" layer="21"/>
<wire x1="2.22" y1="-4.64" x2="2.22" y2="-5.01" width="0.1524" layer="21"/>
<wire x1="2.86" y1="-4.64" x2="2.86" y2="-5.01" width="0.1524" layer="21"/>
<wire x1="4.76" y1="-4.64" x2="4.76" y2="-5.01" width="0.1524" layer="21"/>
<wire x1="5.4" y1="-4.64" x2="5.4" y2="-5.01" width="0.1524" layer="21"/>
<wire x1="-5.4" y1="-2.47" x2="-5.4" y2="-4.64" width="0.1524" layer="51"/>
<wire x1="-5.4" y1="-5.01" x2="-5.4" y2="-6.416" width="0.1524" layer="51"/>
<wire x1="-4.76" y1="-6.416" x2="-4.76" y2="-5.01" width="0.1524" layer="51"/>
<wire x1="-4.76" y1="-4.64" x2="-4.76" y2="-2.47" width="0.1524" layer="51"/>
<wire x1="-2.86" y1="-2.47" x2="-2.86" y2="-4.64" width="0.1524" layer="51"/>
<wire x1="-2.86" y1="-5.01" x2="-2.86" y2="-6.416" width="0.1524" layer="51"/>
<wire x1="-2.22" y1="-6.416" x2="-2.22" y2="-5.01" width="0.1524" layer="51"/>
<wire x1="-2.22" y1="-4.64" x2="-2.22" y2="-2.47" width="0.1524" layer="51"/>
<wire x1="-0.32" y1="-2.47" x2="-0.32" y2="-4.64" width="0.1524" layer="51"/>
<wire x1="-0.32" y1="-5.01" x2="-0.32" y2="-6.416" width="0.1524" layer="51"/>
<wire x1="0.32" y1="-6.416" x2="0.32" y2="-5.01" width="0.1524" layer="51"/>
<wire x1="0.32" y1="-4.64" x2="0.32" y2="-2.47" width="0.1524" layer="51"/>
<wire x1="2.22" y1="-2.47" x2="2.22" y2="-4.64" width="0.1524" layer="51"/>
<wire x1="2.22" y1="-5.01" x2="2.22" y2="-6.416" width="0.1524" layer="51"/>
<wire x1="2.86" y1="-6.416" x2="2.86" y2="-5.01" width="0.1524" layer="51"/>
<wire x1="2.86" y1="-4.64" x2="2.86" y2="-2.47" width="0.1524" layer="51"/>
<wire x1="4.76" y1="-2.47" x2="4.76" y2="-4.64" width="0.1524" layer="51"/>
<wire x1="4.76" y1="-5.01" x2="4.76" y2="-6.416" width="0.1524" layer="51"/>
<wire x1="5.4" y1="-6.416" x2="5.4" y2="-5.01" width="0.1524" layer="51"/>
<wire x1="5.4" y1="-4.64" x2="5.4" y2="-2.47" width="0.1524" layer="51"/>
<wire x1="-5.4" y1="-6.416" x2="-4.76" y2="-6.416" width="0.1524" layer="51"/>
<wire x1="-2.86" y1="-6.416" x2="-2.22" y2="-6.416" width="0.1524" layer="51"/>
<wire x1="-0.32" y1="-6.416" x2="0.32" y2="-6.416" width="0.1524" layer="51"/>
<wire x1="2.22" y1="-6.416" x2="2.86" y2="-6.416" width="0.1524" layer="51"/>
<wire x1="4.76" y1="-6.416" x2="5.4" y2="-6.416" width="0.1524" layer="51"/>
<text x="-6.35" y="-8.89" size="1.27" layer="25">&gt;NAME</text>
</package>
</packages>
<symbols>
<symbol name="PINHDR-3X1P">
<pin name="1" x="-5.08" y="2.54" visible="pad" length="middle" direction="pas"/>
<wire x1="0" y1="2.54" x2="3.81" y2="2.54" width="0.508" layer="94"/>
<pin name="2" x="-5.08" y="0" visible="pad" length="middle" direction="pas"/>
<wire x1="0" y1="0" x2="3.81" y2="0" width="0.508" layer="94"/>
<pin name="3" x="-5.08" y="-2.54" visible="pad" length="middle" direction="pas"/>
<wire x1="0" y1="-2.54" x2="3.81" y2="-2.54" width="0.508" layer="94"/>
<wire x1="-1.27" y1="5.08" x2="5.08" y2="5.08" width="0.254" layer="94"/>
<wire x1="5.08" y1="5.08" x2="5.08" y2="-5.08" width="0.254" layer="94"/>
<wire x1="5.08" y1="-5.08" x2="-1.27" y2="-5.08" width="0.254" layer="94"/>
<wire x1="-1.27" y1="-5.08" x2="-1.27" y2="5.08" width="0.254" layer="94"/>
<text x="-1.27" y="6.35" size="1.778" layer="95" font="vector">&gt;NAME</text>
</symbol>
<symbol name="PINHDR-5X2P">
<pin name="1" x="-10.16" y="5.08" visible="pad" length="middle" direction="pas"/>
<wire x1="-5.08" y1="5.08" x2="-1.27" y2="5.08" width="0.508" layer="94"/>
<pin name="2" x="10.16" y="5.08" visible="pad" length="middle" direction="pas" rot="R180"/>
<wire x1="1.27" y1="5.08" x2="5.08" y2="5.08" width="0.508" layer="94"/>
<pin name="3" x="-10.16" y="2.54" visible="pad" length="middle" direction="pas"/>
<wire x1="-5.08" y1="2.54" x2="-1.27" y2="2.54" width="0.508" layer="94"/>
<pin name="4" x="10.16" y="2.54" visible="pad" length="middle" direction="pas" rot="R180"/>
<wire x1="1.27" y1="2.54" x2="5.08" y2="2.54" width="0.508" layer="94"/>
<pin name="5" x="-10.16" y="0" visible="pad" length="middle" direction="pas"/>
<wire x1="-5.08" y1="0" x2="-1.27" y2="0" width="0.508" layer="94"/>
<pin name="6" x="10.16" y="0" visible="pad" length="middle" direction="pas" rot="R180"/>
<wire x1="1.27" y1="0" x2="5.08" y2="0" width="0.508" layer="94"/>
<pin name="7" x="-10.16" y="-2.54" visible="pad" length="middle" direction="pas"/>
<wire x1="-5.08" y1="-2.54" x2="-1.27" y2="-2.54" width="0.508" layer="94"/>
<pin name="8" x="10.16" y="-2.54" visible="pad" length="middle" direction="pas" rot="R180"/>
<wire x1="1.27" y1="-2.54" x2="5.08" y2="-2.54" width="0.508" layer="94"/>
<pin name="9" x="-10.16" y="-5.08" visible="pad" length="middle" direction="pas"/>
<wire x1="-5.08" y1="-5.08" x2="-1.27" y2="-5.08" width="0.508" layer="94"/>
<pin name="10" x="10.16" y="-5.08" visible="pad" length="middle" direction="pas" rot="R180"/>
<wire x1="1.27" y1="-5.08" x2="5.08" y2="-5.08" width="0.508" layer="94"/>
<wire x1="-6.35" y1="-7.62" x2="-6.35" y2="7.62" width="0.254" layer="94"/>
<wire x1="-6.35" y1="7.62" x2="6.35" y2="7.62" width="0.254" layer="94"/>
<wire x1="6.35" y1="7.62" x2="6.35" y2="-7.62" width="0.254" layer="94"/>
<wire x1="6.35" y1="-7.62" x2="-6.35" y2="-7.62" width="0.254" layer="94"/>
<text x="-6.35" y="8.89" size="1.778" layer="95" font="vector">&gt;NAME</text>
</symbol>
</symbols>
<devicesets>
<deviceset name="PINHDR-3X1P*" prefix="X">
<description>&lt;b&gt;3-pin header&lt;/b&gt; - Single row</description>
<gates>
<gate name="G$1" symbol="PINHDR-3X1P" x="0" y="0"/>
</gates>
<devices>
<device name="" package="PINHDR-3X1P">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
<connect gate="G$1" pin="3" pad="3"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="90" package="PINHDR-3X1P90">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
<connect gate="G$1" pin="3" pad="3"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="PINHDR-5X2P*" prefix="X">
<description>&lt;b&gt;10-pin header&lt;/b&gt; - Two rows</description>
<gates>
<gate name="G$1" symbol="PINHDR-5X2P" x="0" y="0"/>
</gates>
<devices>
<device name="" package="PINHDR-5X2P">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="10" pad="10"/>
<connect gate="G$1" pin="2" pad="2"/>
<connect gate="G$1" pin="3" pad="3"/>
<connect gate="G$1" pin="4" pad="4"/>
<connect gate="G$1" pin="5" pad="5"/>
<connect gate="G$1" pin="6" pad="6"/>
<connect gate="G$1" pin="7" pad="7"/>
<connect gate="G$1" pin="8" pad="8"/>
<connect gate="G$1" pin="9" pad="9"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="90" package="PINHDR-5X2P90">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="10" pad="10"/>
<connect gate="G$1" pin="2" pad="2"/>
<connect gate="G$1" pin="3" pad="3"/>
<connect gate="G$1" pin="4" pad="4"/>
<connect gate="G$1" pin="5" pad="5"/>
<connect gate="G$1" pin="6" pad="6"/>
<connect gate="G$1" pin="7" pad="7"/>
<connect gate="G$1" pin="8" pad="8"/>
<connect gate="G$1" pin="9" pad="9"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
</devicesets>
</library>
<library name="amphenol-132136">
<description>&lt;b&gt;Amphenol RF 132136 SMA Jack&lt;/b&gt;&lt;br&gt;
&lt;br&gt;
Version 1.0&lt;br&gt;
&amp;copy; 2020 Samuel Lourenço</description>
<packages>
<package name="132136">
<description>&lt;b&gt;Amphenol RF 132136&lt;/b&gt;&lt;br&gt;
SMA R/A P. C. Mount Jack&lt;br&gt;
&lt;br&gt;
Source: &lt;a href="https://www.amphenolrf.com/downloads/dl/file/id/211/product/2845/132136_customer_drawing.pdf"&gt;https://www.amphenolrf.com/downloads/dl/file/id/211/product/2845/132136_customer_drawing.pdf&lt;/a&gt;</description>
<pad name="1" x="0" y="0" drill="1.5"/>
<pad name="2" x="-2.54" y="2.54" drill="1.7"/>
<pad name="3" x="2.54" y="2.54" drill="1.7"/>
<pad name="4" x="2.54" y="-2.54" drill="1.7"/>
<pad name="5" x="-2.54" y="-2.54" drill="1.7"/>
<wire x1="-1.44" y1="3.5" x2="1.44" y2="3.5" width="0.1524" layer="21"/>
<wire x1="3.5" y1="-1.44" x2="3.5" y2="1.44" width="0.1524" layer="21"/>
<wire x1="-1.44" y1="-3.5" x2="1.44" y2="-3.5" width="0.1524" layer="21"/>
<wire x1="-3.5" y1="-1.44" x2="-3.5" y2="1.44" width="0.1524" layer="21"/>
<wire x1="-3.5" y1="3.5" x2="-1.44" y2="3.5" width="0.1524" layer="51"/>
<wire x1="1.44" y1="3.5" x2="3.5" y2="3.5" width="0.1524" layer="51"/>
<wire x1="-3.5" y1="-3.5" x2="-1.44" y2="-3.5" width="0.1524" layer="51"/>
<wire x1="1.44" y1="-3.5" x2="3.5" y2="-3.5" width="0.1524" layer="51"/>
<wire x1="-3.5" y1="3.5" x2="-3.5" y2="1.44" width="0.1524" layer="51"/>
<wire x1="3.5" y1="3.5" x2="3.5" y2="2.9" width="0.1524" layer="51"/>
<wire x1="3.5" y1="2.9" x2="3.5" y2="1.44" width="0.1524" layer="51"/>
<wire x1="-3.5" y1="-1.44" x2="-3.5" y2="-3.5" width="0.1524" layer="51"/>
<wire x1="3.5" y1="-1.44" x2="3.5" y2="-2.9" width="0.1524" layer="51"/>
<wire x1="3.5" y1="-2.9" x2="3.5" y2="-3.5" width="0.1524" layer="51"/>
<wire x1="3.89" y1="3.1" x2="5.4" y2="3.1" width="0.1524" layer="21"/>
<wire x1="3.89" y1="-3.1" x2="5.4" y2="-3.1" width="0.1524" layer="21"/>
<wire x1="3.5" y1="2.9" x2="3.7" y2="3.1" width="0.1524" layer="51"/>
<wire x1="3.7" y1="3.1" x2="3.89" y2="3.1" width="0.1524" layer="51"/>
<wire x1="3.5" y1="-2.9" x2="3.7" y2="-3.1" width="0.1524" layer="51"/>
<wire x1="3.7" y1="-3.1" x2="3.89" y2="-3.1" width="0.1524" layer="51"/>
<wire x1="5.4" y1="-3.1" x2="5.6" y2="-2.9" width="0.1524" layer="21"/>
<wire x1="5.6" y1="-2.9" x2="5.6" y2="-2.7" width="0.1524" layer="21"/>
<wire x1="5.6" y1="-2.7" x2="5.6" y2="2.7" width="0.1524" layer="21"/>
<wire x1="5.6" y1="2.7" x2="5.6" y2="2.9" width="0.1524" layer="21"/>
<wire x1="5.6" y1="2.9" x2="5.4" y2="3.1" width="0.1524" layer="21"/>
<wire x1="5.6" y1="2.7" x2="6.6" y2="2.7" width="0.1524" layer="21"/>
<wire x1="5.6" y1="-2.7" x2="6.6" y2="-2.7" width="0.1524" layer="21"/>
<wire x1="6.6" y1="-2.7" x2="6.7" y2="-2.8" width="0.1524" layer="21"/>
<wire x1="6.7" y1="-2.8" x2="6.8" y2="-2.7" width="0.1524" layer="21"/>
<wire x1="10.6" y1="2.7" x2="10.7" y2="2.8" width="0.1524" layer="21"/>
<wire x1="10.7" y1="2.8" x2="10.8" y2="2.7" width="0.1524" layer="21"/>
<wire x1="10.8" y1="2.7" x2="11.5" y2="2.7" width="0.1524" layer="21"/>
<wire x1="11.5" y1="2.7" x2="11.6" y2="2.6" width="0.1524" layer="21"/>
<wire x1="10.8" y1="-2.7" x2="11.5" y2="-2.7" width="0.1524" layer="21"/>
<wire x1="11.5" y1="-2.7" x2="11.6" y2="-2.6" width="0.1524" layer="21"/>
<wire x1="11.6" y1="-2.6" x2="11.6" y2="2.6" width="0.1524" layer="21"/>
<wire x1="10.8" y1="-2.7" x2="10.6" y2="2.7" width="0.1016" layer="21"/>
<wire x1="6.8" y1="-2.7" x2="6.6" y2="2.7" width="0.1016" layer="21"/>
<wire x1="10.4" y1="-3.1" x2="10.2" y2="3.1" width="0.1016" layer="21"/>
<wire x1="7.2" y1="-3.1" x2="7" y2="3.1" width="0.1016" layer="21"/>
<wire x1="7" y1="3.1" x2="7.4" y2="2.7" width="0.1524" layer="21"/>
<wire x1="7.4" y1="2.7" x2="7.8" y2="3.1" width="0.1524" layer="21"/>
<wire x1="7.8" y1="3.1" x2="8.2" y2="2.7" width="0.1524" layer="21"/>
<wire x1="8.2" y1="2.7" x2="8.6" y2="3.1" width="0.1524" layer="21"/>
<wire x1="8.6" y1="3.1" x2="9" y2="2.7" width="0.1524" layer="21"/>
<wire x1="9" y1="2.7" x2="9.4" y2="3.1" width="0.1524" layer="21"/>
<wire x1="9.4" y1="3.1" x2="9.8" y2="2.7" width="0.1524" layer="21"/>
<wire x1="9.8" y1="2.7" x2="10.2" y2="3.1" width="0.1524" layer="21"/>
<wire x1="7.2" y1="-3.1" x2="7.6" y2="-2.7" width="0.1524" layer="21"/>
<wire x1="7.6" y1="-2.7" x2="8" y2="-3.1" width="0.1524" layer="21"/>
<wire x1="8" y1="-3.1" x2="8.4" y2="-2.7" width="0.1524" layer="21"/>
<wire x1="8.4" y1="-2.7" x2="8.8" y2="-3.1" width="0.1524" layer="21"/>
<wire x1="8.8" y1="-3.1" x2="9.2" y2="-2.7" width="0.1524" layer="21"/>
<wire x1="9.2" y1="-2.7" x2="9.6" y2="-3.1" width="0.1524" layer="21"/>
<wire x1="9.6" y1="-3.1" x2="10" y2="-2.7" width="0.1524" layer="21"/>
<wire x1="10" y1="-2.7" x2="10.4" y2="-3.1" width="0.1524" layer="21"/>
<wire x1="6.8" y1="-2.7" x2="7.2" y2="-3.1" width="0.1524" layer="21"/>
<wire x1="10.4" y1="-3.1" x2="10.8" y2="-2.7" width="0.1524" layer="21"/>
<wire x1="6.6" y1="2.7" x2="7" y2="3.1" width="0.1524" layer="21"/>
<wire x1="10.2" y1="3.1" x2="10.6" y2="2.7" width="0.1524" layer="21"/>
<wire x1="5.4" y1="-3.1" x2="5.4" y2="3.1" width="0.1016" layer="21"/>
<wire x1="3.7" y1="-1.7" x2="3.7" y2="1.7" width="0.1016" layer="21"/>
<wire x1="3.7" y1="-3.1" x2="3.7" y2="-1.7" width="0.1016" layer="51"/>
<wire x1="3.7" y1="1.7" x2="3.7" y2="3.1" width="0.1016" layer="51"/>
<wire x1="6.6" y1="-2.7" x2="6.6" y2="2.7" width="0.1016" layer="21"/>
<wire x1="7.6" y1="-2.7" x2="7.4" y2="2.7" width="0.1016" layer="21"/>
<wire x1="8" y1="-3.1" x2="7.8" y2="3.1" width="0.1016" layer="21"/>
<wire x1="8.4" y1="-2.7" x2="8.2" y2="2.7" width="0.1016" layer="21"/>
<wire x1="9" y1="2.7" x2="9.2" y2="-2.7" width="0.1016" layer="21"/>
<wire x1="8.8" y1="-3.1" x2="8.6" y2="3.1" width="0.1016" layer="21"/>
<wire x1="9.4" y1="3.1" x2="9.6" y2="-3.1" width="0.1016" layer="21"/>
<wire x1="10" y1="-2.7" x2="9.8" y2="2.7" width="0.1016" layer="21"/>
<wire x1="10.8" y1="-2.7" x2="10.8" y2="2.7" width="0.1016" layer="21"/>
<text x="-2.54" y="4.445" size="1.27" layer="25">&gt;NAME</text>
<text x="-2.54" y="-5.715" size="1.27" layer="27">&gt;VALUE</text>
</package>
</packages>
<symbols>
<symbol name="BNC-FGND">
<wire x1="0" y1="-2.54" x2="-0.762" y2="-1.778" width="0.254" layer="94"/>
<wire x1="0" y1="0" x2="-0.508" y2="0" width="0.1524" layer="94"/>
<wire x1="-2.54" y1="0.508" x2="-0.762" y2="0.508" width="0.254" layer="94"/>
<wire x1="-0.762" y1="0.508" x2="-0.508" y2="0" width="0.254" layer="94"/>
<wire x1="-0.508" y1="0" x2="-0.762" y2="-0.508" width="0.254" layer="94"/>
<wire x1="-0.762" y1="-0.508" x2="-2.54" y2="-0.508" width="0.254" layer="94"/>
<wire x1="-2.54" y1="2.54" x2="0" y2="0.508" width="0.3048" layer="94" curve="-79.611142" cap="flat"/>
<wire x1="-2.54" y1="-2.54" x2="0" y2="-0.508" width="0.3048" layer="94" curve="79.611142" cap="flat"/>
<text x="-2.54" y="-5.08" size="1.778" layer="96">&gt;VALUE</text>
<text x="-2.54" y="3.302" size="1.778" layer="95">&gt;NAME</text>
<pin name="1" x="2.54" y="0" visible="off" length="short" direction="pas" rot="R180"/>
<pin name="2" x="2.54" y="-2.54" visible="off" length="short" direction="pas" rot="R180"/>
</symbol>
</symbols>
<devicesets>
<deviceset name="132136" prefix="X">
<description>&lt;b&gt;Amphenol RF 132136&lt;/b&gt;&lt;br&gt;
SMA R/A P. C. Mount Jack&lt;br&gt;
&lt;br&gt;
Source: &lt;a href="https://www.amphenolrf.com/downloads/dl/file/id/211/product/2845/132136_customer_drawing.pdf"&gt;https://www.amphenolrf.com/downloads/dl/file/id/211/product/2845/132136_customer_drawing.pdf&lt;/a&gt;</description>
<gates>
<gate name="G$1" symbol="BNC-FGND" x="0" y="0"/>
</gates>
<devices>
<device name="" package="132136">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2 3 4 5"/>
</connects>
<technologies>
<technology name="">
<attribute name="MF" value="Amphenol RF" constant="no"/>
<attribute name="MPN" value="132136" constant="no"/>
<attribute name="OC_FARNELL" value="2112466" constant="no"/>
<attribute name="OC_NEWARK" value="99H5025" constant="no"/>
</technology>
</technologies>
</device>
</devices>
</deviceset>
</devicesets>
</library>
<library name="zx62d-b-5pa8">
<description>&lt;b&gt;Hirose ZX62D-B-5PA8 Connector&lt;/b&gt;&lt;br&gt;
&lt;br&gt;
Version 1.0&lt;br&gt;
&amp;copy; 2021 Samuel Lourenço</description>
<packages>
<package name="ZX62D-B-5PA8">
<description>&lt;b&gt;Micro USB Type B Connector&lt;/b&gt; - Standard, Shell Through Hole&lt;br&gt;
&lt;br&gt;
Source: &lt;a href="https://www.hirose.com/en/product/document?clcode=CL0242-0056-3-30&amp;productname=ZX62D-B-5PA8(30)&amp;series=ZX&amp;documenttype=2DDrawing&amp;lang=en&amp;documentid=0001147958"&gt;https://www.hirose.com/en/product/document?clcode=CL0242-0056-3-30&amp;productname=ZX62D-B-5PA8(30)&amp;series=ZX&amp;documenttype=2DDrawing&amp;lang=en&amp;documentid=0001147958&lt;/a&gt;</description>
<wire x1="5" y1="1.4" x2="5" y2="-1.4" width="0.1524" layer="51"/>
<pad name="S1" x="2.15" y="-3.6" drill="0.85" diameter="1.9"/>
<pad name="S2" x="2.15" y="3.6" drill="0.85" diameter="1.9"/>
<smd name="1" x="4.825" y="1.3" dx="1.35" dy="0.4" layer="1" stop="no"/>
<smd name="2" x="4.825" y="0.65" dx="1.35" dy="0.4" layer="1" stop="no"/>
<smd name="3" x="4.825" y="0" dx="1.35" dy="0.4" layer="1" stop="no"/>
<smd name="4" x="4.825" y="-0.65" dx="1.35" dy="0.4" layer="1" stop="no"/>
<smd name="5" x="4.825" y="-1.3" dx="1.35" dy="0.4" layer="1" stop="no"/>
<rectangle x1="4.1" y1="1.05" x2="5.55" y2="1.55" layer="29"/>
<pad name="S3" x="5.05" y="2.425" drill="0.65" shape="long"/>
<pad name="S4" x="5.05" y="-2.425" drill="0.65" shape="long"/>
<rectangle x1="4.1" y1="0.4" x2="5.55" y2="0.9" layer="29"/>
<rectangle x1="4.1" y1="-0.25" x2="5.55" y2="0.25" layer="29"/>
<rectangle x1="4.1" y1="-0.9" x2="5.55" y2="-0.4" layer="29"/>
<rectangle x1="4.1" y1="-1.55" x2="5.55" y2="-1.05" layer="29"/>
<wire x1="-0.5" y1="4" x2="-0.6" y2="3.8" width="0.1524" layer="21"/>
<wire x1="-0.6" y1="3.8" x2="0" y2="3.5" width="0.1524" layer="21"/>
<wire x1="0" y1="3.5" x2="0" y2="3.1" width="0.1524" layer="21"/>
<wire x1="0" y1="3.1" x2="-0.6" y2="3.1" width="0.1524" layer="21"/>
<wire x1="-0.6" y1="3.1" x2="-0.6" y2="-3.1" width="0.1524" layer="21"/>
<wire x1="-0.6" y1="-3.1" x2="0" y2="-3.1" width="0.1524" layer="21"/>
<wire x1="0" y1="-3.1" x2="0" y2="-3.5" width="0.1524" layer="21"/>
<wire x1="0" y1="-3.5" x2="-0.6" y2="-3.8" width="0.1524" layer="21"/>
<wire x1="-0.6" y1="-3.8" x2="-0.5" y2="-4" width="0.1524" layer="21"/>
<wire x1="-0.5" y1="-4" x2="0" y2="-3.75" width="0.1524" layer="21"/>
<wire x1="0" y1="-3.75" x2="1.03" y2="-3.75" width="0.1524" layer="21"/>
<wire x1="1.03" y1="-3.75" x2="3.27" y2="-3.75" width="0.1524" layer="51"/>
<wire x1="3.27" y1="-3.75" x2="5" y2="-3.75" width="0.1524" layer="21"/>
<wire x1="5" y1="-3.75" x2="5" y2="-3.19" width="0.1524" layer="21"/>
<wire x1="-0.5" y1="4" x2="0" y2="3.75" width="0.1524" layer="21"/>
<wire x1="0" y1="3.75" x2="1.03" y2="3.75" width="0.1524" layer="21"/>
<wire x1="1.03" y1="3.75" x2="3.27" y2="3.75" width="0.1524" layer="51"/>
<wire x1="3.27" y1="3.75" x2="5" y2="3.75" width="0.1524" layer="21"/>
<wire x1="5" y1="3.75" x2="5" y2="3.19" width="0.1524" layer="21"/>
<rectangle x1="0" y1="-3.75" x2="1.625" y2="3.75" layer="41"/>
<rectangle x1="1.625" y1="-3.175" x2="2.675" y2="3.175" layer="41"/>
<rectangle x1="2.675" y1="-3.75" x2="4.1" y2="3.75" layer="41"/>
<wire x1="4.02" y1="1.4" x2="5" y2="1.4" width="0.1524" layer="51"/>
<wire x1="4.02" y1="-1.4" x2="5" y2="-1.4" width="0.1524" layer="51"/>
<wire x1="3.8" y1="1.4" x2="3.8" y2="2.07" width="0.1524" layer="21"/>
<wire x1="3.8" y1="-2.07" x2="3.8" y2="-1.4" width="0.1524" layer="21"/>
<wire x1="3.8" y1="1.4" x2="4.02" y2="1.4" width="0.1524" layer="21"/>
<wire x1="3.8" y1="-1.4" x2="4.02" y2="-1.4" width="0.1524" layer="21"/>
<wire x1="4.4" y1="1.9" x2="4.4" y2="2.8" width="0.1524" layer="51"/>
<wire x1="4.4" y1="-2.8" x2="4.4" y2="-1.9" width="0.1524" layer="51"/>
<wire x1="4.4" y1="-1.9" x2="5" y2="-1.9" width="0.1524" layer="51"/>
<wire x1="4.4" y1="1.9" x2="5" y2="1.9" width="0.1524" layer="51"/>
<wire x1="5" y1="1.9" x2="5" y2="3.19" width="0.1524" layer="51"/>
<wire x1="5" y1="-3.19" x2="5" y2="-1.9" width="0.1524" layer="51"/>
<wire x1="0.9" y1="2.8" x2="0.9" y2="1.9" width="0.1524" layer="21"/>
<wire x1="0.9" y1="1.9" x2="1.5" y2="1.9" width="0.1524" layer="21"/>
<wire x1="1.5" y1="1.9" x2="1.5" y2="2" width="0.1524" layer="21"/>
<wire x1="1.5" y1="2" x2="2.5" y2="2" width="0.1524" layer="21"/>
<wire x1="2.5" y1="2" x2="2.5" y2="2.52" width="0.1524" layer="21"/>
<wire x1="2.5" y1="2.7" x2="1.5" y2="2.7" width="0.1524" layer="51"/>
<wire x1="1.5" y1="2.7" x2="1.5" y2="2.8" width="0.1524" layer="51"/>
<wire x1="1.35" y1="2.8" x2="0.9" y2="2.8" width="0.1524" layer="21"/>
<wire x1="1.5" y1="2.8" x2="1.35" y2="2.8" width="0.1524" layer="51"/>
<wire x1="2.5" y1="2.52" x2="2.5" y2="2.7" width="0.1524" layer="51"/>
<wire x1="0.9" y1="-2.8" x2="0.9" y2="-1.9" width="0.1524" layer="21"/>
<wire x1="0.9" y1="-1.9" x2="1.5" y2="-1.9" width="0.1524" layer="21"/>
<wire x1="1.5" y1="-1.9" x2="1.5" y2="-2" width="0.1524" layer="21"/>
<wire x1="1.5" y1="-2" x2="2.5" y2="-2" width="0.1524" layer="21"/>
<wire x1="2.5" y1="-2" x2="2.5" y2="-2.52" width="0.1524" layer="21"/>
<wire x1="2.5" y1="-2.7" x2="1.5" y2="-2.7" width="0.1524" layer="51"/>
<wire x1="1.5" y1="-2.7" x2="1.5" y2="-2.8" width="0.1524" layer="51"/>
<wire x1="1.35" y1="-2.8" x2="0.9" y2="-2.8" width="0.1524" layer="21"/>
<wire x1="1.5" y1="-2.8" x2="1.35" y2="-2.8" width="0.1524" layer="51"/>
<wire x1="2.5" y1="-2.52" x2="2.5" y2="-2.7" width="0.1524" layer="51"/>
<wire x1="3.8" y1="2.8" x2="4.4" y2="2.8" width="0.1524" layer="51"/>
<wire x1="3.8" y1="-2.8" x2="4.4" y2="-2.8" width="0.1524" layer="51"/>
<wire x1="3.8" y1="-2.8" x2="3.8" y2="-2.07" width="0.1524" layer="51"/>
<wire x1="3.8" y1="2.07" x2="3.8" y2="2.8" width="0.1524" layer="51"/>
<wire x1="4.95" y1="2.425" x2="5.15" y2="2.425" width="0.65" layer="46"/>
<wire x1="4.95" y1="-2.425" x2="5.15" y2="-2.425" width="0.65" layer="46"/>
<wire x1="2.05" y1="3.6" x2="2.25" y2="3.6" width="0.85" layer="46"/>
<wire x1="2.05" y1="-3.6" x2="2.25" y2="-3.6" width="0.85" layer="46"/>
<text x="1.27" y="5.08" size="1.27" layer="25">&gt;NAME</text>
<text x="1.27" y="-6.35" size="1.27" layer="27">&gt;VALUE</text>
</package>
</packages>
<symbols>
<symbol name="MICRO-USB">
<wire x1="-2.168025" y1="6.721975" x2="-0.371975" y2="8.518025" width="0.254" layer="94"/>
<wire x1="-0.371975" y1="8.518025" x2="0.52605" y2="8.89" width="0.254" layer="94" curve="-45"/>
<wire x1="0.52605" y1="8.89" x2="3.81" y2="8.89" width="0.254" layer="94"/>
<wire x1="-2.168025" y1="6.721975" x2="-2.54" y2="5.82395" width="0.254" layer="94" curve="45"/>
<wire x1="-2.54" y1="5.82395" x2="-2.54" y2="5.08" width="0.254" layer="94"/>
<wire x1="-2.54" y1="5.08" x2="-2.54" y2="2.54" width="0.254" layer="94"/>
<wire x1="-2.54" y1="2.54" x2="-2.54" y2="0" width="0.254" layer="94"/>
<wire x1="-2.54" y1="0" x2="-2.54" y2="-2.54" width="0.254" layer="94"/>
<wire x1="-2.54" y1="-2.54" x2="-2.54" y2="-5.08" width="0.254" layer="94"/>
<wire x1="-2.54" y1="-5.08" x2="-2.54" y2="-5.82395" width="0.254" layer="94"/>
<wire x1="-2.54" y1="-5.82395" x2="-2.168025" y2="-6.721975" width="0.254" layer="94" curve="45"/>
<wire x1="-2.168025" y1="-6.721975" x2="-0.371975" y2="-8.518025" width="0.254" layer="94"/>
<wire x1="-0.371975" y1="-8.518025" x2="0.52605" y2="-8.89" width="0.254" layer="94" curve="45"/>
<wire x1="0.52605" y1="-8.89" x2="3.81" y2="-8.89" width="0.254" layer="94"/>
<wire x1="3.81" y1="-8.89" x2="5.08" y2="-7.62" width="0.254" layer="94" curve="90"/>
<wire x1="5.08" y1="-7.62" x2="5.08" y2="7.62" width="0.254" layer="94"/>
<wire x1="3.81" y1="8.89" x2="5.08" y2="7.62" width="0.254" layer="94" curve="-90"/>
<wire x1="1.27" y1="6.35" x2="1.27" y2="5.08" width="0.254" layer="94"/>
<wire x1="1.27" y1="5.08" x2="1.27" y2="2.54" width="0.254" layer="94"/>
<wire x1="1.27" y1="2.54" x2="1.27" y2="0" width="0.254" layer="94"/>
<wire x1="1.27" y1="0" x2="1.27" y2="-2.54" width="0.254" layer="94"/>
<wire x1="1.27" y1="-2.54" x2="1.27" y2="-5.08" width="0.254" layer="94"/>
<wire x1="1.27" y1="-5.08" x2="1.27" y2="-6.35" width="0.254" layer="94"/>
<wire x1="1.27" y1="-6.35" x2="2.54" y2="-6.35" width="0.254" layer="94"/>
<wire x1="2.54" y1="-6.35" x2="2.54" y2="6.35" width="0.254" layer="94"/>
<wire x1="2.54" y1="6.35" x2="1.27" y2="6.35" width="0.254" layer="94"/>
<text x="-2.54" y="11.43" size="1.778" layer="95" font="vector">&gt;NAME</text>
<text x="8.89" y="-7.62" size="1.778" layer="96" font="vector" rot="R90">&gt;VALUE</text>
<pin name="1" x="-5.08" y="5.08" visible="pad" length="short" direction="pas"/>
<pin name="2" x="-5.08" y="2.54" visible="pad" length="short" direction="pas"/>
<pin name="3" x="-5.08" y="0" visible="pad" length="short" direction="pas"/>
<pin name="4" x="-5.08" y="-2.54" visible="pad" length="short" direction="pas"/>
<pin name="5" x="-5.08" y="-5.08" visible="pad" length="short" direction="pas"/>
<wire x1="1.27" y1="5.08" x2="-2.54" y2="5.08" width="0.1524" layer="94"/>
<wire x1="1.27" y1="2.54" x2="-2.54" y2="2.54" width="0.1524" layer="94"/>
<wire x1="1.27" y1="0" x2="-2.54" y2="0" width="0.1524" layer="94"/>
<wire x1="1.27" y1="-2.54" x2="-2.54" y2="-2.54" width="0.1524" layer="94"/>
<wire x1="1.27" y1="-5.08" x2="-2.54" y2="-5.08" width="0.1524" layer="94"/>
</symbol>
<symbol name="MICRO-USB-SHIELD">
<wire x1="-7.62" y1="0" x2="0" y2="0" width="0.254" layer="94" style="shortdash"/>
<wire x1="0" y1="0" x2="1.27" y2="1.27" width="0.254" layer="94" style="shortdash" curve="90"/>
<wire x1="1.27" y1="1.27" x2="1.27" y2="19.05" width="0.254" layer="94" style="shortdash"/>
<wire x1="-7.62" y1="20.32" x2="0" y2="20.32" width="0.254" layer="94" style="shortdash"/>
<wire x1="0" y1="20.32" x2="1.27" y2="19.05" width="0.254" layer="94" style="shortdash" curve="-90"/>
<text x="-5.08" y="-2.54" size="1.778" layer="95" font="vector">&gt;NAME</text>
<pin name="S" x="-7.62" y="-2.54" visible="off" length="short" direction="pas" rot="R90"/>
</symbol>
</symbols>
<devicesets>
<deviceset name="ZX62D-B-5PA8" prefix="X">
<description>&lt;b&gt;Micro USB Type B Connector&lt;/b&gt; - Standard, Shell Through Hole&lt;br&gt;
&lt;br&gt;
Source: &lt;a href="https://www.hirose.com/en/product/p/CL0242-0056-3-30"&gt;https://www.hirose.com/en/product/p/CL0242-0056-3-30&lt;/a&gt;</description>
<gates>
<gate name="G$1" symbol="MICRO-USB" x="0" y="0"/>
<gate name="S" symbol="MICRO-USB-SHIELD" x="5.08" y="-10.16" addlevel="request"/>
</gates>
<devices>
<device name="" package="ZX62D-B-5PA8">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
<connect gate="G$1" pin="3" pad="3"/>
<connect gate="G$1" pin="4" pad="4"/>
<connect gate="G$1" pin="5" pad="5"/>
<connect gate="S" pin="S" pad="S1 S2 S3 S4"/>
</connects>
<technologies>
<technology name="">
<attribute name="MF" value="Hirose" constant="no"/>
<attribute name="MPN" value="ZX62D-B-5PA8(30)" constant="no"/>
<attribute name="OC_FARNELL" value="2554981" constant="no"/>
<attribute name="OC_NEWARK" value="84Y6709" constant="no"/>
</technology>
</technologies>
</device>
</devices>
</deviceset>
</devicesets>
</library>
<library name="polyfuse-smd">
<description>&lt;b&gt;Littelfuse Polyfuse Devices&lt;/b&gt;&lt;br&gt;
(SMD components)&lt;br&gt;
&lt;br&gt;
Version 4.0&lt;br&gt;
&amp;copy; 2015-2023 Samuel Lourenço</description>
<packages>
<package name="0402L">
<description>&lt;b&gt;0402L Series&lt;/b&gt; Polyfuse Resettable PTC&lt;br&gt;
&lt;br&gt;
Source: &lt;a href="https://www.littelfuse.com/media?resourcetype=datasheets&amp;itemid=5ceb0255-2d0d-4ad7-91b7-158480540a30&amp;filename=0402l-datasheet-update"&gt;https://www.littelfuse.com/media?resourcetype=datasheets&amp;itemid=5ceb0255-2d0d-4ad7-91b7-158480540a30&amp;filename=0402l-datasheet-update&lt;/a&gt;</description>
<smd name="1" x="-0.5" y="0" dx="0.6" dy="0.7" layer="1"/>
<smd name="2" x="0.5" y="0" dx="0.6" dy="0.7" layer="1"/>
<text x="-0.45" y="0.75" size="1.27" layer="25">&gt;NAME</text>
<text x="-0.45" y="-2.05" size="1.27" layer="27">&gt;VALUE</text>
<wire x1="-0.3" y1="0.25" x2="-0.5" y2="0.05" width="0.1016" layer="51" curve="-90"/>
<wire x1="-0.5" y1="0.05" x2="-0.5" y2="-0.05" width="0.1016" layer="51"/>
<wire x1="-0.3" y1="-0.25" x2="-0.5" y2="-0.05" width="0.1016" layer="51" curve="90"/>
<wire x1="0.3" y1="-0.25" x2="0.5" y2="-0.05" width="0.1016" layer="51" curve="-90"/>
<wire x1="0.3" y1="0.25" x2="0.5" y2="0.05" width="0.1016" layer="51" curve="90"/>
<wire x1="0.5" y1="0.05" x2="0.5" y2="-0.05" width="0.1016" layer="51"/>
<wire x1="-0.3" y1="0.25" x2="-0.2" y2="0.25" width="0.1016" layer="51"/>
<wire x1="-0.3" y1="-0.25" x2="-0.2" y2="-0.25" width="0.1016" layer="51"/>
<wire x1="0.3" y1="0.25" x2="0.2" y2="0.25" width="0.1016" layer="51"/>
<wire x1="0.3" y1="-0.25" x2="0.2" y2="-0.25" width="0.1016" layer="51"/>
<wire x1="-0.2" y1="0.25" x2="-0.2" y2="-0.25" width="0.1016" layer="51"/>
<wire x1="0.2" y1="0.25" x2="0.2" y2="-0.25" width="0.1016" layer="51"/>
<wire x1="0.2" y1="-0.25" x2="0.04" y2="-0.25" width="0.1016" layer="51"/>
<wire x1="-0.04" y1="-0.25" x2="0.04" y2="-0.25" width="0.1016" layer="21"/>
<wire x1="-0.04" y1="0.25" x2="0.04" y2="0.25" width="0.1016" layer="21"/>
<wire x1="-0.2" y1="-0.25" x2="-0.04" y2="-0.25" width="0.1016" layer="51"/>
<wire x1="-0.2" y1="0.25" x2="-0.04" y2="0.25" width="0.1016" layer="51"/>
<wire x1="0.2" y1="0.25" x2="0.04" y2="0.25" width="0.1016" layer="51"/>
<rectangle x1="-0.1" y1="-0.25" x2="0.1" y2="0.25" layer="35"/>
</package>
<package name="0603L">
<description>&lt;b&gt;0603L Series&lt;/b&gt; Polyfuse Resettable PTC&lt;br&gt;
&lt;br&gt;
Source: &lt;a href="https://www.littelfuse.com/media?resourcetype=datasheets&amp;itemid=879563f9-97a7-4e71-adba-37de085b333f&amp;filename=littelfuse-ptc-0603l-datasheet"&gt;https://www.littelfuse.com/media?resourcetype=datasheets&amp;itemid=879563f9-97a7-4e71-adba-37de085b333f&amp;filename=littelfuse-ptc-0603l-datasheet&lt;/a&gt;</description>
<smd name="1" x="-0.9" y="0" dx="1" dy="1" layer="1"/>
<smd name="2" x="0.9" y="0" dx="1" dy="1" layer="1"/>
<text x="-0.75" y="0.9" size="1.27" layer="25">&gt;NAME</text>
<text x="-0.75" y="-2.2" size="1.27" layer="27">&gt;VALUE</text>
<wire x1="0.8" y1="0.4" x2="0.8" y2="0.2" width="0.1016" layer="51"/>
<wire x1="-0.8" y1="0.4" x2="-0.8" y2="0.2" width="0.1016" layer="51"/>
<wire x1="-0.8" y1="0.4" x2="-0.4" y2="0.4" width="0.1016" layer="51"/>
<wire x1="-0.4" y1="0.4" x2="-0.24" y2="0.4" width="0.1016" layer="51"/>
<wire x1="-0.8" y1="-0.4" x2="-0.4" y2="-0.4" width="0.1016" layer="51"/>
<wire x1="-0.4" y1="-0.4" x2="-0.24" y2="-0.4" width="0.1016" layer="51"/>
<wire x1="0.8" y1="0.4" x2="0.4" y2="0.4" width="0.1016" layer="51"/>
<wire x1="0.4" y1="0.4" x2="0.24" y2="0.4" width="0.1016" layer="51"/>
<wire x1="0.8" y1="-0.4" x2="0.4" y2="-0.4" width="0.1016" layer="51"/>
<wire x1="0.4" y1="-0.4" x2="0.24" y2="-0.4" width="0.1016" layer="51"/>
<wire x1="-0.24" y1="0.4" x2="0.24" y2="0.4" width="0.1016" layer="21"/>
<wire x1="-0.24" y1="-0.4" x2="0.24" y2="-0.4" width="0.1016" layer="21"/>
<wire x1="-0.4" y1="0.4" x2="-0.4" y2="-0.4" width="0.1016" layer="51"/>
<wire x1="0.4" y1="0.4" x2="0.4" y2="-0.4" width="0.1016" layer="51"/>
<wire x1="0.8" y1="-0.2" x2="0.8" y2="0.2" width="0.1016" layer="51" curve="-180"/>
<wire x1="-0.8" y1="0.2" x2="-0.8" y2="-0.2" width="0.1016" layer="51" curve="-180"/>
<wire x1="-0.8" y1="-0.2" x2="-0.8" y2="-0.4" width="0.1016" layer="51"/>
<wire x1="0.8" y1="-0.2" x2="0.8" y2="-0.4" width="0.1016" layer="51"/>
<rectangle x1="-0.3" y1="-0.4" x2="0.3" y2="0.4" layer="35"/>
</package>
<package name="0805L">
<description>&lt;b&gt;0805L Series&lt;/b&gt; Polyfuse Resettable PTC&lt;br&gt;
&lt;br&gt;
Source: &lt;a href="https://www.littelfuse.com/media?resourcetype=datasheets&amp;itemid=3b1fa5dc-24aa-4363-b543-edb057c2fffa&amp;filename=littelfuse-ptc-0805l-datasheet"&gt;https://www.littelfuse.com/media?resourcetype=datasheets&amp;itemid=3b1fa5dc-24aa-4363-b543-edb057c2fffa&amp;filename=littelfuse-ptc-0805l-datasheet&lt;/a&gt;</description>
<smd name="1" x="-1.1" y="0" dx="1" dy="1.5" layer="1"/>
<smd name="2" x="1.1" y="0" dx="1" dy="1.5" layer="1"/>
<text x="-1" y="1.15" size="1.27" layer="25">&gt;NAME</text>
<text x="-1" y="-2.45" size="1.27" layer="27">&gt;VALUE</text>
<wire x1="1.05" y1="0.65" x2="1.05" y2="0.2" width="0.1524" layer="51"/>
<wire x1="-1.05" y1="0.65" x2="-1.05" y2="0.2" width="0.1524" layer="51"/>
<wire x1="-1.05" y1="0.65" x2="-0.6" y2="0.65" width="0.1524" layer="51"/>
<wire x1="-0.6" y1="0.65" x2="-0.42" y2="0.65" width="0.1524" layer="51"/>
<wire x1="-1.05" y1="-0.65" x2="-0.6" y2="-0.65" width="0.1524" layer="51"/>
<wire x1="-0.6" y1="-0.65" x2="-0.42" y2="-0.65" width="0.1524" layer="51"/>
<wire x1="1.05" y1="0.65" x2="0.6" y2="0.65" width="0.1524" layer="51"/>
<wire x1="0.6" y1="0.65" x2="0.42" y2="0.65" width="0.1524" layer="51"/>
<wire x1="1.05" y1="-0.65" x2="0.6" y2="-0.65" width="0.1524" layer="51"/>
<wire x1="0.6" y1="-0.65" x2="0.42" y2="-0.65" width="0.1524" layer="51"/>
<wire x1="-0.42" y1="0.65" x2="0.42" y2="0.65" width="0.1524" layer="21"/>
<wire x1="-0.42" y1="-0.65" x2="0.42" y2="-0.65" width="0.1524" layer="21"/>
<wire x1="-0.6" y1="0.65" x2="-0.6" y2="-0.65" width="0.1524" layer="51"/>
<wire x1="0.6" y1="0.65" x2="0.6" y2="-0.65" width="0.1524" layer="51"/>
<wire x1="1.05" y1="-0.2" x2="1.05" y2="0.2" width="0.1524" layer="51" curve="-180"/>
<wire x1="-1.05" y1="0.2" x2="-1.05" y2="-0.2" width="0.1524" layer="51" curve="-180"/>
<wire x1="-1.05" y1="-0.2" x2="-1.05" y2="-0.65" width="0.1524" layer="51"/>
<wire x1="1.05" y1="-0.2" x2="1.05" y2="-0.65" width="0.1524" layer="51"/>
<rectangle x1="-0.4" y1="-0.4" x2="0.4" y2="0.4" layer="35"/>
</package>
<package name="1206L">
<description>&lt;b&gt;1206L Series&lt;/b&gt; Polyfuse Resettable PTC&lt;br&gt;
&lt;br&gt;
Source: &lt;a href="https://www.littelfuse.com/media?resourcetype=datasheets&amp;itemid=2b6a1515-d4ee-4c83-8bd4-152b4901b8f5&amp;filename=littelfuse-ptc-1206l-datasheet"&gt;https://www.littelfuse.com/media?resourcetype=datasheets&amp;itemid=2b6a1515-d4ee-4c83-8bd4-152b4901b8f5&amp;filename=littelfuse-ptc-1206l-datasheet&lt;/a&gt;</description>
<smd name="1" x="-1.4" y="0" dx="1" dy="1.8" layer="1"/>
<smd name="2" x="1.4" y="0" dx="1" dy="1.8" layer="1"/>
<text x="-1.55" y="1.3" size="1.27" layer="25">&gt;NAME</text>
<text x="-1.55" y="-2.6" size="1.27" layer="27">&gt;VALUE</text>
<wire x1="1.6" y1="0.8" x2="1.6" y2="0.25" width="0.1524" layer="51"/>
<wire x1="-1.6" y1="0.8" x2="-1.6" y2="0.25" width="0.1524" layer="51"/>
<wire x1="-1.6" y1="0.8" x2="-1.1" y2="0.8" width="0.1524" layer="51"/>
<wire x1="-1.1" y1="0.8" x2="-0.72" y2="0.8" width="0.1524" layer="51"/>
<wire x1="-1.6" y1="-0.8" x2="-1.1" y2="-0.8" width="0.1524" layer="51"/>
<wire x1="-1.1" y1="-0.8" x2="-0.72" y2="-0.8" width="0.1524" layer="51"/>
<wire x1="1.6" y1="0.8" x2="1.1" y2="0.8" width="0.1524" layer="51"/>
<wire x1="1.1" y1="0.8" x2="0.72" y2="0.8" width="0.1524" layer="51"/>
<wire x1="1.6" y1="-0.8" x2="1.1" y2="-0.8" width="0.1524" layer="51"/>
<wire x1="1.1" y1="-0.8" x2="0.72" y2="-0.8" width="0.1524" layer="51"/>
<wire x1="-0.72" y1="0.8" x2="0.72" y2="0.8" width="0.1524" layer="21"/>
<wire x1="-0.72" y1="-0.8" x2="0.72" y2="-0.8" width="0.1524" layer="21"/>
<wire x1="-1.1" y1="0.8" x2="-1.1" y2="-0.8" width="0.1524" layer="51"/>
<wire x1="1.1" y1="0.8" x2="1.1" y2="-0.8" width="0.1524" layer="51"/>
<wire x1="1.6" y1="-0.25" x2="1.6" y2="0.25" width="0.1524" layer="51" curve="-180"/>
<wire x1="-1.6" y1="0.25" x2="-1.6" y2="-0.25" width="0.1524" layer="51" curve="-180"/>
<wire x1="-1.6" y1="-0.25" x2="-1.6" y2="-0.8" width="0.1524" layer="51"/>
<wire x1="1.6" y1="-0.25" x2="1.6" y2="-0.8" width="0.1524" layer="51"/>
<rectangle x1="-0.6" y1="-0.6" x2="0.6" y2="0.6" layer="35"/>
</package>
<package name="1210L">
<description>&lt;b&gt;1210L Series&lt;/b&gt; Polyfuse Resettable PTC&lt;br&gt;
&lt;br&gt;
Source: &lt;a href="https://www.littelfuse.com/media?resourcetype=datasheets&amp;itemid=b3a2be92-83a1-491d-9c6d-dc64451de047&amp;filename=1210l-datasheet-update"&gt;https://www.littelfuse.com/media?resourcetype=datasheets&amp;itemid=b3a2be92-83a1-491d-9c6d-dc64451de047&amp;filename=1210l-datasheet-update&lt;/a&gt;</description>
<smd name="1" x="-1.4" y="0" dx="1" dy="2.5" layer="1"/>
<smd name="2" x="1.4" y="0" dx="1" dy="2.5" layer="1"/>
<text x="-1.55" y="1.65" size="1.27" layer="25">&gt;NAME</text>
<text x="-1.55" y="-2.95" size="1.27" layer="27">&gt;VALUE</text>
<wire x1="1.6" y1="1.25" x2="1.6" y2="0.25" width="0.1524" layer="51"/>
<wire x1="-1.6" y1="1.25" x2="-1.6" y2="0.25" width="0.1524" layer="51"/>
<wire x1="-1.6" y1="1.25" x2="-1.1" y2="1.25" width="0.1524" layer="51"/>
<wire x1="-1.1" y1="1.25" x2="-0.72" y2="1.25" width="0.1524" layer="51"/>
<wire x1="-1.6" y1="-1.25" x2="-1.1" y2="-1.25" width="0.1524" layer="51"/>
<wire x1="-1.1" y1="-1.25" x2="-0.72" y2="-1.25" width="0.1524" layer="51"/>
<wire x1="1.6" y1="1.25" x2="1.1" y2="1.25" width="0.1524" layer="51"/>
<wire x1="1.1" y1="1.25" x2="0.72" y2="1.25" width="0.1524" layer="51"/>
<wire x1="1.6" y1="-1.25" x2="1.1" y2="-1.25" width="0.1524" layer="51"/>
<wire x1="1.1" y1="-1.25" x2="0.72" y2="-1.25" width="0.1524" layer="51"/>
<wire x1="-0.72" y1="1.25" x2="0.72" y2="1.25" width="0.1524" layer="21"/>
<wire x1="-0.72" y1="-1.25" x2="0.72" y2="-1.25" width="0.1524" layer="21"/>
<wire x1="-1.1" y1="1.25" x2="-1.1" y2="-1.25" width="0.1524" layer="51"/>
<wire x1="1.1" y1="1.25" x2="1.1" y2="-1.25" width="0.1524" layer="51"/>
<wire x1="1.6" y1="-0.25" x2="1.6" y2="0.25" width="0.1524" layer="51" curve="-180"/>
<wire x1="-1.6" y1="0.25" x2="-1.6" y2="-0.25" width="0.1524" layer="51" curve="-180"/>
<wire x1="-1.6" y1="-0.25" x2="-1.6" y2="-1.25" width="0.1524" layer="51"/>
<wire x1="1.6" y1="-0.25" x2="1.6" y2="-1.25" width="0.1524" layer="51"/>
<rectangle x1="-0.6" y1="-0.6" x2="0.6" y2="0.6" layer="35"/>
</package>
<package name="1812L">
<description>&lt;b&gt;1812L Series&lt;/b&gt; Polyfuse Resettable PTC&lt;br&gt;
&lt;br&gt;
Source: &lt;a href="https://www.littelfuse.com/media?resourcetype=datasheets&amp;itemid=ca5c80cb-504e-4a8a-8e74-0107520a1717&amp;filename=littelfuse-ptc-1812l-datasheet"&gt;https://www.littelfuse.com/media?resourcetype=datasheets&amp;itemid=ca5c80cb-504e-4a8a-8e74-0107520a1717&amp;filename=littelfuse-ptc-1812l-datasheet&lt;/a&gt;</description>
<smd name="1" x="-2.62" y="0" dx="1.78" dy="3.15" layer="1"/>
<smd name="2" x="2.62" y="0" dx="1.78" dy="3.15" layer="1"/>
<text x="-2.2" y="2" size="1.27" layer="25">&gt;NAME</text>
<text x="-2.2" y="-3.3" size="1.27" layer="27">&gt;VALUE</text>
<wire x1="2.25" y1="1.6" x2="2.25" y2="0.4" width="0.1524" layer="51"/>
<wire x1="-2.25" y1="1.6" x2="-2.25" y2="0.4" width="0.1524" layer="51"/>
<wire x1="-2.25" y1="1.6" x2="-1.55" y2="1.6" width="0.1524" layer="51"/>
<wire x1="-2.25" y1="-1.6" x2="-1.55" y2="-1.6" width="0.1524" layer="51"/>
<wire x1="2.25" y1="1.6" x2="1.55" y2="1.6" width="0.1524" layer="51"/>
<wire x1="2.25" y1="-1.6" x2="1.55" y2="-1.6" width="0.1524" layer="51"/>
<wire x1="-1.5" y1="1.6" x2="1.5" y2="1.6" width="0.1524" layer="21"/>
<wire x1="-1.5" y1="-1.6" x2="1.5" y2="-1.6" width="0.1524" layer="21"/>
<wire x1="-1.5" y1="1.6" x2="-1.5" y2="-1.6" width="0.1524" layer="21"/>
<wire x1="1.5" y1="1.6" x2="1.5" y2="-1.6" width="0.1524" layer="21"/>
<wire x1="2.25" y1="-0.4" x2="2.25" y2="0.4" width="0.1524" layer="51" curve="-180"/>
<wire x1="-2.25" y1="0.4" x2="-2.25" y2="-0.4" width="0.1524" layer="51" curve="-180"/>
<wire x1="-2.25" y1="-0.4" x2="-2.25" y2="-1.6" width="0.1524" layer="51"/>
<wire x1="2.25" y1="-0.4" x2="2.25" y2="-1.6" width="0.1524" layer="51"/>
<wire x1="-1.55" y1="1.6" x2="-1.5" y2="1.6" width="0.1524" layer="21"/>
<wire x1="1.5" y1="1.6" x2="1.55" y2="1.6" width="0.1524" layer="21"/>
<wire x1="-1.55" y1="-1.6" x2="-1.5" y2="-1.6" width="0.1524" layer="21"/>
<wire x1="1.5" y1="-1.6" x2="1.55" y2="-1.6" width="0.1524" layer="21"/>
<rectangle x1="-1" y1="-1" x2="1" y2="1" layer="35"/>
</package>
<package name="2920L">
<description>&lt;b&gt;2920L Series&lt;/b&gt; Polyfuse Resettable PTC&lt;br&gt;
&lt;br&gt;
Source: &lt;a href="https://www.littelfuse.com/media?resourcetype=datasheets&amp;itemid=f237e8c2-1ed9-4c13-a738-dbe0738b3d2c&amp;filename=2920l-datasheet-update"&gt;https://www.littelfuse.com/media?resourcetype=datasheets&amp;itemid=f237e8c2-1ed9-4c13-a738-dbe0738b3d2c&amp;filename=2920l-datasheet-update&lt;/a&gt;</description>
<smd name="1" x="-3.3" y="0" dx="2" dy="5.3" layer="1"/>
<smd name="2" x="3.3" y="0" dx="2" dy="5.3" layer="1"/>
<text x="-3.65" y="3.05" size="1.27" layer="25">&gt;NAME</text>
<text x="-3.65" y="-4.35" size="1.27" layer="27">&gt;VALUE</text>
<wire x1="3.7" y1="2.5" x2="3.7" y2="1" width="0.1524" layer="51"/>
<wire x1="-3.7" y1="2.5" x2="-3.7" y2="1" width="0.1524" layer="51"/>
<wire x1="-3.7" y1="2.5" x2="-2.3" y2="2.5" width="0.1524" layer="51"/>
<wire x1="-2.3" y1="2.5" x2="-2.12" y2="2.5" width="0.1524" layer="51"/>
<wire x1="-3.7" y1="-2.5" x2="-2.3" y2="-2.5" width="0.1524" layer="51"/>
<wire x1="-2.3" y1="-2.5" x2="-2.12" y2="-2.5" width="0.1524" layer="51"/>
<wire x1="3.7" y1="2.5" x2="2.3" y2="2.5" width="0.1524" layer="51"/>
<wire x1="2.3" y1="2.5" x2="2.12" y2="2.5" width="0.1524" layer="51"/>
<wire x1="3.7" y1="-2.5" x2="2.3" y2="-2.5" width="0.1524" layer="51"/>
<wire x1="2.3" y1="-2.5" x2="2.12" y2="-2.5" width="0.1524" layer="51"/>
<wire x1="-2.12" y1="2.5" x2="2.12" y2="2.5" width="0.1524" layer="21"/>
<wire x1="-2.12" y1="-2.5" x2="2.12" y2="-2.5" width="0.1524" layer="21"/>
<wire x1="-2.3" y1="2.5" x2="-2.3" y2="-2.5" width="0.1524" layer="51"/>
<wire x1="2.3" y1="2.5" x2="2.3" y2="-2.5" width="0.1524" layer="51"/>
<wire x1="3.7" y1="-1" x2="3.7" y2="1" width="0.1524" layer="51" curve="-180"/>
<wire x1="-3.7" y1="1" x2="-3.7" y2="-1" width="0.1524" layer="51" curve="-180"/>
<wire x1="-3.7" y1="-1" x2="-3.7" y2="-2.5" width="0.1524" layer="51"/>
<wire x1="3.7" y1="-1" x2="3.7" y2="-2.5" width="0.1524" layer="51"/>
<rectangle x1="-1" y1="-1" x2="1" y2="1" layer="35"/>
</package>
<package name="2016L">
<description>&lt;b&gt;2016L Series&lt;/b&gt; Polyfuse Resettable PTC&lt;br&gt;
&lt;br&gt;
Source: &lt;a href="https://www.littelfuse.com/media?resourcetype=datasheets&amp;itemid=0a3f187e-62df-469f-85be-57fe3e3b4668&amp;filename=littelfuse-ptc-2016l-datasheet"&gt;https://www.littelfuse.com/media?resourcetype=datasheets&amp;itemid=0a3f187e-62df-469f-85be-57fe3e3b4668&amp;filename=littelfuse-ptc-2016l-datasheet&lt;/a&gt;</description>
<smd name="1" x="-2.45" y="0" dx="1.5" dy="4.6" layer="1"/>
<smd name="2" x="2.45" y="0" dx="1.5" dy="4.6" layer="1"/>
<text x="-2.45" y="2.7" size="1.27" layer="25">&gt;NAME</text>
<text x="-2.45" y="-4" size="1.27" layer="27">&gt;VALUE</text>
<wire x1="2.5" y1="2.1" x2="2.5" y2="0.6" width="0.1524" layer="51"/>
<wire x1="-2.5" y1="2.1" x2="-2.5" y2="0.6" width="0.1524" layer="51"/>
<wire x1="-2.5" y1="2.1" x2="-1.6" y2="2.1" width="0.1524" layer="51"/>
<wire x1="-1.6" y1="2.1" x2="-1.52" y2="2.1" width="0.1524" layer="51"/>
<wire x1="-2.5" y1="-2.1" x2="-1.6" y2="-2.1" width="0.1524" layer="51"/>
<wire x1="-1.6" y1="-2.1" x2="-1.52" y2="-2.1" width="0.1524" layer="51"/>
<wire x1="2.5" y1="2.1" x2="1.6" y2="2.1" width="0.1524" layer="51"/>
<wire x1="1.6" y1="2.1" x2="1.52" y2="2.1" width="0.1524" layer="51"/>
<wire x1="2.5" y1="-2.1" x2="1.6" y2="-2.1" width="0.1524" layer="51"/>
<wire x1="1.6" y1="-2.1" x2="1.52" y2="-2.1" width="0.1524" layer="51"/>
<wire x1="-1.52" y1="2.1" x2="1.52" y2="2.1" width="0.1524" layer="21"/>
<wire x1="-1.52" y1="-2.1" x2="1.52" y2="-2.1" width="0.1524" layer="21"/>
<wire x1="-1.6" y1="2.1" x2="-1.6" y2="-2.1" width="0.1524" layer="51"/>
<wire x1="1.6" y1="2.1" x2="1.6" y2="-2.1" width="0.1524" layer="51"/>
<wire x1="2.5" y1="-0.6" x2="2.5" y2="0.6" width="0.1524" layer="51" curve="-180"/>
<wire x1="-2.5" y1="0.6" x2="-2.5" y2="-0.6" width="0.1524" layer="51" curve="-180"/>
<wire x1="-2.5" y1="-0.6" x2="-2.5" y2="-2.1" width="0.1524" layer="51"/>
<wire x1="2.5" y1="-0.6" x2="2.5" y2="-2.1" width="0.1524" layer="51"/>
<rectangle x1="-1" y1="-1" x2="1" y2="1" layer="35"/>
</package>
<package name="250S">
<description>&lt;b&gt;250S Series&lt;/b&gt; Polyfuse Resettable PTC&lt;br&gt;
&lt;br&gt;
Source: &lt;a href="https://www.littelfuse.com/media?resourcetype=datasheets&amp;itemid=8a21d711-687d-46fd-ab80-76cbdcff444c&amp;filename=littelfuse-ptc-250s-datasheet"&gt;https://www.littelfuse.com/media?resourcetype=datasheets&amp;itemid=8a21d711-687d-46fd-ab80-76cbdcff444c&amp;filename=littelfuse-ptc-250s-datasheet&lt;/a&gt;</description>
<smd name="1" x="-3.95" y="0" dx="1.8" dy="4.6" layer="1"/>
<smd name="2" x="3.95" y="0" dx="1.8" dy="4.6" layer="1"/>
<text x="-4.65" y="4.1" size="1.27" layer="25">&gt;NAME</text>
<text x="-4.65" y="-5.4" size="1.27" layer="27">&gt;VALUE</text>
<wire x1="-4.7" y1="3.7" x2="4.7" y2="3.7" width="0.1524" layer="21"/>
<wire x1="-4.7" y1="-3.7" x2="4.7" y2="-3.7" width="0.1524" layer="21"/>
<wire x1="-4.7" y1="2.48" x2="-4.7" y2="-2.48" width="0.1524" layer="51"/>
<wire x1="4.7" y1="2.48" x2="4.7" y2="-2.48" width="0.1524" layer="51"/>
<wire x1="-4.7" y1="2.48" x2="-4.7" y2="3.7" width="0.1524" layer="21"/>
<wire x1="4.7" y1="3.7" x2="4.7" y2="2.48" width="0.1524" layer="21"/>
<wire x1="-4.7" y1="-2.48" x2="-4.7" y2="-3.7" width="0.1524" layer="21"/>
<wire x1="4.7" y1="-2.48" x2="4.7" y2="-3.7" width="0.1524" layer="21"/>
</package>
<package name="3425L">
<description>&lt;b&gt;3425L Series&lt;/b&gt; Polyfuse Resettable PTC&lt;br&gt;
&lt;br&gt;
Source: &lt;a href="https://www.littelfuse.com/media?resourcetype=datasheets&amp;itemid=bc6d850b-99e2-4108-9141-9afcdeb5e383&amp;filename=littelfuse-pptc-3425l-datasheet"&gt;https://www.littelfuse.com/media?resourcetype=datasheets&amp;itemid=bc6d850b-99e2-4108-9141-9afcdeb5e383&amp;filename=littelfuse-pptc-3425l-datasheet&lt;/a&gt;</description>
<smd name="1" x="-3.9" y="0" dx="2.5" dy="6.6" layer="1"/>
<smd name="2" x="3.9" y="0" dx="2.5" dy="6.6" layer="1"/>
<text x="-4.25" y="3.6" size="1.27" layer="25">&gt;NAME</text>
<text x="-4.25" y="-4.9" size="1.27" layer="27">&gt;VALUE</text>
<wire x1="4.3" y1="3.2" x2="4.3" y2="1" width="0.1524" layer="51"/>
<wire x1="-4.3" y1="3.2" x2="-4.3" y2="1" width="0.1524" layer="51"/>
<wire x1="-4.3" y1="3.2" x2="-2.9" y2="3.2" width="0.1524" layer="51"/>
<wire x1="-2.9" y1="3.2" x2="-2.47" y2="3.2" width="0.1524" layer="51"/>
<wire x1="-4.3" y1="-3.2" x2="-2.9" y2="-3.2" width="0.1524" layer="51"/>
<wire x1="-2.9" y1="-3.2" x2="-2.47" y2="-3.2" width="0.1524" layer="51"/>
<wire x1="4.3" y1="3.2" x2="2.9" y2="3.2" width="0.1524" layer="51"/>
<wire x1="2.9" y1="3.2" x2="2.47" y2="3.2" width="0.1524" layer="51"/>
<wire x1="4.3" y1="-3.2" x2="2.9" y2="-3.2" width="0.1524" layer="51"/>
<wire x1="2.9" y1="-3.2" x2="2.47" y2="-3.2" width="0.1524" layer="51"/>
<wire x1="-2.47" y1="3.2" x2="2.47" y2="3.2" width="0.1524" layer="21"/>
<wire x1="-2.47" y1="-3.2" x2="2.47" y2="-3.2" width="0.1524" layer="21"/>
<wire x1="-2.9" y1="3.2" x2="-2.9" y2="-3.2" width="0.1524" layer="51"/>
<wire x1="2.9" y1="3.2" x2="2.9" y2="-3.2" width="0.1524" layer="51"/>
<wire x1="4.3" y1="-1" x2="4.3" y2="1" width="0.1524" layer="51" curve="-180"/>
<wire x1="-4.3" y1="1" x2="-4.3" y2="-1" width="0.1524" layer="51" curve="-180"/>
<wire x1="-4.3" y1="-1" x2="-4.3" y2="-3.2" width="0.1524" layer="51"/>
<wire x1="4.3" y1="-1" x2="4.3" y2="-3.2" width="0.1524" layer="51"/>
<rectangle x1="-1.6" y1="-1.6" x2="1.6" y2="1.6" layer="35"/>
</package>
</packages>
<symbols>
<symbol name="PPTC">
<wire x1="2.54" y1="0.889" x2="-2.54" y2="0.889" width="0.254" layer="94"/>
<wire x1="-2.54" y1="-0.889" x2="2.54" y2="-0.889" width="0.254" layer="94"/>
<wire x1="-2.54" y1="0.889" x2="-2.54" y2="-0.889" width="0.254" layer="94"/>
<wire x1="2.54" y1="0.889" x2="2.54" y2="-0.889" width="0.254" layer="94"/>
<wire x1="1.27" y1="1.778" x2="-1.27" y2="-1.778" width="0.1524" layer="94"/>
<wire x1="-1.27" y1="-1.778" x2="-2.286" y2="-1.778" width="0.1524" layer="94"/>
<text x="-3.81" y="2.54" size="1.778" layer="95">&gt;NAME</text>
<text x="-3.81" y="-3.81" size="1.778" layer="96">&gt;VALUE</text>
<pin name="2" x="-5.08" y="0" visible="off" length="short" direction="pas" swaplevel="1"/>
<pin name="1" x="5.08" y="0" visible="off" length="short" direction="pas" swaplevel="1" rot="R180"/>
<wire x1="1.27" y1="1.778" x2="2.286" y2="1.778" width="0.1524" layer="94"/>
</symbol>
</symbols>
<devicesets>
<deviceset name="?" prefix="F">
<description>&lt;b&gt;Polyfuse Resettable PTC&lt;/b&gt;&lt;br&gt;
&lt;br&gt;
Source: &lt;a href="https://www.littelfuse.com/products/polyswitch-resettable-pptcs.aspx"&gt;https://www.littelfuse.com/products/polyswitch-resettable-pptcs.aspx&lt;/a&gt;</description>
<gates>
<gate name="G$1" symbol="PPTC" x="0" y="0"/>
</gates>
<devices>
<device name="0402L" package="0402L">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name="005">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="0402L005KR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="26AJ4363" constant="no"/>
</technology>
<technology name="010SL">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="0402L010SLKR" constant="no"/>
<attribute name="OC_FARNELL" value="2786555" constant="no"/>
<attribute name="OC_NEWARK" value="69W6433" constant="no"/>
</technology>
<technology name="020SL">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="0402L020SLKR" constant="no"/>
<attribute name="OC_FARNELL" value="2786556" constant="no"/>
<attribute name="OC_NEWARK" value="69W6433" constant="no"/>
</technology>
<technology name="035SL">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="0402L035SLKR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="69W6434" constant="no"/>
</technology>
<technology name="050SL">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="0402L050SLKR" constant="no"/>
<attribute name="OC_FARNELL" value="2786558" constant="no"/>
<attribute name="OC_NEWARK" value="69W6436" constant="no"/>
</technology>
<technology name="075SL">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="0402L075SLKR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="26AJ4364" constant="no"/>
</technology>
<technology name="100SL">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="0402L100SLKR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="80AH2818" constant="no"/>
</technology>
</technologies>
</device>
<device name="0603L" package="0603L">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name="001/60">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="0603L001/60YR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="80AH2848" constant="no"/>
</technology>
<technology name="002/60">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="0603L002/60YR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="80AH2849" constant="no"/>
</technology>
<technology name="003/36">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="0603L003/36YR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="80AH2850" constant="no"/>
</technology>
<technology name="004">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="0603L004YR" constant="no"/>
<attribute name="OC_FARNELL" value="3103068" constant="no"/>
<attribute name="OC_NEWARK" value="17AC4958" constant="no"/>
</technology>
<technology name="008">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="0603L008YR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="unknown" constant="no"/>
</technology>
<technology name="010">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="0603L010YR" constant="no"/>
<attribute name="OC_FARNELL" value="1832095" constant="no"/>
<attribute name="OC_NEWARK" value="23T1544" constant="no"/>
</technology>
<technology name="020">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="0603L020YR" constant="no"/>
<attribute name="OC_FARNELL" value="1832096" constant="no"/>
<attribute name="OC_NEWARK" value="01P9426" constant="no"/>
</technology>
<technology name="025">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="0603L025YR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="01P9427" constant="no"/>
</technology>
<technology name="035">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="0603L035YR" constant="no"/>
<attribute name="OC_FARNELL" value="1832099" constant="no"/>
<attribute name="OC_NEWARK" value="01P9428" constant="no"/>
</technology>
<technology name="050">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="0603L050YR" constant="no"/>
<attribute name="OC_FARNELL" value="3516028" constant="no"/>
<attribute name="OC_NEWARK" value="88T7683" constant="no"/>
</technology>
<technology name="050SL">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="0603L050SLYR" constant="no"/>
<attribute name="OC_FARNELL" value="3995235" constant="no"/>
<attribute name="OC_NEWARK" value="69W6437" constant="no"/>
</technology>
<technology name="075SL">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="0603L075SLYR" constant="no"/>
<attribute name="OC_FARNELL" value="3516042" constant="no"/>
<attribute name="OC_NEWARK" value="81AH9520" constant="no"/>
</technology>
<technology name="100SL">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="0603L100SLYR" constant="no"/>
<attribute name="OC_FARNELL" value="3515940" constant="no"/>
<attribute name="OC_NEWARK" value="69W6439" constant="no"/>
</technology>
<technology name="150SL">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="0603L150SLYR" constant="no"/>
<attribute name="OC_FARNELL" value="3995237" constant="no"/>
<attribute name="OC_NEWARK" value="34AK3165" constant="no"/>
</technology>
<technology name="175SL">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="0603L175SLYR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="69W6440" constant="no"/>
</technology>
<technology name="200SL-V">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="0603L200SL-VYR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="80AH2852" constant="no"/>
</technology>
</technologies>
</device>
<device name="0805L" package="0805L">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name="002">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="0805L002YR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="unknown" constant="no"/>
</technology>
<technology name="005/30">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="0805L005/30YR" constant="no"/>
<attribute name="OC_FARNELL" value="3995204" constant="no"/>
<attribute name="OC_NEWARK" value="34AK1043" constant="no"/>
</technology>
<technology name="010">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="0805L010YR" constant="no"/>
<attribute name="OC_FARNELL" value="1832100" constant="no"/>
<attribute name="OC_NEWARK" value="18M4774" constant="no"/>
</technology>
<technology name="010/24">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="0805L010/24YR" constant="no"/>
<attribute name="OC_FARNELL" value="3515995" constant="no"/>
<attribute name="OC_NEWARK" value="81AH9522" constant="no"/>
</technology>
<technology name="020">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="0805L020YR" constant="no"/>
<attribute name="OC_FARNELL" value="1832107" constant="no"/>
<attribute name="OC_NEWARK" value="05M2226" constant="no"/>
</technology>
<technology name="020/16">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="0805L020/16YR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="unknown" constant="no"/>
</technology>
<technology name="020/24">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="0805L020/24YR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="unknown" constant="no"/>
</technology>
<technology name="035">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="0805L035YR" constant="no"/>
<attribute name="OC_FARNELL" value="1832102" constant="no"/>
<attribute name="OC_NEWARK" value="12T2301" constant="no"/>
</technology>
<technology name="050">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="0805L050YR" constant="no"/>
<attribute name="OC_FARNELL" value="1832103" constant="no"/>
<attribute name="OC_NEWARK" value="23T1549" constant="no"/>
</technology>
<technology name="075">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="0805L075WR" constant="no"/>
<attribute name="OC_FARNELL" value="1832105" constant="no"/>
<attribute name="OC_NEWARK" value="23T1550" constant="no"/>
</technology>
<technology name="075SL">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="0805L075SLYR" constant="no"/>
<attribute name="OC_FARNELL" value="3516048" constant="no"/>
<attribute name="OC_NEWARK" value="88T7684" constant="no"/>
</technology>
<technology name="100">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="0805L100WR" constant="no"/>
<attribute name="OC_FARNELL" value="1832106" constant="no"/>
<attribute name="OC_NEWARK" value="23T1551" constant="no"/>
</technology>
<technology name="110">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="0805L110WR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="unknown" constant="no"/>
</technology>
<technology name="110SL">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="0805L110SLYR" constant="no"/>
<attribute name="OC_FARNELL" value="3995226" constant="no"/>
<attribute name="OC_NEWARK" value="51AK9558" constant="no"/>
</technology>
<technology name="150/12SL">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="0805L150/12SLYR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="57AK5810" constant="no"/>
</technology>
<technology name="150SL">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="0805L150SLYR" constant="no"/>
<attribute name="OC_FARNELL" value="2752735" constant="no"/>
<attribute name="OC_NEWARK" value="17AC5637" constant="no"/>
</technology>
<technology name="175SL">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="0805L175SLYR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="69W6441" constant="no"/>
</technology>
<technology name="200SLTH">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="0805L200SLTHYR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="69W6442" constant="no"/>
</technology>
<technology name="260SLTH">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="0805L260SLTHYR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="69W6443" constant="no"/>
</technology>
<technology name="300SL">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="0805L300SLWR" constant="no"/>
<attribute name="OC_FARNELL" value="2786569" constant="no"/>
<attribute name="OC_NEWARK" value="38AC2688" constant="no"/>
</technology>
<technology name="300SLTH">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="0805L300SLTHYR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="80AH2855" constant="no"/>
</technology>
<technology name="350SL">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="0805L350SLYR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="80AH2856" constant="no"/>
</technology>
<technology name="400SL">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="0805L400SLWR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="80AH2857" constant="no"/>
</technology>
</technologies>
</device>
<device name="1206L" package="1206L">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name="005/60">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1206L005/60WR" constant="no"/>
<attribute name="OC_FARNELL" value="3995238" constant="no"/>
<attribute name="OC_NEWARK" value="34AC8592" constant="no"/>
</technology>
<technology name="010/30">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1206L010/30WR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="34AC8593" constant="no"/>
</technology>
<technology name="010/60">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1206L010/60WR" constant="no"/>
<attribute name="OC_FARNELL" value="2786570" constant="no"/>
<attribute name="OC_NEWARK" value="39AH9731" constant="no"/>
</technology>
<technology name="012">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1206L012WR" constant="no"/>
<attribute name="OC_FARNELL" value="1596988" constant="no"/>
<attribute name="OC_NEWARK" value="05M2298" constant="no"/>
</technology>
<technology name="012/48">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1206L012/48WR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="26AJ4376" constant="no"/>
</technology>
<technology name="016">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1206L016WR" constant="no"/>
<attribute name="OC_FARNELL" value="1822201" constant="no"/>
<attribute name="OC_NEWARK" value="05M2299" constant="no"/>
</technology>
<technology name="020">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1206L020YR" constant="no"/>
<attribute name="OC_FARNELL" value="3995232" constant="no"/>
<attribute name="OC_NEWARK" value="05M2300" constant="no"/>
</technology>
<technology name="025">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1206L025YR" constant="no"/>
<attribute name="OC_FARNELL" value="1596990" constant="no"/>
<attribute name="OC_NEWARK" value="05M2301" constant="no"/>
</technology>
<technology name="025/24">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1206L025/24YR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="26AJ4378" constant="no"/>
</technology>
<technology name="035">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1206L035YR" constant="no"/>
<attribute name="OC_FARNELL" value="1596991" constant="no"/>
<attribute name="OC_NEWARK" value="05M2302" constant="no"/>
</technology>
<technology name="035/16">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1206L035/16YR" constant="no"/>
<attribute name="OC_FARNELL" value="1822203" constant="no"/>
<attribute name="OC_NEWARK" value="01P9665" constant="no"/>
</technology>
<technology name="035/30">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1206L035/30WR" constant="no"/>
<attribute name="OC_FARNELL" value="3995200" constant="no"/>
<attribute name="OC_NEWARK" value="38AK7655" constant="no"/>
</technology>
<technology name="050">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1206L050YR" constant="no"/>
<attribute name="OC_FARNELL" value="1596993" constant="no"/>
<attribute name="OC_NEWARK" value="53M6118" constant="no"/>
</technology>
<technology name="050/15">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1206L050/15YR" constant="no"/>
<attribute name="OC_FARNELL" value="2752736" constant="no"/>
<attribute name="OC_NEWARK" value="80Y5011" constant="no"/>
</technology>
<technology name="050/24">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1206L050/24WR" constant="no"/>
<attribute name="OC_FARNELL" value="4036481" constant="no"/>
<attribute name="OC_NEWARK" value="34AK1046" constant="no"/>
</technology>
<technology name="075/13.2">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1206L075/13.2WR" constant="no"/>
<attribute name="OC_FARNELL" value="2786571" constant="no"/>
<attribute name="OC_NEWARK" value="64R8191" constant="no"/>
</technology>
<technology name="075/16">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1206L075/16WR" constant="no"/>
<attribute name="OC_FARNELL" value="2786572" constant="no"/>
<attribute name="OC_NEWARK" value="94AC7292" constant="no"/>
</technology>
<technology name="075SL">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1206L075SLYR" constant="no"/>
<attribute name="OC_FARNELL" value="2786573" constant="no"/>
<attribute name="OC_NEWARK" value="91T3236" constant="no"/>
</technology>
<technology name="075TH">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1206L075THYR" constant="no"/>
<attribute name="OC_FARNELL" value="1822204" constant="no"/>
<attribute name="OC_NEWARK" value="64R8192" constant="no"/>
</technology>
<technology name="110/12SL">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1206L110/12SLYR" constant="no"/>
<attribute name="OC_FARNELL" value="4034965" constant="no"/>
<attribute name="OC_NEWARK" value="69W6445" constant="no"/>
</technology>
<technology name="110/16">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1206L110/16WR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="65W0401" constant="no"/>
</technology>
<technology name="110SL">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1206L110SLYR" constant="no"/>
<attribute name="OC_FARNELL" value="3995243" constant="no"/>
<attribute name="OC_NEWARK" value="34AK3187" constant="no"/>
</technology>
<technology name="110TH">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1206L110THYR" constant="no"/>
<attribute name="OC_FARNELL" value="2383294" constant="no"/>
<attribute name="OC_NEWARK" value="64R8194" constant="no"/>
</technology>
<technology name="150/12SL">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1206L150/12SL" constant="no"/>
<attribute name="OC_FARNELL" value="2752737" constant="no"/>
<attribute name="OC_NEWARK" value="69W6446" constant="no"/>
</technology>
<technology name="150SL">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1206L150SLYR" constant="no"/>
<attribute name="OC_FARNELL" value="2383295" constant="no"/>
<attribute name="OC_NEWARK" value="67X4839" constant="no"/>
</technology>
<technology name="150TH">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1206L150THWR" constant="no"/>
<attribute name="OC_FARNELL" value="2383296" constant="no"/>
<attribute name="OC_NEWARK" value="64R8196" constant="no"/>
</technology>
<technology name="175">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1206L175PR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="81R0491" constant="no"/>
</technology>
<technology name="175SL">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1206L175SLYR" constant="no"/>
<attribute name="OC_FARNELL" value="4034966" constant="no"/>
<attribute name="OC_NEWARK" value="69W6447" constant="no"/>
</technology>
<technology name="200">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1206L200PR" constant="no"/>
<attribute name="OC_FARNELL" value="2383297" constant="no"/>
<attribute name="OC_NEWARK" value="64R8197" constant="no"/>
</technology>
<technology name="200SL">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1206L200SLYR" constant="no"/>
<attribute name="OC_FARNELL" value="4034967" constant="no"/>
<attribute name="OC_NEWARK" value="69W6448" constant="no"/>
</technology>
<technology name="260/12SL">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1206L260/12SLYR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="80AH2921" constant="no"/>
</technology>
<technology name="260SLTH">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1206L260SLTHYR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="91T3237" constant="no"/>
</technology>
<technology name="300SLTH">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1206L300SLTHYR" constant="no"/>
<attribute name="OC_FARNELL" value="3995236" constant="no"/>
<attribute name="OC_NEWARK" value="69W6449" constant="no"/>
</technology>
<technology name="350/12SL">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1206L350/12SL" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="80AH2923" constant="no"/>
</technology>
<technology name="350SLTH">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1206L350SLTHYR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="69W6450" constant="no"/>
</technology>
<technology name="380SLTH">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1206L380SLTHYR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="91T3240" constant="no"/>
</technology>
<technology name="400/12SL">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1206L400/12SLWR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="80AH2924" constant="no"/>
</technology>
<technology name="400SL">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1206L400SLWR" constant="no"/>
<attribute name="OC_FARNELL" value="2786580" constant="no"/>
<attribute name="OC_NEWARK" value="69W6451" constant="no"/>
</technology>
<technology name="450/12SL">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1206L450/12SLWR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="26AJ4380" constant="no"/>
</technology>
<technology name="450SL">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1206L450SLWR" constant="no"/>
<attribute name="OC_FARNELL" value="3995198" constant="no"/>
<attribute name="OC_NEWARK" value="69W6452" constant="no"/>
</technology>
<technology name="500/12SL">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1206L500/12SLPR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="80AH2925" constant="no"/>
</technology>
<technology name="500SL-V">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1206L500SL-VWR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="80AH2926" constant="no"/>
</technology>
<technology name="600SL">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1206L600SLWR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="80AH2927" constant="no"/>
</technology>
<technology name="700SL">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1206L700SLPR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="57AK5812" constant="no"/>
</technology>
</technologies>
</device>
<device name="1210L" package="1210L">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name="005">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1210L005WR" constant="no"/>
<attribute name="OC_FARNELL" value="1822205" constant="no"/>
<attribute name="OC_NEWARK" value="18M4780" constant="no"/>
</technology>
<technology name="005/90">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1210L005/90WR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="57AK5813" constant="no"/>
</technology>
<technology name="010">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1210L010WR" constant="no"/>
<attribute name="OC_FARNELL" value="1822206" constant="no"/>
<attribute name="OC_NEWARK" value="78R5543" constant="no"/>
</technology>
<technology name="010/90">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1210L010/90WR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="57AK5814" constant="no"/>
</technology>
<technology name="020">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1210L020WR" constant="no"/>
<attribute name="OC_FARNELL" value="1596997" constant="no"/>
<attribute name="OC_NEWARK" value="05M2313" constant="no"/>
</technology>
<technology name="020/72">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1210L020/72WR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="unknown" constant="no"/>
</technology>
<technology name="035">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1210L035YR" constant="no"/>
<attribute name="OC_FARNELL" value="1822207" constant="no"/>
<attribute name="OC_NEWARK" value="78R5544" constant="no"/>
</technology>
<technology name="035/30">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1210L035/30WR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="34AC8607" constant="no"/>
</technology>
<technology name="035/60">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1210L035/60PR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="unknown" constant="no"/>
</technology>
<technology name="050">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1210L050YR" constant="no"/>
<attribute name="OC_FARNELL" value="1822208" constant="no"/>
<attribute name="OC_NEWARK" value="78R5545" constant="no"/>
</technology>
<technology name="050/30">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1210L050/30WR" constant="no"/>
<attribute name="OC_FARNELL" value="3995241" constant="no"/>
<attribute name="OC_NEWARK" value="34AK1047" constant="no"/>
</technology>
<technology name="075">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1210L075YR" constant="no"/>
<attribute name="OC_FARNELL" value="1822209" constant="no"/>
<attribute name="OC_NEWARK" value="78R5546" constant="no"/>
</technology>
<technology name="075/24">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1210L075/24PR" constant="no"/>
<attribute name="OC_FARNELL" value="2383298" constant="no"/>
<attribute name="OC_NEWARK" value="88T7687" constant="no"/>
</technology>
<technology name="110/12">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1210L110/12WR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="unknown" constant="no"/>
</technology>
<technology name="110/16">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1210L110/16WR" constant="no"/>
<attribute name="OC_FARNELL" value="2786583" constant="no"/>
<attribute name="OC_NEWARK" value="94AC7293" constant="no"/>
</technology>
<technology name="110TH">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1210L110THYR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="64R8198" constant="no"/>
</technology>
<technology name="150/16">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1210L150/16WR" constant="no"/>
<attribute name="OC_FARNELL" value="2786584" constant="no"/>
<attribute name="OC_NEWARK" value="94AC7294" constant="no"/>
</technology>
<technology name="150TH">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1210L150THWR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="unknown" constant="no"/>
</technology>
<technology name="175">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1210L175WR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="64R8200" constant="no"/>
</technology>
<technology name="175SL">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1210L175SLYR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="69W6453" constant="no"/>
</technology>
<technology name="200">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1210L200PR" constant="no"/>
<attribute name="OC_FARNELL" value="2383300" constant="no"/>
<attribute name="OC_NEWARK" value="39X0308" constant="no"/>
</technology>
<technology name="200SL">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1210L200SLYR" constant="no"/>
<attribute name="OC_FARNELL" value="1832664" constant="no"/>
<attribute name="OC_NEWARK" value="64R8202" constant="no"/>
</technology>
<technology name="260SL">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1210L260SLYR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="69W6454" constant="no"/>
</technology>
<technology name="300SL">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1210L300SLWR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="65W0409" constant="no"/>
</technology>
<technology name="350SL">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1210L350SLWR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="88T7688" constant="no"/>
</technology>
<technology name="380SL">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1210L380SLYR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="91T3241" constant="no"/>
</technology>
<technology name="400SL">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1210L400SLWR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="91T3242" constant="no"/>
</technology>
<technology name="450/12SL">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1210L45/12SLWR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="48AJ7648" constant="no"/>
</technology>
<technology name="450SL">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1210L450SLWR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="69W6456" constant="no"/>
</technology>
<technology name="500/12SL">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1210L500/12SLWR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="80AH2929" constant="no"/>
</technology>
<technology name="500SL">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1210L500SLWR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="50Y0572" constant="no"/>
</technology>
<technology name="550SL">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1210L550SLWR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="80AH2930" constant="no"/>
</technology>
<technology name="600SL">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1210L600SLWR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="80AH2931" constant="no"/>
</technology>
<technology name="700SL">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1210L700SLWR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="34AC8611" constant="no"/>
</technology>
<technology name="900SL">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1210L900SLPR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="80AH2932" constant="no"/>
</technology>
</technologies>
</device>
<device name="1812L" package="1812L">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name="010">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1812L010DR" constant="no"/>
<attribute name="OC_FARNELL" value="1822210" constant="no"/>
<attribute name="OC_NEWARK" value="80Y5023" constant="no"/>
</technology>
<technology name="010/60">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1812L010/60DR" constant="no"/>
<attribute name="OC_FARNELL" value="2786589" constant="no"/>
<attribute name="OC_NEWARK" value="39AH9732" constant="no"/>
</technology>
<technology name="014">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1812L014DR" constant="no"/>
<attribute name="OC_FARNELL" value="1822211" constant="no"/>
<attribute name="OC_NEWARK" value="18M4784" constant="no"/>
</technology>
<technology name="020">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1812L020PR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="18M4785" constant="no"/>
</technology>
<technology name="020/60">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1812L020/60DR" constant="no"/>
<attribute name="OC_FARNELL" value="2752739" constant="no"/>
<attribute name="OC_NEWARK" value="80Y5024" constant="no"/>
</technology>
<technology name="035/30">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1812L035/30DR" constant="no"/>
<attribute name="OC_FARNELL" value="2493488" constant="no"/>
<attribute name="OC_NEWARK" value="76Y5550" constant="no"/>
</technology>
<technology name="035/60">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1812L035/60MR" constant="no"/>
<attribute name="OC_FARNELL" value="3515824" constant="no"/>
<attribute name="OC_NEWARK" value="39AH9733" constant="no"/>
</technology>
<technology name="050">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1812L050PR" constant="no"/>
<attribute name="OC_FARNELL" value="1653478" constant="no"/>
<attribute name="OC_NEWARK" value="18M4786" constant="no"/>
</technology>
<technology name="050/30">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1812L050/30PR" constant="no"/>
<attribute name="OC_FARNELL" value="2383301" constant="no"/>
<attribute name="OC_NEWARK" value="64R8225" constant="no"/>
</technology>
<technology name="050/60">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1812L050/60MR" constant="no"/>
<attribute name="OC_FARNELL" value="3516024" constant="no"/>
<attribute name="OC_NEWARK" value="39AH9734" constant="no"/>
</technology>
<technology name="075">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1812L075PR" constant="no"/>
<attribute name="OC_FARNELL" value="1597003" constant="no"/>
<attribute name="OC_NEWARK" value="25R5656" constant="no"/>
</technology>
<technology name="075/24">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1812L075/24DR" constant="no"/>
<attribute name="OC_FARNELL" value="1597002" constant="no"/>
<attribute name="OC_NEWARK" value="25R5655" constant="no"/>
</technology>
<technology name="075/33">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1812L075/33DR" constant="no"/>
<attribute name="OC_FARNELL" value="1822212" constant="no"/>
<attribute name="OC_NEWARK" value="78R5553" constant="no"/>
</technology>
<technology name="110">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1812L110PR" constant="no"/>
<attribute name="OC_FARNELL" value="1597005" constant="no"/>
<attribute name="OC_NEWARK" value="18M4788" constant="no"/>
</technology>
<technology name="110/16">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1812L110/16DR" constant="no"/>
<attribute name="OC_FARNELL" value="1597004" constant="no"/>
<attribute name="OC_NEWARK" value="05M2402" constant="no"/>
</technology>
<technology name="110/24">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1812L110/24DR" constant="no"/>
<attribute name="OC_FARNELL" value="2383302" constant="no"/>
<attribute name="OC_NEWARK" value="94AC7295" constant="no"/>
</technology>
<technology name="110/33">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1812L110/33MR" constant="no"/>
<attribute name="OC_FARNELL" value="1822213" constant="no"/>
<attribute name="OC_NEWARK" value="05M2403" constant="no"/>
</technology>
<technology name="125/16">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1812L125/16DR" constant="no"/>
<attribute name="OC_FARNELL" value="1836775" constant="no"/>
<attribute name="OC_NEWARK" value="80Y5025" constant="no"/>
</technology>
<technology name="125/6">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1812L125/6PR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="05M2405" constant="no"/>
</technology>
<technology name="150">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1812L150ZR" constant="no"/>
<attribute name="OC_FARNELL" value="1597007" constant="no"/>
<attribute name="OC_NEWARK" value="94B6280" constant="no"/>
</technology>
<technology name="150/12">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1812L150/12DR" constant="no"/>
<attribute name="OC_FARNELL" value="1597006" constant="no"/>
<attribute name="OC_NEWARK" value="05M2406" constant="no"/>
</technology>
<technology name="150/16">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1812L150/16DR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="91T3502" constant="no"/>
</technology>
<technology name="150/24">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1812L150/24MR" constant="no"/>
<attribute name="OC_FARNELL" value="2133084" constant="no"/>
<attribute name="OC_NEWARK" value="05M2407" constant="no"/>
</technology>
<technology name="160">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1812L160PR" constant="no"/>
<attribute name="OC_FARNELL" value="1597008" constant="no"/>
<attribute name="OC_NEWARK" value="25R5661" constant="no"/>
</technology>
<technology name="160/12">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1812L160/12DR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="01P9972" constant="no"/>
</technology>
<technology name="190SL">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1812L190SLPR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="64R8228" constant="no"/>
</technology>
<technology name="200/12">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1812L200/12DR" constant="no"/>
<attribute name="OC_FARNELL" value="2786590" constant="no"/>
<attribute name="OC_NEWARK" value="80Y5026" constant="no"/>
</technology>
<technology name="200/16">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1812L200/16DR" constant="no"/>
<attribute name="OC_FARNELL" value="2786591" constant="no"/>
<attribute name="OC_NEWARK" value="34AK1048" constant="no"/>
</technology>
<technology name="200TH">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1812L200THPR" constant="no"/>
<attribute name="OC_FARNELL" value="1822216" constant="no"/>
<attribute name="OC_NEWARK" value="78R5556" constant="no"/>
</technology>
<technology name="260/12">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1812L260/12MR" constant="no"/>
<attribute name="OC_FARNELL" value="2786592" constant="no"/>
<attribute name="OC_NEWARK" value="64R8230" constant="no"/>
</technology>
<technology name="260/16">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1812L260/16MR" constant="no"/>
<attribute name="OC_FARNELL" value="2786593" constant="no"/>
<attribute name="OC_NEWARK" value="39AH9735" constant="no"/>
</technology>
<technology name="260SL">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1812L260SLPR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="69W6457" constant="no"/>
</technology>
<technology name="270SL">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1812L270SLPR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="69W6458" constant="no"/>
</technology>
<technology name="300">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1812L300MR" constant="no"/>
<attribute name="OC_FARNELL" value="2752741" constant="no"/>
<attribute name="OC_NEWARK" value="34AK1049" constant="no"/>
</technology>
<technology name="300SL">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1812L300SLPR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="69W6459" constant="no"/>
</technology>
<technology name="350SL">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1812L350SLPR" constant="no"/>
<attribute name="OC_FARNELL" value="2125911" constant="no"/>
<attribute name="OC_NEWARK" value="88T7690" constant="no"/>
</technology>
<technology name="370SL">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="1812L370SLPR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="69W6460" constant="no"/>
</technology>
</technologies>
</device>
<device name="2920L" package="2920L">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name="030">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="2920L030DR" constant="no"/>
<attribute name="OC_FARNELL" value="1822222" constant="no"/>
<attribute name="OC_NEWARK" value="18M4789" constant="no"/>
</technology>
<technology name="035">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="2920L035DR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="unknown" constant="no"/>
</technology>
<technology name="050">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="2920L050DR" constant="no"/>
<attribute name="OC_FARNELL" value="1822223" constant="no"/>
<attribute name="OC_NEWARK" value="18M4790" constant="no"/>
</technology>
<technology name="050/72">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="2920L050/72DR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="unknown" constant="no"/>
</technology>
<technology name="075">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="2920L075DR" constant="no"/>
<attribute name="OC_FARNELL" value="1822224" constant="no"/>
<attribute name="OC_NEWARK" value="18M4791" constant="no"/>
</technology>
<technology name="075/60">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="2920L075/60MR" constant="no"/>
<attribute name="OC_FARNELL" value="2383303" constant="no"/>
<attribute name="OC_NEWARK" value="80Y5038" constant="no"/>
</technology>
<technology name="075/72">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="2920L075/72MR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="unknown" constant="no"/>
</technology>
<technology name="100">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="2920L100PR" constant="no"/>
<attribute name="OC_FARNELL" value="1822225" constant="no"/>
<attribute name="OC_NEWARK" value="18M4792" constant="no"/>
</technology>
<technology name="110/60">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="2920L110/60MR" constant="no"/>
<attribute name="OC_FARNELL" value="3103211" constant="no"/>
<attribute name="OC_NEWARK" value="34AC8750" constant="no"/>
</technology>
<technology name="125">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="2920L125PR" constant="no"/>
<attribute name="OC_FARNELL" value="2752743" constant="no"/>
<attribute name="OC_NEWARK" value="17AC5649" constant="no"/>
</technology>
<technology name="150">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="2920L150DR" constant="no"/>
<attribute name="OC_FARNELL" value="1822227" constant="no"/>
<attribute name="OC_NEWARK" value="18M4794" constant="no"/>
</technology>
<technology name="150/60">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="2920L150/60MR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="unknown" constant="no"/>
</technology>
<technology name="185">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="2920L185DR" constant="no"/>
<attribute name="OC_FARNELL" value="1822228" constant="no"/>
<attribute name="OC_NEWARK" value="18M4795" constant="no"/>
</technology>
<technology name="200">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="2920L200DR" constant="no"/>
<attribute name="OC_FARNELL" value="1822229" constant="no"/>
<attribute name="OC_NEWARK" value="18M4796" constant="no"/>
</technology>
<technology name="200/24">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="2920L200/24DR" constant="no"/>
<attribute name="OC_FARNELL" value="2309127" constant="no"/>
<attribute name="OC_NEWARK" value="05M2797" constant="no"/>
</technology>
<technology name="250">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="2920L250DR" constant="no"/>
<attribute name="OC_FARNELL" value="1822230" constant="no"/>
<attribute name="OC_NEWARK" value="18M4797" constant="no"/>
</technology>
<technology name="260">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="2920L260PR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="unknown" constant="no"/>
</technology>
<technology name="260/24">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="2920L260/24DR" constant="no"/>
<attribute name="OC_FARNELL" value="3515996" constant="no"/>
<attribute name="OC_NEWARK" value="39AH9737" constant="no"/>
</technology>
<technology name="260/33">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="2920L260/33DR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="unknown" constant="no"/>
</technology>
<technology name="300">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="2920L300DR" constant="no"/>
<attribute name="OC_FARNELL" value="1707579" constant="no"/>
<attribute name="OC_NEWARK" value="54AH4616" constant="no"/>
</technology>
<technology name="300/15">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="2920L300/15DR" constant="no"/>
<attribute name="OC_FARNELL" value="1822231" constant="no"/>
<attribute name="OC_NEWARK" value="05M2801" constant="no"/>
</technology>
<technology name="330/24">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="2920L330/24MR" constant="no"/>
<attribute name="OC_FARNELL" value="3103212" constant="no"/>
<attribute name="OC_NEWARK" value="34AC8751" constant="no"/>
</technology>
<technology name="400/15">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="2920L400/15MR" constant="no"/>
<attribute name="OC_FARNELL" value="2786597" constant="no"/>
<attribute name="OC_NEWARK" value="34AK1050" constant="no"/>
</technology>
<technology name="500/16">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="2920L500/16MR" constant="no"/>
<attribute name="OC_FARNELL" value="2630257" constant="no"/>
<attribute name="OC_NEWARK" value="80Y5039" constant="no"/>
</technology>
<technology name="500/24SL">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="2920L500/24SLDR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="unknown" constant="no"/>
</technology>
<technology name="600/12">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="2920L600/12MR" constant="no"/>
<attribute name="OC_FARNELL" value="3995234" constant="no"/>
<attribute name="OC_NEWARK" value="39AH9738" constant="no"/>
</technology>
<technology name="600/16">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="2920L600/16MR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="unknown" constant="no"/>
</technology>
<technology name="600/24SL">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="2920L600/24SLER" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="unknown" constant="no"/>
</technology>
<technology name="700/12">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="2920L700/12MR" constant="no"/>
<attribute name="OC_FARNELL" value="3515857" constant="no"/>
<attribute name="OC_NEWARK" value="39AH9739" constant="no"/>
</technology>
<technology name="700/24SL">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="2920L700/24SLER" constant="no"/>
<attribute name="OC_FARNELL" value="4036483" constant="no"/>
<attribute name="OC_NEWARK" value="34AK1051" constant="no"/>
</technology>
<technology name="700SL">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="2920L700SLPR" constant="no"/>
<attribute name="OC_FARNELL" value="2786598" constant="no"/>
<attribute name="OC_NEWARK" value="38AC3038" constant="no"/>
</technology>
</technologies>
</device>
<device name="2016L" package="2016L">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name="030">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="2016L030DR" constant="no"/>
<attribute name="OC_FARNELL" value="1822218" constant="no"/>
<attribute name="OC_NEWARK" value="78R5558" constant="no"/>
</technology>
<technology name="050">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="2016L050MR" constant="no"/>
<attribute name="OC_FARNELL" value="1822219" constant="no"/>
<attribute name="OC_NEWARK" value="05M2621" constant="no"/>
</technology>
<technology name="075/60">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="2016L075/60MR" constant="no"/>
<attribute name="OC_FARNELL" value="2630256" constant="no"/>
<attribute name="OC_NEWARK" value="17AC4959" constant="no"/>
</technology>
<technology name="100">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="2016L100PR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="unknown" constant="no"/>
</technology>
<technology name="100/33">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="2016L100/33DR" constant="no"/>
<attribute name="OC_FARNELL" value="1822220" constant="no"/>
<attribute name="OC_NEWARK" value="05M2623" constant="no"/>
</technology>
<technology name="150">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="2016L150DR" constant="no"/>
<attribute name="OC_FARNELL" value="1822221" constant="no"/>
<attribute name="OC_NEWARK" value="78R5561" constant="no"/>
</technology>
<technology name="150/33">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="2016L150/33DR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="34AC8666" constant="no"/>
</technology>
<technology name="200">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="2016L200PR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="05M2625" constant="no"/>
</technology>
<technology name="260/24">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="2016L260/24MR" constant="no"/>
<attribute name="OC_FARNELL" value="3516011" constant="no"/>
<attribute name="OC_NEWARK" value="39AH9736" constant="no"/>
</technology>
<technology name="300/16">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="2016L300/16MR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="34AC8668" constant="no"/>
</technology>
<technology name="500">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="2016L500DR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="34AC8669" constant="no"/>
</technology>
</technologies>
</device>
<device name="250S" package="250S">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name="130">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="250S130DR" constant="no"/>
<attribute name="OC_FARNELL" value="2786594" constant="no"/>
<attribute name="OC_NEWARK" value="64R8245" constant="no"/>
</technology>
<technology name="130-RA">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="250S130-RADR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="64R8242" constant="no"/>
</technology>
<technology name="130-RB">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="250S130-RBDR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="64R8243" constant="no"/>
</technology>
<technology name="130-RC">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="250S130-RCDR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="64R8244" constant="no"/>
</technology>
</technologies>
</device>
<device name="3425L" package="3425L">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<technologies>
<technology name="200/60">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="3425L200/60MR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="70AK3626" constant="no"/>
</technology>
<technology name="260/60">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="3425L260/60UR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="70AK3627" constant="no"/>
</technology>
<technology name="300/36">
<attribute name="MF" value="Littelfuse" constant="no"/>
<attribute name="MPN" value="3425L300/36MR" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="70AK3628" constant="no"/>
</technology>
</technologies>
</device>
</devices>
</deviceset>
</devicesets>
</library>
<library name="pjran1x1uxxx">
<description>&lt;b&gt;Switchcraft PJRAN1X1UxxX Phono Jacks&lt;/b&gt;&lt;br&gt;
&lt;br&gt;
Version 1.0&lt;br&gt;
&amp;copy; 2025 Samuel Lourenço</description>
<packages>
<package name="PJRAN1X1UXXX">
<description>&lt;b&gt;Switchcraft PJRAN1X1UxxX&lt;/b&gt; Phono Jacks&lt;br&gt;
&lt;br&gt;
Source: &lt;a href="https://www.switchcraft.com/assets/1/24/pjran1x1u__x_series_cd.pdf"&gt;https://www.switchcraft.com/assets/1/24/pjran1x1u__x_series_cd.pdf&lt;/a&gt;</description>
<pad name="1" x="4" y="0" drill="1.3" diameter="2.3" shape="long" rot="R90"/>
<pad name="2" x="7.7" y="3.75" drill="1" diameter="2" shape="long"/>
<pad name="3" x="7.7" y="-3.75" drill="1" diameter="2" shape="long"/>
<wire x1="4" y1="-0.6" x2="4" y2="0.6" width="1.3" layer="46"/>
<wire x1="6.95" y1="3.75" x2="8.45" y2="3.75" width="1" layer="46"/>
<wire x1="6.95" y1="-3.75" x2="8.45" y2="-3.75" width="1" layer="46"/>
<wire x1="0" y1="-4.15" x2="-9" y2="-4.15" width="0.1524" layer="21"/>
<wire x1="-9" y1="-4.15" x2="-9.5" y2="-3.65" width="0.1524" layer="21" curve="-90"/>
<wire x1="-9.5" y1="-3.65" x2="-9.5" y2="3.65" width="0.1524" layer="21"/>
<wire x1="-9.5" y1="3.65" x2="-9" y2="4.15" width="0.1524" layer="21" curve="-90"/>
<wire x1="-9" y1="4.15" x2="0" y2="4.15" width="0.1524" layer="21"/>
<wire x1="0" y1="-4.15" x2="0" y2="-2" width="0.1524" layer="21"/>
<wire x1="0" y1="-2" x2="0" y2="2" width="0.1524" layer="21"/>
<wire x1="0" y1="2" x2="0" y2="4.15" width="0.1524" layer="21"/>
<wire x1="0" y1="4.15" x2="0" y2="5" width="0.1524" layer="21"/>
<wire x1="0" y1="5" x2="10" y2="5" width="0.1524" layer="21"/>
<wire x1="10" y1="5" x2="10" y2="2" width="0.1524" layer="21"/>
<wire x1="10" y1="2" x2="9" y2="2" width="0.1524" layer="21"/>
<wire x1="9" y1="2" x2="9" y2="0.4" width="0.1524" layer="21"/>
<wire x1="9" y1="0.4" x2="8.4" y2="0.4" width="0.1524" layer="21"/>
<wire x1="8.4" y1="0.4" x2="8.4" y2="-0.4" width="0.1524" layer="21"/>
<wire x1="8.4" y1="-0.4" x2="9" y2="-0.4" width="0.1524" layer="21"/>
<wire x1="9" y1="-0.4" x2="9" y2="-2" width="0.1524" layer="21"/>
<wire x1="9" y1="-2" x2="10" y2="-2" width="0.1524" layer="21"/>
<wire x1="10" y1="-2" x2="10" y2="-5" width="0.1524" layer="21"/>
<wire x1="10" y1="-5" x2="0" y2="-5" width="0.1524" layer="21"/>
<wire x1="0" y1="-5" x2="0" y2="-4.15" width="0.1524" layer="21"/>
<wire x1="9" y1="2" x2="6" y2="2" width="0.1524" layer="21"/>
<wire x1="6" y1="2" x2="6" y2="-2" width="0.1524" layer="21"/>
<wire x1="6" y1="-2" x2="9" y2="-2" width="0.1524" layer="21"/>
<wire x1="0" y1="2" x2="0.6" y2="2" width="0.1016" layer="21"/>
<wire x1="0.6" y1="2" x2="3.01" y2="2" width="0.1016" layer="21"/>
<wire x1="0" y1="-2" x2="0.6" y2="-2" width="0.1016" layer="21"/>
<wire x1="0.6" y1="-2" x2="3.01" y2="-2" width="0.1016" layer="21"/>
<wire x1="4.99" y1="2" x2="6" y2="2" width="0.1016" layer="21"/>
<wire x1="4.99" y1="-2" x2="6" y2="-2" width="0.1016" layer="21"/>
<wire x1="0.6" y1="-2" x2="0.6" y2="2" width="0.1016" layer="21"/>
<wire x1="3.01" y1="2" x2="4.99" y2="2" width="0.1016" layer="51"/>
<wire x1="3.01" y1="-2" x2="4.99" y2="-2" width="0.1016" layer="51"/>
<text x="0" y="5.715" size="1.27" layer="25">&gt;NAME</text>
<text x="0" y="-6.985" size="1.27" layer="27">&gt;VALUE</text>
</package>
</packages>
<symbols>
<symbol name="PJRAN1X1UXXX">
<pin name="1" x="5.08" y="-2.54" visible="pad" length="middle" direction="pas" rot="R180"/>
<pin name="2" x="5.08" y="2.54" visible="pad" length="middle" direction="pas" rot="R180"/>
<pin name="3" x="5.08" y="0" visible="pad" length="middle" direction="pas" rot="R180"/>
<polygon width="0.1524" layer="94">
<vertex x="0" y="2.54"/>
<vertex x="-0.508" y="1.27"/>
<vertex x="0.508" y="1.27"/>
</polygon>
<wire x1="0" y1="1.27" x2="0" y2="0" width="0.1524" layer="94"/>
<wire x1="0" y1="2.54" x2="-1.27" y2="2.54" width="0.1524" layer="94"/>
<wire x1="-1.27" y1="2.54" x2="-1.905" y2="1.27" width="0.1524" layer="94"/>
<wire x1="-1.905" y1="1.27" x2="-2.54" y2="2.54" width="0.1524" layer="94"/>
<wire x1="0" y1="-2.54" x2="-3.81" y2="-2.54" width="0.1524" layer="94"/>
<wire x1="-3.81" y1="-2.54" x2="-3.81" y2="-1.27" width="0.1524" layer="94"/>
<wire x1="-3.81" y1="-1.27" x2="-3.81" y2="2.54" width="0.1524" layer="94"/>
<wire x1="-3.81" y1="2.54" x2="-5.08" y2="2.54" width="0.1524" layer="94"/>
<wire x1="-5.08" y1="2.54" x2="-5.08" y2="-1.27" width="0.1524" layer="94"/>
<wire x1="-5.08" y1="-1.27" x2="-3.81" y2="-1.27" width="0.1524" layer="94"/>
<text x="-5.08" y="3.81" size="1.778" layer="95">&gt;NAME</text>
<text x="-5.08" y="-5.08" size="1.778" layer="96">&gt;VALUE</text>
</symbol>
</symbols>
<devicesets>
<deviceset name="PJRAN1X1U*X" prefix="J">
<description>&lt;b&gt;Switchcraft PJRAN1X1UxxX&lt;/b&gt; Phono Jacks&lt;br&gt;
&lt;br&gt;
Source: &lt;a href="https://www.switchcraft.com/assets/1/24/pjran1x1u__x_series_cd.pdf"&gt;https://www.switchcraft.com/assets/1/24/pjran1x1u__x_series_cd.pdf&lt;/a&gt;</description>
<gates>
<gate name="G$1" symbol="PJRAN1X1UXXX" x="0" y="0"/>
</gates>
<devices>
<device name="" package="PJRAN1X1UXXX">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
<connect gate="G$1" pin="3" pad="3"/>
</connects>
<technologies>
<technology name="01">
<attribute name="MF" value="Switchcraft" constant="no"/>
<attribute name="MPN" value="PJRAN1X1U01X" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="65K7770" constant="no"/>
</technology>
<technology name="01AU">
<attribute name="MF" value="Switchcraft" constant="no"/>
<attribute name="MPN" value="PJRAN1X1U01AUX" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="62AC8868" constant="no"/>
</technology>
<technology name="02">
<attribute name="MF" value="Switchcraft" constant="no"/>
<attribute name="MPN" value="PJRAN1X1U02X" constant="no"/>
<attribute name="OC_FARNELL" value="2915144" constant="no"/>
<attribute name="OC_NEWARK" value="09N0906" constant="no"/>
</technology>
<technology name="02AU">
<attribute name="MF" value="Switchcraft" constant="no"/>
<attribute name="MPN" value="PJRAN1X1U02AUX" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="59M8144" constant="no"/>
</technology>
<technology name="03">
<attribute name="MF" value="Switchcraft" constant="no"/>
<attribute name="MPN" value="PJRAN1X1U03X" constant="no"/>
<attribute name="OC_FARNELL" value="1311881" constant="no"/>
<attribute name="OC_NEWARK" value="89K7617" constant="no"/>
</technology>
<technology name="03AU">
<attribute name="MF" value="Switchcraft" constant="no"/>
<attribute name="MPN" value="PJRAN1X1U03AUX" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="62AC8869" constant="no"/>
</technology>
<technology name="04">
<attribute name="MF" value="Switchcraft" constant="no"/>
<attribute name="MPN" value="PJRAN1X1U04X" constant="no"/>
<attribute name="OC_FARNELL" value="1311882" constant="no"/>
<attribute name="OC_NEWARK" value="89K7618" constant="no"/>
</technology>
<technology name="04AU">
<attribute name="MF" value="Switchcraft" constant="no"/>
<attribute name="MPN" value="PJRAN1X1U04AUX" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="unknown" constant="no"/>
</technology>
</technologies>
</device>
</devices>
</deviceset>
</devicesets>
</library>
<library name="supply-add-radioberry-relay">
<description>&lt;b&gt;Pinos de alimentação adicionais&lt;/b&gt;&lt;br&gt;
&lt;br&gt;
Biblioteca destinada ao projecto Radioberry Relay&lt;br&gt;
&amp;copy; 2025 Samuel Lourenço</description>
<packages>
</packages>
<symbols>
<symbol name="+3V3">
<wire x1="-0.635" y1="1.27" x2="0.635" y2="1.27" width="0.1524" layer="94"/>
<wire x1="0" y1="0.635" x2="0" y2="1.905" width="0.1524" layer="94"/>
<circle x="0" y="1.27" radius="1.27" width="0.254" layer="94"/>
<text x="-2.667" y="3.175" size="1.778" layer="96">&gt;VALUE</text>
<pin name="+3V3" x="0" y="-2.54" visible="off" length="short" direction="sup" rot="R90"/>
</symbol>
<symbol name="CHA">
<wire x1="-3.048" y1="-1.524" x2="-1.524" y2="0" width="0.254" layer="94"/>
<wire x1="-1.524" y1="0" x2="0" y2="0" width="0.254" layer="94"/>
<text x="-1.905" y="-3.429" size="1.778" layer="96">&gt;VALUE</text>
<pin name="CHA" x="0" y="2.54" visible="off" length="short" direction="sup" rot="R270"/>
<wire x1="0" y1="0" x2="1.524" y2="0" width="0.254" layer="94"/>
<wire x1="-1.524" y1="-1.524" x2="0" y2="0" width="0.254" layer="94"/>
<wire x1="0" y1="-1.524" x2="1.524" y2="0" width="0.254" layer="94"/>
</symbol>
</symbols>
<devicesets>
<deviceset name="+3V3" prefix="SUPPLY">
<description>&lt;b&gt;Alimentação positiva de 3,3V (+3V3)&lt;/b&gt;</description>
<gates>
<gate name="+3V3" symbol="+3V3" x="0" y="0"/>
</gates>
<devices>
<device name="">
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="CHA" prefix="SUPPLY">
<description>&lt;b&gt;Chassis (CHA)&lt;/b&gt;</description>
<gates>
<gate name="CHA" symbol="CHA" x="0" y="0"/>
</gates>
<devices>
<device name="">
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
</devicesets>
</library>
<library name="pin-sockets">
<description>&lt;b&gt;Pin sockets&lt;/b&gt;&lt;br&gt;
&lt;br&gt;
Version 1.0&lt;br&gt;
&amp;copy; 2025 Samuel Lourenço</description>
<packages>
<package name="PINSKT-10X2P">
<description>&lt;b&gt;20-pin socket&lt;/b&gt; - Two rows</description>
<pad name="1" x="-11.43" y="1.27" drill="0.9" diameter="1.8" shape="octagon"/>
<pad name="2" x="-11.43" y="-1.27" drill="0.9" diameter="1.8" shape="octagon"/>
<pad name="3" x="-8.89" y="1.27" drill="0.9" diameter="1.8" shape="octagon"/>
<pad name="4" x="-8.89" y="-1.27" drill="0.9" diameter="1.8" shape="octagon"/>
<pad name="5" x="-6.35" y="1.27" drill="0.9" diameter="1.8" shape="octagon"/>
<pad name="6" x="-6.35" y="-1.27" drill="0.9" diameter="1.8" shape="octagon"/>
<pad name="7" x="-3.81" y="1.27" drill="0.9" diameter="1.8" shape="octagon"/>
<pad name="8" x="-3.81" y="-1.27" drill="0.9" diameter="1.8" shape="octagon"/>
<pad name="9" x="-1.27" y="1.27" drill="0.9" diameter="1.8" shape="octagon"/>
<pad name="10" x="-1.27" y="-1.27" drill="0.9" diameter="1.8" shape="octagon"/>
<pad name="11" x="1.27" y="1.27" drill="0.9" diameter="1.8" shape="octagon"/>
<pad name="12" x="1.27" y="-1.27" drill="0.9" diameter="1.8" shape="octagon"/>
<pad name="13" x="3.81" y="1.27" drill="0.9" diameter="1.8" shape="octagon"/>
<pad name="14" x="3.81" y="-1.27" drill="0.9" diameter="1.8" shape="octagon"/>
<pad name="15" x="6.35" y="1.27" drill="0.9" diameter="1.8" shape="octagon"/>
<pad name="16" x="6.35" y="-1.27" drill="0.9" diameter="1.8" shape="octagon"/>
<pad name="17" x="8.89" y="1.27" drill="0.9" diameter="1.8" shape="octagon"/>
<pad name="18" x="8.89" y="-1.27" drill="0.9" diameter="1.8" shape="octagon"/>
<pad name="19" x="11.43" y="1.27" drill="0.9" diameter="1.8" shape="octagon"/>
<pad name="20" x="11.43" y="-1.27" drill="0.9" diameter="1.8" shape="octagon"/>
<wire x1="-12.7" y1="2.54" x2="12.7" y2="2.54" width="0.1524" layer="21"/>
<wire x1="12.7" y1="2.54" x2="12.7" y2="-2.54" width="0.1524" layer="21"/>
<wire x1="12.7" y1="-2.54" x2="-12.7" y2="-2.54" width="0.1524" layer="21"/>
<wire x1="-12.7" y1="-2.54" x2="-12.7" y2="2.54" width="0.1524" layer="21"/>
<wire x1="-12.446" y1="-0.79" x2="-12.446" y2="-0.254" width="0.1016" layer="21"/>
<wire x1="-12.446" y1="-0.254" x2="-11.91" y2="-0.254" width="0.1016" layer="21"/>
<wire x1="-10.95" y1="-0.254" x2="-10.414" y2="-0.254" width="0.1016" layer="21"/>
<wire x1="-10.414" y1="-0.254" x2="-10.414" y2="-0.79" width="0.1016" layer="21"/>
<wire x1="-12.446" y1="-1.75" x2="-12.446" y2="-2.286" width="0.1016" layer="21"/>
<wire x1="-12.446" y1="-2.286" x2="-11.91" y2="-2.286" width="0.1016" layer="21"/>
<wire x1="-10.95" y1="-2.286" x2="-10.414" y2="-2.286" width="0.1016" layer="21"/>
<wire x1="-10.414" y1="-2.286" x2="-10.414" y2="-1.75" width="0.1016" layer="21"/>
<wire x1="-12.446" y1="1.75" x2="-12.446" y2="2.286" width="0.1016" layer="21"/>
<wire x1="-12.446" y1="2.286" x2="-11.91" y2="2.286" width="0.1016" layer="21"/>
<wire x1="-10.95" y1="2.286" x2="-10.414" y2="2.286" width="0.1016" layer="21"/>
<wire x1="-10.414" y1="2.286" x2="-10.414" y2="1.75" width="0.1016" layer="21"/>
<wire x1="-12.446" y1="0.79" x2="-12.446" y2="0.254" width="0.1016" layer="21"/>
<wire x1="-12.446" y1="0.254" x2="-11.91" y2="0.254" width="0.1016" layer="21"/>
<wire x1="-10.95" y1="0.254" x2="-10.414" y2="0.254" width="0.1016" layer="21"/>
<wire x1="-10.414" y1="0.254" x2="-10.414" y2="0.79" width="0.1016" layer="21"/>
<wire x1="-9.906" y1="-0.79" x2="-9.906" y2="-0.254" width="0.1016" layer="21"/>
<wire x1="-9.906" y1="-0.254" x2="-9.37" y2="-0.254" width="0.1016" layer="21"/>
<wire x1="-8.41" y1="-0.254" x2="-7.874" y2="-0.254" width="0.1016" layer="21"/>
<wire x1="-7.874" y1="-0.254" x2="-7.874" y2="-0.79" width="0.1016" layer="21"/>
<wire x1="-9.906" y1="-1.75" x2="-9.906" y2="-2.286" width="0.1016" layer="21"/>
<wire x1="-9.906" y1="-2.286" x2="-9.37" y2="-2.286" width="0.1016" layer="21"/>
<wire x1="-8.41" y1="-2.286" x2="-7.874" y2="-2.286" width="0.1016" layer="21"/>
<wire x1="-7.874" y1="-2.286" x2="-7.874" y2="-1.75" width="0.1016" layer="21"/>
<wire x1="-9.906" y1="1.75" x2="-9.906" y2="2.286" width="0.1016" layer="21"/>
<wire x1="-9.906" y1="2.286" x2="-9.37" y2="2.286" width="0.1016" layer="21"/>
<wire x1="-8.41" y1="2.286" x2="-7.874" y2="2.286" width="0.1016" layer="21"/>
<wire x1="-7.874" y1="2.286" x2="-7.874" y2="1.75" width="0.1016" layer="21"/>
<wire x1="-9.906" y1="0.79" x2="-9.906" y2="0.254" width="0.1016" layer="21"/>
<wire x1="-9.906" y1="0.254" x2="-9.37" y2="0.254" width="0.1016" layer="21"/>
<wire x1="-8.41" y1="0.254" x2="-7.874" y2="0.254" width="0.1016" layer="21"/>
<wire x1="-7.874" y1="0.254" x2="-7.874" y2="0.79" width="0.1016" layer="21"/>
<wire x1="-7.366" y1="-0.79" x2="-7.366" y2="-0.254" width="0.1016" layer="21"/>
<wire x1="-7.366" y1="-0.254" x2="-6.83" y2="-0.254" width="0.1016" layer="21"/>
<wire x1="-5.87" y1="-0.254" x2="-5.334" y2="-0.254" width="0.1016" layer="21"/>
<wire x1="-5.334" y1="-0.254" x2="-5.334" y2="-0.79" width="0.1016" layer="21"/>
<wire x1="-7.366" y1="-1.75" x2="-7.366" y2="-2.286" width="0.1016" layer="21"/>
<wire x1="-7.366" y1="-2.286" x2="-6.83" y2="-2.286" width="0.1016" layer="21"/>
<wire x1="-5.87" y1="-2.286" x2="-5.334" y2="-2.286" width="0.1016" layer="21"/>
<wire x1="-5.334" y1="-2.286" x2="-5.334" y2="-1.75" width="0.1016" layer="21"/>
<wire x1="-7.366" y1="1.75" x2="-7.366" y2="2.286" width="0.1016" layer="21"/>
<wire x1="-7.366" y1="2.286" x2="-6.83" y2="2.286" width="0.1016" layer="21"/>
<wire x1="-5.87" y1="2.286" x2="-5.334" y2="2.286" width="0.1016" layer="21"/>
<wire x1="-5.334" y1="2.286" x2="-5.334" y2="1.75" width="0.1016" layer="21"/>
<wire x1="-7.366" y1="0.79" x2="-7.366" y2="0.254" width="0.1016" layer="21"/>
<wire x1="-7.366" y1="0.254" x2="-6.83" y2="0.254" width="0.1016" layer="21"/>
<wire x1="-5.87" y1="0.254" x2="-5.334" y2="0.254" width="0.1016" layer="21"/>
<wire x1="-5.334" y1="0.254" x2="-5.334" y2="0.79" width="0.1016" layer="21"/>
<wire x1="-4.826" y1="-0.79" x2="-4.826" y2="-0.254" width="0.1016" layer="21"/>
<wire x1="-4.826" y1="-0.254" x2="-4.29" y2="-0.254" width="0.1016" layer="21"/>
<wire x1="-3.33" y1="-0.254" x2="-2.794" y2="-0.254" width="0.1016" layer="21"/>
<wire x1="-2.794" y1="-0.254" x2="-2.794" y2="-0.79" width="0.1016" layer="21"/>
<wire x1="-4.826" y1="-1.75" x2="-4.826" y2="-2.286" width="0.1016" layer="21"/>
<wire x1="-4.826" y1="-2.286" x2="-4.29" y2="-2.286" width="0.1016" layer="21"/>
<wire x1="-3.33" y1="-2.286" x2="-2.794" y2="-2.286" width="0.1016" layer="21"/>
<wire x1="-2.794" y1="-2.286" x2="-2.794" y2="-1.75" width="0.1016" layer="21"/>
<wire x1="-4.826" y1="1.75" x2="-4.826" y2="2.286" width="0.1016" layer="21"/>
<wire x1="-4.826" y1="2.286" x2="-4.29" y2="2.286" width="0.1016" layer="21"/>
<wire x1="-3.33" y1="2.286" x2="-2.794" y2="2.286" width="0.1016" layer="21"/>
<wire x1="-2.794" y1="2.286" x2="-2.794" y2="1.75" width="0.1016" layer="21"/>
<wire x1="-4.826" y1="0.79" x2="-4.826" y2="0.254" width="0.1016" layer="21"/>
<wire x1="-4.826" y1="0.254" x2="-4.29" y2="0.254" width="0.1016" layer="21"/>
<wire x1="-3.33" y1="0.254" x2="-2.794" y2="0.254" width="0.1016" layer="21"/>
<wire x1="-2.794" y1="0.254" x2="-2.794" y2="0.79" width="0.1016" layer="21"/>
<wire x1="-2.286" y1="-0.79" x2="-2.286" y2="-0.254" width="0.1016" layer="21"/>
<wire x1="-2.286" y1="-0.254" x2="-1.75" y2="-0.254" width="0.1016" layer="21"/>
<wire x1="-0.79" y1="-0.254" x2="-0.254" y2="-0.254" width="0.1016" layer="21"/>
<wire x1="-0.254" y1="-0.254" x2="-0.254" y2="-0.79" width="0.1016" layer="21"/>
<wire x1="-2.286" y1="-1.75" x2="-2.286" y2="-2.286" width="0.1016" layer="21"/>
<wire x1="-2.286" y1="-2.286" x2="-1.75" y2="-2.286" width="0.1016" layer="21"/>
<wire x1="-0.79" y1="-2.286" x2="-0.254" y2="-2.286" width="0.1016" layer="21"/>
<wire x1="-0.254" y1="-2.286" x2="-0.254" y2="-1.75" width="0.1016" layer="21"/>
<wire x1="-2.286" y1="1.75" x2="-2.286" y2="2.286" width="0.1016" layer="21"/>
<wire x1="-2.286" y1="2.286" x2="-1.75" y2="2.286" width="0.1016" layer="21"/>
<wire x1="-0.79" y1="2.286" x2="-0.254" y2="2.286" width="0.1016" layer="21"/>
<wire x1="-0.254" y1="2.286" x2="-0.254" y2="1.75" width="0.1016" layer="21"/>
<wire x1="-2.286" y1="0.79" x2="-2.286" y2="0.254" width="0.1016" layer="21"/>
<wire x1="-2.286" y1="0.254" x2="-1.75" y2="0.254" width="0.1016" layer="21"/>
<wire x1="-0.79" y1="0.254" x2="-0.254" y2="0.254" width="0.1016" layer="21"/>
<wire x1="-0.254" y1="0.254" x2="-0.254" y2="0.79" width="0.1016" layer="21"/>
<wire x1="0.254" y1="-0.79" x2="0.254" y2="-0.254" width="0.1016" layer="21"/>
<wire x1="0.254" y1="-0.254" x2="0.79" y2="-0.254" width="0.1016" layer="21"/>
<wire x1="1.75" y1="-0.254" x2="2.286" y2="-0.254" width="0.1016" layer="21"/>
<wire x1="2.286" y1="-0.254" x2="2.286" y2="-0.79" width="0.1016" layer="21"/>
<wire x1="0.254" y1="-1.75" x2="0.254" y2="-2.286" width="0.1016" layer="21"/>
<wire x1="0.254" y1="-2.286" x2="0.79" y2="-2.286" width="0.1016" layer="21"/>
<wire x1="1.75" y1="-2.286" x2="2.286" y2="-2.286" width="0.1016" layer="21"/>
<wire x1="2.286" y1="-2.286" x2="2.286" y2="-1.75" width="0.1016" layer="21"/>
<wire x1="0.254" y1="1.75" x2="0.254" y2="2.286" width="0.1016" layer="21"/>
<wire x1="0.254" y1="2.286" x2="0.79" y2="2.286" width="0.1016" layer="21"/>
<wire x1="1.75" y1="2.286" x2="2.286" y2="2.286" width="0.1016" layer="21"/>
<wire x1="2.286" y1="2.286" x2="2.286" y2="1.75" width="0.1016" layer="21"/>
<wire x1="0.254" y1="0.79" x2="0.254" y2="0.254" width="0.1016" layer="21"/>
<wire x1="0.254" y1="0.254" x2="0.79" y2="0.254" width="0.1016" layer="21"/>
<wire x1="1.75" y1="0.254" x2="2.286" y2="0.254" width="0.1016" layer="21"/>
<wire x1="2.286" y1="0.254" x2="2.286" y2="0.79" width="0.1016" layer="21"/>
<wire x1="2.794" y1="-0.79" x2="2.794" y2="-0.254" width="0.1016" layer="21"/>
<wire x1="2.794" y1="-0.254" x2="3.33" y2="-0.254" width="0.1016" layer="21"/>
<wire x1="4.29" y1="-0.254" x2="4.826" y2="-0.254" width="0.1016" layer="21"/>
<wire x1="4.826" y1="-0.254" x2="4.826" y2="-0.79" width="0.1016" layer="21"/>
<wire x1="2.794" y1="-1.75" x2="2.794" y2="-2.286" width="0.1016" layer="21"/>
<wire x1="2.794" y1="-2.286" x2="3.33" y2="-2.286" width="0.1016" layer="21"/>
<wire x1="4.29" y1="-2.286" x2="4.826" y2="-2.286" width="0.1016" layer="21"/>
<wire x1="4.826" y1="-2.286" x2="4.826" y2="-1.75" width="0.1016" layer="21"/>
<wire x1="2.794" y1="1.75" x2="2.794" y2="2.286" width="0.1016" layer="21"/>
<wire x1="2.794" y1="2.286" x2="3.33" y2="2.286" width="0.1016" layer="21"/>
<wire x1="4.29" y1="2.286" x2="4.826" y2="2.286" width="0.1016" layer="21"/>
<wire x1="4.826" y1="2.286" x2="4.826" y2="1.75" width="0.1016" layer="21"/>
<wire x1="2.794" y1="0.79" x2="2.794" y2="0.254" width="0.1016" layer="21"/>
<wire x1="2.794" y1="0.254" x2="3.33" y2="0.254" width="0.1016" layer="21"/>
<wire x1="4.29" y1="0.254" x2="4.826" y2="0.254" width="0.1016" layer="21"/>
<wire x1="4.826" y1="0.254" x2="4.826" y2="0.79" width="0.1016" layer="21"/>
<wire x1="5.334" y1="-0.79" x2="5.334" y2="-0.254" width="0.1016" layer="21"/>
<wire x1="5.334" y1="-0.254" x2="5.87" y2="-0.254" width="0.1016" layer="21"/>
<wire x1="6.83" y1="-0.254" x2="7.366" y2="-0.254" width="0.1016" layer="21"/>
<wire x1="7.366" y1="-0.254" x2="7.366" y2="-0.79" width="0.1016" layer="21"/>
<wire x1="5.334" y1="-1.75" x2="5.334" y2="-2.286" width="0.1016" layer="21"/>
<wire x1="5.334" y1="-2.286" x2="5.87" y2="-2.286" width="0.1016" layer="21"/>
<wire x1="6.83" y1="-2.286" x2="7.366" y2="-2.286" width="0.1016" layer="21"/>
<wire x1="7.366" y1="-2.286" x2="7.366" y2="-1.75" width="0.1016" layer="21"/>
<wire x1="5.334" y1="1.75" x2="5.334" y2="2.286" width="0.1016" layer="21"/>
<wire x1="5.334" y1="2.286" x2="5.87" y2="2.286" width="0.1016" layer="21"/>
<wire x1="6.83" y1="2.286" x2="7.366" y2="2.286" width="0.1016" layer="21"/>
<wire x1="7.366" y1="2.286" x2="7.366" y2="1.75" width="0.1016" layer="21"/>
<wire x1="5.334" y1="0.79" x2="5.334" y2="0.254" width="0.1016" layer="21"/>
<wire x1="5.334" y1="0.254" x2="5.87" y2="0.254" width="0.1016" layer="21"/>
<wire x1="6.83" y1="0.254" x2="7.366" y2="0.254" width="0.1016" layer="21"/>
<wire x1="7.366" y1="0.254" x2="7.366" y2="0.79" width="0.1016" layer="21"/>
<wire x1="7.874" y1="-0.79" x2="7.874" y2="-0.254" width="0.1016" layer="21"/>
<wire x1="7.874" y1="-0.254" x2="8.41" y2="-0.254" width="0.1016" layer="21"/>
<wire x1="9.37" y1="-0.254" x2="9.906" y2="-0.254" width="0.1016" layer="21"/>
<wire x1="9.906" y1="-0.254" x2="9.906" y2="-0.79" width="0.1016" layer="21"/>
<wire x1="7.874" y1="-1.75" x2="7.874" y2="-2.286" width="0.1016" layer="21"/>
<wire x1="7.874" y1="-2.286" x2="8.41" y2="-2.286" width="0.1016" layer="21"/>
<wire x1="9.37" y1="-2.286" x2="9.906" y2="-2.286" width="0.1016" layer="21"/>
<wire x1="9.906" y1="-2.286" x2="9.906" y2="-1.75" width="0.1016" layer="21"/>
<wire x1="7.874" y1="1.75" x2="7.874" y2="2.286" width="0.1016" layer="21"/>
<wire x1="7.874" y1="2.286" x2="8.41" y2="2.286" width="0.1016" layer="21"/>
<wire x1="9.37" y1="2.286" x2="9.906" y2="2.286" width="0.1016" layer="21"/>
<wire x1="9.906" y1="2.286" x2="9.906" y2="1.75" width="0.1016" layer="21"/>
<wire x1="7.874" y1="0.79" x2="7.874" y2="0.254" width="0.1016" layer="21"/>
<wire x1="7.874" y1="0.254" x2="8.41" y2="0.254" width="0.1016" layer="21"/>
<wire x1="9.37" y1="0.254" x2="9.906" y2="0.254" width="0.1016" layer="21"/>
<wire x1="9.906" y1="0.254" x2="9.906" y2="0.79" width="0.1016" layer="21"/>
<wire x1="10.414" y1="-0.79" x2="10.414" y2="-0.254" width="0.1016" layer="21"/>
<wire x1="10.414" y1="-0.254" x2="10.95" y2="-0.254" width="0.1016" layer="21"/>
<wire x1="11.91" y1="-0.254" x2="12.446" y2="-0.254" width="0.1016" layer="21"/>
<wire x1="12.446" y1="-0.254" x2="12.446" y2="-0.79" width="0.1016" layer="21"/>
<wire x1="10.414" y1="-1.75" x2="10.414" y2="-2.286" width="0.1016" layer="21"/>
<wire x1="10.414" y1="-2.286" x2="10.95" y2="-2.286" width="0.1016" layer="21"/>
<wire x1="11.91" y1="-2.286" x2="12.446" y2="-2.286" width="0.1016" layer="21"/>
<wire x1="12.446" y1="-2.286" x2="12.446" y2="-1.75" width="0.1016" layer="21"/>
<wire x1="10.414" y1="1.75" x2="10.414" y2="2.286" width="0.1016" layer="21"/>
<wire x1="10.414" y1="2.286" x2="10.95" y2="2.286" width="0.1016" layer="21"/>
<wire x1="11.91" y1="2.286" x2="12.446" y2="2.286" width="0.1016" layer="21"/>
<wire x1="12.446" y1="2.286" x2="12.446" y2="1.75" width="0.1016" layer="21"/>
<wire x1="10.414" y1="0.79" x2="10.414" y2="0.254" width="0.1016" layer="21"/>
<wire x1="10.414" y1="0.254" x2="10.95" y2="0.254" width="0.1016" layer="21"/>
<wire x1="11.91" y1="0.254" x2="12.446" y2="0.254" width="0.1016" layer="21"/>
<wire x1="12.446" y1="0.254" x2="12.446" y2="0.79" width="0.1016" layer="21"/>
<wire x1="-12.446" y1="-1.75" x2="-12.446" y2="-0.79" width="0.1016" layer="51"/>
<wire x1="-11.91" y1="-2.286" x2="-10.95" y2="-2.286" width="0.1016" layer="51"/>
<wire x1="-10.414" y1="-1.77" x2="-10.414" y2="-0.76" width="0.1016" layer="51"/>
<wire x1="-11.91" y1="-0.254" x2="-10.95" y2="-0.254" width="0.1016" layer="51"/>
<wire x1="-12.446" y1="0.79" x2="-12.446" y2="1.75" width="0.1016" layer="51"/>
<wire x1="-11.91" y1="0.254" x2="-10.95" y2="0.254" width="0.1016" layer="51"/>
<wire x1="-10.414" y1="0.77" x2="-10.414" y2="1.78" width="0.1016" layer="51"/>
<wire x1="-11.91" y1="2.286" x2="-10.95" y2="2.286" width="0.1016" layer="51"/>
<wire x1="-9.906" y1="-1.75" x2="-9.906" y2="-0.79" width="0.1016" layer="51"/>
<wire x1="-9.37" y1="-2.286" x2="-8.41" y2="-2.286" width="0.1016" layer="51"/>
<wire x1="-7.874" y1="-1.77" x2="-7.874" y2="-0.76" width="0.1016" layer="51"/>
<wire x1="-9.37" y1="-0.254" x2="-8.41" y2="-0.254" width="0.1016" layer="51"/>
<wire x1="-9.906" y1="0.79" x2="-9.906" y2="1.75" width="0.1016" layer="51"/>
<wire x1="-9.37" y1="0.254" x2="-8.41" y2="0.254" width="0.1016" layer="51"/>
<wire x1="-7.874" y1="0.77" x2="-7.874" y2="1.78" width="0.1016" layer="51"/>
<wire x1="-9.37" y1="2.286" x2="-8.41" y2="2.286" width="0.1016" layer="51"/>
<wire x1="-7.366" y1="-1.75" x2="-7.366" y2="-0.79" width="0.1016" layer="51"/>
<wire x1="-6.83" y1="-2.286" x2="-5.87" y2="-2.286" width="0.1016" layer="51"/>
<wire x1="-5.334" y1="-1.77" x2="-5.334" y2="-0.76" width="0.1016" layer="51"/>
<wire x1="-6.83" y1="-0.254" x2="-5.87" y2="-0.254" width="0.1016" layer="51"/>
<wire x1="-7.366" y1="0.79" x2="-7.366" y2="1.75" width="0.1016" layer="51"/>
<wire x1="-6.83" y1="0.254" x2="-5.87" y2="0.254" width="0.1016" layer="51"/>
<wire x1="-5.334" y1="0.77" x2="-5.334" y2="1.78" width="0.1016" layer="51"/>
<wire x1="-6.83" y1="2.286" x2="-5.87" y2="2.286" width="0.1016" layer="51"/>
<wire x1="-4.826" y1="-1.75" x2="-4.826" y2="-0.79" width="0.1016" layer="51"/>
<wire x1="-4.29" y1="-2.286" x2="-3.33" y2="-2.286" width="0.1016" layer="51"/>
<wire x1="-2.794" y1="-1.77" x2="-2.794" y2="-0.76" width="0.1016" layer="51"/>
<wire x1="-4.29" y1="-0.254" x2="-3.33" y2="-0.254" width="0.1016" layer="51"/>
<wire x1="-4.826" y1="0.79" x2="-4.826" y2="1.75" width="0.1016" layer="51"/>
<wire x1="-4.29" y1="0.254" x2="-3.33" y2="0.254" width="0.1016" layer="51"/>
<wire x1="-2.794" y1="0.77" x2="-2.794" y2="1.78" width="0.1016" layer="51"/>
<wire x1="-4.29" y1="2.286" x2="-3.33" y2="2.286" width="0.1016" layer="51"/>
<wire x1="-2.286" y1="-1.75" x2="-2.286" y2="-0.79" width="0.1016" layer="51"/>
<wire x1="-1.75" y1="-2.286" x2="-0.79" y2="-2.286" width="0.1016" layer="51"/>
<wire x1="-0.254" y1="-1.77" x2="-0.254" y2="-0.76" width="0.1016" layer="51"/>
<wire x1="-1.75" y1="-0.254" x2="-0.79" y2="-0.254" width="0.1016" layer="51"/>
<wire x1="-2.286" y1="0.79" x2="-2.286" y2="1.75" width="0.1016" layer="51"/>
<wire x1="-1.75" y1="0.254" x2="-0.79" y2="0.254" width="0.1016" layer="51"/>
<wire x1="-0.254" y1="0.77" x2="-0.254" y2="1.78" width="0.1016" layer="51"/>
<wire x1="-1.75" y1="2.286" x2="-0.79" y2="2.286" width="0.1016" layer="51"/>
<wire x1="0.254" y1="-1.75" x2="0.254" y2="-0.79" width="0.1016" layer="51"/>
<wire x1="0.79" y1="-2.286" x2="1.75" y2="-2.286" width="0.1016" layer="51"/>
<wire x1="2.286" y1="-1.77" x2="2.286" y2="-0.76" width="0.1016" layer="51"/>
<wire x1="0.79" y1="-0.254" x2="1.75" y2="-0.254" width="0.1016" layer="51"/>
<wire x1="0.254" y1="0.79" x2="0.254" y2="1.75" width="0.1016" layer="51"/>
<wire x1="0.79" y1="0.254" x2="1.75" y2="0.254" width="0.1016" layer="51"/>
<wire x1="2.286" y1="0.77" x2="2.286" y2="1.78" width="0.1016" layer="51"/>
<wire x1="0.79" y1="2.286" x2="1.75" y2="2.286" width="0.1016" layer="51"/>
<wire x1="2.794" y1="-1.75" x2="2.794" y2="-0.79" width="0.1016" layer="51"/>
<wire x1="3.33" y1="-2.286" x2="4.29" y2="-2.286" width="0.1016" layer="51"/>
<wire x1="4.826" y1="-1.77" x2="4.826" y2="-0.76" width="0.1016" layer="51"/>
<wire x1="3.33" y1="-0.254" x2="4.29" y2="-0.254" width="0.1016" layer="51"/>
<wire x1="2.794" y1="0.79" x2="2.794" y2="1.75" width="0.1016" layer="51"/>
<wire x1="3.33" y1="0.254" x2="4.29" y2="0.254" width="0.1016" layer="51"/>
<wire x1="4.826" y1="0.77" x2="4.826" y2="1.78" width="0.1016" layer="51"/>
<wire x1="3.33" y1="2.286" x2="4.29" y2="2.286" width="0.1016" layer="51"/>
<wire x1="5.334" y1="-1.75" x2="5.334" y2="-0.79" width="0.1016" layer="51"/>
<wire x1="5.87" y1="-2.286" x2="6.83" y2="-2.286" width="0.1016" layer="51"/>
<wire x1="7.366" y1="-1.77" x2="7.366" y2="-0.76" width="0.1016" layer="51"/>
<wire x1="5.87" y1="-0.254" x2="6.83" y2="-0.254" width="0.1016" layer="51"/>
<wire x1="5.334" y1="0.79" x2="5.334" y2="1.75" width="0.1016" layer="51"/>
<wire x1="5.87" y1="0.254" x2="6.83" y2="0.254" width="0.1016" layer="51"/>
<wire x1="7.366" y1="0.77" x2="7.366" y2="1.78" width="0.1016" layer="51"/>
<wire x1="5.87" y1="2.286" x2="6.83" y2="2.286" width="0.1016" layer="51"/>
<wire x1="7.874" y1="-1.75" x2="7.874" y2="-0.79" width="0.1016" layer="51"/>
<wire x1="8.41" y1="-2.286" x2="9.37" y2="-2.286" width="0.1016" layer="51"/>
<wire x1="9.906" y1="-1.77" x2="9.906" y2="-0.76" width="0.1016" layer="51"/>
<wire x1="8.41" y1="-0.254" x2="9.37" y2="-0.254" width="0.1016" layer="51"/>
<wire x1="7.874" y1="0.79" x2="7.874" y2="1.75" width="0.1016" layer="51"/>
<wire x1="8.41" y1="0.254" x2="9.37" y2="0.254" width="0.1016" layer="51"/>
<wire x1="9.906" y1="0.77" x2="9.906" y2="1.78" width="0.1016" layer="51"/>
<wire x1="8.41" y1="2.286" x2="9.37" y2="2.286" width="0.1016" layer="51"/>
<wire x1="10.414" y1="-1.75" x2="10.414" y2="-0.79" width="0.1016" layer="51"/>
<wire x1="10.95" y1="-2.286" x2="11.91" y2="-2.286" width="0.1016" layer="51"/>
<wire x1="12.446" y1="-1.77" x2="12.446" y2="-0.76" width="0.1016" layer="51"/>
<wire x1="10.95" y1="-0.254" x2="11.91" y2="-0.254" width="0.1016" layer="51"/>
<wire x1="10.414" y1="0.79" x2="10.414" y2="1.75" width="0.1016" layer="51"/>
<wire x1="10.95" y1="0.254" x2="11.91" y2="0.254" width="0.1016" layer="51"/>
<wire x1="12.446" y1="0.77" x2="12.446" y2="1.78" width="0.1016" layer="51"/>
<wire x1="10.95" y1="2.286" x2="11.91" y2="2.286" width="0.1016" layer="51"/>
<text x="-12.7" y="3.175" size="1.27" layer="25">&gt;NAME</text>
</package>
<package name="PINSKT-10X2P90">
<description>&lt;b&gt;20-pin socket&lt;/b&gt; - Two rows, 90 degrees</description>
<pad name="1" x="-11.43" y="-9.906" drill="0.9" diameter="1.8" shape="octagon"/>
<pad name="2" x="-11.43" y="-12.446" drill="0.9" diameter="1.8" shape="octagon"/>
<pad name="3" x="-8.89" y="-9.906" drill="0.9" diameter="1.8" shape="octagon"/>
<pad name="4" x="-8.89" y="-12.446" drill="0.9" diameter="1.8" shape="octagon"/>
<pad name="5" x="-6.35" y="-9.906" drill="0.9" diameter="1.8" shape="octagon"/>
<pad name="6" x="-6.35" y="-12.446" drill="0.9" diameter="1.8" shape="octagon"/>
<pad name="7" x="-3.81" y="-9.906" drill="0.9" diameter="1.8" shape="octagon"/>
<pad name="8" x="-3.81" y="-12.446" drill="0.9" diameter="1.8" shape="octagon"/>
<pad name="9" x="-1.27" y="-9.906" drill="0.9" diameter="1.8" shape="octagon"/>
<pad name="10" x="-1.27" y="-12.446" drill="0.9" diameter="1.8" shape="octagon"/>
<pad name="11" x="1.27" y="-9.906" drill="0.9" diameter="1.8" shape="octagon"/>
<pad name="12" x="1.27" y="-12.446" drill="0.9" diameter="1.8" shape="octagon"/>
<pad name="13" x="3.81" y="-9.906" drill="0.9" diameter="1.8" shape="octagon"/>
<pad name="14" x="3.81" y="-12.446" drill="0.9" diameter="1.8" shape="octagon"/>
<pad name="15" x="6.35" y="-9.906" drill="0.9" diameter="1.8" shape="octagon"/>
<pad name="16" x="6.35" y="-12.446" drill="0.9" diameter="1.8" shape="octagon"/>
<pad name="17" x="8.89" y="-9.906" drill="0.9" diameter="1.8" shape="octagon"/>
<pad name="18" x="8.89" y="-12.446" drill="0.9" diameter="1.8" shape="octagon"/>
<pad name="19" x="11.43" y="-9.906" drill="0.9" diameter="1.8" shape="octagon"/>
<pad name="20" x="11.43" y="-12.446" drill="0.9" diameter="1.8" shape="octagon"/>
<wire x1="-12.7" y1="0" x2="12.7" y2="0" width="0.1524" layer="21"/>
<wire x1="12.7" y1="0" x2="12.7" y2="-8.382" width="0.1524" layer="21"/>
<wire x1="12.7" y1="-8.382" x2="11.75" y2="-8.382" width="0.1524" layer="21"/>
<wire x1="11.75" y1="-8.382" x2="11.11" y2="-8.382" width="0.1524" layer="21"/>
<wire x1="11.11" y1="-8.382" x2="9.21" y2="-8.382" width="0.1524" layer="21"/>
<wire x1="9.21" y1="-8.382" x2="8.57" y2="-8.382" width="0.1524" layer="21"/>
<wire x1="8.57" y1="-8.382" x2="6.67" y2="-8.382" width="0.1524" layer="21"/>
<wire x1="6.67" y1="-8.382" x2="6.03" y2="-8.382" width="0.1524" layer="21"/>
<wire x1="6.03" y1="-8.382" x2="4.13" y2="-8.382" width="0.1524" layer="21"/>
<wire x1="4.13" y1="-8.382" x2="3.49" y2="-8.382" width="0.1524" layer="21"/>
<wire x1="3.49" y1="-8.382" x2="1.59" y2="-8.382" width="0.1524" layer="21"/>
<wire x1="1.59" y1="-8.382" x2="0.95" y2="-8.382" width="0.1524" layer="21"/>
<wire x1="0.95" y1="-8.382" x2="-0.95" y2="-8.382" width="0.1524" layer="21"/>
<wire x1="-0.95" y1="-8.382" x2="-1.59" y2="-8.382" width="0.1524" layer="21"/>
<wire x1="-1.59" y1="-8.382" x2="-3.49" y2="-8.382" width="0.1524" layer="21"/>
<wire x1="-3.49" y1="-8.382" x2="-4.13" y2="-8.382" width="0.1524" layer="21"/>
<wire x1="-4.13" y1="-8.382" x2="-6.03" y2="-8.382" width="0.1524" layer="21"/>
<wire x1="-6.03" y1="-8.382" x2="-6.67" y2="-8.382" width="0.1524" layer="21"/>
<wire x1="-6.67" y1="-8.382" x2="-8.57" y2="-8.382" width="0.1524" layer="21"/>
<wire x1="-8.57" y1="-8.382" x2="-9.21" y2="-8.382" width="0.1524" layer="21"/>
<wire x1="-9.21" y1="-8.382" x2="-11.11" y2="-8.382" width="0.1524" layer="21"/>
<wire x1="-11.11" y1="-8.382" x2="-11.75" y2="-8.382" width="0.1524" layer="21"/>
<wire x1="-11.75" y1="-8.382" x2="-12.7" y2="-8.382" width="0.1524" layer="21"/>
<wire x1="-12.7" y1="-8.382" x2="-12.7" y2="0" width="0.1524" layer="21"/>
<wire x1="-11.75" y1="-8.382" x2="-11.75" y2="-8.82" width="0.1524" layer="21"/>
<wire x1="-11.11" y1="-8.382" x2="-11.11" y2="-8.82" width="0.1524" layer="21"/>
<wire x1="-9.21" y1="-8.382" x2="-9.21" y2="-8.82" width="0.1524" layer="21"/>
<wire x1="-8.57" y1="-8.382" x2="-8.57" y2="-8.82" width="0.1524" layer="21"/>
<wire x1="-6.67" y1="-8.382" x2="-6.67" y2="-8.82" width="0.1524" layer="21"/>
<wire x1="-6.03" y1="-8.382" x2="-6.03" y2="-8.82" width="0.1524" layer="21"/>
<wire x1="-4.13" y1="-8.382" x2="-4.13" y2="-8.82" width="0.1524" layer="21"/>
<wire x1="-3.49" y1="-8.382" x2="-3.49" y2="-8.82" width="0.1524" layer="21"/>
<wire x1="-1.59" y1="-8.382" x2="-1.59" y2="-8.82" width="0.1524" layer="21"/>
<wire x1="-0.95" y1="-8.382" x2="-0.95" y2="-8.82" width="0.1524" layer="21"/>
<wire x1="0.95" y1="-8.382" x2="0.95" y2="-8.82" width="0.1524" layer="21"/>
<wire x1="1.59" y1="-8.382" x2="1.59" y2="-8.82" width="0.1524" layer="21"/>
<wire x1="3.49" y1="-8.382" x2="3.49" y2="-8.82" width="0.1524" layer="21"/>
<wire x1="4.13" y1="-8.382" x2="4.13" y2="-8.82" width="0.1524" layer="21"/>
<wire x1="6.03" y1="-8.382" x2="6.03" y2="-8.82" width="0.1524" layer="21"/>
<wire x1="6.67" y1="-8.382" x2="6.67" y2="-8.82" width="0.1524" layer="21"/>
<wire x1="8.57" y1="-8.382" x2="8.57" y2="-8.82" width="0.1524" layer="21"/>
<wire x1="9.21" y1="-8.382" x2="9.21" y2="-8.82" width="0.1524" layer="21"/>
<wire x1="11.11" y1="-8.382" x2="11.11" y2="-8.82" width="0.1524" layer="21"/>
<wire x1="11.75" y1="-8.382" x2="11.75" y2="-8.82" width="0.1524" layer="21"/>
<wire x1="-11.75" y1="-10.99" x2="-11.75" y2="-11.36" width="0.1524" layer="21"/>
<wire x1="-11.11" y1="-10.99" x2="-11.11" y2="-11.36" width="0.1524" layer="21"/>
<wire x1="-9.21" y1="-10.99" x2="-9.21" y2="-11.36" width="0.1524" layer="21"/>
<wire x1="-8.57" y1="-10.99" x2="-8.57" y2="-11.36" width="0.1524" layer="21"/>
<wire x1="-6.67" y1="-10.99" x2="-6.67" y2="-11.36" width="0.1524" layer="21"/>
<wire x1="-6.03" y1="-10.99" x2="-6.03" y2="-11.36" width="0.1524" layer="21"/>
<wire x1="-4.13" y1="-10.99" x2="-4.13" y2="-11.36" width="0.1524" layer="21"/>
<wire x1="-3.49" y1="-10.99" x2="-3.49" y2="-11.36" width="0.1524" layer="21"/>
<wire x1="-1.59" y1="-10.99" x2="-1.59" y2="-11.36" width="0.1524" layer="21"/>
<wire x1="-0.95" y1="-10.99" x2="-0.95" y2="-11.36" width="0.1524" layer="21"/>
<wire x1="0.95" y1="-10.99" x2="0.95" y2="-11.36" width="0.1524" layer="21"/>
<wire x1="1.59" y1="-10.99" x2="1.59" y2="-11.36" width="0.1524" layer="21"/>
<wire x1="3.49" y1="-10.99" x2="3.49" y2="-11.36" width="0.1524" layer="21"/>
<wire x1="4.13" y1="-10.99" x2="4.13" y2="-11.36" width="0.1524" layer="21"/>
<wire x1="6.03" y1="-10.99" x2="6.03" y2="-11.36" width="0.1524" layer="21"/>
<wire x1="6.67" y1="-10.99" x2="6.67" y2="-11.36" width="0.1524" layer="21"/>
<wire x1="8.57" y1="-10.99" x2="8.57" y2="-11.36" width="0.1524" layer="21"/>
<wire x1="9.21" y1="-10.99" x2="9.21" y2="-11.36" width="0.1524" layer="21"/>
<wire x1="11.11" y1="-10.99" x2="11.11" y2="-11.36" width="0.1524" layer="21"/>
<wire x1="11.75" y1="-10.99" x2="11.75" y2="-11.36" width="0.1524" layer="21"/>
<wire x1="-11.75" y1="-8.82" x2="-11.75" y2="-10.99" width="0.1524" layer="51"/>
<wire x1="-11.75" y1="-11.36" x2="-11.75" y2="-12.766" width="0.1524" layer="51"/>
<wire x1="-11.11" y1="-12.766" x2="-11.11" y2="-11.36" width="0.1524" layer="51"/>
<wire x1="-11.11" y1="-10.99" x2="-11.11" y2="-8.82" width="0.1524" layer="51"/>
<wire x1="-9.21" y1="-8.82" x2="-9.21" y2="-10.99" width="0.1524" layer="51"/>
<wire x1="-9.21" y1="-11.36" x2="-9.21" y2="-12.766" width="0.1524" layer="51"/>
<wire x1="-8.57" y1="-12.766" x2="-8.57" y2="-11.36" width="0.1524" layer="51"/>
<wire x1="-8.57" y1="-10.99" x2="-8.57" y2="-8.82" width="0.1524" layer="51"/>
<wire x1="-6.67" y1="-8.82" x2="-6.67" y2="-10.99" width="0.1524" layer="51"/>
<wire x1="-6.67" y1="-11.36" x2="-6.67" y2="-12.766" width="0.1524" layer="51"/>
<wire x1="-6.03" y1="-12.766" x2="-6.03" y2="-11.36" width="0.1524" layer="51"/>
<wire x1="-6.03" y1="-10.99" x2="-6.03" y2="-8.82" width="0.1524" layer="51"/>
<wire x1="-4.13" y1="-8.82" x2="-4.13" y2="-10.99" width="0.1524" layer="51"/>
<wire x1="-4.13" y1="-11.36" x2="-4.13" y2="-12.766" width="0.1524" layer="51"/>
<wire x1="-3.49" y1="-12.766" x2="-3.49" y2="-11.36" width="0.1524" layer="51"/>
<wire x1="-3.49" y1="-10.99" x2="-3.49" y2="-8.82" width="0.1524" layer="51"/>
<wire x1="-1.59" y1="-8.82" x2="-1.59" y2="-10.99" width="0.1524" layer="51"/>
<wire x1="-1.59" y1="-11.36" x2="-1.59" y2="-12.766" width="0.1524" layer="51"/>
<wire x1="-0.95" y1="-12.766" x2="-0.95" y2="-11.36" width="0.1524" layer="51"/>
<wire x1="-0.95" y1="-10.99" x2="-0.95" y2="-8.82" width="0.1524" layer="51"/>
<wire x1="0.95" y1="-8.82" x2="0.95" y2="-10.99" width="0.1524" layer="51"/>
<wire x1="0.95" y1="-11.36" x2="0.95" y2="-12.766" width="0.1524" layer="51"/>
<wire x1="1.59" y1="-12.766" x2="1.59" y2="-11.36" width="0.1524" layer="51"/>
<wire x1="1.59" y1="-10.99" x2="1.59" y2="-8.82" width="0.1524" layer="51"/>
<wire x1="3.49" y1="-8.82" x2="3.49" y2="-10.99" width="0.1524" layer="51"/>
<wire x1="3.49" y1="-11.36" x2="3.49" y2="-12.766" width="0.1524" layer="51"/>
<wire x1="4.13" y1="-12.766" x2="4.13" y2="-11.36" width="0.1524" layer="51"/>
<wire x1="4.13" y1="-10.99" x2="4.13" y2="-8.82" width="0.1524" layer="51"/>
<wire x1="6.03" y1="-8.82" x2="6.03" y2="-10.99" width="0.1524" layer="51"/>
<wire x1="6.03" y1="-11.36" x2="6.03" y2="-12.766" width="0.1524" layer="51"/>
<wire x1="6.67" y1="-12.766" x2="6.67" y2="-11.36" width="0.1524" layer="51"/>
<wire x1="6.67" y1="-10.99" x2="6.67" y2="-8.82" width="0.1524" layer="51"/>
<wire x1="8.57" y1="-8.82" x2="8.57" y2="-10.99" width="0.1524" layer="51"/>
<wire x1="8.57" y1="-11.36" x2="8.57" y2="-12.766" width="0.1524" layer="51"/>
<wire x1="9.21" y1="-12.766" x2="9.21" y2="-11.36" width="0.1524" layer="51"/>
<wire x1="9.21" y1="-10.99" x2="9.21" y2="-8.82" width="0.1524" layer="51"/>
<wire x1="11.11" y1="-8.82" x2="11.11" y2="-10.99" width="0.1524" layer="51"/>
<wire x1="11.11" y1="-11.36" x2="11.11" y2="-12.766" width="0.1524" layer="51"/>
<wire x1="11.75" y1="-12.766" x2="11.75" y2="-11.36" width="0.1524" layer="51"/>
<wire x1="11.75" y1="-10.99" x2="11.75" y2="-8.82" width="0.1524" layer="51"/>
<wire x1="-11.75" y1="-12.766" x2="-11.11" y2="-12.766" width="0.1524" layer="51"/>
<wire x1="-9.21" y1="-12.766" x2="-8.57" y2="-12.766" width="0.1524" layer="51"/>
<wire x1="-6.67" y1="-12.766" x2="-6.03" y2="-12.766" width="0.1524" layer="51"/>
<wire x1="-4.13" y1="-12.766" x2="-3.49" y2="-12.766" width="0.1524" layer="51"/>
<wire x1="-1.59" y1="-12.766" x2="-0.95" y2="-12.766" width="0.1524" layer="51"/>
<wire x1="0.95" y1="-12.766" x2="1.59" y2="-12.766" width="0.1524" layer="51"/>
<wire x1="3.49" y1="-12.766" x2="4.13" y2="-12.766" width="0.1524" layer="51"/>
<wire x1="6.03" y1="-12.766" x2="6.67" y2="-12.766" width="0.1524" layer="51"/>
<wire x1="8.57" y1="-12.766" x2="9.21" y2="-12.766" width="0.1524" layer="51"/>
<wire x1="11.11" y1="-12.766" x2="11.75" y2="-12.766" width="0.1524" layer="51"/>
<text x="-12.7" y="-15.24" size="1.27" layer="25">&gt;NAME</text>
</package>
</packages>
<symbols>
<symbol name="PINSKT-10X2P">
<pin name="1" x="-10.16" y="10.16" visible="pad" length="middle" direction="pas"/>
<wire x1="-4.572" y1="10.668" x2="-5.08" y2="10.16" width="0.1524" layer="94" curve="90"/>
<wire x1="-5.08" y1="10.16" x2="-4.572" y2="9.652" width="0.1524" layer="94" curve="90"/>
<wire x1="-4.572" y1="10.668" x2="-1.27" y2="10.668" width="0.1524" layer="94"/>
<wire x1="-4.572" y1="9.652" x2="-1.27" y2="9.652" width="0.1524" layer="94"/>
<pin name="2" x="10.16" y="10.16" visible="pad" length="middle" direction="pas" rot="R180"/>
<wire x1="4.572" y1="9.652" x2="5.08" y2="10.16" width="0.1524" layer="94" curve="90"/>
<wire x1="5.08" y1="10.16" x2="4.572" y2="10.668" width="0.1524" layer="94" curve="90"/>
<wire x1="4.572" y1="9.652" x2="1.27" y2="9.652" width="0.1524" layer="94"/>
<wire x1="4.572" y1="10.668" x2="1.27" y2="10.668" width="0.1524" layer="94"/>
<pin name="3" x="-10.16" y="7.62" visible="pad" length="middle" direction="pas"/>
<wire x1="-4.572" y1="8.128" x2="-5.08" y2="7.62" width="0.1524" layer="94" curve="90"/>
<wire x1="-5.08" y1="7.62" x2="-4.572" y2="7.112" width="0.1524" layer="94" curve="90"/>
<wire x1="-4.572" y1="8.128" x2="-1.27" y2="8.128" width="0.1524" layer="94"/>
<wire x1="-4.572" y1="7.112" x2="-1.27" y2="7.112" width="0.1524" layer="94"/>
<pin name="4" x="10.16" y="7.62" visible="pad" length="middle" direction="pas" rot="R180"/>
<wire x1="4.572" y1="7.112" x2="5.08" y2="7.62" width="0.1524" layer="94" curve="90"/>
<wire x1="5.08" y1="7.62" x2="4.572" y2="8.128" width="0.1524" layer="94" curve="90"/>
<wire x1="4.572" y1="7.112" x2="1.27" y2="7.112" width="0.1524" layer="94"/>
<wire x1="4.572" y1="8.128" x2="1.27" y2="8.128" width="0.1524" layer="94"/>
<pin name="5" x="-10.16" y="5.08" visible="pad" length="middle" direction="pas"/>
<wire x1="-4.572" y1="5.588" x2="-5.08" y2="5.08" width="0.1524" layer="94" curve="90"/>
<wire x1="-5.08" y1="5.08" x2="-4.572" y2="4.572" width="0.1524" layer="94" curve="90"/>
<wire x1="-4.572" y1="5.588" x2="-1.27" y2="5.588" width="0.1524" layer="94"/>
<wire x1="-4.572" y1="4.572" x2="-1.27" y2="4.572" width="0.1524" layer="94"/>
<pin name="6" x="10.16" y="5.08" visible="pad" length="middle" direction="pas" rot="R180"/>
<wire x1="4.572" y1="4.572" x2="5.08" y2="5.08" width="0.1524" layer="94" curve="90"/>
<wire x1="5.08" y1="5.08" x2="4.572" y2="5.588" width="0.1524" layer="94" curve="90"/>
<wire x1="4.572" y1="4.572" x2="1.27" y2="4.572" width="0.1524" layer="94"/>
<wire x1="4.572" y1="5.588" x2="1.27" y2="5.588" width="0.1524" layer="94"/>
<pin name="7" x="-10.16" y="2.54" visible="pad" length="middle" direction="pas"/>
<wire x1="-4.572" y1="3.048" x2="-5.08" y2="2.54" width="0.1524" layer="94" curve="90"/>
<wire x1="-5.08" y1="2.54" x2="-4.572" y2="2.032" width="0.1524" layer="94" curve="90"/>
<wire x1="-4.572" y1="3.048" x2="-1.27" y2="3.048" width="0.1524" layer="94"/>
<wire x1="-4.572" y1="2.032" x2="-1.27" y2="2.032" width="0.1524" layer="94"/>
<pin name="8" x="10.16" y="2.54" visible="pad" length="middle" direction="pas" rot="R180"/>
<wire x1="4.572" y1="2.032" x2="5.08" y2="2.54" width="0.1524" layer="94" curve="90"/>
<wire x1="5.08" y1="2.54" x2="4.572" y2="3.048" width="0.1524" layer="94" curve="90"/>
<wire x1="4.572" y1="2.032" x2="1.27" y2="2.032" width="0.1524" layer="94"/>
<wire x1="4.572" y1="3.048" x2="1.27" y2="3.048" width="0.1524" layer="94"/>
<pin name="9" x="-10.16" y="0" visible="pad" length="middle" direction="pas"/>
<wire x1="-4.572" y1="0.508" x2="-5.08" y2="0" width="0.1524" layer="94" curve="90"/>
<wire x1="-5.08" y1="0" x2="-4.572" y2="-0.508" width="0.1524" layer="94" curve="90"/>
<wire x1="-4.572" y1="0.508" x2="-1.27" y2="0.508" width="0.1524" layer="94"/>
<wire x1="-4.572" y1="-0.508" x2="-1.27" y2="-0.508" width="0.1524" layer="94"/>
<pin name="10" x="10.16" y="0" visible="pad" length="middle" direction="pas" rot="R180"/>
<wire x1="4.572" y1="-0.508" x2="5.08" y2="0" width="0.1524" layer="94" curve="90"/>
<wire x1="5.08" y1="0" x2="4.572" y2="0.508" width="0.1524" layer="94" curve="90"/>
<wire x1="4.572" y1="-0.508" x2="1.27" y2="-0.508" width="0.1524" layer="94"/>
<wire x1="4.572" y1="0.508" x2="1.27" y2="0.508" width="0.1524" layer="94"/>
<pin name="11" x="-10.16" y="-2.54" visible="pad" length="middle" direction="pas"/>
<wire x1="-4.572" y1="-2.032" x2="-5.08" y2="-2.54" width="0.1524" layer="94" curve="90"/>
<wire x1="-5.08" y1="-2.54" x2="-4.572" y2="-3.048" width="0.1524" layer="94" curve="90"/>
<wire x1="-4.572" y1="-2.032" x2="-1.27" y2="-2.032" width="0.1524" layer="94"/>
<wire x1="-4.572" y1="-3.048" x2="-1.27" y2="-3.048" width="0.1524" layer="94"/>
<pin name="12" x="10.16" y="-2.54" visible="pad" length="middle" direction="pas" rot="R180"/>
<wire x1="4.572" y1="-3.048" x2="5.08" y2="-2.54" width="0.1524" layer="94" curve="90"/>
<wire x1="5.08" y1="-2.54" x2="4.572" y2="-2.032" width="0.1524" layer="94" curve="90"/>
<wire x1="4.572" y1="-3.048" x2="1.27" y2="-3.048" width="0.1524" layer="94"/>
<wire x1="4.572" y1="-2.032" x2="1.27" y2="-2.032" width="0.1524" layer="94"/>
<pin name="13" x="-10.16" y="-5.08" visible="pad" length="middle" direction="pas"/>
<wire x1="-4.572" y1="-4.572" x2="-5.08" y2="-5.08" width="0.1524" layer="94" curve="90"/>
<wire x1="-5.08" y1="-5.08" x2="-4.572" y2="-5.588" width="0.1524" layer="94" curve="90"/>
<wire x1="-4.572" y1="-4.572" x2="-1.27" y2="-4.572" width="0.1524" layer="94"/>
<wire x1="-4.572" y1="-5.588" x2="-1.27" y2="-5.588" width="0.1524" layer="94"/>
<pin name="14" x="10.16" y="-5.08" visible="pad" length="middle" direction="pas" rot="R180"/>
<wire x1="4.572" y1="-5.588" x2="5.08" y2="-5.08" width="0.1524" layer="94" curve="90"/>
<wire x1="5.08" y1="-5.08" x2="4.572" y2="-4.572" width="0.1524" layer="94" curve="90"/>
<wire x1="4.572" y1="-5.588" x2="1.27" y2="-5.588" width="0.1524" layer="94"/>
<wire x1="4.572" y1="-4.572" x2="1.27" y2="-4.572" width="0.1524" layer="94"/>
<pin name="15" x="-10.16" y="-7.62" visible="pad" length="middle" direction="pas"/>
<wire x1="-4.572" y1="-7.112" x2="-5.08" y2="-7.62" width="0.1524" layer="94" curve="90"/>
<wire x1="-5.08" y1="-7.62" x2="-4.572" y2="-8.128" width="0.1524" layer="94" curve="90"/>
<wire x1="-4.572" y1="-7.112" x2="-1.27" y2="-7.112" width="0.1524" layer="94"/>
<wire x1="-4.572" y1="-8.128" x2="-1.27" y2="-8.128" width="0.1524" layer="94"/>
<pin name="16" x="10.16" y="-7.62" visible="pad" length="middle" direction="pas" rot="R180"/>
<wire x1="4.572" y1="-8.128" x2="5.08" y2="-7.62" width="0.1524" layer="94" curve="90"/>
<wire x1="5.08" y1="-7.62" x2="4.572" y2="-7.112" width="0.1524" layer="94" curve="90"/>
<wire x1="4.572" y1="-8.128" x2="1.27" y2="-8.128" width="0.1524" layer="94"/>
<wire x1="4.572" y1="-7.112" x2="1.27" y2="-7.112" width="0.1524" layer="94"/>
<pin name="17" x="-10.16" y="-10.16" visible="pad" length="middle" direction="pas"/>
<wire x1="-4.572" y1="-9.652" x2="-5.08" y2="-10.16" width="0.1524" layer="94" curve="90"/>
<wire x1="-5.08" y1="-10.16" x2="-4.572" y2="-10.668" width="0.1524" layer="94" curve="90"/>
<wire x1="-4.572" y1="-9.652" x2="-1.27" y2="-9.652" width="0.1524" layer="94"/>
<wire x1="-4.572" y1="-10.668" x2="-1.27" y2="-10.668" width="0.1524" layer="94"/>
<pin name="18" x="10.16" y="-10.16" visible="pad" length="middle" direction="pas" rot="R180"/>
<wire x1="4.572" y1="-10.668" x2="5.08" y2="-10.16" width="0.1524" layer="94" curve="90"/>
<wire x1="5.08" y1="-10.16" x2="4.572" y2="-9.652" width="0.1524" layer="94" curve="90"/>
<wire x1="4.572" y1="-10.668" x2="1.27" y2="-10.668" width="0.1524" layer="94"/>
<wire x1="4.572" y1="-9.652" x2="1.27" y2="-9.652" width="0.1524" layer="94"/>
<pin name="19" x="-10.16" y="-12.7" visible="pad" length="middle" direction="pas"/>
<wire x1="-4.572" y1="-12.192" x2="-5.08" y2="-12.7" width="0.1524" layer="94" curve="90"/>
<wire x1="-5.08" y1="-12.7" x2="-4.572" y2="-13.208" width="0.1524" layer="94" curve="90"/>
<wire x1="-4.572" y1="-12.192" x2="-1.27" y2="-12.192" width="0.1524" layer="94"/>
<wire x1="-4.572" y1="-13.208" x2="-1.27" y2="-13.208" width="0.1524" layer="94"/>
<pin name="20" x="10.16" y="-12.7" visible="pad" length="middle" direction="pas" rot="R180"/>
<wire x1="4.572" y1="-13.208" x2="5.08" y2="-12.7" width="0.1524" layer="94" curve="90"/>
<wire x1="5.08" y1="-12.7" x2="4.572" y2="-12.192" width="0.1524" layer="94" curve="90"/>
<wire x1="4.572" y1="-13.208" x2="1.27" y2="-13.208" width="0.1524" layer="94"/>
<wire x1="4.572" y1="-12.192" x2="1.27" y2="-12.192" width="0.1524" layer="94"/>
<wire x1="-6.35" y1="-15.24" x2="-6.35" y2="12.7" width="0.254" layer="94"/>
<wire x1="-6.35" y1="12.7" x2="6.35" y2="12.7" width="0.254" layer="94"/>
<wire x1="6.35" y1="12.7" x2="6.35" y2="-15.24" width="0.254" layer="94"/>
<wire x1="6.35" y1="-15.24" x2="-6.35" y2="-15.24" width="0.254" layer="94"/>
<text x="-6.35" y="13.97" size="1.778" layer="95" font="vector">&gt;NAME</text>
</symbol>
</symbols>
<devicesets>
<deviceset name="PINSKT-10X2P*" prefix="X">
<description>&lt;b&gt;20-pin socket&lt;/b&gt; - Two rows</description>
<gates>
<gate name="G$1" symbol="PINSKT-10X2P" x="0" y="0"/>
</gates>
<devices>
<device name="" package="PINSKT-10X2P">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="10" pad="10"/>
<connect gate="G$1" pin="11" pad="11"/>
<connect gate="G$1" pin="12" pad="12"/>
<connect gate="G$1" pin="13" pad="13"/>
<connect gate="G$1" pin="14" pad="14"/>
<connect gate="G$1" pin="15" pad="15"/>
<connect gate="G$1" pin="16" pad="16"/>
<connect gate="G$1" pin="17" pad="17"/>
<connect gate="G$1" pin="18" pad="18"/>
<connect gate="G$1" pin="19" pad="19"/>
<connect gate="G$1" pin="2" pad="2"/>
<connect gate="G$1" pin="20" pad="20"/>
<connect gate="G$1" pin="3" pad="3"/>
<connect gate="G$1" pin="4" pad="4"/>
<connect gate="G$1" pin="5" pad="5"/>
<connect gate="G$1" pin="6" pad="6"/>
<connect gate="G$1" pin="7" pad="7"/>
<connect gate="G$1" pin="8" pad="8"/>
<connect gate="G$1" pin="9" pad="9"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
<device name="90" package="PINSKT-10X2P90">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="10" pad="10"/>
<connect gate="G$1" pin="11" pad="11"/>
<connect gate="G$1" pin="12" pad="12"/>
<connect gate="G$1" pin="13" pad="13"/>
<connect gate="G$1" pin="14" pad="14"/>
<connect gate="G$1" pin="15" pad="15"/>
<connect gate="G$1" pin="16" pad="16"/>
<connect gate="G$1" pin="17" pad="17"/>
<connect gate="G$1" pin="18" pad="18"/>
<connect gate="G$1" pin="19" pad="19"/>
<connect gate="G$1" pin="2" pad="2"/>
<connect gate="G$1" pin="20" pad="20"/>
<connect gate="G$1" pin="3" pad="3"/>
<connect gate="G$1" pin="4" pad="4"/>
<connect gate="G$1" pin="5" pad="5"/>
<connect gate="G$1" pin="6" pad="6"/>
<connect gate="G$1" pin="7" pad="7"/>
<connect gate="G$1" pin="8" pad="8"/>
<connect gate="G$1" pin="9" pad="9"/>
</connects>
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
</devicesets>
</library>
<library name="frames">
<description>&lt;b&gt;Frames for Sheet and Layout&lt;/b&gt;</description>
<packages>
</packages>
<symbols>
<symbol name="DINA3_L">
<frame x1="0" y1="0" x2="388.62" y2="264.16" columns="4" rows="4" layer="94" border-left="no" border-top="no" border-right="no" border-bottom="no"/>
</symbol>
<symbol name="DOCFIELD">
<wire x1="0" y1="0" x2="71.12" y2="0" width="0.1016" layer="94"/>
<wire x1="101.6" y1="15.24" x2="87.63" y2="15.24" width="0.1016" layer="94"/>
<wire x1="0" y1="0" x2="0" y2="5.08" width="0.1016" layer="94"/>
<wire x1="0" y1="5.08" x2="71.12" y2="5.08" width="0.1016" layer="94"/>
<wire x1="0" y1="5.08" x2="0" y2="15.24" width="0.1016" layer="94"/>
<wire x1="101.6" y1="15.24" x2="101.6" y2="5.08" width="0.1016" layer="94"/>
<wire x1="71.12" y1="5.08" x2="71.12" y2="0" width="0.1016" layer="94"/>
<wire x1="71.12" y1="5.08" x2="87.63" y2="5.08" width="0.1016" layer="94"/>
<wire x1="71.12" y1="0" x2="101.6" y2="0" width="0.1016" layer="94"/>
<wire x1="87.63" y1="15.24" x2="87.63" y2="5.08" width="0.1016" layer="94"/>
<wire x1="87.63" y1="15.24" x2="0" y2="15.24" width="0.1016" layer="94"/>
<wire x1="87.63" y1="5.08" x2="101.6" y2="5.08" width="0.1016" layer="94"/>
<wire x1="101.6" y1="5.08" x2="101.6" y2="0" width="0.1016" layer="94"/>
<wire x1="0" y1="15.24" x2="0" y2="22.86" width="0.1016" layer="94"/>
<wire x1="101.6" y1="35.56" x2="0" y2="35.56" width="0.1016" layer="94"/>
<wire x1="101.6" y1="35.56" x2="101.6" y2="22.86" width="0.1016" layer="94"/>
<wire x1="0" y1="22.86" x2="101.6" y2="22.86" width="0.1016" layer="94"/>
<wire x1="0" y1="22.86" x2="0" y2="35.56" width="0.1016" layer="94"/>
<wire x1="101.6" y1="22.86" x2="101.6" y2="15.24" width="0.1016" layer="94"/>
<text x="1.27" y="1.27" size="2.54" layer="94">Date:</text>
<text x="12.7" y="1.27" size="2.54" layer="94">&gt;LAST_DATE_TIME</text>
<text x="72.39" y="1.27" size="2.54" layer="94">Sheet:</text>
<text x="86.36" y="1.27" size="2.54" layer="94">&gt;SHEET</text>
<text x="88.9" y="11.43" size="2.54" layer="94">REV:</text>
<text x="1.27" y="19.05" size="2.54" layer="94">TITLE:</text>
<text x="1.27" y="11.43" size="2.54" layer="94">Document Number:</text>
<text x="17.78" y="19.05" size="2.54" layer="94">&gt;DRAWING_NAME</text>
</symbol>
</symbols>
<devicesets>
<deviceset name="DINA3_L" prefix="FRAME" uservalue="yes">
<description>&lt;b&gt;FRAME&lt;/b&gt;&lt;p&gt;
DIN A3, landscape with extra doc field</description>
<gates>
<gate name="G$1" symbol="DINA3_L" x="0" y="0"/>
<gate name="G$2" symbol="DOCFIELD" x="287.02" y="0" addlevel="must"/>
</gates>
<devices>
<device name="">
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
</devicesets>
</library>
<library name="g6k">
<description>&lt;b&gt;Omron G6K Relays&lt;/b&gt;&lt;br&gt;
&lt;br&gt;
Version 1.0&lt;br&gt;
&amp;copy; 2026 Samuel Lourenço</description>
<packages>
<package name="G6K-2P-Y">
<description>&lt;b&gt;G6K Relay&lt;/b&gt; - G6K(U)-2P-Y Package&lt;br&gt;
&lt;br&gt;
Source: &lt;a href="https://omronfs.omron.com/en_US/ecb/products/pdf/en-g6k.pdf"&gt;https://omronfs.omron.com/en_US/ecb/products/pdf/en-g6k.pdf&lt;/a&gt;</description>
<pad name="1" x="-3.8" y="-2.54" drill="0.85" shape="long" rot="R90"/>
<pad name="2" x="-0.6" y="-2.54" drill="0.85" shape="long" rot="R90"/>
<pad name="3" x="1.6" y="-2.54" drill="0.85" shape="long" rot="R90"/>
<pad name="4" x="3.8" y="-2.54" drill="0.85" shape="long" rot="R90"/>
<pad name="5" x="3.8" y="2.54" drill="0.85" shape="long" rot="R90"/>
<pad name="6" x="1.6" y="2.54" drill="0.85" shape="long" rot="R90"/>
<pad name="7" x="-0.6" y="2.54" drill="0.85" shape="long" rot="R90"/>
<pad name="8" x="-3.8" y="2.54" drill="0.85" shape="long" rot="R90"/>
<wire x1="-5" y1="-3.25" x2="-5" y2="3.25" width="0.1524" layer="21"/>
<wire x1="-5" y1="3.25" x2="-4.66" y2="3.25" width="0.1524" layer="21"/>
<wire x1="-2.94" y1="3.25" x2="-1.46" y2="3.25" width="0.1524" layer="21"/>
<wire x1="0.26" y1="3.25" x2="0.74" y2="3.25" width="0.1524" layer="21"/>
<wire x1="2.46" y1="3.25" x2="2.94" y2="3.25" width="0.1524" layer="21"/>
<wire x1="4.66" y1="3.25" x2="5" y2="3.25" width="0.1524" layer="21"/>
<wire x1="5" y1="3.25" x2="5" y2="-3.25" width="0.1524" layer="21"/>
<wire x1="5" y1="-3.25" x2="4.66" y2="-3.25" width="0.1524" layer="21"/>
<wire x1="2.46" y1="-3.25" x2="2.94" y2="-3.25" width="0.1524" layer="21"/>
<wire x1="0.26" y1="-3.25" x2="0.74" y2="-3.25" width="0.1524" layer="21"/>
<wire x1="-2.94" y1="-3.25" x2="-1.46" y2="-3.25" width="0.1524" layer="21"/>
<wire x1="-4.66" y1="-3.25" x2="-5" y2="-3.25" width="0.1524" layer="21"/>
<wire x1="-4.66" y1="-3.25" x2="-2.94" y2="-3.25" width="0.1524" layer="51"/>
<wire x1="-1.46" y1="-3.25" x2="0.26" y2="-3.25" width="0.1524" layer="51"/>
<wire x1="0.74" y1="-3.25" x2="2.46" y2="-3.25" width="0.1524" layer="51"/>
<wire x1="2.94" y1="-3.25" x2="4.66" y2="-3.25" width="0.1524" layer="51"/>
<wire x1="2.94" y1="3.25" x2="4.66" y2="3.25" width="0.1524" layer="51"/>
<wire x1="0.74" y1="3.25" x2="2.46" y2="3.25" width="0.1524" layer="51"/>
<wire x1="-1.46" y1="3.25" x2="0.26" y2="3.25" width="0.1524" layer="51"/>
<wire x1="-4.66" y1="3.25" x2="-2.94" y2="3.25" width="0.1524" layer="51"/>
<text x="-4.445" y="4.445" size="1.27" layer="25">&gt;NAME</text>
<text x="-4.445" y="-5.715" size="1.27" layer="27">&gt;VALUE</text>
</package>
<package name="G6K-2F-Y">
<description>&lt;b&gt;G6K Relay&lt;/b&gt; - G6K(U)-2F-Y Package&lt;br&gt;
&lt;br&gt;
Source: &lt;a href="https://omronfs.omron.com/en_US/ecb/products/pdf/en-g6k.pdf"&gt;https://omronfs.omron.com/en_US/ecb/products/pdf/en-g6k.pdf&lt;/a&gt;</description>
<smd name="1" x="-3.8" y="-3.5" dx="0.8" dy="1.8" layer="1"/>
<smd name="2" x="-0.6" y="-3.5" dx="0.8" dy="1.8" layer="1"/>
<smd name="3" x="1.6" y="-3.5" dx="0.8" dy="1.8" layer="1"/>
<smd name="4" x="3.8" y="-3.5" dx="0.8" dy="1.8" layer="1"/>
<smd name="5" x="3.8" y="3.5" dx="0.8" dy="1.8" layer="1"/>
<smd name="6" x="1.6" y="3.5" dx="0.8" dy="1.8" layer="1"/>
<smd name="7" x="-0.6" y="3.5" dx="0.8" dy="1.8" layer="1"/>
<smd name="8" x="-3.8" y="3.5" dx="0.8" dy="1.8" layer="1"/>
<wire x1="-5" y1="-3.25" x2="-5" y2="3.25" width="0.1524" layer="21"/>
<wire x1="-5" y1="3.25" x2="-4.38" y2="3.25" width="0.1524" layer="21"/>
<wire x1="-3.22" y1="3.25" x2="-1.18" y2="3.25" width="0.1524" layer="21"/>
<wire x1="-0.02" y1="3.25" x2="1.02" y2="3.25" width="0.1524" layer="21"/>
<wire x1="2.18" y1="3.25" x2="3.22" y2="3.25" width="0.1524" layer="21"/>
<wire x1="4.38" y1="3.25" x2="5" y2="3.25" width="0.1524" layer="21"/>
<wire x1="5" y1="3.25" x2="5" y2="-3.25" width="0.1524" layer="21"/>
<wire x1="5" y1="-3.25" x2="4.38" y2="-3.25" width="0.1524" layer="21"/>
<wire x1="2.18" y1="-3.25" x2="3.22" y2="-3.25" width="0.1524" layer="21"/>
<wire x1="-0.02" y1="-3.25" x2="1.02" y2="-3.25" width="0.1524" layer="21"/>
<wire x1="-3.22" y1="-3.25" x2="-1.18" y2="-3.25" width="0.1524" layer="21"/>
<wire x1="-4.38" y1="-3.25" x2="-5" y2="-3.25" width="0.1524" layer="21"/>
<wire x1="-4.38" y1="-3.25" x2="-3.22" y2="-3.25" width="0.1524" layer="51"/>
<wire x1="-1.18" y1="-3.25" x2="-0.02" y2="-3.25" width="0.1524" layer="51"/>
<wire x1="1.02" y1="-3.25" x2="2.18" y2="-3.25" width="0.1524" layer="51"/>
<wire x1="3.22" y1="-3.25" x2="4.38" y2="-3.25" width="0.1524" layer="51"/>
<wire x1="3.22" y1="3.25" x2="4.38" y2="3.25" width="0.1524" layer="51"/>
<wire x1="1.02" y1="3.25" x2="2.18" y2="3.25" width="0.1524" layer="51"/>
<wire x1="-1.18" y1="3.25" x2="-0.02" y2="3.25" width="0.1524" layer="51"/>
<wire x1="-4.38" y1="3.25" x2="-3.22" y2="3.25" width="0.1524" layer="51"/>
<text x="-4.445" y="5.08" size="1.27" layer="25">&gt;NAME</text>
<text x="-4.445" y="-6.35" size="1.27" layer="27">&gt;VALUE</text>
</package>
<package name="G6K-2G-Y">
<description>&lt;b&gt;G6K Relay&lt;/b&gt; - G6K(U)-2G-Y Package&lt;br&gt;
&lt;br&gt;
Source: &lt;a href="https://omronfs.omron.com/en_US/ecb/products/pdf/en-g6k.pdf"&gt;https://omronfs.omron.com/en_US/ecb/products/pdf/en-g6k.pdf&lt;/a&gt;</description>
<smd name="1" x="-3.8" y="-2.85" dx="0.8" dy="1.8" layer="1"/>
<smd name="2" x="-0.6" y="-2.85" dx="0.8" dy="1.8" layer="1"/>
<smd name="3" x="1.6" y="-2.85" dx="0.8" dy="1.8" layer="1"/>
<smd name="4" x="3.8" y="-2.85" dx="0.8" dy="1.8" layer="1"/>
<smd name="5" x="3.8" y="2.85" dx="0.8" dy="1.8" layer="1"/>
<smd name="6" x="1.6" y="2.85" dx="0.8" dy="1.8" layer="1"/>
<smd name="7" x="-0.6" y="2.85" dx="0.8" dy="1.8" layer="1"/>
<smd name="8" x="-3.8" y="2.85" dx="0.8" dy="1.8" layer="1"/>
<wire x1="-5" y1="-3.25" x2="-5" y2="3.25" width="0.1524" layer="21"/>
<wire x1="-5" y1="3.25" x2="-4.38" y2="3.25" width="0.1524" layer="21"/>
<wire x1="-3.22" y1="3.25" x2="-1.18" y2="3.25" width="0.1524" layer="21"/>
<wire x1="-0.02" y1="3.25" x2="1.02" y2="3.25" width="0.1524" layer="21"/>
<wire x1="2.18" y1="3.25" x2="3.22" y2="3.25" width="0.1524" layer="21"/>
<wire x1="4.38" y1="3.25" x2="5" y2="3.25" width="0.1524" layer="21"/>
<wire x1="5" y1="3.25" x2="5" y2="-3.25" width="0.1524" layer="21"/>
<wire x1="5" y1="-3.25" x2="4.38" y2="-3.25" width="0.1524" layer="21"/>
<wire x1="2.18" y1="-3.25" x2="3.22" y2="-3.25" width="0.1524" layer="21"/>
<wire x1="-0.02" y1="-3.25" x2="1.02" y2="-3.25" width="0.1524" layer="21"/>
<wire x1="-3.22" y1="-3.25" x2="-1.18" y2="-3.25" width="0.1524" layer="21"/>
<wire x1="-4.38" y1="-3.25" x2="-5" y2="-3.25" width="0.1524" layer="21"/>
<wire x1="-4.38" y1="-3.25" x2="-3.22" y2="-3.25" width="0.1524" layer="51"/>
<wire x1="-1.18" y1="-3.25" x2="-0.02" y2="-3.25" width="0.1524" layer="51"/>
<wire x1="1.02" y1="-3.25" x2="2.18" y2="-3.25" width="0.1524" layer="51"/>
<wire x1="3.22" y1="-3.25" x2="4.38" y2="-3.25" width="0.1524" layer="51"/>
<wire x1="3.22" y1="3.25" x2="4.38" y2="3.25" width="0.1524" layer="51"/>
<wire x1="1.02" y1="3.25" x2="2.18" y2="3.25" width="0.1524" layer="51"/>
<wire x1="-1.18" y1="3.25" x2="-0.02" y2="3.25" width="0.1524" layer="51"/>
<wire x1="-4.38" y1="3.25" x2="-3.22" y2="3.25" width="0.1524" layer="51"/>
<text x="-4.445" y="4.445" size="1.27" layer="25">&gt;NAME</text>
<text x="-4.445" y="-5.715" size="1.27" layer="27">&gt;VALUE</text>
</package>
<package name="G6K-2F">
<description>&lt;b&gt;G6K Relay&lt;/b&gt; - G6K-2F Package&lt;br&gt;
&lt;br&gt;
Source: &lt;a href="https://omronfs.omron.com/en_US/ecb/products/pdf/en-g6k.pdf"&gt;https://omronfs.omron.com/en_US/ecb/products/pdf/en-g6k.pdf&lt;/a&gt;</description>
<smd name="1" x="-3.81" y="-3.5" dx="0.8" dy="1.8" layer="1"/>
<smd name="2" x="-1.27" y="-3.5" dx="0.8" dy="1.8" layer="1"/>
<smd name="3" x="1.27" y="-3.5" dx="0.8" dy="1.8" layer="1"/>
<smd name="4" x="3.81" y="-3.5" dx="0.8" dy="1.8" layer="1"/>
<smd name="5" x="3.81" y="3.5" dx="0.8" dy="1.8" layer="1"/>
<smd name="6" x="1.27" y="3.5" dx="0.8" dy="1.8" layer="1"/>
<smd name="7" x="-1.27" y="3.5" dx="0.8" dy="1.8" layer="1"/>
<smd name="8" x="-3.81" y="3.5" dx="0.8" dy="1.8" layer="1"/>
<wire x1="-5" y1="-3.25" x2="-5" y2="3.25" width="0.1524" layer="21"/>
<wire x1="-5" y1="3.25" x2="-4.39" y2="3.25" width="0.1524" layer="21"/>
<wire x1="-3.23" y1="3.25" x2="-1.85" y2="3.25" width="0.1524" layer="21"/>
<wire x1="-0.69" y1="3.25" x2="0.69" y2="3.25" width="0.1524" layer="21"/>
<wire x1="1.85" y1="3.25" x2="3.23" y2="3.25" width="0.1524" layer="21"/>
<wire x1="4.39" y1="3.25" x2="5" y2="3.25" width="0.1524" layer="21"/>
<wire x1="5" y1="3.25" x2="5" y2="-3.25" width="0.1524" layer="21"/>
<wire x1="5" y1="-3.25" x2="4.39" y2="-3.25" width="0.1524" layer="21"/>
<wire x1="1.85" y1="-3.25" x2="3.23" y2="-3.25" width="0.1524" layer="21"/>
<wire x1="-0.69" y1="-3.25" x2="0.69" y2="-3.25" width="0.1524" layer="21"/>
<wire x1="-3.23" y1="-3.25" x2="-1.85" y2="-3.25" width="0.1524" layer="21"/>
<wire x1="-4.39" y1="-3.25" x2="-5" y2="-3.25" width="0.1524" layer="21"/>
<rectangle x1="-5" y1="-3.25" x2="-4.32" y2="-2.25" layer="21"/>
<wire x1="-4.39" y1="-3.25" x2="-3.23" y2="-3.25" width="0.1524" layer="51"/>
<wire x1="-1.85" y1="-3.25" x2="-0.69" y2="-3.25" width="0.1524" layer="51"/>
<wire x1="0.69" y1="-3.25" x2="1.85" y2="-3.25" width="0.1524" layer="51"/>
<wire x1="3.23" y1="-3.25" x2="4.39" y2="-3.25" width="0.1524" layer="51"/>
<wire x1="3.23" y1="3.25" x2="4.39" y2="3.25" width="0.1524" layer="51"/>
<wire x1="0.69" y1="3.25" x2="1.85" y2="3.25" width="0.1524" layer="51"/>
<wire x1="-1.85" y1="3.25" x2="-0.69" y2="3.25" width="0.1524" layer="51"/>
<wire x1="-4.39" y1="3.25" x2="-3.23" y2="3.25" width="0.1524" layer="51"/>
<text x="-4.445" y="5.08" size="1.27" layer="25">&gt;NAME</text>
<text x="-4.445" y="-6.35" size="1.27" layer="27">&gt;VALUE</text>
</package>
<package name="G6K-2G">
<description>&lt;b&gt;G6K Relay&lt;/b&gt; - G6K-2G Package&lt;br&gt;
&lt;br&gt;
Source: &lt;a href="https://omronfs.omron.com/en_US/ecb/products/pdf/en-g6k.pdf"&gt;https://omronfs.omron.com/en_US/ecb/products/pdf/en-g6k.pdf&lt;/a&gt;</description>
<smd name="1" x="-3.81" y="-2.85" dx="0.8" dy="1.8" layer="1"/>
<smd name="2" x="-1.27" y="-2.85" dx="0.8" dy="1.8" layer="1"/>
<smd name="3" x="1.27" y="-2.85" dx="0.8" dy="1.8" layer="1"/>
<smd name="4" x="3.81" y="-2.85" dx="0.8" dy="1.8" layer="1"/>
<smd name="5" x="3.81" y="2.85" dx="0.8" dy="1.8" layer="1"/>
<smd name="6" x="1.27" y="2.85" dx="0.8" dy="1.8" layer="1"/>
<smd name="7" x="-1.27" y="2.85" dx="0.8" dy="1.8" layer="1"/>
<smd name="8" x="-3.81" y="2.85" dx="0.8" dy="1.8" layer="1"/>
<wire x1="-5" y1="-3.25" x2="-5" y2="3.25" width="0.1524" layer="21"/>
<wire x1="-5" y1="3.25" x2="-4.39" y2="3.25" width="0.1524" layer="21"/>
<wire x1="-3.23" y1="3.25" x2="-1.85" y2="3.25" width="0.1524" layer="21"/>
<wire x1="-0.69" y1="3.25" x2="0.69" y2="3.25" width="0.1524" layer="21"/>
<wire x1="1.85" y1="3.25" x2="3.23" y2="3.25" width="0.1524" layer="21"/>
<wire x1="4.39" y1="3.25" x2="5" y2="3.25" width="0.1524" layer="21"/>
<wire x1="5" y1="3.25" x2="5" y2="-3.25" width="0.1524" layer="21"/>
<wire x1="5" y1="-3.25" x2="4.39" y2="-3.25" width="0.1524" layer="21"/>
<wire x1="1.85" y1="-3.25" x2="3.23" y2="-3.25" width="0.1524" layer="21"/>
<wire x1="-0.69" y1="-3.25" x2="0.69" y2="-3.25" width="0.1524" layer="21"/>
<wire x1="-3.23" y1="-3.25" x2="-1.85" y2="-3.25" width="0.1524" layer="21"/>
<wire x1="-4.39" y1="-3.25" x2="-5" y2="-3.25" width="0.1524" layer="21"/>
<rectangle x1="-5" y1="-3.25" x2="-4.32" y2="-2.25" layer="21"/>
<wire x1="-4.39" y1="-3.25" x2="-3.23" y2="-3.25" width="0.1524" layer="51"/>
<wire x1="-1.85" y1="-3.25" x2="-0.69" y2="-3.25" width="0.1524" layer="51"/>
<wire x1="0.69" y1="-3.25" x2="1.85" y2="-3.25" width="0.1524" layer="51"/>
<wire x1="3.23" y1="-3.25" x2="4.39" y2="-3.25" width="0.1524" layer="51"/>
<wire x1="3.23" y1="3.25" x2="4.39" y2="3.25" width="0.1524" layer="51"/>
<wire x1="0.69" y1="3.25" x2="1.85" y2="3.25" width="0.1524" layer="51"/>
<wire x1="-1.85" y1="3.25" x2="-0.69" y2="3.25" width="0.1524" layer="51"/>
<wire x1="-4.39" y1="3.25" x2="-3.23" y2="3.25" width="0.1524" layer="51"/>
<text x="-4.445" y="4.445" size="1.27" layer="25">&gt;NAME</text>
<text x="-4.445" y="-5.715" size="1.27" layer="27">&gt;VALUE</text>
</package>
<package name="G6K-2P">
<description>&lt;b&gt;G6K Relay&lt;/b&gt; - G6K-2P Package&lt;br&gt;
&lt;br&gt;
Source: &lt;a href="https://omronfs.omron.com/en_US/ecb/products/pdf/en-g6k.pdf"&gt;https://omronfs.omron.com/en_US/ecb/products/pdf/en-g6k.pdf&lt;/a&gt;</description>
<pad name="1" x="-3.81" y="-2.54" drill="0.85" shape="long" rot="R90"/>
<pad name="2" x="-1.27" y="-2.54" drill="0.85" shape="long" rot="R90"/>
<pad name="3" x="1.27" y="-2.54" drill="0.85" shape="long" rot="R90"/>
<pad name="4" x="3.81" y="-2.54" drill="0.85" shape="long" rot="R90"/>
<pad name="5" x="3.81" y="2.54" drill="0.85" shape="long" rot="R90"/>
<pad name="6" x="1.27" y="2.54" drill="0.85" shape="long" rot="R90"/>
<pad name="7" x="-1.27" y="2.54" drill="0.85" shape="long" rot="R90"/>
<pad name="8" x="-3.81" y="2.54" drill="0.85" shape="long" rot="R90"/>
<wire x1="-5" y1="-3.25" x2="-5" y2="3.25" width="0.1524" layer="21"/>
<wire x1="-5" y1="3.25" x2="-4.67" y2="3.25" width="0.1524" layer="21"/>
<wire x1="-2.95" y1="3.25" x2="-2.13" y2="3.25" width="0.1524" layer="21"/>
<wire x1="-0.41" y1="3.25" x2="0.41" y2="3.25" width="0.1524" layer="21"/>
<wire x1="2.13" y1="3.25" x2="2.95" y2="3.25" width="0.1524" layer="21"/>
<wire x1="4.67" y1="3.25" x2="5" y2="3.25" width="0.1524" layer="21"/>
<wire x1="5" y1="3.25" x2="5" y2="-3.25" width="0.1524" layer="21"/>
<wire x1="5" y1="-3.25" x2="4.67" y2="-3.25" width="0.1524" layer="21"/>
<wire x1="2.13" y1="-3.25" x2="2.95" y2="-3.25" width="0.1524" layer="21"/>
<wire x1="-0.41" y1="-3.25" x2="0.41" y2="-3.25" width="0.1524" layer="21"/>
<wire x1="-2.95" y1="-3.25" x2="-2.13" y2="-3.25" width="0.1524" layer="21"/>
<wire x1="-4.67" y1="-3.25" x2="-5" y2="-3.25" width="0.1524" layer="21"/>
<rectangle x1="-5" y1="-3.25" x2="-4.6" y2="-2.25" layer="21"/>
<wire x1="-4.67" y1="-3.25" x2="-2.95" y2="-3.25" width="0.1524" layer="51"/>
<wire x1="-2.13" y1="-3.25" x2="-0.41" y2="-3.25" width="0.1524" layer="51"/>
<wire x1="0.41" y1="-3.25" x2="2.13" y2="-3.25" width="0.1524" layer="51"/>
<wire x1="2.95" y1="-3.25" x2="4.67" y2="-3.25" width="0.1524" layer="51"/>
<wire x1="2.95" y1="3.25" x2="4.67" y2="3.25" width="0.1524" layer="51"/>
<wire x1="0.41" y1="3.25" x2="2.13" y2="3.25" width="0.1524" layer="51"/>
<wire x1="-2.13" y1="3.25" x2="-0.41" y2="3.25" width="0.1524" layer="51"/>
<wire x1="-4.67" y1="3.25" x2="-2.95" y2="3.25" width="0.1524" layer="51"/>
<text x="-4.445" y="4.445" size="1.27" layer="25">&gt;NAME</text>
<text x="-4.445" y="-5.715" size="1.27" layer="27">&gt;VALUE</text>
</package>
</packages>
<symbols>
<symbol name="K+-">
<wire x1="-3.81" y1="-1.905" x2="-1.905" y2="-1.905" width="0.254" layer="94"/>
<wire x1="3.81" y1="-1.905" x2="3.81" y2="1.905" width="0.254" layer="94"/>
<wire x1="3.81" y1="1.905" x2="1.905" y2="1.905" width="0.254" layer="94"/>
<wire x1="-3.81" y1="1.905" x2="-3.81" y2="-1.905" width="0.254" layer="94"/>
<wire x1="0" y1="-2.54" x2="0" y2="-1.905" width="0.1524" layer="94"/>
<wire x1="0" y1="-1.905" x2="3.81" y2="-1.905" width="0.254" layer="94"/>
<wire x1="0" y1="2.54" x2="0" y2="1.905" width="0.1524" layer="94"/>
<wire x1="0" y1="1.905" x2="-3.81" y2="1.905" width="0.254" layer="94"/>
<wire x1="-1.905" y1="-1.905" x2="1.905" y2="1.905" width="0.1524" layer="94"/>
<wire x1="-1.905" y1="-1.905" x2="0" y2="-1.905" width="0.254" layer="94"/>
<wire x1="1.905" y1="1.905" x2="0" y2="1.905" width="0.254" layer="94"/>
<wire x1="-1.016" y1="2.667" x2="-0.508" y2="2.667" width="0.1524" layer="94"/>
<wire x1="-0.762" y1="2.921" x2="-0.762" y2="2.413" width="0.1524" layer="94"/>
<wire x1="-1.016" y1="-2.667" x2="-0.508" y2="-2.667" width="0.1524" layer="94"/>
<text x="1.27" y="2.921" size="1.778" layer="96">&gt;VALUE</text>
<text x="1.27" y="5.08" size="1.778" layer="95">&gt;PART</text>
<pin name="-" x="0" y="-5.08" visible="pad" length="short" direction="pas" rot="R90"/>
<pin name="+" x="0" y="5.08" visible="pad" length="short" direction="pas" rot="R270"/>
</symbol>
<symbol name="U">
<wire x1="3.175" y1="5.08" x2="1.905" y2="5.08" width="0.254" layer="94"/>
<wire x1="-3.175" y1="5.08" x2="-1.905" y2="5.08" width="0.254" layer="94"/>
<wire x1="0" y1="1.27" x2="2.54" y2="5.715" width="0.254" layer="94"/>
<wire x1="0" y1="1.27" x2="0" y2="0" width="0.254" layer="94"/>
<circle x="0" y="1.27" radius="0.127" width="0.4064" layer="94"/>
<text x="2.54" y="0" size="1.778" layer="95">&gt;PART</text>
<pin name="O" x="5.08" y="5.08" visible="pad" length="short" direction="pas" rot="R180"/>
<pin name="S" x="-5.08" y="5.08" visible="pad" length="short" direction="pas"/>
<pin name="P" x="0" y="-2.54" visible="pad" length="short" direction="pas" rot="R90"/>
</symbol>
</symbols>
<devicesets>
<deviceset name="G6K-?_*" prefix="K">
<description>&lt;b&gt;G6K Series&lt;/b&gt; - Surface Mount Relay with a Small Size and Low Profile for Space Saving on Circuit Board&lt;br&gt;
&lt;br&gt;
Source: &lt;a href="https://omronfs.omron.com/en_US/ecb/products/pdf/en-g6k.pdf"&gt;https://omronfs.omron.com/en_US/ecb/products/pdf/en-g6k.pdf&lt;/a&gt;</description>
<gates>
<gate name="G$1" symbol="K+-" x="0" y="0" addlevel="must"/>
<gate name="G$2" symbol="U" x="20.32" y="0" swaplevel="1"/>
<gate name="G$3" symbol="U" x="40.64" y="0" swaplevel="1"/>
</gates>
<devices>
<device name="2F" package="G6K-2F">
<connects>
<connect gate="G$1" pin="+" pad="1"/>
<connect gate="G$1" pin="-" pad="8"/>
<connect gate="G$2" pin="O" pad="2"/>
<connect gate="G$2" pin="P" pad="3"/>
<connect gate="G$2" pin="S" pad="4"/>
<connect gate="G$3" pin="O" pad="7"/>
<connect gate="G$3" pin="P" pad="6"/>
<connect gate="G$3" pin="S" pad="5"/>
</connects>
<technologies>
<technology name="DC12">
<attribute name="MF" value="Omron" constant="no"/>
<attribute name="MPN" value="G6K-2F DC12" constant="no"/>
<attribute name="OC_FARNELL" value="4446197" constant="no"/>
<attribute name="OC_NEWARK" value="34K3627" constant="no"/>
</technology>
<technology name="DC24">
<attribute name="MF" value="Omron" constant="no"/>
<attribute name="MPN" value="G6K-2F DC24" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="36K7467" constant="no"/>
</technology>
<technology name="DC3">
<attribute name="MF" value="Omron" constant="no"/>
<attribute name="MPN" value="G6K-2F DC3" constant="no"/>
<attribute name="OC_FARNELL" value="4446161" constant="no"/>
<attribute name="OC_NEWARK" value="14J0699" constant="no"/>
</technology>
<technology name="DC4.5">
<attribute name="MF" value="Omron" constant="no"/>
<attribute name="MPN" value="G6K-2F DC4.5" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="36M6983" constant="no"/>
</technology>
<technology name="DC5">
<attribute name="MF" value="Omron" constant="no"/>
<attribute name="MPN" value="G6K-2F DC5" constant="no"/>
<attribute name="OC_FARNELL" value="4446185" constant="no"/>
<attribute name="OC_NEWARK" value="14J0696" constant="no"/>
</technology>
</technologies>
</device>
<device name="2F-Y" package="G6K-2F-Y">
<connects>
<connect gate="G$1" pin="+" pad="1"/>
<connect gate="G$1" pin="-" pad="8"/>
<connect gate="G$2" pin="O" pad="2"/>
<connect gate="G$2" pin="P" pad="3"/>
<connect gate="G$2" pin="S" pad="4"/>
<connect gate="G$3" pin="O" pad="7"/>
<connect gate="G$3" pin="P" pad="6"/>
<connect gate="G$3" pin="S" pad="5"/>
</connects>
<technologies>
<technology name="DC12">
<attribute name="MF" value="Omron" constant="no"/>
<attribute name="MPN" value="G6K-2F-Y DC12" constant="no"/>
<attribute name="OC_FARNELL" value="4446240" constant="no"/>
<attribute name="OC_NEWARK" value="29AH3226" constant="no"/>
</technology>
<technology name="DC24">
<attribute name="MF" value="Omron" constant="no"/>
<attribute name="MPN" value="G6K-2F-Y DC24" constant="no"/>
<attribute name="OC_FARNELL" value="4446252" constant="no"/>
<attribute name="OC_NEWARK" value="unknown" constant="no"/>
</technology>
<technology name="DC3">
<attribute name="MF" value="Omron" constant="no"/>
<attribute name="MPN" value="G6K-2F-Y DC3" constant="no"/>
<attribute name="OC_FARNELL" value="4446215" constant="no"/>
<attribute name="OC_NEWARK" value="14J0694" constant="no"/>
</technology>
<technology name="DC4.5">
<attribute name="MF" value="Omron" constant="no"/>
<attribute name="MPN" value="G6K-2F-Y DC4.5" constant="no"/>
<attribute name="OC_FARNELL" value="3385082" constant="no"/>
<attribute name="OC_NEWARK" value="82AH7344" constant="no"/>
</technology>
<technology name="DC5">
<attribute name="MF" value="Omron" constant="no"/>
<attribute name="MPN" value="G6K-2F-Y DC5" constant="no"/>
<attribute name="OC_FARNELL" value="4446239" constant="no"/>
<attribute name="OC_NEWARK" value="14J0696" constant="no"/>
</technology>
</technologies>
</device>
<device name="2G" package="G6K-2G">
<connects>
<connect gate="G$1" pin="+" pad="1"/>
<connect gate="G$1" pin="-" pad="8"/>
<connect gate="G$2" pin="O" pad="2"/>
<connect gate="G$2" pin="P" pad="3"/>
<connect gate="G$2" pin="S" pad="4"/>
<connect gate="G$3" pin="O" pad="7"/>
<connect gate="G$3" pin="P" pad="6"/>
<connect gate="G$3" pin="S" pad="5"/>
</connects>
<technologies>
<technology name="DC12">
<attribute name="MF" value="Omron" constant="no"/>
<attribute name="MPN" value="G6K-2G DC12" constant="no"/>
<attribute name="OC_FARNELL" value="3385083" constant="no"/>
<attribute name="OC_NEWARK" value="93B9118" constant="no"/>
</technology>
<technology name="DC24">
<attribute name="MF" value="Omron" constant="no"/>
<attribute name="MPN" value="G6K-2G DC24" constant="no"/>
<attribute name="OC_FARNELL" value="1652591" constant="no"/>
<attribute name="OC_NEWARK" value="89C6460" constant="no"/>
</technology>
<technology name="DC3">
<attribute name="MF" value="Omron" constant="no"/>
<attribute name="MPN" value="G6K-2G DC3" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="89C6461" constant="no"/>
</technology>
<technology name="DC4.5">
<attribute name="MF" value="Omron" constant="no"/>
<attribute name="MPN" value="G6K-2G DC4.5" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="89C6462" constant="no"/>
</technology>
<technology name="DC5">
<attribute name="MF" value="Omron" constant="no"/>
<attribute name="MPN" value="G6K-2G DC5" constant="no"/>
<attribute name="OC_FARNELL" value="1652591" constant="no"/>
<attribute name="OC_NEWARK" value="36K7468" constant="no"/>
</technology>
</technologies>
</device>
<device name="2G-Y" package="G6K-2G-Y">
<connects>
<connect gate="G$1" pin="+" pad="1"/>
<connect gate="G$1" pin="-" pad="8"/>
<connect gate="G$2" pin="O" pad="2"/>
<connect gate="G$2" pin="P" pad="3"/>
<connect gate="G$2" pin="S" pad="4"/>
<connect gate="G$3" pin="O" pad="7"/>
<connect gate="G$3" pin="P" pad="6"/>
<connect gate="G$3" pin="S" pad="5"/>
</connects>
<technologies>
<technology name="DC12">
<attribute name="MF" value="Omron" constant="no"/>
<attribute name="MPN" value="G6K-2G-Y DC12" constant="no"/>
<attribute name="OC_FARNELL" value="2068193" constant="no"/>
<attribute name="OC_NEWARK" value="82T9377" constant="no"/>
</technology>
<technology name="DC24">
<attribute name="MF" value="Omron" constant="no"/>
<attribute name="MPN" value="G6K-2G-Y DC24" constant="no"/>
<attribute name="OC_FARNELL" value="2068194" constant="no"/>
<attribute name="OC_NEWARK" value="33AH8963" constant="no"/>
</technology>
<technology name="DC3">
<attribute name="MF" value="Omron" constant="no"/>
<attribute name="MPN" value="G6K-2G-Y DC3" constant="no"/>
<attribute name="OC_FARNELL" value="2068195" constant="no"/>
<attribute name="OC_NEWARK" value="82T9379" constant="no"/>
</technology>
<technology name="DC4.5">
<attribute name="MF" value="Omron" constant="no"/>
<attribute name="MPN" value="G6K-2G-Y DC4.5" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="unknown" constant="no"/>
</technology>
<technology name="DC5">
<attribute name="MF" value="Omron" constant="no"/>
<attribute name="MPN" value="G6K-2G-Y DC5" constant="no"/>
<attribute name="OC_FARNELL" value="1448186" constant="no"/>
<attribute name="OC_NEWARK" value="58M6910" constant="no"/>
</technology>
</technologies>
</device>
<device name="2P" package="G6K-2P">
<connects>
<connect gate="G$1" pin="+" pad="1"/>
<connect gate="G$1" pin="-" pad="8"/>
<connect gate="G$2" pin="O" pad="2"/>
<connect gate="G$2" pin="P" pad="3"/>
<connect gate="G$2" pin="S" pad="4"/>
<connect gate="G$3" pin="O" pad="7"/>
<connect gate="G$3" pin="P" pad="6"/>
<connect gate="G$3" pin="S" pad="5"/>
</connects>
<technologies>
<technology name="DC12">
<attribute name="MF" value="Omron" constant="no"/>
<attribute name="MPN" value="G6K-2P DC12" constant="no"/>
<attribute name="OC_FARNELL" value="4446094" constant="no"/>
<attribute name="OC_NEWARK" value="36K3242" constant="no"/>
</technology>
<technology name="DC24">
<attribute name="MF" value="Omron" constant="no"/>
<attribute name="MPN" value="G6K-2P DC24" constant="no"/>
<attribute name="OC_FARNELL" value="4446100" constant="no"/>
<attribute name="OC_NEWARK" value="36K7470" constant="no"/>
</technology>
<technology name="DC3">
<attribute name="MF" value="Omron" constant="no"/>
<attribute name="MPN" value="G6K-2P DC3" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="89C6482" constant="no"/>
</technology>
<technology name="DC4.5">
<attribute name="MF" value="Omron" constant="no"/>
<attribute name="MPN" value="G6K-2P DC4.5" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="89C6483" constant="no"/>
</technology>
<technology name="DC5">
<attribute name="MF" value="Omron" constant="no"/>
<attribute name="MPN" value="G6K-2P DC5" constant="no"/>
<attribute name="OC_FARNELL" value="4446082" constant="no"/>
<attribute name="OC_NEWARK" value="24M2506" constant="no"/>
</technology>
</technologies>
</device>
<device name="2P-Y" package="G6K-2P-Y">
<connects>
<connect gate="G$1" pin="+" pad="1"/>
<connect gate="G$1" pin="-" pad="8"/>
<connect gate="G$2" pin="O" pad="2"/>
<connect gate="G$2" pin="P" pad="3"/>
<connect gate="G$2" pin="S" pad="4"/>
<connect gate="G$3" pin="O" pad="7"/>
<connect gate="G$3" pin="P" pad="6"/>
<connect gate="G$3" pin="S" pad="5"/>
</connects>
<technologies>
<technology name="DC12">
<attribute name="MF" value="Omron" constant="no"/>
<attribute name="MPN" value="G6K-2P-Y DC12" constant="no"/>
<attribute name="OC_FARNELL" value="4446148" constant="no"/>
<attribute name="OC_NEWARK" value="82AH7364" constant="no"/>
</technology>
<technology name="DC24">
<attribute name="MF" value="Omron" constant="no"/>
<attribute name="MPN" value="G6K-2P-Y DC24" constant="no"/>
<attribute name="OC_FARNELL" value="4446150" constant="no"/>
<attribute name="OC_NEWARK" value="82AH7365" constant="no"/>
</technology>
<technology name="DC3">
<attribute name="MF" value="Omron" constant="no"/>
<attribute name="MPN" value="G6K-2P-Y DC3" constant="no"/>
<attribute name="OC_FARNELL" value="3385091" constant="no"/>
<attribute name="OC_NEWARK" value="36M7052" constant="no"/>
</technology>
<technology name="DC4.5">
<attribute name="MF" value="Omron" constant="no"/>
<attribute name="MPN" value="G6K-2P-Y DC4.5" constant="no"/>
<attribute name="OC_FARNELL" value="unknown" constant="no"/>
<attribute name="OC_NEWARK" value="36M7053" constant="no"/>
</technology>
<technology name="DC5">
<attribute name="MF" value="Omron" constant="no"/>
<attribute name="MPN" value="G6K-2P-Y DC5" constant="no"/>
<attribute name="OC_FARNELL" value="4446136" constant="no"/>
<attribute name="OC_NEWARK" value="14J0706" constant="no"/>
</technology>
</technologies>
</device>
</devices>
</deviceset>
</devicesets>
</library>
</libraries>
<attributes>
</attributes>
<variantdefs>
</variantdefs>
<classes>
<class number="0" name="default" width="0" drill="0">
</class>
</classes>
<parts>
<part name="K1" library="g6k" deviceset="G6K-?_*" device="2P-Y" technology="DC5"/>
<part name="D1" library="mmsd4148" deviceset="MMSD4148" device=""/>
<part name="Q1" library="bss138" deviceset="BSS138" device=""/>
<part name="SUPPLY1" library="supply2" deviceset="GND" device=""/>
<part name="R1" library="resistor" deviceset="R-EU_" device="R0805" value="4,7K"/>
<part name="SUPPLY4" library="supply2" deviceset="GND" device=""/>
<part name="D2" library="mmsd4148" deviceset="MMSD4148" device=""/>
<part name="Q2" library="fdn327n" deviceset="FDN327N" device=""/>
<part name="J8" library="pin-headers" deviceset="PINHDR-3X1P*" device="90"/>
<part name="SUPPLY5" library="supply2" deviceset="+5V" device=""/>
<part name="SUPPLY6" library="supply2" deviceset="+5V" device=""/>
<part name="SUPPLY7" library="supply2" deviceset="GND" device=""/>
<part name="SUPPLY8" library="supply2" deviceset="+5V" device=""/>
<part name="SUPPLY9" library="supply2" deviceset="GND" device=""/>
<part name="C1" library="resistor" deviceset="C-EU" device="C0805" value="1u"/>
<part name="SUPPLY10" library="supply2" deviceset="GND" device=""/>
<part name="J7" library="pin-headers" deviceset="PINHDR-5X2P*" device=""/>
<part name="SUPPLY2" library="supply2" deviceset="GND" device=""/>
<part name="J3" library="amphenol-132136" deviceset="132136" device=""/>
<part name="J4" library="amphenol-132136" deviceset="132136" device=""/>
<part name="J5" library="amphenol-132136" deviceset="132136" device=""/>
<part name="SUPPLY3" library="supply2" deviceset="GND" device=""/>
<part name="J2" library="zx62d-b-5pa8" deviceset="ZX62D-B-5PA8" device=""/>
<part name="SUPPLY11" library="supply2" deviceset="GND" device=""/>
<part name="SUPPLY12" library="supply2" deviceset="+5V" device=""/>
<part name="F1" library="polyfuse-smd" deviceset="?" device="1210L" technology="075/24" value="1210L075/24"/>
<part name="C3" library="resistor" deviceset="C-EU" device="C0805" value="1u"/>
<part name="J6" library="pjran1x1uxxx" deviceset="PJRAN1X1U*X" device="" technology="01AU"/>
<part name="SUPPLY13" library="supply2" deviceset="GND" device=""/>
<part name="D3" library="mmsd4148" deviceset="MMSD4148" device=""/>
<part name="Q3" library="fdn327n" deviceset="FDN327N" device=""/>
<part name="R3" library="resistor" deviceset="R-EU_" device="R0805" value="100"/>
<part name="R4" library="resistor" deviceset="R-EU_" device="R0805" value="100"/>
<part name="R5" library="resistor" deviceset="R-EU_" device="R0805" value="100"/>
<part name="R6" library="resistor" deviceset="R-EU_" device="R0805" value="100"/>
<part name="SUPPLY14" library="supply2" deviceset="GND" device=""/>
<part name="R7" library="resistor" deviceset="R-EU_" device="R0805" value="2,2K"/>
<part name="R8" library="resistor" deviceset="R-EU_" device="R0805" value="2,2K"/>
<part name="R9" library="resistor" deviceset="R-EU_" device="R0805" value="2,2K"/>
<part name="R10" library="resistor" deviceset="R-EU_" device="R0805" value="2,2K"/>
<part name="C5" library="resistor" deviceset="C-EU" device="C0805" value="1u"/>
<part name="C6" library="resistor" deviceset="C-EU" device="C0805" value="1u"/>
<part name="C7" library="resistor" deviceset="C-EU" device="C0805" value="1u"/>
<part name="C8" library="resistor" deviceset="C-EU" device="C0805" value="1u"/>
<part name="SUPPLY15" library="supply-add-radioberry-relay" deviceset="+3V3" device=""/>
<part name="SUPPLY16" library="supply-add-radioberry-relay" deviceset="+3V3" device=""/>
<part name="J1" library="pin-sockets" deviceset="PINSKT-10X2P*" device=""/>
<part name="C2" library="resistor" deviceset="C-EU" device="C0805" value="100n"/>
<part name="C4" library="resistor" deviceset="C-EU" device="C0805" value="100n"/>
<part name="R2" library="resistor" deviceset="R-EU_" device="R0805" value="1M"/>
<part name="SUPPLY18" library="supply-add-radioberry-relay" deviceset="CHA" device=""/>
<part name="R11" library="resistor" deviceset="R-EU_" device="R0805" value="4,7K"/>
<part name="FRAME1" library="frames" deviceset="DINA3_L" device=""/>
</parts>
<sheets>
<sheet>
<plain>
<text x="288.29" y="31.75" size="2.54" layer="94">Relé RX/TX para o Radioberry</text>
<text x="288.29" y="27.94" size="2.54" layer="94">Samuel Lourenço</text>
<text x="386.08" y="11.43" size="2.54" layer="94">A</text>
<wire x1="99.06" y1="233.68" x2="210.82" y2="233.68" width="0.1524" layer="97" style="shortdash"/>
<wire x1="210.82" y1="233.68" x2="210.82" y2="177.8" width="0.1524" layer="97" style="shortdash"/>
<wire x1="210.82" y1="177.8" x2="99.06" y2="177.8" width="0.1524" layer="97" style="shortdash"/>
<wire x1="99.06" y1="177.8" x2="99.06" y2="233.68" width="0.1524" layer="97" style="shortdash"/>
<wire x1="215.9" y1="177.8" x2="215.9" y2="233.68" width="0.1524" layer="97" style="shortdash"/>
<wire x1="215.9" y1="233.68" x2="289.56" y2="233.68" width="0.1524" layer="97" style="shortdash"/>
<wire x1="289.56" y1="233.68" x2="289.56" y2="177.8" width="0.1524" layer="97" style="shortdash"/>
<wire x1="289.56" y1="177.8" x2="215.9" y2="177.8" width="0.1524" layer="97" style="shortdash"/>
<wire x1="99.06" y1="114.3" x2="99.06" y2="172.72" width="0.1524" layer="97" style="shortdash"/>
<wire x1="99.06" y1="172.72" x2="198.12" y2="172.72" width="0.1524" layer="97" style="shortdash"/>
<wire x1="198.12" y1="172.72" x2="198.12" y2="114.3" width="0.1524" layer="97" style="shortdash"/>
<wire x1="198.12" y1="114.3" x2="99.06" y2="114.3" width="0.1524" layer="97" style="shortdash"/>
<wire x1="203.2" y1="114.3" x2="203.2" y2="172.72" width="0.1524" layer="97" style="shortdash"/>
<wire x1="203.2" y1="172.72" x2="289.56" y2="172.72" width="0.1524" layer="97" style="shortdash"/>
<wire x1="289.56" y1="172.72" x2="289.56" y2="114.3" width="0.1524" layer="97" style="shortdash"/>
<wire x1="289.56" y1="114.3" x2="203.2" y2="114.3" width="0.1524" layer="97" style="shortdash"/>
<wire x1="99.06" y1="30.48" x2="99.06" y2="109.22" width="0.1524" layer="97" style="shortdash"/>
<wire x1="99.06" y1="109.22" x2="243.84" y2="109.22" width="0.1524" layer="97" style="shortdash"/>
<wire x1="243.84" y1="109.22" x2="243.84" y2="30.48" width="0.1524" layer="97" style="shortdash"/>
<wire x1="243.84" y1="30.48" x2="99.06" y2="30.48" width="0.1524" layer="97" style="shortdash"/>
<wire x1="248.92" y1="73.66" x2="248.92" y2="109.22" width="0.1524" layer="97" style="shortdash"/>
<wire x1="248.92" y1="109.22" x2="289.56" y2="109.22" width="0.1524" layer="97" style="shortdash"/>
<wire x1="289.56" y1="109.22" x2="289.56" y2="73.66" width="0.1524" layer="97" style="shortdash"/>
<wire x1="289.56" y1="73.66" x2="248.92" y2="73.66" width="0.1524" layer="97" style="shortdash"/>
<text x="100.33" y="229.87" size="2.54" layer="97" font="vector">Conector para o Radioberry e alimentaçao</text>
<text x="100.33" y="168.91" size="2.54" layer="97" font="vector">Relé e conectores RF</text>
<text x="217.17" y="229.87" size="2.54" layer="97" font="vector">Alimentaçao auxiliar USB</text>
<text x="204.47" y="168.91" size="2.54" layer="97" font="vector">Controlo para amplificador</text>
<text x="100.33" y="105.41" size="2.54" layer="97" font="vector">Conector para sinais de comando</text>
<text x="250.19" y="105.41" size="2.54" layer="97" font="vector">Conector auxiliar</text>
<text x="204.47" y="165.1" size="2.54" layer="97" font="vector">externo</text>
</plain>
<instances>
<instance part="K1" gate="G$1" x="121.92" y="147.32" smashed="yes">
<attribute name="VALUE" x="128.27" y="140.97" size="1.778" layer="96" rot="R90"/>
<attribute name="PART" x="125.73" y="140.97" size="1.778" layer="95" rot="R90"/>
</instance>
<instance part="K1" gate="G$2" x="157.48" y="144.78"/>
<instance part="D1" gate="G$1" x="111.76" y="147.32" smashed="yes" rot="R90">
<attribute name="NAME" x="109.728" y="144.78" size="1.778" layer="95" rot="R90"/>
<attribute name="VALUE" x="115.57" y="140.97" size="1.778" layer="96" rot="R90"/>
</instance>
<instance part="Q1" gate="G$1" x="119.38" y="132.08"/>
<instance part="SUPPLY1" gate="GND" x="121.92" y="121.92"/>
<instance part="R1" gate="G$1" x="182.88" y="200.66" rot="R90"/>
<instance part="SUPPLY4" gate="GND" x="231.14" y="121.92"/>
<instance part="D2" gate="G$1" x="241.3" y="134.62" smashed="yes" rot="R90">
<attribute name="NAME" x="239.268" y="132.08" size="1.778" layer="95" rot="R90"/>
<attribute name="VALUE" x="245.11" y="128.27" size="1.778" layer="96" rot="R90"/>
</instance>
<instance part="Q2" gate="G$1" x="228.6" y="134.62" smashed="yes">
<attribute name="VALUE" x="215.9" y="134.62" size="1.778" layer="96"/>
<attribute name="NAME" x="215.9" y="137.16" size="1.778" layer="95"/>
</instance>
<instance part="J8" gate="G$1" x="273.05" y="88.9"/>
<instance part="SUPPLY5" gate="+5V" x="121.92" y="160.02"/>
<instance part="SUPPLY6" gate="+5V" x="262.89" y="96.52"/>
<instance part="SUPPLY7" gate="GND" x="265.43" y="81.28"/>
<instance part="SUPPLY8" gate="+5V" x="127" y="220.98"/>
<instance part="SUPPLY9" gate="GND" x="127" y="185.42"/>
<instance part="C1" gate="G$1" x="127" y="201.93"/>
<instance part="SUPPLY10" gate="GND" x="182.88" y="185.42"/>
<instance part="J7" gate="G$1" x="120.65" y="66.04"/>
<instance part="SUPPLY2" gate="GND" x="107.95" y="55.88"/>
<instance part="J3" gate="G$1" x="142.24" y="149.86" smashed="yes">
<attribute name="VALUE" x="135.89" y="144.78" size="1.778" layer="96"/>
<attribute name="NAME" x="139.7" y="153.162" size="1.778" layer="95"/>
</instance>
<instance part="J4" gate="G$1" x="182.88" y="149.86" smashed="yes" rot="MR0">
<attribute name="VALUE" x="180.34" y="144.78" size="1.778" layer="96"/>
<attribute name="NAME" x="182.88" y="153.162" size="1.778" layer="95"/>
</instance>
<instance part="J5" gate="G$1" x="182.88" y="134.62" smashed="yes" rot="MR0">
<attribute name="VALUE" x="180.34" y="129.54" size="1.778" layer="96"/>
<attribute name="NAME" x="182.88" y="137.922" size="1.778" layer="95"/>
</instance>
<instance part="SUPPLY3" gate="GND" x="177.8" y="121.92"/>
<instance part="J2" gate="G$1" x="233.68" y="210.82" rot="MR0"/>
<instance part="SUPPLY11" gate="GND" x="276.86" y="185.42"/>
<instance part="SUPPLY12" gate="+5V" x="276.86" y="220.98"/>
<instance part="F1" gate="G$1" x="256.54" y="215.9" smashed="yes">
<attribute name="NAME" x="252.73" y="218.44" size="1.778" layer="95"/>
<attribute name="VALUE" x="252.73" y="211.582" size="1.778" layer="96"/>
</instance>
<instance part="C3" gate="G$1" x="276.86" y="204.47"/>
<instance part="J6" gate="G$1" x="259.08" y="134.62" smashed="yes" rot="MR0">
<attribute name="NAME" x="259.08" y="137.922" size="1.778" layer="95"/>
<attribute name="VALUE" x="254" y="129.54" size="1.778" layer="96"/>
</instance>
<instance part="SUPPLY13" gate="GND" x="143.51" y="38.1"/>
<instance part="D3" gate="G$1" x="133.35" y="52.07" smashed="yes" rot="R90">
<attribute name="NAME" x="131.318" y="49.53" size="1.778" layer="95" rot="R90"/>
<attribute name="VALUE" x="137.16" y="46.99" size="1.778" layer="96" rot="R90"/>
</instance>
<instance part="Q3" gate="G$1" x="146.05" y="50.8" smashed="yes" rot="MR0">
<attribute name="VALUE" x="147.32" y="49.53" size="1.778" layer="96"/>
<attribute name="NAME" x="147.32" y="52.07" size="1.778" layer="95"/>
</instance>
<instance part="R3" gate="G$1" x="153.67" y="91.44"/>
<instance part="R4" gate="G$1" x="153.67" y="81.28"/>
<instance part="R5" gate="G$1" x="153.67" y="71.12"/>
<instance part="R6" gate="G$1" x="153.67" y="60.96"/>
<instance part="SUPPLY14" gate="GND" x="191.77" y="38.1"/>
<instance part="R7" gate="G$1" x="176.53" y="80.01" rot="R90"/>
<instance part="R8" gate="G$1" x="186.69" y="80.01" rot="R90"/>
<instance part="R9" gate="G$1" x="196.85" y="80.01" rot="R90"/>
<instance part="R10" gate="G$1" x="207.01" y="80.01" rot="R90"/>
<instance part="C5" gate="G$1" x="176.53" y="52.07"/>
<instance part="C6" gate="G$1" x="186.69" y="52.07"/>
<instance part="C7" gate="G$1" x="196.85" y="52.07"/>
<instance part="C8" gate="G$1" x="207.01" y="52.07"/>
<instance part="SUPPLY15" gate="+3V3" x="191.77" y="96.52"/>
<instance part="SUPPLY16" gate="+3V3" x="172.72" y="220.98"/>
<instance part="J1" gate="G$1" x="149.86" y="203.2"/>
<instance part="C2" gate="G$1" x="172.72" y="201.93" smashed="yes">
<attribute name="NAME" x="169.926" y="199.39" size="1.778" layer="95" rot="R90"/>
<attribute name="VALUE" x="177.292" y="198.12" size="1.778" layer="96" rot="R90"/>
</instance>
<instance part="J2" gate="S" x="228.6" y="200.66" rot="MR0"/>
<instance part="C4" gate="G$1" x="246.38" y="199.39" smashed="yes">
<attribute name="NAME" x="243.586" y="196.85" size="1.778" layer="95" rot="R90"/>
<attribute name="VALUE" x="250.952" y="195.58" size="1.778" layer="96" rot="R90"/>
</instance>
<instance part="R2" gate="G$1" x="256.54" y="198.12" rot="R90"/>
<instance part="SUPPLY18" gate="CHA" x="236.22" y="185.42"/>
<instance part="R11" gate="G$1" x="217.17" y="50.8" rot="R90"/>
<instance part="FRAME1" gate="G$1" x="0" y="0"/>
<instance part="FRAME1" gate="G$2" x="287.02" y="0"/>
<instance part="K1" gate="G$3" x="167.64" y="154.94"/>
</instances>
<busses>
</busses>
<nets>
<net name="K1" class="0">
<segment>
<pinref part="Q1" gate="G$1" pin="D"/>
<pinref part="K1" gate="G$1" pin="-"/>
<wire x1="121.92" y1="137.16" x2="121.92" y2="139.7" width="0.1524" layer="91"/>
<pinref part="D1" gate="G$1" pin="A"/>
<wire x1="121.92" y1="139.7" x2="121.92" y2="142.24" width="0.1524" layer="91"/>
<wire x1="121.92" y1="139.7" x2="111.76" y2="139.7" width="0.1524" layer="91"/>
<wire x1="111.76" y1="139.7" x2="111.76" y2="144.78" width="0.1524" layer="91"/>
<junction x="121.92" y="139.7"/>
</segment>
</net>
<net name="GND" class="0">
<segment>
<pinref part="SUPPLY1" gate="GND" pin="GND"/>
<pinref part="Q1" gate="G$1" pin="S"/>
<wire x1="121.92" y1="124.46" x2="121.92" y2="127" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="SUPPLY4" gate="GND" pin="GND"/>
<wire x1="231.14" y1="129.54" x2="231.14" y2="127" width="0.1524" layer="91"/>
<pinref part="D2" gate="G$1" pin="A"/>
<wire x1="231.14" y1="127" x2="231.14" y2="124.46" width="0.1524" layer="91"/>
<wire x1="231.14" y1="127" x2="241.3" y2="127" width="0.1524" layer="91"/>
<wire x1="241.3" y1="127" x2="241.3" y2="132.08" width="0.1524" layer="91"/>
<junction x="231.14" y="127"/>
<pinref part="Q2" gate="G$1" pin="S"/>
<wire x1="254" y1="132.08" x2="251.46" y2="132.08" width="0.1524" layer="91"/>
<wire x1="251.46" y1="132.08" x2="251.46" y2="127" width="0.1524" layer="91"/>
<wire x1="251.46" y1="127" x2="241.3" y2="127" width="0.1524" layer="91"/>
<junction x="241.3" y="127"/>
<pinref part="J6" gate="G$1" pin="1"/>
</segment>
<segment>
<pinref part="SUPPLY9" gate="GND" pin="GND"/>
<wire x1="127" y1="187.96" x2="127" y2="190.5" width="0.1524" layer="91"/>
<wire x1="127" y1="190.5" x2="139.7" y2="190.5" width="0.1524" layer="91"/>
<pinref part="C1" gate="G$1" pin="2"/>
<wire x1="127" y1="196.85" x2="127" y2="190.5" width="0.1524" layer="91"/>
<junction x="127" y="190.5"/>
<pinref part="J1" gate="G$1" pin="19"/>
</segment>
<segment>
<wire x1="182.88" y1="190.5" x2="172.72" y2="190.5" width="0.1524" layer="91"/>
<wire x1="172.72" y1="190.5" x2="160.02" y2="190.5" width="0.1524" layer="91"/>
<wire x1="182.88" y1="187.96" x2="182.88" y2="190.5" width="0.1524" layer="91"/>
<pinref part="SUPPLY10" gate="GND" pin="GND"/>
<pinref part="R1" gate="G$1" pin="1"/>
<wire x1="182.88" y1="195.58" x2="182.88" y2="190.5" width="0.1524" layer="91"/>
<junction x="182.88" y="190.5"/>
<pinref part="J1" gate="G$1" pin="20"/>
<pinref part="C2" gate="G$1" pin="2"/>
<wire x1="172.72" y1="190.5" x2="172.72" y2="196.85" width="0.1524" layer="91"/>
<junction x="172.72" y="190.5"/>
</segment>
<segment>
<pinref part="SUPPLY2" gate="GND" pin="GND"/>
<wire x1="107.95" y1="58.42" x2="107.95" y2="60.96" width="0.1524" layer="91"/>
<pinref part="J7" gate="G$1" pin="1"/>
<wire x1="107.95" y1="60.96" x2="107.95" y2="63.5" width="0.1524" layer="91"/>
<wire x1="107.95" y1="63.5" x2="107.95" y2="66.04" width="0.1524" layer="91"/>
<wire x1="107.95" y1="66.04" x2="107.95" y2="68.58" width="0.1524" layer="91"/>
<wire x1="107.95" y1="68.58" x2="107.95" y2="71.12" width="0.1524" layer="91"/>
<wire x1="110.49" y1="71.12" x2="107.95" y2="71.12" width="0.1524" layer="91"/>
<pinref part="J7" gate="G$1" pin="3"/>
<wire x1="110.49" y1="68.58" x2="107.95" y2="68.58" width="0.1524" layer="91"/>
<pinref part="J7" gate="G$1" pin="5"/>
<wire x1="110.49" y1="66.04" x2="107.95" y2="66.04" width="0.1524" layer="91"/>
<pinref part="J7" gate="G$1" pin="7"/>
<wire x1="110.49" y1="63.5" x2="107.95" y2="63.5" width="0.1524" layer="91"/>
<pinref part="J7" gate="G$1" pin="9"/>
<wire x1="110.49" y1="60.96" x2="107.95" y2="60.96" width="0.1524" layer="91"/>
<junction x="107.95" y="60.96"/>
<junction x="107.95" y="63.5"/>
<junction x="107.95" y="66.04"/>
<junction x="107.95" y="68.58"/>
</segment>
<segment>
<pinref part="SUPPLY3" gate="GND" pin="GND"/>
<wire x1="177.8" y1="124.46" x2="177.8" y2="132.08" width="0.1524" layer="91"/>
<pinref part="J5" gate="G$1" pin="2"/>
<wire x1="177.8" y1="132.08" x2="180.34" y2="132.08" width="0.1524" layer="91"/>
<wire x1="177.8" y1="132.08" x2="177.8" y2="147.32" width="0.1524" layer="91"/>
<pinref part="J4" gate="G$1" pin="2"/>
<wire x1="177.8" y1="147.32" x2="180.34" y2="147.32" width="0.1524" layer="91"/>
<junction x="177.8" y="132.08"/>
<pinref part="J3" gate="G$1" pin="2"/>
<wire x1="147.32" y1="132.08" x2="147.32" y2="147.32" width="0.1524" layer="91"/>
<wire x1="147.32" y1="147.32" x2="144.78" y2="147.32" width="0.1524" layer="91"/>
<wire x1="177.8" y1="132.08" x2="147.32" y2="132.08" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="J2" gate="G$1" pin="5"/>
<pinref part="SUPPLY11" gate="GND" pin="GND"/>
<wire x1="238.76" y1="205.74" x2="246.38" y2="205.74" width="0.1524" layer="91"/>
<wire x1="246.38" y1="205.74" x2="256.54" y2="205.74" width="0.1524" layer="91"/>
<wire x1="256.54" y1="205.74" x2="266.7" y2="205.74" width="0.1524" layer="91"/>
<wire x1="266.7" y1="205.74" x2="266.7" y2="190.5" width="0.1524" layer="91"/>
<wire x1="266.7" y1="190.5" x2="276.86" y2="190.5" width="0.1524" layer="91"/>
<wire x1="276.86" y1="190.5" x2="276.86" y2="187.96" width="0.1524" layer="91"/>
<pinref part="C3" gate="G$1" pin="2"/>
<wire x1="276.86" y1="190.5" x2="276.86" y2="199.39" width="0.1524" layer="91"/>
<junction x="276.86" y="190.5"/>
<pinref part="C4" gate="G$1" pin="1"/>
<wire x1="246.38" y1="201.93" x2="246.38" y2="205.74" width="0.1524" layer="91"/>
<pinref part="R2" gate="G$1" pin="2"/>
<wire x1="256.54" y1="203.2" x2="256.54" y2="205.74" width="0.1524" layer="91"/>
<junction x="246.38" y="205.74"/>
<junction x="256.54" y="205.74"/>
</segment>
<segment>
<pinref part="SUPPLY13" gate="GND" pin="GND"/>
<wire x1="143.51" y1="45.72" x2="143.51" y2="43.18" width="0.1524" layer="91"/>
<pinref part="D3" gate="G$1" pin="A"/>
<wire x1="143.51" y1="43.18" x2="143.51" y2="40.64" width="0.1524" layer="91"/>
<wire x1="143.51" y1="43.18" x2="133.35" y2="43.18" width="0.1524" layer="91"/>
<wire x1="133.35" y1="43.18" x2="133.35" y2="49.53" width="0.1524" layer="91"/>
<junction x="143.51" y="43.18"/>
<pinref part="Q3" gate="G$1" pin="S"/>
</segment>
<segment>
<pinref part="C5" gate="G$1" pin="2"/>
<wire x1="176.53" y1="46.99" x2="176.53" y2="43.18" width="0.1524" layer="91"/>
<wire x1="176.53" y1="43.18" x2="186.69" y2="43.18" width="0.1524" layer="91"/>
<pinref part="C6" gate="G$1" pin="2"/>
<wire x1="186.69" y1="43.18" x2="186.69" y2="46.99" width="0.1524" layer="91"/>
<wire x1="186.69" y1="43.18" x2="191.77" y2="43.18" width="0.1524" layer="91"/>
<pinref part="SUPPLY14" gate="GND" pin="GND"/>
<wire x1="191.77" y1="43.18" x2="191.77" y2="40.64" width="0.1524" layer="91"/>
<wire x1="191.77" y1="43.18" x2="196.85" y2="43.18" width="0.1524" layer="91"/>
<pinref part="C7" gate="G$1" pin="2"/>
<wire x1="196.85" y1="43.18" x2="196.85" y2="46.99" width="0.1524" layer="91"/>
<wire x1="196.85" y1="43.18" x2="207.01" y2="43.18" width="0.1524" layer="91"/>
<pinref part="C8" gate="G$1" pin="2"/>
<wire x1="207.01" y1="43.18" x2="207.01" y2="46.99" width="0.1524" layer="91"/>
<junction x="186.69" y="43.18"/>
<junction x="191.77" y="43.18"/>
<junction x="196.85" y="43.18"/>
<pinref part="R11" gate="G$1" pin="1"/>
<wire x1="207.01" y1="43.18" x2="217.17" y2="43.18" width="0.1524" layer="91"/>
<wire x1="217.17" y1="43.18" x2="217.17" y2="45.72" width="0.1524" layer="91"/>
<junction x="207.01" y="43.18"/>
</segment>
<segment>
<pinref part="SUPPLY7" gate="GND" pin="GND"/>
<wire x1="265.43" y1="83.82" x2="265.43" y2="91.44" width="0.1524" layer="91"/>
<pinref part="J8" gate="G$1" pin="1"/>
<wire x1="265.43" y1="91.44" x2="267.97" y2="91.44" width="0.1524" layer="91"/>
</segment>
</net>
<net name="AMP_TXC" class="0">
<segment>
<wire x1="231.14" y1="139.7" x2="231.14" y2="142.24" width="0.1524" layer="91"/>
<pinref part="D2" gate="G$1" pin="C"/>
<wire x1="241.3" y1="137.16" x2="241.3" y2="142.24" width="0.1524" layer="91"/>
<wire x1="241.3" y1="142.24" x2="231.14" y2="142.24" width="0.1524" layer="91"/>
<pinref part="Q2" gate="G$1" pin="D"/>
<wire x1="254" y1="137.16" x2="251.46" y2="137.16" width="0.1524" layer="91"/>
<wire x1="251.46" y1="137.16" x2="251.46" y2="142.24" width="0.1524" layer="91"/>
<wire x1="251.46" y1="142.24" x2="241.3" y2="142.24" width="0.1524" layer="91"/>
<junction x="241.3" y="142.24"/>
<pinref part="J6" gate="G$1" pin="2"/>
</segment>
</net>
<net name="+5V" class="0">
<segment>
<pinref part="SUPPLY6" gate="+5V" pin="+5V"/>
<wire x1="262.89" y1="93.98" x2="262.89" y2="88.9" width="0.1524" layer="91"/>
<pinref part="J8" gate="G$1" pin="2"/>
<wire x1="262.89" y1="88.9" x2="267.97" y2="88.9" width="0.1524" layer="91"/>
<wire x1="262.89" y1="88.9" x2="262.89" y2="86.36" width="0.1524" layer="91"/>
<pinref part="J8" gate="G$1" pin="3"/>
<wire x1="262.89" y1="86.36" x2="267.97" y2="86.36" width="0.1524" layer="91"/>
<junction x="262.89" y="88.9"/>
</segment>
<segment>
<pinref part="D1" gate="G$1" pin="C"/>
<wire x1="111.76" y1="149.86" x2="111.76" y2="154.94" width="0.1524" layer="91"/>
<wire x1="111.76" y1="154.94" x2="121.92" y2="154.94" width="0.1524" layer="91"/>
<pinref part="K1" gate="G$1" pin="+"/>
<wire x1="121.92" y1="154.94" x2="121.92" y2="152.4" width="0.1524" layer="91"/>
<junction x="121.92" y="154.94"/>
<pinref part="SUPPLY5" gate="+5V" pin="+5V"/>
<wire x1="121.92" y1="154.94" x2="121.92" y2="157.48" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="SUPPLY8" gate="+5V" pin="+5V"/>
<wire x1="127" y1="218.44" x2="127" y2="213.36" width="0.1524" layer="91"/>
<wire x1="127" y1="213.36" x2="139.7" y2="213.36" width="0.1524" layer="91"/>
<pinref part="C1" gate="G$1" pin="1"/>
<wire x1="127" y1="204.47" x2="127" y2="213.36" width="0.1524" layer="91"/>
<junction x="127" y="213.36"/>
<pinref part="J1" gate="G$1" pin="1"/>
</segment>
<segment>
<pinref part="F1" gate="G$1" pin="1"/>
<pinref part="SUPPLY12" gate="+5V" pin="+5V"/>
<wire x1="261.62" y1="215.9" x2="276.86" y2="215.9" width="0.1524" layer="91"/>
<wire x1="276.86" y1="215.9" x2="276.86" y2="218.44" width="0.1524" layer="91"/>
<pinref part="C3" gate="G$1" pin="1"/>
<wire x1="276.86" y1="207.01" x2="276.86" y2="215.9" width="0.1524" layer="91"/>
<junction x="276.86" y="215.9"/>
</segment>
</net>
<net name="RB_TXC" class="0">
<segment>
<pinref part="R1" gate="G$1" pin="2"/>
<wire x1="160.02" y1="210.82" x2="182.88" y2="210.82" width="0.1524" layer="91"/>
<wire x1="182.88" y1="210.82" x2="182.88" y2="205.74" width="0.1524" layer="91"/>
<wire x1="182.88" y1="210.82" x2="203.2" y2="210.82" width="0.1524" layer="91"/>
<junction x="182.88" y="210.82"/>
<label x="193.802" y="210.82" size="1.778" layer="95"/>
<pinref part="J1" gate="G$1" pin="4"/>
</segment>
<segment>
<pinref part="Q2" gate="G$1" pin="G"/>
<wire x1="226.06" y1="132.08" x2="215.9" y2="132.08" width="0.1524" layer="91"/>
<label x="215.9" y="132.08" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="Q1" gate="G$1" pin="G"/>
<wire x1="116.84" y1="129.54" x2="106.68" y2="129.54" width="0.1524" layer="91"/>
<label x="106.68" y="129.54" size="1.778" layer="95"/>
</segment>
</net>
<net name="RX" class="0">
<segment>
<pinref part="J4" gate="G$1" pin="1"/>
<pinref part="K1" gate="G$2" pin="O"/>
<wire x1="180.34" y1="149.86" x2="177.8" y2="149.86" width="0.1524" layer="91"/>
<pinref part="K1" gate="G$3" pin="O"/>
<wire x1="177.8" y1="149.86" x2="162.56" y2="149.86" width="0.1524" layer="91"/>
<wire x1="172.72" y1="160.02" x2="177.8" y2="160.02" width="0.1524" layer="91"/>
<wire x1="177.8" y1="160.02" x2="177.8" y2="149.86" width="0.1524" layer="91"/>
<junction x="177.8" y="149.86"/>
</segment>
</net>
<net name="ANT" class="0">
<segment>
<pinref part="J5" gate="G$1" pin="1"/>
<pinref part="K1" gate="G$2" pin="P"/>
<wire x1="180.34" y1="134.62" x2="167.64" y2="134.62" width="0.1524" layer="91"/>
<wire x1="167.64" y1="134.62" x2="157.48" y2="134.62" width="0.1524" layer="91"/>
<wire x1="157.48" y1="134.62" x2="157.48" y2="142.24" width="0.1524" layer="91"/>
<pinref part="K1" gate="G$3" pin="P"/>
<wire x1="167.64" y1="152.4" x2="167.64" y2="134.62" width="0.1524" layer="91"/>
<junction x="167.64" y="134.62"/>
</segment>
</net>
<net name="TX" class="0">
<segment>
<pinref part="K1" gate="G$2" pin="S"/>
<pinref part="J3" gate="G$1" pin="1"/>
<wire x1="152.4" y1="149.86" x2="147.32" y2="149.86" width="0.1524" layer="91"/>
<pinref part="K1" gate="G$3" pin="S"/>
<wire x1="147.32" y1="149.86" x2="144.78" y2="149.86" width="0.1524" layer="91"/>
<wire x1="162.56" y1="160.02" x2="147.32" y2="160.02" width="0.1524" layer="91"/>
<wire x1="147.32" y1="160.02" x2="147.32" y2="149.86" width="0.1524" layer="91"/>
<junction x="147.32" y="149.86"/>
</segment>
</net>
<net name="VBUS" class="0">
<segment>
<pinref part="J2" gate="G$1" pin="1"/>
<wire x1="238.76" y1="215.9" x2="251.46" y2="215.9" width="0.1524" layer="91"/>
<pinref part="F1" gate="G$1" pin="2"/>
</segment>
</net>
<net name="EXT_TXC" class="0">
<segment>
<pinref part="D3" gate="G$1" pin="C"/>
<wire x1="133.35" y1="54.61" x2="133.35" y2="60.96" width="0.1524" layer="91"/>
<wire x1="133.35" y1="60.96" x2="143.51" y2="60.96" width="0.1524" layer="91"/>
<pinref part="Q3" gate="G$1" pin="D"/>
<wire x1="143.51" y1="60.96" x2="143.51" y2="55.88" width="0.1524" layer="91"/>
<pinref part="J7" gate="G$1" pin="10"/>
<wire x1="133.35" y1="60.96" x2="130.81" y2="60.96" width="0.1524" layer="91"/>
<junction x="133.35" y="60.96"/>
</segment>
</net>
<net name="RB_EXT_TXC" class="0">
<segment>
<pinref part="Q3" gate="G$1" pin="G"/>
<wire x1="148.59" y1="48.26" x2="161.29" y2="48.26" width="0.1524" layer="91"/>
<wire x1="161.29" y1="48.26" x2="161.29" y2="58.42" width="0.1524" layer="91"/>
<wire x1="161.29" y1="58.42" x2="217.17" y2="58.42" width="0.1524" layer="91"/>
<label x="221.615" y="58.42" size="1.778" layer="95"/>
<pinref part="R11" gate="G$1" pin="2"/>
<wire x1="217.17" y1="58.42" x2="237.49" y2="58.42" width="0.1524" layer="91"/>
<wire x1="217.17" y1="55.88" x2="217.17" y2="58.42" width="0.1524" layer="91"/>
<junction x="217.17" y="58.42"/>
</segment>
<segment>
<wire x1="139.7" y1="210.82" x2="106.68" y2="210.82" width="0.1524" layer="91"/>
<label x="106.68" y="210.82" size="1.778" layer="95"/>
<pinref part="J1" gate="G$1" pin="3"/>
</segment>
</net>
<net name="EXT_PTT" class="0">
<segment>
<wire x1="146.05" y1="60.96" x2="146.05" y2="63.5" width="0.1524" layer="91"/>
<pinref part="J7" gate="G$1" pin="8"/>
<wire x1="146.05" y1="63.5" x2="130.81" y2="63.5" width="0.1524" layer="91"/>
<pinref part="R6" gate="G$1" pin="1"/>
<wire x1="146.05" y1="60.96" x2="148.59" y2="60.96" width="0.1524" layer="91"/>
</segment>
</net>
<net name="EXT_KEY" class="0">
<segment>
<wire x1="146.05" y1="71.12" x2="146.05" y2="66.04" width="0.1524" layer="91"/>
<pinref part="J7" gate="G$1" pin="6"/>
<wire x1="146.05" y1="66.04" x2="130.81" y2="66.04" width="0.1524" layer="91"/>
<pinref part="R5" gate="G$1" pin="1"/>
<wire x1="146.05" y1="71.12" x2="148.59" y2="71.12" width="0.1524" layer="91"/>
</segment>
</net>
<net name="EXT_DAH" class="0">
<segment>
<wire x1="143.51" y1="81.28" x2="143.51" y2="68.58" width="0.1524" layer="91"/>
<pinref part="J7" gate="G$1" pin="4"/>
<wire x1="143.51" y1="68.58" x2="130.81" y2="68.58" width="0.1524" layer="91"/>
<pinref part="R4" gate="G$1" pin="1"/>
<wire x1="143.51" y1="81.28" x2="148.59" y2="81.28" width="0.1524" layer="91"/>
</segment>
</net>
<net name="EXT_DIT" class="0">
<segment>
<wire x1="140.97" y1="91.44" x2="140.97" y2="71.12" width="0.1524" layer="91"/>
<pinref part="J7" gate="G$1" pin="2"/>
<wire x1="140.97" y1="71.12" x2="130.81" y2="71.12" width="0.1524" layer="91"/>
<pinref part="R3" gate="G$1" pin="1"/>
<wire x1="140.97" y1="91.44" x2="148.59" y2="91.44" width="0.1524" layer="91"/>
</segment>
</net>
<net name="RB_EXT_DIT" class="0">
<segment>
<wire x1="166.37" y1="91.44" x2="166.37" y2="68.58" width="0.1524" layer="91"/>
<wire x1="166.37" y1="68.58" x2="176.53" y2="68.58" width="0.1524" layer="91"/>
<label x="222.123" y="68.58" size="1.778" layer="95"/>
<pinref part="C5" gate="G$1" pin="1"/>
<wire x1="176.53" y1="68.58" x2="237.49" y2="68.58" width="0.1524" layer="91"/>
<wire x1="176.53" y1="54.61" x2="176.53" y2="68.58" width="0.1524" layer="91"/>
<junction x="176.53" y="68.58"/>
<pinref part="R7" gate="G$1" pin="1"/>
<wire x1="176.53" y1="68.58" x2="176.53" y2="74.93" width="0.1524" layer="91"/>
<pinref part="R3" gate="G$1" pin="2"/>
<wire x1="158.75" y1="91.44" x2="166.37" y2="91.44" width="0.1524" layer="91"/>
</segment>
<segment>
<wire x1="139.7" y1="208.28" x2="106.68" y2="208.28" width="0.1524" layer="91"/>
<label x="106.68" y="208.28" size="1.778" layer="95"/>
<pinref part="J1" gate="G$1" pin="5"/>
</segment>
</net>
<net name="RB_EXT_DAH" class="0">
<segment>
<wire x1="163.83" y1="81.28" x2="163.83" y2="66.04" width="0.1524" layer="91"/>
<wire x1="163.83" y1="66.04" x2="186.69" y2="66.04" width="0.1524" layer="91"/>
<label x="221.615" y="66.04" size="1.778" layer="95"/>
<pinref part="C6" gate="G$1" pin="1"/>
<wire x1="186.69" y1="66.04" x2="237.49" y2="66.04" width="0.1524" layer="91"/>
<wire x1="186.69" y1="54.61" x2="186.69" y2="66.04" width="0.1524" layer="91"/>
<junction x="186.69" y="66.04"/>
<pinref part="R8" gate="G$1" pin="1"/>
<wire x1="186.69" y1="66.04" x2="186.69" y2="74.93" width="0.1524" layer="91"/>
<pinref part="R4" gate="G$1" pin="2"/>
<wire x1="158.75" y1="81.28" x2="163.83" y2="81.28" width="0.1524" layer="91"/>
</segment>
<segment>
<wire x1="160.02" y1="208.28" x2="203.2" y2="208.28" width="0.1524" layer="91"/>
<label x="187.325" y="208.28" size="1.778" layer="95"/>
<pinref part="J1" gate="G$1" pin="6"/>
</segment>
</net>
<net name="RB_EXT_KEY" class="0">
<segment>
<wire x1="161.29" y1="71.12" x2="161.29" y2="63.5" width="0.1524" layer="91"/>
<wire x1="161.29" y1="63.5" x2="196.85" y2="63.5" width="0.1524" layer="91"/>
<label x="221.615" y="63.5" size="1.778" layer="95"/>
<pinref part="C7" gate="G$1" pin="1"/>
<wire x1="196.85" y1="63.5" x2="237.49" y2="63.5" width="0.1524" layer="91"/>
<wire x1="196.85" y1="54.61" x2="196.85" y2="63.5" width="0.1524" layer="91"/>
<junction x="196.85" y="63.5"/>
<pinref part="R9" gate="G$1" pin="1"/>
<wire x1="196.85" y1="63.5" x2="196.85" y2="74.93" width="0.1524" layer="91"/>
<pinref part="R5" gate="G$1" pin="2"/>
<wire x1="158.75" y1="71.12" x2="161.29" y2="71.12" width="0.1524" layer="91"/>
</segment>
<segment>
<wire x1="160.02" y1="198.12" x2="162.56" y2="198.12" width="0.1524" layer="91"/>
<wire x1="162.56" y1="198.12" x2="162.56" y2="193.04" width="0.1524" layer="91"/>
<wire x1="162.56" y1="193.04" x2="203.2" y2="193.04" width="0.1524" layer="91"/>
<label x="187.325" y="193.04" size="1.778" layer="95"/>
<pinref part="J1" gate="G$1" pin="14"/>
</segment>
</net>
<net name="RB_EXT_PTT" class="0">
<segment>
<label x="221.615" y="60.96" size="1.778" layer="95"/>
<pinref part="C8" gate="G$1" pin="1"/>
<wire x1="207.01" y1="60.96" x2="237.49" y2="60.96" width="0.1524" layer="91"/>
<wire x1="207.01" y1="54.61" x2="207.01" y2="60.96" width="0.1524" layer="91"/>
<junction x="207.01" y="60.96"/>
<pinref part="R10" gate="G$1" pin="1"/>
<wire x1="207.01" y1="60.96" x2="207.01" y2="74.93" width="0.1524" layer="91"/>
<pinref part="R6" gate="G$1" pin="2"/>
<wire x1="158.75" y1="60.96" x2="207.01" y2="60.96" width="0.1524" layer="91"/>
</segment>
<segment>
<wire x1="139.7" y1="198.12" x2="137.16" y2="198.12" width="0.1524" layer="91"/>
<wire x1="137.16" y1="198.12" x2="137.16" y2="193.04" width="0.1524" layer="91"/>
<wire x1="137.16" y1="193.04" x2="106.68" y2="193.04" width="0.1524" layer="91"/>
<label x="106.68" y="193.04" size="1.778" layer="95"/>
<pinref part="J1" gate="G$1" pin="13"/>
</segment>
</net>
<net name="+3V3" class="0">
<segment>
<pinref part="R7" gate="G$1" pin="2"/>
<wire x1="176.53" y1="85.09" x2="176.53" y2="91.44" width="0.1524" layer="91"/>
<wire x1="176.53" y1="91.44" x2="186.69" y2="91.44" width="0.1524" layer="91"/>
<pinref part="R8" gate="G$1" pin="2"/>
<wire x1="186.69" y1="91.44" x2="186.69" y2="85.09" width="0.1524" layer="91"/>
<wire x1="186.69" y1="91.44" x2="191.77" y2="91.44" width="0.1524" layer="91"/>
<pinref part="R9" gate="G$1" pin="2"/>
<wire x1="196.85" y1="91.44" x2="196.85" y2="85.09" width="0.1524" layer="91"/>
<wire x1="196.85" y1="91.44" x2="191.77" y2="91.44" width="0.1524" layer="91"/>
<junction x="186.69" y="91.44"/>
<junction x="196.85" y="91.44"/>
<wire x1="191.77" y1="91.44" x2="191.77" y2="93.98" width="0.1524" layer="91"/>
<junction x="191.77" y="91.44"/>
<pinref part="SUPPLY15" gate="+3V3" pin="+3V3"/>
<pinref part="R10" gate="G$1" pin="2"/>
<wire x1="207.01" y1="91.44" x2="207.01" y2="85.09" width="0.1524" layer="91"/>
<wire x1="196.85" y1="91.44" x2="207.01" y2="91.44" width="0.1524" layer="91"/>
</segment>
<segment>
<pinref part="SUPPLY16" gate="+3V3" pin="+3V3"/>
<wire x1="160.02" y1="213.36" x2="172.72" y2="213.36" width="0.1524" layer="91"/>
<wire x1="172.72" y1="213.36" x2="172.72" y2="218.44" width="0.1524" layer="91"/>
<pinref part="J1" gate="G$1" pin="2"/>
<pinref part="C2" gate="G$1" pin="1"/>
<wire x1="172.72" y1="204.47" x2="172.72" y2="213.36" width="0.1524" layer="91"/>
<junction x="172.72" y="213.36"/>
</segment>
</net>
<net name="CHA" class="0">
<segment>
<pinref part="R2" gate="G$1" pin="1"/>
<wire x1="256.54" y1="193.04" x2="256.54" y2="190.5" width="0.1524" layer="91"/>
<wire x1="256.54" y1="190.5" x2="246.38" y2="190.5" width="0.1524" layer="91"/>
<pinref part="C4" gate="G$1" pin="2"/>
<wire x1="246.38" y1="190.5" x2="246.38" y2="194.31" width="0.1524" layer="91"/>
<pinref part="J2" gate="S" pin="S"/>
<wire x1="236.22" y1="198.12" x2="236.22" y2="190.5" width="0.1524" layer="91"/>
<wire x1="236.22" y1="190.5" x2="246.38" y2="190.5" width="0.1524" layer="91"/>
<junction x="236.22" y="190.5"/>
<junction x="246.38" y="190.5"/>
<pinref part="SUPPLY18" gate="CHA" pin="CHA"/>
<wire x1="236.22" y1="187.96" x2="236.22" y2="190.5" width="0.1524" layer="91"/>
</segment>
</net>
</nets>
</sheet>
</sheets>
<errors>
<approved hash="113,1,194.206,131.976,FRAME1,,,,,"/>
</errors>
</schematic>
</drawing>
</eagle>
