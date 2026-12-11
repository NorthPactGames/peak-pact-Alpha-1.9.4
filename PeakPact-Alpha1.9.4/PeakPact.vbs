Option Explicit
Dim sh, fso, game, url, edge, chrome, yandex, cmd, profile, base

Set sh = CreateObject("WScript.Shell")
Set fso = CreateObject("Scripting.FileSystemObject")
base = fso.GetParentFolderName(WScript.ScriptFullName)

Function Exists(p)
  Exists = fso.FileExists(p)
End Function

Function FindGame()
  Dim p
  p = base & "\game\peak-pact.html"
  If Exists(p) Then FindGame = p : Exit Function
  p = base & "\peak-pact.html"
  If Exists(p) Then FindGame = p : Exit Function
  p = sh.ExpandEnvironmentStrings("%LOCALAPPDATA%") & "\PeakPact\game\peak-pact.html"
  If Exists(p) Then FindGame = p : Exit Function
  FindGame = ""
End Function

Function ToFileUrl(path)
  Dim u
  u = Replace(path, "\", "/")
  ToFileUrl = "file:///" & u
End Function

game = FindGame()
If game = "" Then
  MsgBox "peak-pact.html not found. Run Install-PeakPact.bat from the game folder.", 16, "Peak Pact"
  WScript.Quit 1
End If

url = ToFileUrl(game)
profile = sh.ExpandEnvironmentStrings("%LOCALAPPDATA%") & "\PeakPact\app-profile"
If Not fso.FolderExists(sh.ExpandEnvironmentStrings("%LOCALAPPDATA%") & "\PeakPact") Then
  fso.CreateFolder sh.ExpandEnvironmentStrings("%LOCALAPPDATA%") & "\PeakPact"
End If

edge = sh.ExpandEnvironmentStrings("%ProgramFiles(x86)%") & "\Microsoft\Edge\Application\msedge.exe"
If Not Exists(edge) Then edge = sh.ExpandEnvironmentStrings("%ProgramFiles%") & "\Microsoft\Edge\Application\msedge.exe"
If Not Exists(edge) Then edge = sh.ExpandEnvironmentStrings("%LOCALAPPDATA%") & "\Microsoft\Edge\Application\msedge.exe"

chrome = sh.ExpandEnvironmentStrings("%ProgramFiles%") & "\Google\Chrome\Application\chrome.exe"
If Not Exists(chrome) Then chrome = sh.ExpandEnvironmentStrings("%ProgramFiles(x86)%") & "\Google\Chrome\Application\chrome.exe"
If Not Exists(chrome) Then chrome = sh.ExpandEnvironmentStrings("%LOCALAPPDATA%") & "\Google\Chrome\Application\chrome.exe"

yandex = sh.ExpandEnvironmentStrings("%LOCALAPPDATA%") & "\Yandex\YandexBrowser\Application\browser.exe"

If Exists(edge) Then
  cmd = Chr(34) & edge & Chr(34) & " --app=" & Chr(34) & url & Chr(34) & " --user-data-dir=" & Chr(34) & profile & Chr(34) & " --no-first-run --window-size=1280,800"
  sh.Run cmd, 1, False
  WScript.Quit 0
End If

If Exists(chrome) Then
  cmd = Chr(34) & chrome & Chr(34) & " --app=" & Chr(34) & url & Chr(34) & " --user-data-dir=" & Chr(34) & profile & Chr(34) & " --no-first-run --window-size=1280,800"
  sh.Run cmd, 1, False
  WScript.Quit 0
End If

If Exists(yandex) Then
  cmd = Chr(34) & yandex & Chr(34) & " --app=" & Chr(34) & url & Chr(34) & " --user-data-dir=" & Chr(34) & profile & Chr(34) & " --no-first-run --window-size=1280,800"
  sh.Run cmd, 1, False
  WScript.Quit 0
End If

sh.Run Chr(34) & game & Chr(34), 1, False
