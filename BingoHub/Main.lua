
-- Anime Crusader X | Bingo Hub
-- v1.0.0 Beta
-- Lee Script
-- First Ever Script i made pls no hate
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")

local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "AnimeCrusaderXBingoHub"
gui.ResetOnSpawn = false

local success = pcall(function()
    gui.Parent = gethui()
end)

if not success then
    gui.Parent = game:GetService("CoreGui")
end

local C = {
    bg = Color3.fromRGB(13,14,18),
    panel = Color3.fromRGB(19,20,26),
    card = Color3.fromRGB(25,26,33),
    blue = Color3.fromRGB(65,133,225),
    white = Color3.fromRGB(235,237,244),
    gray = Color3.fromRGB(135,139,151)
}

local function new(class, props, parent)
    local obj = Instance.new(class)
    for k,v in pairs(props) do
        obj[k] = v
    end
    obj.Parent = parent
    return obj
end

local function round(obj, n)
    new("UICorner", {
        CornerRadius = UDim.new(0,n)
    }, obj)
end

local function label(parent, text, pos, size, color, font, ts)
    return new("TextLabel", {
        Position = pos,
        Size = size,
        BackgroundTransparency = 1,
        Text = text,
        TextColor3 = color or C.white,
        Font = font or Enum.Font.Gotham,
        TextSize = ts or 15,
        TextXAlignment = Enum.TextXAlignment.Left
    }, parent)
end

local main = new("Frame", {
    Size = UDim2.fromOffset(850,550),
    Position = UDim2.new(.5,-425,.5,-275),
    BackgroundColor3 = C.bg,
    BorderSizePixel = 0
},gui)
round(main,10)

-- HEADER

local header = new("Frame", {
    Size = UDim2.new(1,0,0,65),
    BackgroundColor3 = C.panel,
    BorderSizePixel = 0
},main)
round(header,10)

new("Frame",{
    Size = UDim2.new(1,0,0,10),
    Position = UDim2.new(0,0,1,-10),
    BackgroundColor3 = C.panel,
    BorderSizePixel = 0
},header)

local dot = new("Frame",{
    Size = UDim2.fromOffset(11,11),
    Position = UDim2.fromOffset(20,27),
    BackgroundColor3 = C.blue,
    BorderSizePixel = 0
},header)
round(dot,20)

label(header,"Anime Crusader X | Bingo Hub",
    UDim2.fromOffset(45,10),
    UDim2.fromOffset(390,45),
    C.white,Enum.Font.GothamBold,21)

label(header,"v1.0.0",
    UDim2.fromOffset(445,17),
    UDim2.fromOffset(65,30),
    C.blue,Enum.Font.GothamBold,14)

label(header,"Beta",
    UDim2.fromOffset(515,17),
    UDim2.fromOffset(55,30),
    C.gray,Enum.Font.GothamBold,14)

local minimize = new("TextButton",{
    Size = UDim2.fromOffset(45,45),
    Position = UDim2.new(1,-115,0,8),
    Text = "—",
    TextSize = 24,
    TextColor3 = C.gray,
    BackgroundTransparency = 1
},header)

local close = new("TextButton",{
    Size = UDim2.fromOffset(45,45),
    Position = UDim2.new(1,-55,0,8),
    Text = "×",
    TextSize = 30,
    TextColor3 = Color3.fromRGB(220,125,135),
    BackgroundTransparency = 1
},header)

-- DRAGGING

local dragging, dragStart, startPos = false,nil,nil

header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position-dragStart
        main.Position = UDim2.new(
            startPos.X.Scale,startPos.X.Offset+delta.X,
            startPos.Y.Scale,startPos.Y.Offset+delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

local minimized = false

minimize.MouseButton1Click:Connect(function()
    minimized = not minimized
    main:TweenSize(
        minimized and UDim2.fromOffset(850,65)
        or UDim2.fromOffset(850,550),
        Enum.EasingDirection.Out,
        Enum.EasingStyle.Quad,.2,true
    )
end)

close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

-- SIDEBAR

local sidebar = new("Frame",{
    Size = UDim2.new(0,290,1,-65),
    Position = UDim2.fromOffset(0,65),
    BackgroundColor3 = C.panel,
    BorderSizePixel = 0
},main)

local search = new("TextBox",{
    Size = UDim2.new(1,-40,0,42),
    Position = UDim2.fromOffset(20,25),
    BackgroundColor3 = C.card,
    PlaceholderText = "⌕  Search...",
    PlaceholderColor3 = C.gray,
    Text = "",
    TextColor3 = C.white,
    TextSize = 15,
    Font = Enum.Font.Gotham,
    ClearTextOnFocus = false
},sidebar)
round(search,7)

label(sidebar,"MODES",
    UDim2.fromOffset(20,85),
    UDim2.fromOffset(200,25),
    C.gray,Enum.Font.GothamBold,12)

local content = new("ScrollingFrame",{
    Size = UDim2.new(1,-290,1,-65),
    Position = UDim2.new(0,290,0,65),
    BackgroundColor3 = C.bg,
    BorderSizePixel = 0,
    ScrollBarThickness = 3,
    CanvasSize = UDim2.new(0,0,0,650)
},main)

new("UIPadding",{
    PaddingTop = UDim.new(0,25),
    PaddingLeft = UDim.new(0,25),
    PaddingRight = UDim.new(0,25)
},content)

local modes = {
    {"↪","Loop"},
    {"☷","Quests"},
    {"◫","Story"},
    {"∞","Infinite"},
    {"♛","Legend Stages"},
    {"♙","Raids"}
}

local buttons = {}
local currentMode = "Loop"

local function card(y,h)
    local f = new("Frame",{
        Position = UDim2.fromOffset(0,y),
        Size = UDim2.new(1,-5,0,h),
        BackgroundColor3 = C.card,
        BorderSizePixel = 0
    },content)
    round(f,9)
    return f
end

local function drop(parent,text,y,options)
    local b = new("TextButton",{
        Size = UDim2.fromOffset(260,45),
        Position = UDim2.new(1,-280,0,y),
        BackgroundColor3 = C.bg,
        Text = text.."       ﹀",
        TextColor3 = C.white,
        TextSize = 15,
        Font = Enum.Font.Gotham,
        AutoButtonColor = false
    },parent)
    round(b,7)

    local opened = false
    local holder

    b.MouseButton1Click:Connect(function()
        if holder then
            holder:Destroy()
            holder = nil
        end

        opened = not opened
        if not opened then return end

        holder = new("Frame",{
            Position = UDim2.new(1,-280,0,y+47),
            Size = UDim2.fromOffset(260,#options*34),
            BackgroundColor3 = C.panel,
            BorderSizePixel = 0,
            ZIndex = 10
        },parent)
        round(holder,7)

        for i,opt in ipairs(options) do
            local choice = new("TextButton",{
                Position = UDim2.fromOffset(0,(i-1)*34),
                Size = UDim2.new(1,0,0,34),
                BackgroundTransparency = 1,
                Text = opt,
                TextColor3 = C.white,
                TextSize = 14,
                Font = Enum.Font.Gotham,
                ZIndex = 11
            },holder)

            choice.MouseButton1Click:Connect(function()
                b.Text = opt.."       ﹀"
                holder:Destroy()
                holder = nil
                opened = false
            end)
        end
    end)
end

local function render(mode)
    currentMode = mode

    for _,v in ipairs(content:GetChildren()) do
        if v:IsA("GuiObject") and v.Name ~= "UIPadding" then
            v:Destroy()
        end
    end

    if mode == "Loop" then
        local a = card(0,105)
        label(a,"Entries",UDim2.fromOffset(20,15),UDim2.fromOffset(200,25),C.white,Enum.Font.GothamBold,18)
        label(a,"Run in the order you...",UDim2.fromOffset(20,47),UDim2.fromOffset(210,25),C.gray)
        drop(a,"Summer Hunt",25,{"Summer Hunt","None","Other"})

        local b = card(120,105)
        label(b,"Jump In",UDim2.fromOffset(20,15),UDim2.fromOffset(200,25),C.white,Enum.Font.GothamBold,18)
        label(b,"Challenges played...",UDim2.fromOffset(20,47),UDim2.fromOffset(210,25),C.gray)
        drop(b,"None",25,{"None","Summer Hunt","Other"})

        local c = card(240,105)
        label(c,"Auto Loop",UDim2.fromOffset(20,15),UDim2.fromOffset(200,25),C.white,Enum.Font.GothamBold,18)
        label(c,"Joins, plays and repeats your entries.",UDim2.fromOffset(20,48),UDim2.fromOffset(350,25),C.gray,Enum.Font.Gotham,14)

        local toggle = new("TextButton",{
            Size = UDim2.fromOffset(38,24),
            Position = UDim2.new(1,-65,0,40),
            BackgroundColor3 = Color3.fromRGB(65,67,76),
            Text = ""
        },c)
        round(toggle,20)

        local knob = new("Frame",{
            Size = UDim2.fromOffset(18,18),
            Position = UDim2.fromOffset(3,3),
            BackgroundColor3 = C.white,
            BorderSizePixel = 0
        },toggle)
        round(knob,20)

        local enabled = false
        toggle.MouseButton1Click:Connect(function()
            enabled = not enabled

            TweenService:Create(toggle,TweenInfo.new(.2),{
                BackgroundColor3 = enabled and C.blue or Color3.fromRGB(65,67,76)
            }):Play()

            TweenService:Create(knob,TweenInfo.new(.2),{
                Position = enabled and UDim2.fromOffset(17,3) or UDim2.fromOffset(3,3)
            }):Play()
        end)

        label(content,"Loop Order",UDim2.fromOffset(20,365),UDim2.fromOffset(300,30),C.white,Enum.Font.GothamBold,18)
        label(content,"1. Summer Hunt",UDim2.fromOffset(20,397),UDim2.fromOffset(300,25),C.gray)
        label(content,"How the loop works",UDim2.fromOffset(20,450),UDim2.fromOffset(300,30),C.white,Enum.Font.GothamBold,18)
        label(content,"Visual demonstration only.",UDim2.fromOffset(20,485),UDim2.fromOffset(400,30),C.gray)

    else
        label(content,mode,UDim2.fromOffset(20,5),UDim2.fromOffset(400,45),C.white,Enum.Font.GothamBold,23)

        local c = card(65,110)
        label(c,mode.." Settings",UDim2.fromOffset(20,15),UDim2.fromOffset(300,30),C.white,Enum.Font.GothamBold,18)
        label(c,"Visual-only section",UDim2.fromOffset(20,50),UDim2.fromOffset(300,25),C.gray)
    end
end

for i,data in ipairs(modes) do
    local name = data[2]

    local btn = new("TextButton",{
        Size = UDim2.new(1,-35,0,43),
        Position = UDim2.fromOffset(15,120+(i-1)*49),
        BackgroundColor3 = name == "Loop" and Color3.fromRGB(32,35,44) or C.panel,
        Text = "   "..data[1].."    "..name,
        TextColor3 = name == "Loop" and C.white or C.gray,
        TextSize = 16,
        Font = Enum.Font.GothamBold,
        TextXAlignment = Enum.TextXAlignment.Left,
        AutoButtonColor = false
    },sidebar)

    round(btn,6)
    buttons[name] = btn

    btn.MouseButton1Click:Connect(function()
        for n,b in pairs(buttons) do
            b.BackgroundColor3 = n == name and Color3.fromRGB(32,35,44) or C.panel
            b.TextColor3 = n == name and C.white or C.gray
        end
        render(name)
    end)
end

search:GetPropertyChangedSignal("Text"):Connect(function()
    local q = search.Text:lower()
    for name,b in pairs(buttons) do
        b.Visible = q == "" or name:lower():find(q,1,true) ~= nil
    end
end)

render("Loop")
