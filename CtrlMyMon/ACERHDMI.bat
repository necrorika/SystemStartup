@echo off
REM This is for switching the input on both ACER monitors to HDMI. This will switch them to the Main PC1.
"C:\Projects\Startup\CtrlMyMon\ControlMyMonitor.exe" /SetValue "\\.\DISPLAY2\Monitor0" 60 17
"C:\Projects\Startup\CtrlMyMon\ControlMyMonitor.exe" /SetValue "\\.\DISPLAY3\Monitor0" 60 17