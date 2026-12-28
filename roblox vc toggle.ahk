; rottenEgghead on GitHub
#Requires AutoHotkey v2.0

;; Settings ;;

PushToTalk := false		; If true, hold down Ctrl V to talk, else, press Ctrl V to toggle
VcButtonPosition := [155, 50]		; "x y"



;; Actual Code ;;

!v:: {
	if WinExist("Roblox") == 0 {
		MsgBox "VC Keybinder: Roblox isn't open"
		return
	}
	WinActivate("Roblox")
	if PushToTalk == true {
		MouseGetPos &xpos, &ypos
		MouseMove VcButtonPosition[1],VcButtonPosition[2]
		MouseMove VcButtonPosition[1], VcButtonPosition[2]-2
		Click
		MouseMove xpos, ypos
		MouseMove xpos, ypos-1
		Loop {
			Sleep 10
		} Until GetKeyState("V") == 0 or GetKeyState("Alt") == 0
		MouseGetPos &xpos, &ypos
		MouseMove VcButtonPosition[1],VcButtonPosition[2]
		MouseMove VcButtonPosition[1], VcButtonPosition[2]-2
		Click
		MouseMove xpos, ypos
		MouseMove xpos, ypos-1
	} else {
		MouseGetPos &xpos, &ypos
		MouseMove VcButtonPosition[1],VcButtonPosition[2]
		MouseMove VcButtonPosition[1], VcButtonPosition[2]-2
		Click
		MouseMove xpos, ypos
		MouseMove xpos, ypos-1
	}
}

!e:: ExitApp