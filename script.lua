repeat task.wait() until game:IsLoaded()

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")
local Lighting = game:GetService("Lighting")

local LocalPlayer = Players.LocalPlayer

pcall(function()
    if CoreGui:FindFirstChild("CryMobileHub") then
        CoreGui.CryMobileHub:Destroy()
    end
end)

local Gui = Instance.new("ScreenGui")
Gui.Name = "CryMobileHub"
Gui.ResetOnSpawn = false
Gui.Parent = CoreGui

local Theme = {
    Background = Color3.fromRGB(10,10,10),
    Accent = Color3.fromRGB(0,255,120),
    Text = Color3.fromRGB(255,255,255)
}

local function MakeDraggable(Frame)

    local dragging = false
    local dragInput
    local dragStart
    local startPos

    Frame.InputBegan:Connect(function(input)

        if input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseButton1 then

            dragging = true
            dragStart = input.Position
            startPos = Frame.Position

            input.Changed:Connect(function()

                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end

            end)
        end
    end)

    Frame.InputChanged:Connect(function(input)

        if input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseMovement then

            dragInput = input
        end
    end)

    UIS.InputChanged:Connect(function(input)

        if input == dragInput and dragging then

            local delta = input.Position - dragStart

            Frame.Position = UDim2.new(
                startPos.X.Scale,
                startPos.X.Offset + delta.X,
                startPos.Y.Scale,
                startPos.Y.Offset + delta.Y
            )
        end
    end)
end

local function CreatePanel(title,pos,size)

    local Frame = Instance.new("Frame")
    Frame.Size = size
    Frame.Position = pos
    Frame.BackgroundColor3 = Theme.Background
    Frame.BackgroundTransparency = 0.15
    Frame.Parent = Gui
    Frame.Active = true

    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0,12)
    Corner.Parent = Frame

    local Stroke = Instance.new("UIStroke")
    Stroke.Color = Theme.Accent
    Stroke.Thickness = 1
    Stroke.Parent = Frame

    local Header = Instance.new("TextLabel")
    Header.Size = UDim2.new(1,0,0,26)
    Header.BackgroundTransparency = 1
    Header.Text = title
    Header.TextColor3 = Theme.Text
    Header.Font = Enum.Font.GothamBold
    Header.TextSize = 13
    Header.Parent = Frame

    local Collapse = Instance.new("TextButton")
    Collapse.Size = UDim2.new(0,18,0,18)
    Collapse.Position = UDim2.new(1,-22,0,4)
    Collapse.BackgroundTransparency = 1
    Collapse.Text = "-"
    Collapse.TextColor3 = Theme.Text
    Collapse.Font = Enum.Font.GothamBold
    Collapse.TextSize = 14
    Collapse.Parent = Frame

    local Content = Instance.new("Frame")
    Content.BackgroundTransparency = 1
    Content.Position = UDim2.new(0,4,0,30)
    Content.Size = UDim2.new(1,-8,1,-34)
    Content.Parent = Frame

    local Layout = Instance.new("UIListLayout")
    Layout.Padding = UDim.new(0,4)
    Layout.Parent = Content

    local collapsed = false

    Collapse.MouseButton1Click:Connect(function()

        collapsed = not collapsed

        if collapsed then

            TweenService:Create(
                Frame,
                TweenInfo.new(0.2),
                {Size = UDim2.new(size.X.Scale,size.X.Offset,0,26)}
            ):Play()

            Content.Visible = false
            Collapse.Text = "+"

        else

            TweenService:Create(
                Frame,
                TweenInfo.new(0.2),
                {Size = size}
            ):Play()

            Content.Visible = true
            Collapse.Text = "-"
        end
    end)

    MakeDraggable(Frame)

    return Content
end

local function CreateButton(parent,text,callback)

    local Btn = Instance.new("TextButton")

    Btn.Size = UDim2.new(1,0,0,28)
    Btn.BackgroundColor3 = Color3.fromRGB(20,20,20)
    Btn.Text = text
    Btn.TextColor3 = Theme.Text
    Btn.Font = Enum.Font.Gotham
    Btn.TextSize = 12
    Btn.Parent = parent

    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0,8)
    Corner.Parent = Btn

    Btn.MouseButton1Click:Connect(callback)

    return Btn
end

local Booster = CreatePanel(
    "Booster",
    UDim2.new(0.05,0,0.2,0),
    UDim2.new(0,170,0,130)
)

CreateButton(Booster,"Cry Lag",function()
    print("Cry Lag Enabled")
end)

CreateButton(Booster,"Walk Speed",function()

    local hum =
        LocalPlayer.Character
        and LocalPlayer.Character:FindFirstChildWhichIsA("Humanoid")

    if hum then
        hum.WalkSpeed = 28
    end
end)

CreateButton(Booster,"Jump Power",function()

    local hum =
        LocalPlayer.Character
        and LocalPlayer.Character:FindFirstChildWhichIsA("Humanoid")

    if hum then
        hum.JumpPower = 80
    end
end)

local Main = CreatePanel(
    "Main",
    UDim2.new(0.35,0,0.2,0),
    UDim2.new(0,180,0,200)
)

CreateButton(Main,"Auto Grab",function()
    print("Auto Grab")
end)

CreateButton(Main,"ESP",function()
    print("ESP")
end)

CreateButton(Main,"FPS Boost",function()

    Lighting.GlobalShadows = false
    Lighting.FogEnd = 100000

    settings().Rendering.QualityLevel =
        Enum.QualityLevel.Level01

end)

CreateButton(Main,"Black Sky",function()

    Lighting.Brightness = 0
    Lighting.ClockTime = 0

end)

CreateButton(Main,"FOV 120",function()

    workspace.CurrentCamera.FieldOfView = 120

end)

local Actions = CreatePanel(
    "Actions",
    UDim2.new(0.7,0,0.2,0),
    UDim2.new(0,160,0,120)
)

CreateButton(Actions,"Rejoin",function()

    game:GetService("TeleportService")
        :Teleport(game.PlaceId,LocalPlayer)

end)

CreateButton(Action
