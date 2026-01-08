#!/usr/bin/osascript

-- macOS 签名绕过工具 - 支持拖放和选择
-- 可以将应用拖放到此工具上，或者双击运行后选择

property appVersion : "1.0"

-- 处理拖放到应用图标上的文件
on open droppedItems
	repeat with theItem in droppedItems
		try
			set itemInfo to info for theItem
			if folder of itemInfo and name of itemInfo ends with ".app" then
				set appPath to POSIX path of theItem
				set appName to name of itemInfo
				processApp(appPath, appName)
			else
				display dialog "请拖放 .app 应用文件" buttons {"确定"} with icon stop
			end if
		on error errMsg
			display dialog "处理文件时出错：" & return & return & errMsg buttons {"确定"} with icon stop
		end try
	end repeat
end open

-- 双击运行时显示选择对话框
on run
	display dialog "macOS 应用签名绕过工具 v" & appVersion & return & return & "此工具可以移除应用的 Quarantine 属性，" & return & "解决\"已损坏，无法打开\"的问题。" & return & return & "使用方法：" & return & "• 双击本工具，然后选择应用" & return & "• 或将 .app 应用拖放到本工具图标上" & return & return & "执行命令：xattr -r -d com.apple.quarantine" buttons {"退出", "选择应用"} default button 2 with icon note with title "签名绕过工具"

	if button returned of result is "选择应用" then
		selectAndProcess()
	end if
end run

-- 选择应用并处理
on selectAndProcess()
	try
		set selectedApp to choose file with prompt "请选择需要绕过签名的应用 (.app)：" of type {"com.apple.application-bundle"} default location (path to applications folder)

		set appPath to POSIX path of selectedApp
		set appName to name of (info for selectedApp)

		processApp(appPath, appName)

	on error errMsg number errNum
		if errNum is not -128 then
			display dialog "选择文件时出错：" & return & return & errMsg buttons {"确定"} with icon stop with title "错误"
		end if
	end try
end selectAndProcess

-- 处理单个应用
on processApp(appPath, appName)
	display dialog "将要移除以下应用的签名限制：" & return & return & appName & return & return & "路径：" & appPath & return & return & "是否继续？" buttons {"取消", "确定"} default button 2 with icon caution with title "确认操作"

	if button returned of result is "确定" then
		executeRemoval(appPath, appName)
	end if
end processApp

-- 执行移除操作
on executeRemoval(appPath, appName)
	try
		do shell script "xattr -r -d com.apple.quarantine " & quoted form of appPath with administrator privileges

		display dialog "✓ 成功！" & return & return & "已移除 " & appName & " 的签名限制。" & return & return & "现在可以正常打开应用了！" buttons {"完成", "继续处理"} default button 1 with icon note with title "操作成功"

		if button returned of result is "继续处理" then
			selectAndProcess()
		end if

	on error errMsg number errNum
		if errNum is -128 then
			display dialog "操作已取消。" buttons {"确定"} default button 1 with icon note with title "已取消"
		else
			display dialog "执行命令时出错：" & return & return & errMsg & return & return & "错误代码：" & errNum buttons {"确定"} with icon stop with title "执行失败"
		end if
	end try
end executeRemoval
