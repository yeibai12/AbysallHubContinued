local Localization = {}

local Replacements = {
    { "This script is stolen, Join the orrginal: dsc.gg/abysallhubcontinued", "此脚本来自转载，请加入原作者社区：dsc.gg/abysallhubcontinued" },
    { "Automatically loads Abysall when you teleport to another server.", "传送到其他服务器时自动加载 Abysall。" },
    { "Current autoload config: none", "当前自动加载配置：无" },
    { "Current autoload config: ", "当前自动加载配置：" },
    { "Owner of the Continued Script", "续作脚本所有者" },
    { "Owner of the Discontinued Script", "停更脚本所有者" },
    { "Provided the Infinite Crucifix", "提供了无限十字架" },
    { "Basicly a developer", "基本开发者" },
    { "Theme creator", "主题作者" },
    { "For Using This Script", "感谢使用本脚本" },
    { "NEILS HUB STOLE FROM ABYSALL HUB CONTINUED!", "NEILS HUB 窃取了 Abysall Hub Continued！" },
    { "USE THE ORRIGNAL SCRIPT HERE: dsc.gg/abysallhubcontinued!", "原版脚本地址：dsc.gg/abysallhubcontinued！" },
    { "ignore this if u are my fellow abysall user", "如果你是 Abysall 用户，请忽略此消息" },
    { "Updated Sally notification message", "更新 Sally 通知消息" },
    { "Expanded ItemNames & Entities lists", "扩充物品名称和实体列表" },
    { "Forgot to add supporter list so i could add it later", "忘记添加支持者列表，稍后补上" },
    { "Removed FireBacon", "已移除 FireBacon" },
    { "Discord invite copied.", "Discord 邀请链接已复制。" },
    { "Copy Discord Invite", "复制 Discord 邀请链接" },
    { "Open Keybind Menu", "打开按键菜单" },
    { "Custom Cursor", "自定义光标" },
    { "Queue On Teleport", "传送后自动加载" },
    { "FPS Counter", "帧率计数器" },
    { "UI Style", "界面样式" },
    { "DPI Scale", "界面缩放" },
    { "Menu bind", "菜单快捷键" },
    { "Config name", "配置名称" },
    { "Create config", "创建配置" },
    { "Config list", "配置列表" },
    { "Load config", "加载配置" },
    { "Overwrite config", "覆盖配置" },
    { "Delete config", "删除配置" },
    { "Refresh list", "刷新列表" },
    { "Set as autoload", "设为自动加载" },
    { "Reset autoload", "重置自动加载" },
    { "Config JSON", "配置 JSON" },
    { "Import config", "导入配置" },
    { "Export current config", "导出当前配置" },
    { "Background color", "背景颜色" },
    { "Main color", "主色" },
    { "Accent color", "强调色" },
    { "Outline color", "轮廓颜色" },
    { "Seasonal Theme", "季节主题" },
    { "Spooky Scary Skeletons", "恐怖骷髅" },
    { "Valentines", "情人节" },
    { "Thanksgiving", "感恩节" },
    { "Christmas", "圣诞节" },
    { "Easter", "复活节" },
    { "Executor Info", "执行器信息" },
    { "User Info", "用户信息" },
    { "Total Executions: ", "执行次数：" },
    { "Test Result: ", "测试结果：" },
    { "Version: ", "版本：" },
    { "ID: ", "ID：" },
    { "FPS: ", "帧率：" },
    { "Search", "搜索" },
    { "Abysall Hub", "Abysall Hub" },
    { "Abysall Continued", "Abysall Continued" },
    { "Keybind Menu", "按键菜单" },
    { "Configuration", "配置" },
    { "Changelog", "更新日志" },
    { "Community", "社区" },
    { "Credits", "鸣谢" },
    { "Scripts", "脚本" },
    { "Infinite Yield", "Infinite Yield 脚本" },
    { "Settings", "设置" },
    { "Info", "信息" },
    { "Themes", "主题" },
    { "Menu", "菜单" },
    { "RightShift", "右 Shift" },
    { "Unload", "卸载" },
    { "Reload", "重新加载" },
    { "No UI", "无界面" },
    { "Please wait.", "请稍候。" },
    { "Runs Dex.", "运行 Dex。" },
    { "Runs infinite yield.", "运行 Infinite Yield。" },
    { "Runs Infinite Yield.", "运行 Infinite Yield。" },
    { "Name: ", "名称：" },
    { "Menu keybind", "菜单快捷键" },
    { "St. Patrick's Day", "圣帕特里克节" },
    { " ms", " 毫秒" },
}

table.sort(Replacements, function(Left, Right)
    return #Left[1] > #Right[1]
end)

local function ReplaceAll(Value, Search, Replacement)
    local Result = Value
    local Start = 1

    while true do
        local First, Last = string.find(Result, Search, Start, true)
        if not First then
            return Result
        end

        Result = string.sub(Result, 1, First - 1) .. Replacement .. string.sub(Result, Last + 1)
        Start = First + #Replacement
    end
end

function Localization.Translate(Value)
    if type(Value) ~= "string" then
        return Value
    end

    local Result = Value
    for _, Pair in ipairs(Replacements) do
        Result = ReplaceAll(Result, Pair[1], Pair[2])
    end
    return Result
end

function Localization.ApplyWindow(Window)
    if not Window then
        return
    end

    local Connections = {}
    local Applied = {}
    local BoundRoots = {}
    local Unloaded = false

    local function ApplyObject(Object)
        if Applied[Object] then
            return
        end
        if not (Object:IsA("TextLabel") or Object:IsA("TextButton") or Object:IsA("TextBox")) then
            return
        end

        Applied[Object] = true

        local function TranslateText()
            local Current = Object.Text
            local Translated = Localization.Translate(Current)
            if Current ~= Translated then
                Object.Text = Translated
            end
        end

        TranslateText()
        table.insert(Connections, Object:GetPropertyChangedSignal("Text"):Connect(TranslateText))

        if Object:IsA("TextBox") then
            local function TranslatePlaceholder()
                local Current = Object.PlaceholderText
                local Translated = Localization.Translate(Current)
                if Current ~= Translated then
                    Object.PlaceholderText = Translated
                end
            end

            TranslatePlaceholder()
            table.insert(Connections, Object:GetPropertyChangedSignal("PlaceholderText"):Connect(TranslatePlaceholder))
        end
    end

    local function BindRoot(Root)
        if not Root or BoundRoots[Root] then
            return
        end

        BoundRoots[Root] = true
        ApplyObject(Root)
        for _, Object in ipairs(Root:GetDescendants()) do
            ApplyObject(Object)
        end
        table.insert(Connections, Root.DescendantAdded:Connect(ApplyObject))
    end

    local function ScanWindow()
        if Unloaded then
            return
        end
        BindRoot(Window.MainFrame)
    end

    ScanWindow()
    task.spawn(function()
        for _ = 1, 40 do
            if Unloaded then
                return
            end
            ScanWindow()
            task.wait(0.25)
        end
    end)

    local Library = Abysall and Abysall.Interface and Abysall.Interface.Library
    if Library and Library.OnUnload then
        Library:OnUnload(function()
            Unloaded = true
            for _, Connection in ipairs(Connections) do
                Connection:Disconnect()
            end
        end)
    end
end

return Localization
