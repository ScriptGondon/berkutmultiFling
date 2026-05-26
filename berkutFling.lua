local Players = game:GetService("Players")
local StarterGui = game:GetService("StarterGui")
local Teams = game:GetService("Teams")

local Player = Players.LocalPlayer
local Camera = workspace.CurrentCamera

local function create(className, properties)
    local instance = Instance.new(className)
    for key, value in pairs(properties) do
        instance[key] = value
    end
    return instance
end

local function round(instance, radius)
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, radius)
    corner.Parent = instance
    return corner
end

local function stroke(instance, color, thickness, transparency)
    local outline = Instance.new("UIStroke")
    outline.Color = color
    outline.Thickness = thickness or 1
    outline.Transparency = transparency or 0
    outline.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    outline.Parent = instance
    return outline
end

local ScreenGui = create("ScreenGui", {
    Name = "BerkutMultiFling",
    ResetOnSpawn = false,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    Parent = game:GetService("CoreGui")
})

local MainFrame = create("Frame", {
    Name = "MainFrame",
    Size = UDim2.new(0, 360, 0, 610),
    Position = UDim2.new(0.5, -180, 0.5, -305),
    BackgroundColor3 = Color3.fromRGB(18, 18, 22),
    BorderSizePixel = 0,
    Active = true,
    Draggable = true,
    Parent = ScreenGui
})
round(MainFrame, 10)
stroke(MainFrame, Color3.fromRGB(45, 115, 255), 1, 0.15)

local AccentLine = create("Frame", {
    Size = UDim2.new(1, 0, 0, 2),
    BackgroundColor3 = Color3.fromRGB(45, 115, 255),
    BorderSizePixel = 0,
    Parent = MainFrame
})

local TitleBar = create("Frame", {
    Name = "TitleBar",
    Size = UDim2.new(1, 0, 0, 34),
    BackgroundColor3 = Color3.fromRGB(12, 12, 16),
    BorderSizePixel = 0,
    Parent = MainFrame
})
round(TitleBar, 10)

local Title = create("TextLabel", {
    Size = UDim2.new(1, -40, 1, 0),
    Position = UDim2.new(0, 12, 0, 0),
    BackgroundTransparency = 1,
    Text = "Berkut | Multi-Fling",
    TextColor3 = Color3.fromRGB(240, 240, 245),
    Font = Enum.Font.Code,
    TextSize = 18,
    TextXAlignment = Enum.TextXAlignment.Left,
    Parent = TitleBar
})

local CloseButton = create("TextButton", {
    Position = UDim2.new(1, -34, 0, 4),
    Size = UDim2.new(0, 26, 0, 26),
    BackgroundColor3 = Color3.fromRGB(26, 26, 30),
    BorderSizePixel = 0,
    Text = "X",
    TextColor3 = Color3.fromRGB(255, 90, 90),
    Font = Enum.Font.Code,
    TextSize = 16,
    Parent = TitleBar
})
round(CloseButton, 6)
stroke(CloseButton, Color3.fromRGB(255, 90, 90), 1, 0.35)

local StatusLabel = create("TextLabel", {
    Position = UDim2.new(0, 14, 0, 46),
    Size = UDim2.new(1, -28, 0, 22),
    BackgroundTransparency = 1,
    Text = "Select targets to fling",
    TextColor3 = Color3.fromRGB(215, 215, 220),
    Font = Enum.Font.Code,
    TextSize = 15,
    TextXAlignment = Enum.TextXAlignment.Left,
    Parent = MainFrame
})

local SelectionFrame = create("Frame", {
    Position = UDim2.new(0, 14, 0, 76),
    Size = UDim2.new(1, -28, 0, 250),
    BackgroundColor3 = Color3.fromRGB(22, 22, 28),
    BorderSizePixel = 0,
    Parent = MainFrame
})
round(SelectionFrame, 8)
stroke(SelectionFrame, Color3.fromRGB(45, 115, 255), 1, 0.55)

local SearchBox = create("TextBox", {
    Position = UDim2.new(0, 10, 0, 10),
    Size = UDim2.new(1, -20, 0, 30),
    BackgroundColor3 = Color3.fromRGB(15, 15, 20),
    BorderSizePixel = 0,
    ClearTextOnFocus = false,
    PlaceholderText = "Search player...",
    Text = "",
    TextColor3 = Color3.fromRGB(255, 255, 255),
    PlaceholderColor3 = Color3.fromRGB(120, 120, 130),
    Font = Enum.Font.Code,
    TextSize = 15,
    Parent = SelectionFrame
})
round(SearchBox, 6)
stroke(SearchBox, Color3.fromRGB(70, 70, 80), 1, 0.4)

local PlayerScrollFrame = create("ScrollingFrame", {
    Position = UDim2.new(0, 10, 0, 48),
    Size = UDim2.new(1, -20, 1, -58),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ScrollBarThickness = 4,
    ScrollBarImageColor3 = Color3.fromRGB(45, 115, 255),
    CanvasSize = UDim2.new(0, 0, 0, 0),
    Parent = SelectionFrame
})

local TeamsFrame = create("Frame", {
    Position = UDim2.new(0, 14, 0, 336),
    Size = UDim2.new(1, -28, 0, 126),
    BackgroundColor3 = Color3.fromRGB(22, 22, 28),
    BorderSizePixel = 0,
    Parent = MainFrame
})
round(TeamsFrame, 8)
stroke(TeamsFrame, Color3.fromRGB(45, 115, 255), 1, 0.55)

local TeamsTitle = create("TextLabel", {
    Position = UDim2.new(0, 10, 0, 8),
    Size = UDim2.new(1, -20, 0, 18),
    BackgroundTransparency = 1,
    Text = "Teams",
    TextColor3 = Color3.fromRGB(230, 230, 235),
    Font = Enum.Font.Code,
    TextSize = 15,
    TextXAlignment = Enum.TextXAlignment.Left,
    Parent = TeamsFrame
})

local EnemyTeamsButton = create("TextButton", {
    Position = UDim2.new(0, 10, 0, 32),
    Size = UDim2.new(0.333, -8, 0, 26),
    BackgroundColor3 = Color3.fromRGB(26, 26, 30),
    BorderSizePixel = 0,
    Text = "ENEMY",
    TextColor3 = Color3.fromRGB(230, 230, 235),
    Font = Enum.Font.Code,
    TextSize = 13,
    Parent = TeamsFrame
})
round(EnemyTeamsButton, 6)
stroke(EnemyTeamsButton, Color3.fromRGB(70, 70, 80), 1, 0.45)

local AllTeamsButton = create("TextButton", {
    Position = UDim2.new(0.333, 2, 0, 32),
    Size = UDim2.new(0.333, -4, 0, 26),
    BackgroundColor3 = Color3.fromRGB(26, 26, 30),
    BorderSizePixel = 0,
    Text = "ALL TEAMS",
    TextColor3 = Color3.fromRGB(230, 230, 235),
    Font = Enum.Font.Code,
    TextSize = 13,
    Parent = TeamsFrame
})
round(AllTeamsButton, 6)
stroke(AllTeamsButton, Color3.fromRGB(70, 70, 80), 1, 0.45)

local ClearTeamsButton = create("TextButton", {
    Position = UDim2.new(0.666, 6, 0, 32),
    Size = UDim2.new(0.334, -16, 0, 26),
    BackgroundColor3 = Color3.fromRGB(26, 26, 30),
    BorderSizePixel = 0,
    Text = "CLEAR",
    TextColor3 = Color3.fromRGB(230, 230, 235),
    Font = Enum.Font.Code,
    TextSize = 13,
    Parent = TeamsFrame
})
round(ClearTeamsButton, 6)
stroke(ClearTeamsButton, Color3.fromRGB(70, 70, 80), 1, 0.45)

local TeamScrollFrame = create("ScrollingFrame", {
    Position = UDim2.new(0, 10, 0, 66),
    Size = UDim2.new(1, -20, 1, -76),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ScrollBarThickness = 4,
    ScrollBarImageColor3 = Color3.fromRGB(45, 115, 255),
    CanvasSize = UDim2.new(0, 0, 0, 0),
    Parent = TeamsFrame
})

local WithoutPausesButton = create("TextButton", {
    Position = UDim2.new(0, 14, 0, 472),
    Size = UDim2.new(1, -28, 0, 34),
    BackgroundColor3 = Color3.fromRGB(26, 26, 30),
    BorderSizePixel = 0,
    Text = "Without Pauses | Off",
    TextColor3 = Color3.fromRGB(255, 255, 255),
    Font = Enum.Font.Code,
    TextSize = 15,
    Parent = MainFrame
})
round(WithoutPausesButton, 6)
stroke(WithoutPausesButton, Color3.fromRGB(70, 70, 80), 1, 0.45)

local StartButton = create("TextButton", {
    Position = UDim2.new(0, 14, 0, 516),
    Size = UDim2.new(0.5, -18, 0, 38),
    BackgroundColor3 = Color3.fromRGB(25, 80, 45),
    BorderSizePixel = 0,
    Text = "START FLING",
    TextColor3 = Color3.fromRGB(255, 255, 255),
    Font = Enum.Font.Code,
    TextSize = 16,
    Parent = MainFrame
})
round(StartButton, 6)
stroke(StartButton, Color3.fromRGB(70, 180, 100), 1, 0.35)

local StopButton = create("TextButton", {
    Position = UDim2.new(0.5, 4, 0, 516),
    Size = UDim2.new(0.5, -18, 0, 38),
    BackgroundColor3 = Color3.fromRGB(92, 34, 34),
    BorderSizePixel = 0,
    Text = "STOP FLING",
    TextColor3 = Color3.fromRGB(255, 255, 255),
    Font = Enum.Font.Code,
    TextSize = 16,
    Parent = MainFrame
})
round(StopButton, 6)
stroke(StopButton, Color3.fromRGB(220, 90, 90), 1, 0.35)

local SelectAllButton = create("TextButton", {
    Position = UDim2.new(0, 14, 0, 564),
    Size = UDim2.new(0.5, -18, 0, 28),
    BackgroundColor3 = Color3.fromRGB(26, 26, 30),
    BorderSizePixel = 0,
    Text = "SELECT ALL",
    TextColor3 = Color3.fromRGB(230, 230, 235),
    Font = Enum.Font.Code,
    TextSize = 14,
    Parent = MainFrame
})
round(SelectAllButton, 6)
stroke(SelectAllButton, Color3.fromRGB(70, 70, 80), 1, 0.45)

local DeselectAllButton = create("TextButton", {
    Position = UDim2.new(0.5, 4, 0, 564),
    Size = UDim2.new(0.5, -18, 0, 28),
    BackgroundColor3 = Color3.fromRGB(26, 26, 30),
    BorderSizePixel = 0,
    Text = "DESELECT ALL",
    TextColor3 = Color3.fromRGB(230, 230, 235),
    Font = Enum.Font.Code,
    TextSize = 14,
    Parent = MainFrame
})
round(DeselectAllButton, 6)
stroke(DeselectAllButton, Color3.fromRGB(70, 70, 80), 1, 0.45)

local SelectedTargets = {}
local SelectedNames = {}
local SelectedTeams = {}
local PlayerCheckboxes = {}
local TeamCheckboxes = {}
local TeamConnections = {}
local FlingActive = false
local WithoutPauses = false
local ThumbnailCache = {}
local refreshSelectedTargetsFromNames

getgenv().OldPos = nil
getgenv().FPDH = workspace.FallenPartsDestroyHeight

local function Message(title, text, duration)
    StarterGui:SetCore("SendNotification", {
        Title = title,
        Text = text,
        Duration = duration or 5
    })
end

local function countSelectedTargets()
    refreshSelectedTargetsFromNames()
    local count = 0
    for _ in pairs(SelectedTargets) do
        count = count + 1
    end
    return count
end

local function updateStatus()
    local count = countSelectedTargets()
    if FlingActive then
        StatusLabel.Text = "Flinging " .. count .. " target(s)"
        StatusLabel.TextColor3 = Color3.fromRGB(255, 110, 110)
    else
        StatusLabel.Text = count .. " target(s) selected"
        StatusLabel.TextColor3 = Color3.fromRGB(215, 215, 220)
    end
end

local function updateWithoutPausesButton()
    WithoutPausesButton.Text = "Without Pauses | " .. (WithoutPauses and "On" or "Off")
    WithoutPausesButton.BackgroundColor3 = WithoutPauses and Color3.fromRGB(25, 70, 105) or Color3.fromRGB(26, 26, 30)
end

local function getTeamKey(team)
    return team and team.Name or "__NO_TEAM__"
end

local function getTeamLabel(team)
    return team and team.Name or "No Team"
end

local function isEnemyPlayer(targetPlayer)
    if not targetPlayer or targetPlayer == Player then
        return false
    end

    return getTeamKey(targetPlayer.Team) ~= getTeamKey(Player.Team)
end

local function isPlayerSelectedByTeam(targetPlayer)
    if not targetPlayer or targetPlayer == Player then
        return false
    end

    return SelectedTeams[getTeamKey(targetPlayer.Team)] == true
end

refreshSelectedTargetsFromNames = function()
    SelectedTargets = {}
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= Player and (SelectedNames[player.Name] or isPlayerSelectedByTeam(player)) then
            SelectedTargets[player.Name] = player
        end
    end
end

local function matchesSearch(player, query)
    if query == "" then
        return true
    end

    local lowered = string.lower(query)
    if string.find(string.lower(player.Name), lowered, 1, true) then
        return true
    end

    if string.find(string.lower(player.DisplayName), lowered, 1, true) then
        return true
    end

    return false
end

local function getPlayerThumbnail(player)
    if not player then
        return nil
    end

    local cached = ThumbnailCache[player.UserId]
    if cached then
        return cached
    end

    local success, content = pcall(function()
        return Players:GetUserThumbnailAsync(
            player.UserId,
            Enum.ThumbnailType.HeadShot,
            Enum.ThumbnailSize.Size100x100
        )
    end)

    if success and content then
        ThumbnailCache[player.UserId] = content
        return content
    end

    return nil
end

local function refreshPlayerList()
    for _, child in pairs(PlayerScrollFrame:GetChildren()) do
        child:Destroy()
    end
    PlayerCheckboxes = {}
    refreshSelectedTargetsFromNames()

    local playerList = Players:GetPlayers()
    table.sort(playerList, function(a, b)
        return a.Name:lower() < b.Name:lower()
    end)

    local filter = SearchBox.Text or ""
    local yPosition = 0

    for _, targetPlayer in ipairs(playerList) do
        if targetPlayer ~= Player and matchesSearch(targetPlayer, filter) then
            local PlayerEntry = create("Frame", {
                Size = UDim2.new(1, 0, 0, 42),
                Position = UDim2.new(0, 0, 0, yPosition),
                BackgroundColor3 = Color3.fromRGB(28, 28, 34),
                BorderSizePixel = 0,
                Parent = PlayerScrollFrame
            })
            round(PlayerEntry, 6)
            stroke(PlayerEntry, Color3.fromRGB(70, 70, 80), 1, 0.5)

            local Checkbox = create("TextButton", {
                Size = UDim2.new(0, 22, 0, 22),
                Position = UDim2.new(0, 7, 0.5, -11),
                BackgroundColor3 = Color3.fromRGB(14, 14, 18),
                BorderSizePixel = 0,
                Text = "",
                Parent = PlayerEntry
            })
            round(Checkbox, 5)
            stroke(Checkbox, Color3.fromRGB(70, 70, 80), 1, 0.4)

            local Checkmark = create("TextLabel", {
                Size = UDim2.new(1, 0, 1, 0),
                BackgroundTransparency = 1,
                Text = "✓",
                TextColor3 = Color3.fromRGB(45, 210, 120),
                TextSize = 18,
                Font = Enum.Font.Code,
                Visible = SelectedNames[targetPlayer.Name] == true or isPlayerSelectedByTeam(targetPlayer),
                Parent = Checkbox
            })

            local Avatar = create("ImageLabel", {
                Size = UDim2.new(0, 28, 0, 28),
                Position = UDim2.new(0, 36, 0.5, -14),
                BackgroundColor3 = Color3.fromRGB(15, 15, 20),
                BorderSizePixel = 0,
                ScaleType = Enum.ScaleType.Crop,
                Image = getPlayerThumbnail(targetPlayer) or "",
                Parent = PlayerEntry
            })
            round(Avatar, 7)
            stroke(Avatar, Color3.fromRGB(70, 70, 80), 1, 0.4)

            local NameLabel = create("TextLabel", {
                Size = UDim2.new(1, -74, 1, 0),
                Position = UDim2.new(0, 72, 0, 0),
                BackgroundTransparency = 1,
                Text = targetPlayer.DisplayName == targetPlayer.Name and targetPlayer.Name or (targetPlayer.DisplayName .. "  [" .. targetPlayer.Name .. "]"),
                TextColor3 = Color3.fromRGB(240, 240, 245),
                TextSize = 14,
                Font = Enum.Font.Code,
                TextXAlignment = Enum.TextXAlignment.Left,
                Parent = PlayerEntry
            })

            local ClickArea = create("TextButton", {
                Size = UDim2.new(1, 0, 1, 0),
                BackgroundTransparency = 1,
                Text = "",
                Parent = PlayerEntry
            })

            ClickArea.MouseButton1Click:Connect(function()
                if SelectedNames[targetPlayer.Name] then
                    SelectedNames[targetPlayer.Name] = nil
                    SelectedTargets[targetPlayer.Name] = nil
                    Checkmark.Visible = false
                else
                    SelectedNames[targetPlayer.Name] = true
                    SelectedTargets[targetPlayer.Name] = targetPlayer
                    Checkmark.Visible = true
                end
                updateStatus()
            end)

            PlayerCheckboxes[targetPlayer.Name] = {
                Checkmark = Checkmark
            }

            yPosition = yPosition + 48
        end
    end

    PlayerScrollFrame.CanvasSize = UDim2.new(0, 0, 0, math.max(yPosition, 1))
    updateStatus()
end

local function updateTeamButtons()
    local hasEnemy = false
    local hasAll = true
    local teamCount = 0

    for _, team in ipairs(Teams:GetTeams()) do
        local key = getTeamKey(team)
        teamCount = teamCount + 1
        if SelectedTeams[key] then
            hasEnemy = hasEnemy or (getTeamKey(Player.Team) ~= key)
        else
            hasAll = false
        end
    end

    EnemyTeamsButton.BackgroundColor3 = hasEnemy and Color3.fromRGB(25, 70, 105) or Color3.fromRGB(26, 26, 30)
    AllTeamsButton.BackgroundColor3 = (teamCount > 0 and hasAll) and Color3.fromRGB(25, 70, 105) or Color3.fromRGB(26, 26, 30)
    ClearTeamsButton.BackgroundColor3 = next(SelectedTeams) and Color3.fromRGB(92, 34, 34) or Color3.fromRGB(26, 26, 30)
end

local function refreshTeamList()
    for _, child in ipairs(TeamScrollFrame:GetChildren()) do
        child:Destroy()
    end

    TeamCheckboxes = {}

    local teamList = Teams:GetTeams()
    table.sort(teamList, function(a, b)
        return a.Name:lower() < b.Name:lower()
    end)

    local yPosition = 0
    for _, team in ipairs(teamList) do
        local key = getTeamKey(team)
        local TeamEntry = create("Frame", {
            Size = UDim2.new(1, 0, 0, 28),
            Position = UDim2.new(0, 0, 0, yPosition),
            BackgroundColor3 = Color3.fromRGB(28, 28, 34),
            BorderSizePixel = 0,
            Parent = TeamScrollFrame
        })
        round(TeamEntry, 6)
        stroke(TeamEntry, Color3.fromRGB(70, 70, 80), 1, 0.5)

        local Checkbox = create("TextButton", {
            Size = UDim2.new(0, 18, 0, 18),
            Position = UDim2.new(0, 6, 0.5, -9),
            BackgroundColor3 = Color3.fromRGB(14, 14, 18),
            BorderSizePixel = 0,
            Text = "",
            Parent = TeamEntry
        })
        round(Checkbox, 4)
        stroke(Checkbox, Color3.fromRGB(70, 70, 80), 1, 0.4)

        local Checkmark = create("TextLabel", {
            Size = UDim2.new(1, 0, 1, 0),
            BackgroundTransparency = 1,
            Text = "вњ“",
            TextColor3 = Color3.fromRGB(45, 210, 120),
            TextSize = 15,
            Font = Enum.Font.Code,
            Visible = SelectedTeams[key] == true,
            Parent = Checkbox
        })

        local TeamColor = create("Frame", {
            Size = UDim2.new(0, 10, 0, 10),
            Position = UDim2.new(0, 31, 0.5, -5),
            BackgroundColor3 = team.TeamColor.Color,
            BorderSizePixel = 0,
            Parent = TeamEntry
        })
        round(TeamColor, 5)

        local TeamName = create("TextLabel", {
            Size = UDim2.new(1, -48, 1, 0),
            Position = UDim2.new(0, 46, 0, 0),
            BackgroundTransparency = 1,
            Text = getTeamLabel(team),
            TextColor3 = Color3.fromRGB(240, 240, 245),
            TextSize = 13,
            Font = Enum.Font.Code,
            TextXAlignment = Enum.TextXAlignment.Left,
            Parent = TeamEntry
        })

        local ClickArea = create("TextButton", {
            Size = UDim2.new(1, 0, 1, 0),
            BackgroundTransparency = 1,
            Text = "",
            Parent = TeamEntry
        })

        ClickArea.MouseButton1Click:Connect(function()
            if SelectedTeams[key] then
                SelectedTeams[key] = nil
                Checkmark.Visible = false
            else
                SelectedTeams[key] = true
                Checkmark.Visible = true
            end
            refreshSelectedTargetsFromNames()
            updateTeamButtons()
            updateStatus()
        end)

        TeamCheckboxes[key] = {
            Checkmark = Checkmark
        }

        yPosition = yPosition + 34
    end

    TeamScrollFrame.CanvasSize = UDim2.new(0, 0, 0, math.max(yPosition, 1))
    updateTeamButtons()
end

local function toggleAllPlayers(selectAll)
    for _, targetPlayer in ipairs(Players:GetPlayers()) do
        if targetPlayer ~= Player then
            if selectAll then
                SelectedNames[targetPlayer.Name] = true
                SelectedTargets[targetPlayer.Name] = targetPlayer
            else
                SelectedNames[targetPlayer.Name] = nil
                SelectedTargets[targetPlayer.Name] = nil
            end
        end
    end
    refreshPlayerList()
end

local function selectEnemyTeams()
    table.clear(SelectedTeams)
    for _, team in ipairs(Teams:GetTeams()) do
        if getTeamKey(team) ~= getTeamKey(Player.Team) then
            SelectedTeams[getTeamKey(team)] = true
        end
    end
    refreshSelectedTargetsFromNames()
    refreshTeamList()
    updateStatus()
end

local function selectAllTeams()
    table.clear(SelectedTeams)
    for _, team in ipairs(Teams:GetTeams()) do
        SelectedTeams[getTeamKey(team)] = true
    end
    refreshSelectedTargetsFromNames()
    refreshTeamList()
    updateStatus()
end

local function clearSelectedTeams()
    table.clear(SelectedTeams)
    refreshSelectedTargetsFromNames()
    refreshTeamList()
    updateStatus()
end

local function hookPlayerTeam(targetPlayer)
    if TeamConnections[targetPlayer] then
        TeamConnections[targetPlayer]:Disconnect()
        TeamConnections[targetPlayer] = nil
    end

    TeamConnections[targetPlayer] = targetPlayer:GetPropertyChangedSignal("Team"):Connect(function()
        refreshSelectedTargetsFromNames()
        refreshTeamList()
        refreshPlayerList()
    end)
end

local function SkidFling(TargetPlayer)
    local Character = Player.Character
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
    local RootPart = Humanoid and Humanoid.RootPart
    local TCharacter = TargetPlayer.Character
    if not TCharacter then
        return
    end

    local THumanoid
    local TRootPart
    local THead
    local Accessory
    local Handle

    if TCharacter:FindFirstChildOfClass("Humanoid") then
        THumanoid = TCharacter:FindFirstChildOfClass("Humanoid")
    end
    if THumanoid and THumanoid.RootPart then
        TRootPart = THumanoid.RootPart
    end
    if TCharacter:FindFirstChild("Head") then
        THead = TCharacter.Head
    end
    if TCharacter:FindFirstChildOfClass("Accessory") then
        Accessory = TCharacter:FindFirstChildOfClass("Accessory")
    end
    if Accessory and Accessory:FindFirstChild("Handle") then
        Handle = Accessory.Handle
    end

    if not (Character and Humanoid and RootPart) then
        return Message("Error", "Your character is not ready", 2)
    end

    if RootPart.Velocity.Magnitude < 50 then
        getgenv().OldPos = RootPart.CFrame
    end

    if THumanoid and THumanoid.Sit then
        return Message("Error", TargetPlayer.Name .. " is sitting", 2)
    end

    if THead then
        Camera.CameraSubject = THead
    elseif Handle then
        Camera.CameraSubject = Handle
    elseif THumanoid and TRootPart then
        Camera.CameraSubject = THumanoid
    end

    if not TCharacter:FindFirstChildWhichIsA("BasePart") then
        return
    end

    local function FPos(BasePart, Pos, Ang)
        RootPart.CFrame = CFrame.new(BasePart.Position) * Pos * Ang
        Character:SetPrimaryPartCFrame(CFrame.new(BasePart.Position) * Pos * Ang)
        RootPart.Velocity = Vector3.new(9e7, 9e8, 9e7)
        RootPart.RotVelocity = Vector3.new(9e8, 9e8, 9e8)
    end

    local function flingBasePart(BasePart)
        local TimeToWait = 2
        local Time = tick()
        local Angle = 0

        repeat
            if RootPart and THumanoid then
                if BasePart.Velocity.Magnitude < 50 then
                    Angle = Angle + 100
                    FPos(BasePart, CFrame.new(0, 1.5, 0) + THumanoid.MoveDirection * BasePart.Velocity.Magnitude / 1.25, CFrame.Angles(math.rad(Angle), 0, 0))
                    task.wait()
                    FPos(BasePart, CFrame.new(0, -1.5, 0) + THumanoid.MoveDirection * BasePart.Velocity.Magnitude / 1.25, CFrame.Angles(math.rad(Angle), 0, 0))
                    task.wait()
                    FPos(BasePart, CFrame.new(0, 1.5, 0) + THumanoid.MoveDirection * BasePart.Velocity.Magnitude / 1.25, CFrame.Angles(math.rad(Angle), 0, 0))
                    task.wait()
                    FPos(BasePart, CFrame.new(0, -1.5, 0) + THumanoid.MoveDirection * BasePart.Velocity.Magnitude / 1.25, CFrame.Angles(math.rad(Angle), 0, 0))
                    task.wait()
                    FPos(BasePart, CFrame.new(0, 1.5, 0) + THumanoid.MoveDirection, CFrame.Angles(math.rad(Angle), 0, 0))
                    task.wait()
                    FPos(BasePart, CFrame.new(0, -1.5, 0) + THumanoid.MoveDirection, CFrame.Angles(math.rad(Angle), 0, 0))
                    task.wait()
                else
                    FPos(BasePart, CFrame.new(0, 1.5, THumanoid.WalkSpeed), CFrame.Angles(math.rad(90), 0, 0))
                    task.wait()
                    FPos(BasePart, CFrame.new(0, -1.5, -THumanoid.WalkSpeed), CFrame.Angles(0, 0, 0))
                    task.wait()
                    FPos(BasePart, CFrame.new(0, 1.5, THumanoid.WalkSpeed), CFrame.Angles(math.rad(90), 0, 0))
                    task.wait()
                    FPos(BasePart, CFrame.new(0, -1.5, 0), CFrame.Angles(math.rad(90), 0, 0))
                    task.wait()
                    FPos(BasePart, CFrame.new(0, -1.5, 0), CFrame.Angles(0, 0, 0))
                    task.wait()
                    FPos(BasePart, CFrame.new(0, -1.5, 0), CFrame.Angles(math.rad(90), 0, 0))
                    task.wait()
                    FPos(BasePart, CFrame.new(0, -1.5, 0), CFrame.Angles(0, 0, 0))
                    task.wait()
                end
            end
        until Time + TimeToWait < tick() or not FlingActive
    end

    workspace.FallenPartsDestroyHeight = 0 / 0

    local BV = Instance.new("BodyVelocity")
    BV.Parent = RootPart
    BV.Velocity = Vector3.new(0, 0, 0)
    BV.MaxForce = Vector3.new(9e9, 9e9, 9e9)

    Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, false)

    if TRootPart then
        flingBasePart(TRootPart)
    elseif THead then
        flingBasePart(THead)
    elseif Handle then
        flingBasePart(Handle)
    else
        BV:Destroy()
        Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
        Camera.CameraSubject = Humanoid
        return Message("Error", TargetPlayer.Name .. " has no valid parts", 2)
    end

    BV:Destroy()
    Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
    Camera.CameraSubject = Humanoid

    if getgenv().OldPos then
        repeat
            RootPart.CFrame = getgenv().OldPos * CFrame.new(0, 0.5, 0)
            Character:SetPrimaryPartCFrame(getgenv().OldPos * CFrame.new(0, 0.5, 0))
            Humanoid:ChangeState("GettingUp")
            for _, part in pairs(Character:GetChildren()) do
                if part:IsA("BasePart") then
                    part.Velocity = Vector3.new()
                    part.RotVelocity = Vector3.new()
                end
            end
            task.wait()
        until (RootPart.Position - getgenv().OldPos.p).Magnitude < 25
        workspace.FallenPartsDestroyHeight = getgenv().FPDH
    end
end

local function collectValidTargets()
    local validTargets = {}
    refreshSelectedTargetsFromNames()

    for _, targetPlayer in pairs(SelectedTargets) do
        if targetPlayer and targetPlayer.Parent then
            table.insert(validTargets, targetPlayer)
        end
    end

    table.sort(validTargets, function(a, b)
        return a.Name:lower() < b.Name:lower()
    end)

    return validTargets
end

local function StartFling()
    if FlingActive then
        return
    end

    local count = countSelectedTargets()
    if count == 0 then
        StatusLabel.Text = "No targets selected!"
        task.wait(1)
        updateStatus()
        return
    end

    FlingActive = true
    updateStatus()
    Message("Started", "Flinging " .. count .. " targets", 2)

    task.spawn(function()
        while FlingActive do
            local validTargets = collectValidTargets()

            if #validTargets == 0 then
                updateStatus()
                task.wait(0.25)
            else
                for _, targetPlayer in ipairs(validTargets) do
                    if not FlingActive then
                        break
                    end
                    SkidFling(targetPlayer)
                    if not WithoutPauses then
                        task.wait(0.1)
                    end
                end

                updateStatus()

                if not WithoutPauses then
                    task.wait(0.5)
                else
                    task.wait()
                end
            end
        end
    end)
end

local function StopFling()
    if not FlingActive then
        return
    end

    FlingActive = false
    updateStatus()
    Message("Stopped", "Fling has been stopped", 2)
end

WithoutPausesButton.MouseButton1Click:Connect(function()
    WithoutPauses = not WithoutPauses
    updateWithoutPausesButton()
end)

EnemyTeamsButton.MouseButton1Click:Connect(selectEnemyTeams)
AllTeamsButton.MouseButton1Click:Connect(selectAllTeams)
ClearTeamsButton.MouseButton1Click:Connect(clearSelectedTeams)

StartButton.MouseButton1Click:Connect(StartFling)
StopButton.MouseButton1Click:Connect(StopFling)
SelectAllButton.MouseButton1Click:Connect(function()
    toggleAllPlayers(true)
end)
DeselectAllButton.MouseButton1Click:Connect(function()
    toggleAllPlayers(false)
end)
CloseButton.MouseButton1Click:Connect(function()
    StopFling()
    ScreenGui:Destroy()
end)

SearchBox:GetPropertyChangedSignal("Text"):Connect(refreshPlayerList)

Players.PlayerAdded:Connect(function(player)
    hookPlayerTeam(player)
    if SelectedNames[player.Name] then
        SelectedTargets[player.Name] = player
    end
    refreshPlayerList()
    refreshTeamList()
end)

Players.PlayerRemoving:Connect(function(player)
    if TeamConnections[player] then
        TeamConnections[player]:Disconnect()
        TeamConnections[player] = nil
    end
    SelectedTargets[player.Name] = nil
    refreshPlayerList()
    refreshTeamList()
end)

Teams.ChildAdded:Connect(function()
    refreshTeamList()
    refreshPlayerList()
end)

Teams.ChildRemoved:Connect(function()
    refreshTeamList()
    refreshPlayerList()
end)

for _, targetPlayer in ipairs(Players:GetPlayers()) do
    hookPlayerTeam(targetPlayer)
end

refreshPlayerList()
refreshTeamList()
updateWithoutPausesButton()
updateStatus()
Message("Loaded", "Berkut | Multi-Fling | Z-Alpha", 3)
