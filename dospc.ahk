/*
;***********************************************************
;//+-------------------------------------------------------|
;//;;This Source Code is subject to the terms of the GPL.  |
;//;;dospc.ahk - Windows modifiers.                        |
;//;;2016 - 2026 - cherioux.                               |
;//;;modifiers for increased productivity for me at least:)|
;//;;v1.9 File: dospc.ahk Loc: \Users\Desktop              |
;//;;History: Dec-29-17-16    *.ahk                        |
;//+-------------------------------------------------------|
;***********************************************************
*/
	#Singleinstance Force
	#Persistent
	#Warn


	{
; makes it easier to create folders in windows
 ^q::
    send, ^+n
return
 }
  
	{
 ^+a:: ;Press Ctrl Shift A to take a screenshot. Easier than Windows Printscreen, you only need one hand.
	send, #{PrintScreen}
   sleep 5
	send, {Lwin up} ;I've had issues with modifier keys getting stuck
return
;This code is integrated with LGS for G600. G15 runs line 25 of this thread.
}

	{ ; Set Lock keys 
SetNumlockState, AlwaysOn
SetScrollLockState, AlwaysOff
return 
}



 {
#L:: ; Turns monitors off after you lock the system.
 Sleep, 3000
  DllCall("LockWorkStation")
 Sleep, 3000
   SendMessage,0x112,0xF170,2,,Program Manager
 return

}

;This is the src for switching between inputs on the ASUS ProART and ACERs (2) I have.
{
; reminder - ScriptDir\CtrlMyMon\X.bat, and I have to update the batch files with this change as well. change C:\Projects\Ctrl... to C:\Projects\Startup\Ctrl...
!Insert::
Run %ComSpec% /c ""%A_ScriptDir%\CtrlMyMon\ASUSHDMI.bat"",, Hide
return

!Home::
Run %ComSpec% /c ""%A_ScriptDir%\CtrlMyMon\ASUSMINIDP.bat"",, Hide
return

!Del::
Run %ComSpec% /c ""%A_ScriptDir%\CtrlMyMon\ACERHDMI.bat"",, Hide
return

!End::
Run %ComSpec% /c ""%A_ScriptDir%\CtrlMyMon\ACERVGA.bat"",, Hide
return
}