' SumatraPDF 反向搜索脚本（无弹窗）
' 用法: wscript "path\to\sumatra-inverse.vbs" <line> <file>
'
' 在 SumatraPDF 中配置 inverse search:
' wscript "\\wsl$\Ubuntu\root\.config\nvim\scripts\sumatra-inverse.vbs" "%l" "%f"

If WScript.Arguments.Count < 2 Then
    WScript.Quit 1
End If

line = WScript.Arguments(0)
file = WScript.Arguments(1)

' 调用 shell 脚本处理反向搜索
cmd = "wsl /root/.config/nvim/scripts/sumatra-inverse.sh " & line & " """ & file & """"

' 运行命令，窗口样式 0 = 隐藏
CreateObject("WScript.Shell").Run cmd, 0, False
