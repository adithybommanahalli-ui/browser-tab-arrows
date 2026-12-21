#Requires AutoHotkey v2.0
#SingleInstance Force

; Hold the right button still and scroll to switch apps. Release to choose.
; Neither thumb button is remapped. Middle click and normal scrolling stay native.
A_IconTip := "Mouse App Switch - hold right button and scroll"
CoordMode "Mouse", "Screen"
SetMouseDelay -1
SetKeyDelay -1
mode := "idle"
dragPixels := 7
OnExit ShutDown

*RButton:: {
    Critical
    MouseGetPos &x, &y
    modified := GetKeyState("Ctrl") || GetKeyState("Alt") || GetKeyState("Shift")
        || GetKeyState("LWin") || GetKeyState("RWin")
        || GetKeyState("LButton", "P") || GetKeyState("MButton", "P")
    BeginRight(x, y, modified)
}
*RButton Up::FinishRight(true)

#HotIf mode = "pending" || mode = "switching"
*WheelDown::Step(false)
*WheelUp::Step(true)
#HotIf

TrackMouse() {
    Critical
    MouseGetPos &x, &y
    CheckMotion(x, y)
}

ShutDown(*) {
    FinishRight(false)
}

BeginRight(x, y, modified) {
    global mode, startX, startY
    Critical
    if mode != "idle"
        return
    if modified {
        mode := "drag"
        SendEvent "{Blind}{RButton down}"
        return
    }
    startX := x
    startY := y
    mode := "pending"
    SetTimer TrackMouse, 15
}

CheckMotion(x, y) {
    global mode, startX, startY, dragPixels
    Critical
    if mode != "pending"
        return
    if Max(Abs(x - startX), Abs(y - startY)) >= dragPixels {
        SetTimer TrackMouse, 0
        mode := "drag"
        SendEvent "{Blind}{RButton down}"
    }
}

Step(reverse) {
    global mode
    Critical
    if mode = "pending" {
        SetTimer TrackMouse, 0
        mode := "switching"
        SendEvent "{LAlt down}"
    }
    if mode = "switching"
        SendEvent reverse ? "{Blind}{LShift down}{Tab}{LShift up}" : "{Blind}{Tab}"
}

FinishRight(allowClick) {
    global mode
    Critical
    SetTimer TrackMouse, 0
    if mode = "switching"
        SendEvent "{Blind}{LAlt up}"
    else if mode = "drag"
        SendEvent "{Blind}{RButton up}"
    else if mode = "pending" && allowClick
        SendEvent "{Blind}{RButton}"
    mode := "idle"
}

