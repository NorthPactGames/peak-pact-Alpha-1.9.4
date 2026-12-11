Option Explicit
Dim sh, fso, install, target, ico, lnk, s, folders, i, d

Set sh = CreateObject("WScript.Shell")
Set fso = CreateObject("Scripting.FileSystemObject")

install = sh.ExpandEnvironmentStrings("%LOCALAPPDATA%") & "\PeakPact"
target = install & "\PeakPact.vbs"
ico = install & "\peak-pact.ico"
If Not fso.FileExists(ico) Then ico = install & "\game\peak-pact.ico"
If Not fso.FileExists(target) Then WScript.Quit 1

folders = Array( _
  sh.SpecialFolders("Desktop"), _
  sh.ExpandEnvironmentStrings("%USERPROFILE%\Desktop"), _
  sh.ExpandEnvironmentStrings("%USERPROFILE%\OneDrive\Desktop") _
)

For i = 0 To UBound(folders)
  d = folders(i)
  On Error Resume Next
  If d <> "" Then
    If fso.FolderExists(d) Then
      lnk = d & "\Peak Pact.lnk"
      Set s = sh.CreateShortcut(lnk)
      s.TargetPath = "wscript.exe"
      s.Arguments = "//nologo " & Chr(34) & target & Chr(34)
      s.WorkingDirectory = install
      s.WindowStyle = 7
      s.Description = "Peak Pact"
      If fso.FileExists(ico) Then s.IconLocation = ico
      s.Save
    End If
  End If
  On Error GoTo 0
Next
