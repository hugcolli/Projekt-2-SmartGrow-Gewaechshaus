' Sucht den Projektordner auf allen Laufwerken (auch wenn der Stick einen anderen Buchstaben hat)
' und startet dort den Abgleich unsichtbar. Ist der Stick nicht gesteckt, passiert nichts.
Set fso = CreateObject("Scripting.FileSystemObject")
Set sh = CreateObject("WScript.Shell")
rel = ":\4.ET\Projekte\Projekt 2-SmartGrow Gewaechshaus"
For Each d In fso.Drives
  If d.IsReady Then
    dir = d.DriveLetter & rel
    If fso.FileExists(dir & "\SyncAuto.bat") Then
      sh.CurrentDirectory = dir
      sh.Run """" & dir & "\SyncAuto.bat""", 0, True
      Exit For
    End If
  End If
Next
