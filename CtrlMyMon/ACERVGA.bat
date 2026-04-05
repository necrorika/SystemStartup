@echo off
REM This is for switching the input on both ACER monitors to VGA. This will switch them to the SRV PC.
REM 1 = VGA 17 = HDMI
"C:\Projects\Startup\CtrlMyMon\ControlMyMonitor.exe" /SetValue "\\.\DISPLAY2\Monitor0" 60 1
"C:\Projects\Startup\CtrlMyMon\ControlMyMonitor.exe" /SetValue "\\.\DISPLAY3\Monitor0" 60 1