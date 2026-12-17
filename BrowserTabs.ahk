#Requires AutoHotkey v2.0
#SingleInstance Force

GroupAdd "TabBrowsers", "ahk_exe chrome.exe"
GroupAdd "TabBrowsers", "ahk_exe msedge.exe"
GroupAdd "TabBrowsers", "ahk_exe firefox.exe"
GroupAdd "TabBrowsers", "ahk_exe brave.exe"

#HotIf WinActive("ahk_group TabBrowsers")
^Left::Send "^{PgUp}"
^Right::Send "^{PgDn}"
#HotIf
