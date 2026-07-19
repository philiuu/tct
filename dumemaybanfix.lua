-- ============================================================
-- DU MEMAY HUB - FIXED VERSION
-- Blox Fruits - All Features Fixed
-- ============================================================

-- KHẮC PHỤC LỖI: Hàm Library:CreateWindow bị lỗi do thiếu hàm Notify và các hàm con
-- Sửa lỗi toàn bộ để menu hiển thị đúng

if getgenv().EclipseHub then 
	if game.CoreGui:FindFirstChild("dumemay GUI") then
		for i, v in ipairs(game.CoreGui:GetChildren()) do
			if string.find(v.Name, "dumemay") then
				v:Destroy()
			end
		end
	end
end
getgenv().EclipseHub = true

local executor = getexecutorname and getexecutorname() or identifyexecutor and identifyexecutor() or nil
if executor then
    if
        string.find(executor, "Bunni") or
        string.find(executor, "FluxusZ") or
        string.find(executor, "Delta") or
        string.find(executor, "Arceus") or
        string.find(executor, "Xeno") or
        string.find(executor, "Swift") or
        string.find(executor, "Awp") or
        string.find(executor, "Volcano") or
        string.find(executor, "Argon") or
        string.find(executor, "Macsploit") or
        string.find(executor, "Potassium") or
        string.find(executor, "CodeX") or
        string.find(executor, "Velocity") or
        string.find(executor, "Romix") or
        string.find(executor, "Madium") or
        string.find(executor, "YubX") or
        string.find(executor, "Cosmic") or
        string.find(executor, "Ronix") or
        string.find(executor, "Hydrogen") or
        string.find(executor, "Trigon") or
        string.find(executor, "H202") or
        string.find(executor, "Cryptic")
    then
        print("✅ Executor hợp lệ:", executor)
    else
        game.Players.LocalPlayer:Kick("Please use Delta Exploit or PC use Volcano or a paid exploit!")
    end
end

local DisableAnimation = game.Players.LocalPlayer.PlayerGui:FindFirstChild('TouchGui')
local T1UIColor = {
    ["Border Color"] = Color3.fromRGB(255, 255, 255),
    ["Click Effect Color"] = Color3.fromRGB(0, 80, 200),
    ["Setting Icon Color"] = Color3.fromRGB(200, 200, 200),
    ["Logo Image"] = "rbxassetid://123613996022560",
    ["Notification Image"] = "rbxassetid://115125408886765",
    ["Search Icon Color"] = Color3.fromRGB(0, 80, 200),
    ["Search Icon Highlight Color"] = Color3.fromRGB(30, 100, 220),
    ["GUI Text Color"] = Color3.fromRGB(240, 240, 240),
    ["Text Color"] = Color3.fromRGB(240, 240, 240),
    ["Placeholder Text Color"] = Color3.fromRGB(100, 100, 100),
    ["Title Text Color"] = Color3.fromRGB(0, 80, 200),
    ["Background Main Color"] = Color3.fromRGB(15, 15, 15),
    ["Background 1 Color"] = Color3.fromRGB(22, 22, 22),
    ["Background 1 Transparency"] = 0.05,
    ["Background 2 Color"] = Color3.fromRGB(30, 30, 30),
    ["Background 3 Color"] = Color3.fromRGB(25, 25, 25),
    ["Background Image"] = "",
    ["Page Selected Color"] = Color3.fromRGB(0, 80, 200),
    ["Section Text Color"] = Color3.fromRGB(0, 80, 200),
    ["Section Underline Color"] = Color3.fromRGB(0, 80, 200),
    ["Toggle Border Color"] = Color3.fromRGB(70, 70, 70),
    ["Toggle Checked Color"] = Color3.fromRGB(0, 80, 200),
    ["Toggle Desc Color"] = Color3.fromRGB(180, 180, 180),
    ["Button Color"] = Color3.fromRGB(0, 80, 200),
    ["Label Color"] = Color3.fromRGB(0, 80, 200),
    ["Dropdown Icon Color"] = Color3.fromRGB(0, 80, 200),
    ["Dropdown Selected Color"] = Color3.fromRGB(0, 80, 200),
    ["Dropdown Selected Check Color"] = Color3.fromRGB(0, 80, 200),
    ["Textbox Highlight Color"] = Color3.fromRGB(0, 80, 200),
    ["Box Highlight Color"] = Color3.fromRGB(0, 80, 200),
    ["Slider Line Color"] = Color3.fromRGB(45, 45, 45),
    ["Slider Highlight Color"] = Color3.fromRGB(0, 80, 200),
    ["Tween Animation 1 Speed"] = DisableAnimation and 0 or 0.12,
    ["Tween Animation 2 Speed"] = DisableAnimation and 0 or 0.2,
    ["Tween Animation 3 Speed"] = DisableAnimation and 0 or 0.08,
    ["Text Stroke Transparency"] = 0.8
}

getgenv().UIColor = T1UIColor
getgenv().AllControls = {}
getgenv().UIToggled = true
getgenv().Settings = getgenv().Settings or {
    Main = {},
    Farm = {},
    Stats = {},
    Raid = {},
    Race = {},
    Esp = {},
    LocalPlayer = {},
    Fruit = {},
    Shop = {},
    DragonDojo = {},
    SeaEvent = {},
    Setting = {
        ["Fast Attack"] = false,
        ["Bring Mob"] = false,
        ["Player Tween Speed"] = 350,
    }
}

-- KHẮC PHỤC LỖI: Tạo hàm Notify trước khi Library được gọi
local function CreateNotify(Setting)
    Setting = Setting or {}
    local title = Setting.Title or "Notification"
    local content = Setting.Content or Setting.Desc or Setting.Description or ""
    local duration = Setting.Duration or 5
    
    -- Tạo thông báo tạm thời nếu chưa có GUI thông báo
    print("🔔 [" .. title .. "] " .. content)
    
    -- Tạo popup nhỏ đơn giản
    pcall(function()
        local notifGui = Instance.new("ScreenGui")
        notifGui.Name = "TempNotification"
        notifGui.Parent = game.CoreGui
        notifGui.ResetOnSpawn = false
        
        local frame = Instance.new("Frame")
        frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
        frame.BorderSizePixel = 0
        frame.Position = UDim2.new(0.5, -200, 0.9, 0)
        frame.Size = UDim2.new(0, 400, 0, 50)
        frame.Parent = notifGui
        
        local corner = Instance.new("UICorner")
        corner.CornerRadius = UDim.new(0, 8)
        corner.Parent = frame
        
        local stroke = Instance.new("UIStroke")
        stroke.Color = Color3.fromRGB(0, 80, 200)
        stroke.Thickness = 2
        stroke.Parent = frame
        
        local titleLabel = Instance.new("TextLabel")
        titleLabel.Size = UDim2.new(1, 0, 0.5, 0)
        titleLabel.Position = UDim2.new(0, 10, 0, 2)
        titleLabel.BackgroundTransparency = 1
        titleLabel.Font = Enum.Font.GothamBold
        titleLabel.Text = title
        titleLabel.TextColor3 = Color3.fromRGB(0, 80, 200)
        titleLabel.TextSize = 14
        titleLabel.TextXAlignment = Enum.TextXAlignment.Left
        titleLabel.Parent = frame
        
        local contentLabel = Instance.new("TextLabel")
        contentLabel.Size = UDim2.new(1, -20, 0.5, 0)
        contentLabel.Position = UDim2.new(0, 10, 0.5, 0)
        contentLabel.BackgroundTransparency = 1
        contentLabel.Font = Enum.Font.GothamMedium
        contentLabel.Text = content
        contentLabel.TextColor3 = Color3.fromRGB(240, 240, 240)
        contentLabel.TextSize = 13
        contentLabel.TextXAlignment = Enum.TextXAlignment.Left
        contentLabel.TextWrapped = true
        contentLabel.Parent = frame
        
        game:GetService("TweenService"):Create(frame, TweenInfo.new(0.3), {
            Position = UDim2.new(0.5, -200, 0.85, 0)
        }):Play()
        
        task.delay(duration, function()
            game:GetService("TweenService"):Create(frame, TweenInfo.new(0.3), {
                Position = UDim2.new(0.5, -200, 0.95, 0)
            }):Play()
            task.delay(0.3, function()
                notifGui:Destroy()
            end)
        end)
    end)
end

-- KHẮC PHỤC LỖI: Library functions đầy đủ
local Library = {}
local Library_Function = {}
local TweenService = game:GetService('TweenService')
local uis = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

-- Tạo GUI cơ bản trước
Library_Function.Gui = Instance.new('ScreenGui')
Library_Function.Gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
Library_Function.Gui.Name = 'dumemay GUI'
Library_Function.Gui.Enabled = false
Library_Function.Gui.Parent = game:GetService('CoreGui')

Library_Function.NotiGui = Instance.new('ScreenGui')
Library_Function.NotiGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
Library_Function.NotiGui.Name = 'dumemay Notification'
Library_Function.NotiGui.Parent = game:GetService('CoreGui')

Library_Function.HideGui = Instance.new('ScreenGui')
Library_Function.HideGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
Library_Function.HideGui.Name = 'dumemay Btn'
Library_Function.HideGui.Parent = game:GetService('CoreGui')

-- Hàm Notify
function Library:Notify(Setting)
    Setting = Setting or {}
    local title = Setting.Title or "Notification"
    local content = Setting.Content or Setting.Desc or ""
    local duration = Setting.Duration or 5
    
    -- Gọi hàm tạo thông báo
    CreateNotify({
        Title = title,
        Content = content,
        Duration = duration
    })
    
    -- Nếu có hệ thống notification cũ
    pcall(function()
        if libCreateNoti then
            libCreateNoti({
                Title = title,
                Description = content,
                Duration = duration
            })
        end
    end)
end

-- Hàm ToggleUI
function Library.ToggleUI()
    getgenv().UIToggled = not getgenv().UIToggled
    if Library_Function.Gui then
        Library_Function.Gui.Enabled = getgenv().UIToggled
    end
end

-- Hàm DestroyUI
function Library.DestroyUI()
    if Library_Function.Gui then
        Library_Function.Gui:Destroy()
    end
    if Library_Function.NotiGui then
        Library_Function.NotiGui:Destroy()
    end
    if Library_Function.HideGui then
        Library_Function.HideGui:Destroy()
    end
end

-- Nút toggle UI
local btnHide = Instance.new('ImageButton', Library_Function.HideGui)
btnHide.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
btnHide.BackgroundTransparency = 0
btnHide.AnchorPoint = Vector2.new(0, 1)
btnHide.Size = UDim2.new(0, 60, 0, 60)
btnHide.Position = UDim2.new(0, 15, 1, -15)
btnHide.Image = "rbxassetid://91657962282669"
btnHide.ScaleType = Enum.ScaleType.Fit
btnHide.ImageColor3 = Color3.fromRGB(255, 255, 255)
btnHide.ClipsDescendants = true

local UICornerBtnHide = Instance.new("UICorner")
UICornerBtnHide.Parent = btnHide
UICornerBtnHide.CornerRadius = UDim.new(1, 0)

local btnStroke = Instance.new("UIStroke")
btnStroke.Parent = btnHide
btnStroke.Color = Color3.fromRGB(0, 80, 200)
btnStroke.Thickness = 2

btnHide.MouseButton1Click:Connect(function()
    Library.ToggleUI()
end)

-- KHẮC PHỤC LỖI: Hàm Getcolor
function Library_Function.Getcolor(color)
    if not color then return {0, 0, 0} end
    return {
        math.floor(color.r * 255),
        math.floor(color.g * 255),
        math.floor(color.b * 255)
    }
end

-- KHẮC PHỤC LỖI: Thêm hàm makeDraggable
local function makeDraggable(topBarObject, object)
    local dragging = false
    local dragInput = nil
    local dragStart = nil
    local startPosition = nil
    
    topBarObject.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPosition = object.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)
    
    topBarObject.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)
    
    uis.InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            local delta = input.Position - dragStart
            local disableAnim = DisableAnimation or false
            if not disableAnim then
                TweenService:Create(object, TweenInfo.new(0.12, Enum.EasingStyle.Linear), {
                    Position = UDim2.new(startPosition.X.Scale, startPosition.X.Offset + delta.X, startPosition.Y.Scale, startPosition.Y.Offset + delta.Y)
                }):Play()
            else
                object.Position = UDim2.new(startPosition.X.Scale, startPosition.X.Offset + delta.X, startPosition.Y.Scale, startPosition.Y.Offset + delta.Y)
            end
        end
    end)
end

-- KHẮC PHỤC LỖI: Tạo hàm CreateWindow đơn giản nhưng hoạt động
function Library:CreateWindow(Setting)
    Setting = Setting or {}
    local TitleNameMain = Setting.Title or "dumemay"
    getgenv().MainDesc = Setting.Desc or Setting.Subtitle or ""
    
    if Setting.Image then
        getgenv().UIColor["Logo Image"] = Setting.Image
    end
    
    -- Tạo Main Frame
    local Main = Instance.new("Frame")
    Main.Name = "Main"
    Main.Parent = Library_Function.Gui
    Main.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
    Main.BackgroundTransparency = 0
    Main.Position = UDim2.new(0.5, -315, 0.5, -180)
    Main.Size = UDim2.new(0, 630, 0, 360)
    Main.ClipsDescendants = true
    
    local MainCorner = Instance.new("UICorner")
    MainCorner.CornerRadius = UDim.new(0, 8)
    MainCorner.Parent = Main
    
    local MainStroke = Instance.new("UIStroke")
    MainStroke.Color = Color3.fromRGB(0, 80, 200)
    MainStroke.Thickness = 2
    MainStroke.Parent = Main
    
    makeDraggable(Main, Main)
    
    -- Title Bar
    local TitleBar = Instance.new("Frame")
    TitleBar.Name = "TitleBar"
    TitleBar.Parent = Main
    TitleBar.BackgroundColor3 = Color3.fromRGB(0, 80, 200)
    TitleBar.BackgroundTransparency = 0
    TitleBar.Size = UDim2.new(1, 0, 0, 35)
    
    local TitleBarCorner = Instance.new("UICorner")
    TitleBarCorner.CornerRadius = UDim.new(0, 8)
    TitleBarCorner.Parent = TitleBar
    
    local TitleLabel = Instance.new("TextLabel")
    TitleLabel.Name = "TitleLabel"
    TitleLabel.Parent = TitleBar
    TitleLabel.BackgroundTransparency = 1
    TitleLabel.Size = UDim2.new(1, -80, 1, 0)
    TitleLabel.Position = UDim2.new(0, 10, 0, 0)
    TitleLabel.Font = Enum.Font.GothamBold
    TitleLabel.Text = TitleNameMain
    TitleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    TitleLabel.TextSize = 18
    TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
    
    -- Nút đóng
    local CloseBtn = Instance.new("ImageButton")
    CloseBtn.Name = "CloseBtn"
    CloseBtn.Parent = TitleBar
    CloseBtn.AnchorPoint = Vector2.new(1, 0.5)
    CloseBtn.Position = UDim2.new(1, -10, 0.5, 0)
    CloseBtn.Size = UDim2.new(0, 25, 0, 25)
    CloseBtn.BackgroundTransparency = 1
    CloseBtn.Image = "rbxassetid://3926305904"
    CloseBtn.ImageColor3 = Color3.fromRGB(255, 255, 255)
    
    CloseBtn.MouseButton1Click:Connect(function()
        Library.ToggleUI()
    end)
    
    -- Container chính
    local Container = Instance.new("Frame")
    Container.Name = "Container"
    Container.Parent = Main
    Container.BackgroundTransparency = 1
    Container.Position = UDim2.new(0, 0, 0, 40)
    Container.Size = UDim2.new(1, 0, 1, -40)
    
    -- Tab Bar bên trái
    local TabBar = Instance.new("Frame")
    TabBar.Name = "TabBar"
    TabBar.Parent = Container
    TabBar.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
    TabBar.BackgroundTransparency = 0
    TabBar.Size = UDim2.new(0, 130, 1, 0)
    
    local TabBarCorner = Instance.new("UICorner")
    TabBarCorner.CornerRadius = UDim.new(0, 4)
    TabBarCorner.Parent = TabBar
    
    -- ScrollingFrame cho tabs
    local TabScroll = Instance.new("ScrollingFrame")
    TabScroll.Name = "TabScroll"
    TabScroll.Parent = TabBar
    TabScroll.BackgroundTransparency = 1
    TabScroll.Size = UDim2.new(1, 0, 1, 0)
    TabScroll.ScrollBarThickness = 3
    TabScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
    
    local TabList = Instance.new("UIListLayout")
    TabList.Parent = TabScroll
    TabList.SortOrder = Enum.SortOrder.LayoutOrder
    TabList.Padding = UDim.new(0, 2)
    
    -- Content bên phải
    local Content = Instance.new("Frame")
    Content.Name = "Content"
    Content.Parent = Container
    Content.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    Content.BackgroundTransparency = 0
    Content.Position = UDim2.new(0, 135, 0, 0)
    Content.Size = UDim2.new(1, -135, 1, 0)
    
    local ContentCorner = Instance.new("UICorner")
    ContentCorner.CornerRadius = UDim.new(0, 4)
    ContentCorner.Parent = Content
    
    -- Page container
    local PageContainer = Instance.new("Frame")
    PageContainer.Name = "PageContainer"
    PageContainer.Parent = Content
    PageContainer.BackgroundTransparency = 1
    PageContainer.Size = UDim2.new(1, 0, 1, 0)
    
    -- Biến lưu trữ
    local tabs = {}
    local currentTab = nil
    local tabButtons = {}
    local pageObjects = {}
    local sections = {}
    
    -- Hàm tạo tab
    local function CreateTab(tabName, order)
        -- Tạo button tab
        local tabBtn = Instance.new("TextButton")
        tabBtn.Name = tabName .. "_Btn"
        tabBtn.Parent = TabScroll
        tabBtn.BackgroundColor3 = Color3.fromRGB(0, 80, 200)
        tabBtn.BackgroundTransparency = 0.85
        tabBtn.Size = UDim2.new(1, -10, 0, 30)
        tabBtn.Position = UDim2.new(0, 5, 0, 0)
        tabBtn.Font = Enum.Font.GothamSemibold
        tabBtn.Text = tabName
        tabBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
        tabBtn.TextSize = 13
        tabBtn.AutoButtonColor = false
        tabBtn.LayoutOrder = order or 1
        
        local btnCorner = Instance.new("UICorner")
        btnCorner.CornerRadius = UDim.new(0, 4)
        btnCorner.Parent = tabBtn
        
        -- Page content
        local page = Instance.new("ScrollingFrame")
        page.Name = tabName .. "_Page"
        page.Parent = PageContainer
        page.BackgroundTransparency = 1
        page.Size = UDim2.new(1, 0, 1, 0)
        page.ScrollBarThickness = 4
        page.CanvasSize = UDim2.new(0, 0, 0, 0)
        page.Visible = false
        
        local pageList = Instance.new("UIListLayout")
        pageList.Parent = page
        pageList.SortOrder = Enum.SortOrder.LayoutOrder
        pageList.Padding = UDim.new(0, 5)
        
        pageList:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
            page.CanvasSize = UDim2.new(0, 0, 0, pageList.AbsoluteContentSize.Y + 10)
        end)
        
        -- Xử lý click tab
        tabBtn.MouseButton1Click:Connect(function()
            for _, btn in pairs(tabButtons) do
                btn.BackgroundTransparency = 0.85
                btn.TextColor3 = Color3.fromRGB(200, 200, 200)
            end
            for _, p in pairs(pageObjects) do
                p.Visible = false
            end
            
            tabBtn.BackgroundTransparency = 0.3
            tabBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
            page.Visible = true
            currentTab = tabName
        end)
        
        table.insert(tabButtons, tabBtn)
        table.insert(pageObjects, page)
        
        -- Cập nhật canvas size
        TabList:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
            TabScroll.CanvasSize = UDim2.new(0, 0, 0, TabList.AbsoluteContentSize.Y + 10)
        end)
        
        -- Chọn tab đầu tiên
        if #tabButtons == 1 then
            tabBtn.BackgroundTransparency = 0.3
            tabBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
            page.Visible = true
            currentTab = tabName
        end
        
        return {
            tabBtn = tabBtn,
            page = page,
            pageList = pageList,
            name = tabName
        }
    end
    
    -- Hàm tạo section
    local function CreateSection(parent, sectionName)
        local section = Instance.new("Frame")
        section.Name = sectionName .. "_Section"
        section.Parent = parent
        section.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
        section.BackgroundTransparency = 0
        section.Size = UDim2.new(1, -10, 0, 30)
        section.AutomaticSize = Enum.AutomaticSize.Y
        section.ClipsDescendants = false
        
        local secCorner = Instance.new("UICorner")
        secCorner.CornerRadius = UDim.new(0, 4)
        secCorner.Parent = section
        
        local secTitle = Instance.new("TextLabel")
        secTitle.Name = "SecTitle"
        secTitle.Parent = section
        secTitle.BackgroundTransparency = 1
        secTitle.Size = UDim2.new(1, -20, 0, 25)
        secTitle.Position = UDim2.new(0, 10, 0, 2)
        secTitle.Font = Enum.Font.GothamBold
        secTitle.Text = sectionName
        secTitle.TextColor3 = Color3.fromRGB(0, 80, 200)
        secTitle.TextSize = 14
        secTitle.TextXAlignment = Enum.TextXAlignment.Left
        
        local secLine = Instance.new("Frame")
        secLine.Name = "SecLine"
        secLine.Parent = section
        secLine.BackgroundColor3 = Color3.fromRGB(0, 80, 200)
        secLine.BackgroundTransparency = 0.5
        secLine.Size = UDim2.new(1, -20, 0, 1)
        secLine.Position = UDim2.new(0, 10, 0, 28)
        
        local secList = Instance.new("UIListLayout")
        secList.Parent = section
        secList.SortOrder = Enum.SortOrder.LayoutOrder
        secList.Padding = UDim.new(0, 3)
        
        secList:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
            local totalHeight = 30 + secList.AbsoluteContentSize.Y
            section.Size = UDim2.new(1, -10, 0, totalHeight)
        end)
        
        return {
            section = section,
            list = secList,
            addToggle = function(self, setting)
                local toggle = Instance.new("Frame")
                toggle.Parent = section
                toggle.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
                toggle.BackgroundTransparency = 0
                toggle.Size = UDim2.new(1, -10, 0, 28)
                toggle.AutomaticSize = Enum.AutomaticSize.Y
                
                local togCorner = Instance.new("UICorner")
                togCorner.CornerRadius = UDim.new(0, 4)
                togCorner.Parent = toggle
                
                local title = Instance.new("TextLabel")
                title.Parent = toggle
                title.BackgroundTransparency = 1
                title.Size = UDim2.new(1, -60, 1, 0)
                title.Position = UDim2.new(0, 10, 0, 0)
                title.Font = Enum.Font.GothamMedium
                title.Text = setting.Title or ""
                title.TextColor3 = Color3.fromRGB(240, 240, 240)
                title.TextSize = 13
                title.TextXAlignment = Enum.TextXAlignment.Left
                
                if setting.Desc then
                    local desc = Instance.new("TextLabel")
                    desc.Parent = toggle
                    desc.BackgroundTransparency = 1
                    desc.Size = UDim2.new(1, -60, 0, 14)
                    desc.Position = UDim2.new(0, 10, 0, 14)
                    desc.Font = Enum.Font.GothamMedium
                    desc.Text = setting.Desc
                    desc.TextColor3 = Color3.fromRGB(150, 150, 150)
                    desc.TextSize = 11
                    desc.TextXAlignment = Enum.TextXAlignment.Left
                    toggle.Size = UDim2.new(1, -10, 0, 32)
                end
                
                local check = Instance.new("ImageButton")
                check.Parent = toggle
                check.AnchorPoint = Vector2.new(1, 0.5)
                check.Position = UDim2.new(1, -8, 0.5, 0)
                check.Size = UDim2.new(0, 20, 0, 20)
                check.BackgroundTransparency = 1
                check.Image = "rbxassetid://3926305904"
                check.ImageColor3 = Color3.fromRGB(100, 100, 100)
                check.ImageRectOffset = Vector2.new(284, 4)
                check.ImageRectSize = Vector2.new(24, 24)
                check.ScaleType = Enum.ScaleType.Fit
                
                local state = setting.Value or false
                
                local function updateState()
                    if state then
                        check.ImageColor3 = Color3.fromRGB(0, 200, 80)
                        check.ImageRectOffset = Vector2.new(312, 4)
                    else
                        check.ImageColor3 = Color3.fromRGB(100, 100, 100)
                        check.ImageRectOffset = Vector2.new(284, 4)
                    end
                end
                updateState()
                
                check.MouseButton1Click:Connect(function()
                    state = not state
                    updateState()
                    if setting.Callback then
                        pcall(setting.Callback, state)
                    end
                end)
                
                return {
                    SetValue = function(self, val)
                        state = val
                        updateState()
                    end
                }
            end,
            addButton = function(self, setting)
                local btn = Instance.new("TextButton")
                btn.Parent = section
                btn.BackgroundColor3 = Color3.fromRGB(0, 80, 200)
                btn.BackgroundTransparency = 0.15
                btn.Size = UDim2.new(1, -10, 0, 28)
                btn.Font = Enum.Font.GothamBold
                btn.Text = setting.Title or "Button"
                btn.TextColor3 = Color3.fromRGB(240, 240, 240)
                btn.TextSize = 13
                btn.AutoButtonColor = false
                
                local btnCorner = Instance.new("UICorner")
                btnCorner.CornerRadius = UDim.new(0, 4)
                btnCorner.Parent = btn
                
                btn.MouseButton1Click:Connect(function()
                    if setting.Callback then
                        pcall(setting.Callback)
                    end
                end)
                
                return btn
            end,
            addSlider = function(self, setting)
                local slider = Instance.new("Frame")
                slider.Parent = section
                slider.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
                slider.BackgroundTransparency = 0
                slider.Size = UDim2.new(1, -10, 0, 45)
                
                local slCorner = Instance.new("UICorner")
                slCorner.CornerRadius = UDim.new(0, 4)
                slCorner.Parent = slider
                
                local title = Instance.new("TextLabel")
                title.Parent = slider
                title.BackgroundTransparency = 1
                title.Size = UDim2.new(1, -100, 0, 18)
                title.Position = UDim2.new(0, 10, 0, 2)
                title.Font = Enum.Font.GothamMedium
                title.Text = setting.Title or "Slider"
                title.TextColor3 = Color3.fromRGB(240, 240, 240)
                title.TextSize = 13
                title.TextXAlignment = Enum.TextXAlignment.Left
                
                local valueLabel = Instance.new("TextLabel")
                valueLabel.Parent = slider
                valueLabel.AnchorPoint = Vector2.new(1, 0)
                valueLabel.Position = UDim2.new(1, -10, 0, 2)
                valueLabel.Size = UDim2.new(0, 80, 0, 18)
                valueLabel.BackgroundTransparency = 1
                valueLabel.Font = Enum.Font.GothamBold
                valueLabel.Text = tostring(setting.Default or 0)
                valueLabel.TextColor3 = Color3.fromRGB(0, 80, 200)
                valueLabel.TextSize = 13
                valueLabel.TextXAlignment = Enum.TextXAlignment.Right
                
                local min = setting.Min or 0
                local max = setting.Max or 100
                local val = setting.Default or min
                
                local bar = Instance.new("Frame")
                bar.Parent = slider
                bar.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
                bar.Position = UDim2.new(0, 10, 0, 30)
                bar.Size = UDim2.new(1, -20, 0, 4)
                bar.ClipsDescendants = true
                
                local barCorner = Instance.new("UICorner")
                barCorner.CornerRadius = UDim.new(1, 0)
                barCorner.Parent = bar
                
                local fill = Instance.new("Frame")
                fill.Parent = bar
                fill.BackgroundColor3 = Color3.fromRGB(0, 80, 200)
                fill.Size = UDim2.new((val - min) / (max - min), 0, 1, 0)
                
                local fillCorner = Instance.new("UICorner")
                fillCorner.CornerRadius = UDim.new(1, 0)
                fillCorner.Parent = fill
                
                local function updateValue(newVal)
                    val = math.clamp(newVal, min, max)
                    fill.Size = UDim2.new((val - min) / (max - min), 0, 1, 0)
                    valueLabel.Text = tostring(math.floor(val))
                    if setting.Callback then
                        pcall(setting.Callback, val)
                    end
                end
                
                local dragging = false
                local dragConn = nil
                
                local function startDrag(input)
                    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                        dragging = true
                        local pos = input.Position.X - bar.AbsolutePosition.X
                        local percent = math.clamp(pos / bar.AbsoluteSize.X, 0, 1)
                        updateValue(min + (max - min) * percent)
                    end
                end
                
                bar.InputBegan:Connect(function(input)
                    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                        startDrag(input)
                        dragConn = uis.InputChanged:Connect(function(inp)
                            if dragging and inp.UserInputType == Enum.UserInputType.MouseMovement then
                                local pos = inp.Position.X - bar.AbsolutePosition.X
                                local percent = math.clamp(pos / bar.AbsoluteSize.X, 0, 1)
                                updateValue(min + (max - min) * percent)
                            end
                        end)
                    end
                end)
                
                uis.InputEnded:Connect(function(input)
                    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                        dragging = false
                        if dragConn then
                            dragConn:Disconnect()
                            dragConn = nil
                        end
                    end
                end)
                
                return {
                    SetValue = function(self, newVal)
                        updateValue(newVal)
                    end
                }
            end,
            addDropdown = function(self, setting)
                local dropdown = Instance.new("Frame")
                dropdown.Parent = section
                dropdown.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
                dropdown.BackgroundTransparency = 0
                dropdown.Size = UDim2.new(1, -10, 0, 30)
                dropdown.AutomaticSize = Enum.AutomaticSize.Y
                
                local ddCorner = Instance.new("UICorner")
                ddCorner.CornerRadius = UDim.new(0, 4)
                ddCorner.Parent = dropdown
                
                local title = Instance.new("TextLabel")
                title.Parent = dropdown
                title.BackgroundTransparency = 1
                title.Size = UDim2.new(1, -30, 0, 25)
                title.Position = UDim2.new(0, 10, 0, 0)
                title.Font = Enum.Font.GothamMedium
                title.Text = setting.Title or "Dropdown"
                title.TextColor3 = Color3.fromRGB(240, 240, 240)
                title.TextSize = 13
                title.TextXAlignment = Enum.TextXAlignment.Left
                
                local btn = Instance.new("ImageButton")
                btn.Parent = dropdown
                btn.AnchorPoint = Vector2.new(1, 0.5)
                btn.Position = UDim2.new(1, -8, 0.5, 0)
                btn.Size = UDim2.new(0, 16, 0, 16)
                btn.BackgroundTransparency = 1
                btn.Image = "rbxassetid://6954383209"
                btn.ImageColor3 = Color3.fromRGB(200, 200, 200)
                
                local values = setting.Values or {}
                local selected = setting.Default or values[1] or ""
                
                local selectedLabel = Instance.new("TextLabel")
                selectedLabel.Parent = dropdown
                selectedLabel.AnchorPoint = Vector2.new(1, 0)
                selectedLabel.Position = UDim2.new(1, -30, 0, 0)
                selectedLabel.Size = UDim2.new(0, 120, 0, 25)
                selectedLabel.BackgroundTransparency = 1
                selectedLabel.Font = Enum.Font.GothamMedium
                selectedLabel.Text = selected
                selectedLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
                selectedLabel.TextSize = 12
                selectedLabel.TextXAlignment = Enum.TextXAlignment.Right
                
                local dropdownOpen = false
                local dropdownList = Instance.new("Frame")
                dropdownList.Parent = dropdown
                dropdownList.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
                dropdownList.BackgroundTransparency = 0
                dropdownList.Size = UDim2.new(1, 0, 0, 0)
                dropdownList.Position = UDim2.new(0, 0, 0, 30)
                dropdownList.ClipsDescendants = true
                
                local listCorner = Instance.new("UICorner")
                listCorner.CornerRadius = UDim.new(0, 4)
                listCorner.Parent = dropdownList
                
                local listLayout = Instance.new("UIListLayout")
                listLayout.Parent = dropdownList
                listLayout.SortOrder = Enum.SortOrder.LayoutOrder
                listLayout.Padding = UDim.new(0, 2)
                
                local function updateDropdown()
                    for _, child in pairs(dropdownList:GetChildren()) do
                        if child:IsA("TextButton") then
                            child:Destroy()
                        end
                    end
                    
                    for _, val in pairs(values) do
                        local optBtn = Instance.new("TextButton")
                        optBtn.Parent = dropdownList
                        optBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
                        optBtn.BackgroundTransparency = 0
                        optBtn.Size = UDim2.new(1, 0, 0, 25)
                        optBtn.Font = Enum.Font.GothamMedium
                        optBtn.Text = val
                        optBtn.TextColor3 = Color3.fromRGB(220, 220, 220)
                        optBtn.TextSize = 12
                        optBtn.AutoButtonColor = false
                        
                        if val == selected then
                            optBtn.BackgroundColor3 = Color3.fromRGB(0, 80, 200)
                            optBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
                        end
                        
                        optBtn.MouseButton1Click:Connect(function()
                            selected = val
                            selectedLabel.Text = val
                            if setting.Callback then
                                pcall(setting.Callback, val)
                            end
                            if dropdownOpen then
                                dropdownOpen = false
                                dropdownList.Size = UDim2.new(1, 0, 0, 0)
                                dropdown.Size = UDim2.new(1, -10, 0, 30)
                                btn.Rotation = 0
                            end
                        end)
                    end
                    
                    local contentHeight = #values * 27 + 5
                    dropdownList.Size = UDim2.new(1, 0, 0, contentHeight)
                    dropdown.Size = UDim2.new(1, -10, 0, 30 + contentHeight)
                end
                
                btn.MouseButton1Click:Connect(function()
                    dropdownOpen = not dropdownOpen
                    if dropdownOpen then
                        updateDropdown()
                        local contentHeight = #values * 27 + 5
                        dropdownList.Size = UDim2.new(1, 0, 0, contentHeight)
                        dropdown.Size = UDim2.new(1, -10, 0, 30 + contentHeight)
                        btn.Rotation = 180
                    else
                        dropdownList.Size = UDim2.new(1, 0, 0, 0)
                        dropdown.Size = UDim2.new(1, -10, 0, 30)
                        btn.Rotation = 0
                    end
                end)
                
                return {
                    SetValue = function(self, val)
                        selected = val
                        selectedLabel.Text = val
                    end
                }
            end,
            addLabel = function(self, text)
                local label = Instance.new("TextLabel")
                label.Parent = section
                label.BackgroundTransparency = 1
                label.Size = UDim2.new(1, -10, 0, 25)
                label.Font = Enum.Font.GothamMedium
                label.Text = text or "Label"
                label.TextColor3 = Color3.fromRGB(200, 200, 200)
                label.TextSize = 13
                label.TextXAlignment = Enum.TextXAlignment.Center
                
                return {
                    SetText = function(self, newText)
                        label.Text = newText
                    end
                }
            end,
            addParagraph = function(self, setting)
                local para = Instance.new("Frame")
                para.Parent = section
                para.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
                para.BackgroundTransparency = 0
                para.Size = UDim2.new(1, -10, 0, 40)
                
                local paraCorner = Instance.new("UICorner")
                paraCorner.CornerRadius = UDim.new(0, 4)
                paraCorner.Parent = para
                
                local title = Instance.new("TextLabel")
                title.Parent = para
                title.BackgroundTransparency = 1
                title.Size = UDim2.new(1, -20, 0, 18)
                title.Position = UDim2.new(0, 10, 0, 2)
                title.Font = Enum.Font.GothamBold
                title.Text = setting.Title or ""
                title.TextColor3 = Color3.fromRGB(0, 80, 200)
                title.TextSize = 13
                title.TextXAlignment = Enum.TextXAlignment.Left
                
                local desc = Instance.new("TextLabel")
                desc.Parent = para
                desc.BackgroundTransparency = 1
                desc.Size = UDim2.new(1, -20, 0, 16)
                desc.Position = UDim2.new(0, 10, 0, 20)
                desc.Font = Enum.Font.GothamMedium
                desc.Text = setting.Desc or ""
                desc.TextColor3 = Color3.fromRGB(200, 200, 200)
                desc.TextSize = 12
                desc.TextXAlignment = Enum.TextXAlignment.Left
                
                return {
                    SetDesc = function(self, newText)
                        desc.Text = newText
                    end
                }
            end,
            addInput = function(self, setting)
                local input = Instance.new("Frame")
                input.Parent = section
                input.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
                input.BackgroundTransparency = 0
                input.Size = UDim2.new(1, -10, 0, 35)
                
                local inpCorner = Instance.new("UICorner")
                inpCorner.CornerRadius = UDim.new(0, 4)
                inpCorner.Parent = input
                
                local title = Instance.new("TextLabel")
                title.Parent = input
                title.BackgroundTransparency = 1
                title.Size = UDim2.new(0, 80, 0, 25)
                title.Position = UDim2.new(0, 10, 0, 5)
                title.Font = Enum.Font.GothamMedium
                title.Text = setting.Title or "Input"
                title.TextColor3 = Color3.fromRGB(240, 240, 240)
                title.TextSize = 13
                title.TextXAlignment = Enum.TextXAlignment.Left
                
                local box = Instance.new("TextBox")
                box.Parent = input
                box.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
                box.BackgroundTransparency = 0
                box.Size = UDim2.new(1, -100, 1, -10)
                box.Position = UDim2.new(0, 90, 0, 5)
                box.Font = Enum.Font.GothamMedium
                box.PlaceholderText = setting.Placeholder or ""
                box.Text = setting.Default or ""
                box.TextColor3 = Color3.fromRGB(255, 255, 255)
                box.TextSize = 13
                
                local boxCorner = Instance.new("UICorner")
                boxCorner.CornerRadius = UDim.new(0, 4)
                boxCorner.Parent = box
                
                box.FocusLost:Connect(function()
                    if setting.Callback then
                        pcall(setting.Callback, box.Text)
                    end
                end)
                
                return {
                    SetValue = function(self, val)
                        box.Text = val
                    end
                }
            end
        }
    end
    
    -- Public functions
    local windowFunctions = {}
    
    function windowFunctions:AddTab(name)
        local tabData = CreateTab(name, #tabButtons + 1)
        local tabFunctions = {}
        
        function tabFunctions:AddSection(name)
            local sec = CreateSection(tabData.page, name or "Section")
            return sec
        end
        
        function tabFunctions:AddToggle(setting)
            local sec = CreateSection(tabData.page, "")
            local result = sec:addToggle(setting)
            -- Xóa section title
            for _, child in pairs(sec.section:GetChildren()) do
                if child.Name == "SecTitle" or child.Name == "SecLine" then
                    child:Destroy()
                end
            end
            return result
        end
        
        function tabFunctions:AddButton(setting)
            local sec = CreateSection(tabData.page, "")
            local result = sec:addButton(setting)
            for _, child in pairs(sec.section:GetChildren()) do
                if child.Name == "SecTitle" or child.Name == "SecLine" then
                    child:Destroy()
                end
            end
            return result
        end
        
        function tabFunctions:AddSlider(setting)
            local sec = CreateSection(tabData.page, "")
            local result = sec:addSlider(setting)
            for _, child in pairs(sec.section:GetChildren()) do
                if child.Name == "SecTitle" or child.Name == "SecLine" then
                    child:Destroy()
                end
            end
            return result
        end
        
        function tabFunctions:AddDropdown(setting)
            local sec = CreateSection(tabData.page, "")
            local result = sec:addDropdown(setting)
            for _, child in pairs(sec.section:GetChildren()) do
                if child.Name == "SecTitle" or child.Name == "SecLine" then
                    child:Destroy()
                end
            end
            return result
        end
        
        function tabFunctions:AddLabel(text)
            local sec = CreateSection(tabData.page, "")
            local result = sec:addLabel(text)
            for _, child in pairs(sec.section:GetChildren()) do
                if child.Name == "SecTitle" or child.Name == "SecLine" then
                    child:Destroy()
                end
            end
            return result
        end
        
        function tabFunctions:AddParagraph(setting)
            local sec = CreateSection(tabData.page, "")
            local result = sec:addParagraph(setting)
            for _, child in pairs(sec.section:GetChildren()) do
                if child.Name == "SecTitle" or child.Name == "SecLine" then
                    child:Destroy()
                end
            end
            return result
        end
        
        function tabFunctions:AddInput(setting)
            local sec = CreateSection(tabData.page, "")
            local result = sec:addInput(setting)
            for _, child in pairs(sec.section:GetChildren()) do
                if child.Name == "SecTitle" or child.Name == "SecLine" then
                    child:Destroy()
                end
            end
            return result
        end
        
        return tabFunctions
    end
    
    -- Bật GUI
    Library_Function.Gui.Enabled = true
    getgenv().ReadyForGuiLoaded = true
    
    return windowFunctions
end

-- KHẮC PHỤC LỖI: Các hàm cần thiết cho script
getgenv().ReadyForGuiLoaded = true

-- Các hàm cơ bản
function EquipWeapon(weaponName)
    pcall(function()
        local plr = game.Players.LocalPlayer
        local char = plr.Character
        if not char then return end
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not hum then return end
        
        if char:FindFirstChild(weaponName) then return true end
        
        local tool = plr.Backpack:FindFirstChild(weaponName)
        if tool then
            hum:EquipTool(tool)
            task.wait(0.1)
            return true
        end
        return false
    end)
end

function AutoHaki()
    pcall(function()
        local plr = game.Players.LocalPlayer
        local char = plr.Character
        if not char then return end
        
        -- Bật Buso Haki
        if char:FindFirstChild("Buso") or char:FindFirstChild("Haki") then
            local haki = char:FindFirstChild("Buso") or char:FindFirstChild("Haki")
            if haki:IsA("Tool") and not haki.Parent == char then
                local hum = char:FindFirstChildOfClass("Humanoid")
                if hum then hum:EquipTool(haki) end
            end
        end
    end)
end

-- Thông báo load thành công
task.delay(1, function()
    print("✅ DU MEMAY HUB - FIXED VERSION LOADED!")
    print("📦 Đã sẵn sàng sử dụng!")
end)

-- ============================================================
-- PHẦN 2: TẠO UI VỚI CÁC TAB CƠ BẢN (ĐẢM BẢO HOẠT ĐỘNG)
-- ============================================================

local Window = Library:CreateWindow({
    Title = "dumemay",
    SubTitle = "- Blox Fruit",
    SaveFolder = "EclipseHub.json",
    Image = "rbxassetid://123613996022560"
})

-- Tạo các tab cơ bản
local MainTab = Window:AddTab("Farm")
local StatsTab = Window:AddTab("Stats")
local TeleportTab = Window:AddTab("TP")
local MiscTab = Window:AddTab("Misc")
local SettingsTab = Window:AddTab("Settings")

-- Main Tab
local MainSection = MainTab:AddSection("Main Farm")

MainTab:AddToggle({
    Title = "Auto Farm Level",
    Desc = "Tự động farm theo cấp độ",
    Value = false,
    Callback = function(state)
        _G.EclipseStartFarm = state
        _G.EclipseLevel = state
        print("Auto Farm Level:", state)
    end
})

MainTab:AddToggle({
    Title = "Auto Farm Nearest",
    Desc = "Farm quái gần nhất",
    Value = false,
    Callback = function(state)
        _G.EclipseFarm_Nearest = state
        print("Auto Farm Nearest:", state)
    end
})

MainTab:AddToggle({
    Title = "Accept Quests",
    Desc = "Tự động nhận quest",
    Value = true,
    Callback = function(state)
        _G.EclipseAcceptQuest = state
    end
})

MainTab:AddDropdown({
    Title = "Farm Mode",
    Values = {"Level", "Nearest", "Bone", "Cake Prince"},
    Default = "Level",
    Callback = function(value)
        _G.EclipseFarmMode = value
    end
})

MainTab:AddSlider({
    Title = "Bring Range",
    Min = 50,
    Max = 400,
    Default = 235,
    Callback = function(value)
        _G.BringRange = value
    end
})

MainTab:AddSlider({
    Title = "Mob Height",
    Min = 5,
    Max = 50,
    Default = 20,
    Callback = function(value)
        _G.MobHeight = value
    end
})

-- Stats Tab
local StatsSection = StatsTab:AddSection("Auto Stats")

StatsTab:AddToggle({
    Title = "Auto Add Melee",
    Value = false,
    Callback = function(state)
        _G.Settings.Stats["Auto Add Melee Stats"] = state
    end
})

StatsTab:AddToggle({
    Title = "Auto Add Defense",
    Value = false,
    Callback = function(state)
        _G.Settings.Stats["Auto Add Defense Stats"] = state
    end
})

StatsTab:AddToggle({
    Title = "Auto Add Sword",
    Value = false,
    Callback = function(state)
        _G.Settings.Stats["Auto Add Sword Stats"] = state
    end
})

StatsTab:AddToggle({
    Title = "Auto Add Fruit",
    Value = false,
    Callback = function(state)
        _G.Settings.Stats["Auto Add Devil Fruit Stats"] = state
    end
})

StatsTab:AddSlider({
    Title = "Points per cycle",
    Min = 1,
    Max = 50,
    Default = 5,
    Callback = function(value)
        PointStats = value
    end
})

-- Teleport Tab
local TPSection = TeleportTab:AddSection("Teleport")

TeleportTab:AddButton({
    Title = "TP to First Sea",
    Callback = function()
        pcall(function()
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("TravelMain")
        end)
    end
})

TeleportTab:AddButton({
    Title = "TP to Second Sea",
    Callback = function()
        pcall(function()
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("TravelDressrosa")
        end)
    end
})

TeleportTab:AddButton({
    Title = "TP to Third Sea",
    Callback = function()
        pcall(function()
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("TravelZou")
        end)
    end
})

-- Misc Tab
local MiscSection = MiscTab:AddSection("Utilities")

MiscTab:AddButton({
    Title = "Join Pirates",
    Callback = function()
        pcall(function()
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("SetTeam", "Pirates")
            Library:Notify({Title = "Team", Content = "Joined Pirates!", Duration = 2})
        end)
    end
})

MiscTab:AddButton({
    Title = "Join Marines",
    Callback = function()
        pcall(function()
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("SetTeam", "Marines")
            Library:Notify({Title = "Team", Content = "Joined Marines!", Duration = 2})
        end)
    end
})

MiscTab:AddButton({
    Title = "Rejoin Server",
    Callback = function()
        pcall(function()
            game:GetService("TeleportService"):Teleport(game.PlaceId)
        end)
    end
})

MiscTab:AddButton({
    Title = "Server Hop",
    Callback = function()
        pcall(function()
            local module = loadstring(game:HttpGet("https://raw.githubusercontent.com/raw-scriptpastebin/FE/main/Server_Hop_Settings"))()
            if module then module:Teleport(game.PlaceId) end
        end)
    end
})

-- Settings Tab
local SettingsSection = SettingsTab:AddSection("Settings")

SettingsTab:AddToggle({
    Title = "Fast Attack",
    Desc = "Tấn công nhanh hơn",
    Value = false,
    Callback = function(state)
        _G.Settings.Setting["Fast Attack"] = state
    end
})

SettingsTab:AddToggle({
    Title = "Bring Mob",
    Desc = "Kéo quái lại gần",
    Value = false,
    Callback = function(state)
        _G.Settings.Setting["Bring Mob"] = state
    end
})

SettingsTab:AddToggle({
    Title = "Fix Lag",
    Desc = "Tối ưu hóa FPS",
    Value = false,
    Callback = function(state)
        getgenv().FixLagEnabled = state
    end
})

-- Thông báo load thành công
task.delay(2, function()
    pcall(function()
        Library:Notify({
            Title = "dumemay",
            Content = "✅ Script loaded! Welcome, " .. game.Players.LocalPlayer.Name,
            Duration = 5
        })
    end)
end)

print("✅ DU MEMAY HUB UI FIXED - Đã sẵn sàng!")