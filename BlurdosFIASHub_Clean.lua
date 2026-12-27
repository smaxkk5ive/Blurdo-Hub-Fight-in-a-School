-- BlurdosFIASHub deobfuscated source
-- Recovered from the obfuscated BlurdosFIASHub: the obfuscation layer was decoy
-- functions and one escape-encoded string; this is the real script, formatted.
-- Behavior is unchanged from the original. Loads the Orion UI library from GitHub.

local OrionLib =
    loadstring(game:HttpGet("https://raw.githubusercontent.com/shlexware/Orion/main/source"))()
local Window = OrionLib:MakeWindow({
    Name = "Fight in a School Hub (Made by blurdo)",
    HidePremium = false,
    SaveConfig = true,
    ConfigFolder = "OrionTest",
})
local StylesTab =
    Window:MakeTab({ Name = "Styles", Icon = "rbxassetid://4483345998", PremiumOnly = false })
local TakedownsTab =
    Window:MakeTab({ Name = "Takedowns", Icon = "rbxassetid://4483345998", PremiumOnly = false })
local AutofarmTab =
    Window:MakeTab({ Name = "Autofarm", Icon = "rbxassetid://4483345998", PremiumOnly = false })
local TeleportsTab =
    Window:MakeTab({ Name = "Teleports", Icon = "rbxassetid://4483345998", PremiumOnly = false })
local EmotesTab =
    Window:MakeTab({ Name = "Emotes", Icon = "rbxassetid://4483345998", PremiumOnly = false })
local FunTab =
    Window:MakeTab({ Name = "Fun", Icon = "rbxassetid://4483345998", PremiumOnly = false })
local chosenSpeed = nil
local isShiftHeld = false
local speedTextbox = FunTab:AddTextbox({
    Name = "Speed",
    Default = "",
    TextDisappear = true,
    Callback = function(text)
        local speedValue = tonumber(text)
        if speedValue and speedValue > 0 then
            chosenSpeed = speedValue
            local player = game.Players.LocalPlayer
            local character = player.Character
            if character then
                local humanoid = character:FindFirstChildOfClass("Humanoid")
                if humanoid then
                    humanoid.WalkSpeed = chosenSpeed
                end
            end
        else
            OrionLib:MakeNotification({
                Name = "Invalid Speed",
                Content = "Please enter a valid speed value greater than 0.",
                Image = "rbxassetid://4483345998",
                Time = 3,
            })
        end
    end,
})
FunTab:AddButton({
    Name = "Reset Speed",
    Callback = function()
        local player = game.Players.LocalPlayer
        local character = player.Character
        if character then
            local humanoid = character:FindFirstChildOfClass("Humanoid")
            if humanoid then
                if chosenSpeed then
                    humanoid.WalkSpeed = 16
                    chosenSpeed = nil
                else
                    humanoid.WalkSpeed = 16
                end
                isShiftHeld = false
                OrionLib:MakeNotification({
                    Name = "Speed Reset",
                    Content = "Your character's extra speed has been removed.",
                    Image = "rbxassetid://4483345998",
                    Time = 3,
                })
            end
        end
    end,
})
game:GetService("UserInputService").InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then
        return
    end
    if
        input.UserInputType == Enum.UserInputType.Keyboard
        and input.KeyCode == Enum.KeyCode.LeftShift
    then
        isShiftHeld = true
    end
end)
game:GetService("UserInputService").InputEnded:Connect(function(input)
    if
        input.UserInputType == Enum.UserInputType.Keyboard
        and input.KeyCode == Enum.KeyCode.LeftShift
    then
        isShiftHeld = false
    end
end)
game:GetService("RunService").RenderStepped:Connect(function()
    local player = game.Players.LocalPlayer
    local character = player.Character
    if character then
        local humanoid = character:FindFirstChildOfClass("Humanoid")
        if humanoid then
            if chosenSpeed then
                humanoid.WalkSpeed = chosenSpeed
            end
            if isShiftHeld and chosenSpeed then
                humanoid.WalkSpeed = chosenSpeed
            end
        end
    end
end)
local function changeTakedown(takedownName)
    local player = game.Players.LocalPlayer
    local serverFolder = player:FindFirstChild("Server")
    if serverFolder then
        local takedownValue = serverFolder:FindFirstChild("Takedown")
        if takedownValue and takedownValue:IsA("StringValue") then
            takedownValue.Value = takedownName
            OrionLib:MakeNotification({
                Name = "Takedown Changed!",
                Content = "Takedown has been changed to: " .. takedownName,
                Image = "rbxassetid://4483345998",
                Time = 3,
            })
        else
            OrionLib:MakeNotification({
                Name = "Error",
                Content = "Takedown StringValue not found in Server.",
                Image = "rbxassetid://4483345998",
                Time = 3,
            })
        end
    else
        OrionLib:MakeNotification({
            Name = "Error",
            Content = "Server folder not found in player.",
            Image = "rbxassetid://4483345998",
            Time = 3,
        })
    end
end
local takedownNames = {
    "Chin Kick",
    "Sweep Kick",
    "Super Strength",
    "Spine Breaker",
    "Back Breaker",
    "RKO",
    "German Suplex",
    "360 Slam",
    "Power Bomb",
    "Shoulder Slam",
    "Neck Breaker",
    "Dive In",
    "Drop Kick",
    "Over Throw",
    "Throwdown",
    "Neck Drop",
    "Snatch",
    "Drag",
    "Back Drop",
}
for _, takedownName in ipairs(takedownNames) do
    TakedownsTab:AddButton({
        Name = takedownName,
        Callback = function()
            changeTakedown(takedownName)
        end,
    })
end
local buttonNames = {
    "SAVAGE",
    "Karate",
    "Ninja",
    "Aggressive",
    "Kicker",
    "Heavy Hitter",
    "Hitman",
    "Hawk",
    "Muay Thai",
    "CRASH OUT",
    "Jaw Breaker",
    "Philly",
    "Stud",
    "Squabble",
    "Bones",
    "Peak A Boo",
    "Striker",
    "Boxer",
    "Slap Boxer",
    "Amateur",
    "Baddie",
}
local function changeStyle(styleName)
    local player = game.Players.LocalPlayer
    local leaderstats = player:FindFirstChild("leaderstats")
    if leaderstats then
        local classValue = leaderstats:FindFirstChild("Class")
        if classValue and classValue:IsA("StringValue") then
            classValue.Value = styleName
            OrionLib:MakeNotification({
                Name = "Style Changed!",
                Content = "Style has been changed to: " .. styleName,
                Image = "rbxassetid://4483345998",
                Time = 3,
            })
        else
            OrionLib:MakeNotification({
                Name = "Error",
                Content = "Class StringValue not found in leaderstats.",
                Image = "rbxassetid://4483345998",
                Time = 3,
            })
        end
    end
end
for _, styleName in ipairs(buttonNames) do
    StylesTab:AddButton({
        Name = styleName,
        Callback = function()
            changeStyle(styleName)
        end,
    })
end
local teleportLocations = {
    ["Gym"] = CFrame.new(
        -200.762177,
        4.49409294,
        -11.9695215,
        -0.274173796,
        4.6944276e-08,
        0.961680174,
        -3.10783888e-09,
        1,
        -4.97008941e-08,
        -0.961680174,
        -1.6615429e-08,
        -0.274173796
    ),
    ["Outside"] = CFrame.new(
        -218.090515,
        4.49505663,
        -155.989746,
        -0.206638858,
        -2.45109177e-08,
        -0.978417277,
        2.43946712e-08,
        1,
        -3.02036831e-08,
        0.978417277,
        -3.01094225e-08,
        -0.206638858
    ),
    ["LockerRoom"] = CFrame.new(
        -100.200127,
        4.49409246,
        -29.9776249,
        -0.0409534052,
        6.60126531e-08,
        -0.999161065,
        -7.98016728e-08,
        1,
        6.93389737e-08,
        0.999161065,
        8.25743882e-08,
        -0.0409534052
    ),
    ["Library"] = CFrame.new(
        -124.827629,
        4.49459267,
        126.185669,
        0.124124169,
        6.59995578e-08,
        0.992266715,
        3.7203316e-09,
        1,
        -6.6979311e-08,
        -0.992266715,
        1.20053123e-08,
        0.124124169
    ),
    ["Cafeteria"] = CFrame.new(
        -340.142059,
        4.49459267,
        121.162399,
        0.994729578,
        6.64028619e-08,
        -0.102533206,
        -5.91641012e-08,
        1,
        7.36403294e-08,
        0.102533206,
        -6.71859297e-08,
        0.994729578
    ),
    ["Roof"] = CFrame.new(
        -195.359451,
        41.4945908,
        -54.2340965,
        0.997549951,
        2.53445958e-08,
        0.0699581131,
        -2.97084792e-08,
        1,
        6.13380706e-08,
        -0.0699581131,
        -6.32661354e-08,
        0.997549951
    ),
    ["Gym Bathrooms"] = CFrame.new(
        -285.901917,
        4.49917269,
        -38.9075012,
        -0.0247240365,
        -8.23874469e-10,
        -0.999694288,
        2.44631213e-08,
        1,
        -1.42913847e-09,
        0.999694288,
        -2.44909764e-08,
        -0.0247240365
    ),
    ["Nurse"] = CFrame.new(
        -247.673691,
        4.49409437,
        155.587585,
        -0.0174031258,
        -2.40257675e-10,
        -0.999848545,
        -1.53893662e-10,
        1,
        -2.37615427e-10,
        0.999848545,
        1.49735099e-10,
        -0.0174031258
    ),
    ["Library Bathrooms"] = CFrame.new(
        -234.122589,
        4.49459219,
        218.540695,
        0.999932885,
        5.29496837e-08,
        0.0115846451,
        -5.23455874e-08,
        1,
        -5.24495363e-08,
        -0.0115846451,
        5.18396099e-08,
        0.999932885
    ),
    ["Waiting Room"] = CFrame.new(
        -257.190308,
        4.49509239,
        104.543633,
        -0.0386046916,
        3.55999923e-08,
        -0.999254584,
        -4.57925857e-08,
        1,
        3.73956759e-08,
        0.999254584,
        4.72021e-08,
        -0.0386046916
    ),
    ["Cafeteria Kitchen"] = CFrame.new(
        -418.529907,
        4.49409294,
        121.790405,
        -0.0307357013,
        8.09190848e-09,
        -0.999527574,
        7.98302722e-08,
        1,
        5.64093394e-09,
        0.999527574,
        -7.9619177e-08,
        -0.0307357013
    ),
}
for locationName, locationCFrame in pairs(teleportLocations) do
    TeleportsTab:AddButton({
        Name = "Teleport to " .. locationName,
        Callback = function()
            local player = game.Players.LocalPlayer
            local character = player.Character
            if character then
                character:SetPrimaryPartCFrame(locationCFrame)
                OrionLib:MakeNotification({
                    Name = "Teleporting",
                    Content = "Teleporting to " .. locationName,
                    Image = "rbxassetid://4483345998",
                    Time = 3,
                })
            end
        end,
    })
end
local emoteAnimations = {
    ["Facepalm"] = "rbxassetid://72183601488494",
    ["L Dance"] = "rbxassetid://119797830122478",
    ["Look At Em"] = "rbxassetid://129993522134701",
    ["Pointing"] = "rbxassetid://109022328569818",
    ["Scare Off"] = "rbxassetid://100130267699800",
    ["Slatt"] = "rbxassetid://120763222024641",
    ["Stretching"] = "rbxassetid://136062824273742",
    ["Sturdy"] = "rbxassetid://117042914260311",
    ["Muscle Flex"] = "rbxassetid://83146673889164",
    ["Uzi Dance"] = "rbxassetid://85034347911052",
}
local function playEmote(emoteName)
    local player = game.Players.LocalPlayer
    local character = player.Character
    if character then
        local humanoid = character:FindFirstChildOfClass("Humanoid")
        if humanoid then
            local animation = Instance.new("Animation")
            animation.AnimationId = emoteAnimations[emoteName]
            local animationTrack = humanoid:LoadAnimation(animation)
            animationTrack:Play()
            local isMoving = false
            humanoid.Running:Connect(function(speed)
                if speed > 0 then
                    isMoving = true
                else
                    isMoving = false
                end
            end)
            game:GetService("RunService").Heartbeat:Connect(function()
                if isMoving then
                    animationTrack:Stop()
                end
            end)
        end
    end
end
for emoteName, _ in pairs(emoteAnimations) do
    EmotesTab:AddButton({
        Name = emoteName,
        Callback = function()
            playEmote(emoteName)
        end,
    })
end
FunTab:AddButton({
    Name = "Fling all",
    Callback = function()
        loadstring(game:HttpGet("https://pastebin.com/raw/zqyDSUWX"))()
    end,
})
FunTab:AddButton({
    Name = "Teleport to any weapon",
    Callback = function()
        loadstring(game:HttpGet("https://pastebin.com/raw/AnshN3Pf"))()
    end,
})
local teleportToPlayerTextbox = FunTab:AddTextbox({
    Name = "Teleport to Player",
    Default = "",
    TextDisappear = true,
    Callback = function(inputName)
        local targetPlayer = nil
        for _, player in pairs(game.Players:GetPlayers()) do
            if player.Name:lower():sub(1, #inputName) == inputName:lower() then
                targetPlayer = player
                break
            end
        end
        if not targetPlayer then
            for _, player in pairs(game.Players:GetPlayers()) do
                if player.DisplayName:lower():sub(1, #inputName) == inputName:lower() then
                    targetPlayer = player
                    break
                end
            end
        end
        if targetPlayer then
            local character = targetPlayer.Character
            if character then
                game.Players.LocalPlayer.Character:SetPrimaryPartCFrame(
                    character.HumanoidRootPart.CFrame
                )
                OrionLib:MakeNotification({
                    Name = "Teleport Success",
                    Content = "Teleported to " .. targetPlayer.Name,
                    Image = "rbxassetid://4483345998",
                    Time = 3,
                })
            end
        else
            OrionLib:MakeNotification({
                Name = "Player Not Found",
                Content = "No player with a name containing '" .. inputName .. "' found.",
                Image = "rbxassetid://4483345998",
                Time = 3,
            })
        end
    end,
})
local teleportToLowestHealthButton = FunTab:AddButton({
    Name = "Teleport to Lowest Health Player",
    Callback = function()
        local localPlayer = game.Players.LocalPlayer
        local lowestHealthPlayer = nil
        local lowestHealth = math.huge
        for _, player in pairs(game.Players:GetPlayers()) do
            if player ~= localPlayer then
                local character = player.Character
                if character and character:FindFirstChild("Humanoid") then
                    local health = character.Humanoid.Health
                    if health > 0 and health < lowestHealth then
                        lowestHealth = health
                        lowestHealthPlayer = player
                    end
                end
            end
        end
        if lowestHealthPlayer then
            local targetCharacter = lowestHealthPlayer.Character
            if targetCharacter and targetCharacter:FindFirstChild("HumanoidRootPart") then
                localPlayer.Character:SetPrimaryPartCFrame(targetCharacter.HumanoidRootPart.CFrame)
                OrionLib:MakeNotification({
                    Name = "Teleport Success",
                    Content = "Teleported to "
                        .. lowestHealthPlayer.Name
                        .. " (Health: "
                        .. math.floor(lowestHealth)
                        .. ")",
                    Image = "rbxassetid://4483345998",
                    Time = 3,
                })
            end
        else
            OrionLib:MakeNotification({
                Name = "No Target Found",
                Content = "No valid player with low health was found.",
                Image = "rbxassetid://4483345998",
                Time = 3,
            })
        end
    end,
})
FunTab:AddButton({
    Name = "Fling Certain Players (GUI Verson)",
    Callback = function()
        loadstring(game:HttpGet("https://pastebin.com/raw/89stMhjZ"))()
    end,
})
local GameSettingsTab = Window:MakeTab({
    Name = "Game Settings",
    Icon = "rbxassetid://4483345998",
    PremiumOnly = false,
})
local isAntiKnockEnabled = false
local knockedConnection = nil
local function setupKnockedListener(character)
    local knockedValue = character:WaitForChild("Knocked")
    knockedConnection = knockedValue:GetPropertyChangedSignal("Value"):Connect(function()
        if knockedValue.Value == true then
            knockedValue.Value = false
        end
    end)
end
local function stopAntiKnock(character)
    if knockedConnection then
        knockedConnection:Disconnect()
        knockedConnection = nil
    end
end
GameSettingsTab:AddToggle({
    Name = "Anti Knock",
    Default = false,
    Callback = function(value)
        isAntiKnockEnabled = value
        local player = game.Players.LocalPlayer
        player.CharacterAdded:Connect(function(character)
            if isAntiKnockEnabled then
                setupKnockedListener(character)
            else
                stopAntiKnock(character)
            end
        end)
        if player.Character then
            if isAntiKnockEnabled then
                setupKnockedListener(player.Character)
            else
                stopAntiKnock(player.Character)
            end
        end
        if isAntiKnockEnabled then
            print("Anti Knock is ON, script running.")
        else
            print("Anti Knock is OFF, script stopped.")
        end
    end,
})
local UpdateLogsTab =
    Window:MakeTab({ Name = "Update Logs", Icon = "rbxassetid://4483345998", PremiumOnly = false })
UpdateLogsTab:AddLabel("11/17/24 - Blurdo Fight In a School Hub Release!")
UpdateLogsTab:AddLabel("11/30/24 - Added Emotes Sturdy and Muscle Flex In Emotes Tab!")
UpdateLogsTab:AddLabel("11/30/24 - Added New Game Settings Tab With Anti Knock!")
UpdateLogsTab:AddLabel("11/30/24 - Added Infinite Stamina in Game Settings Tab!")
UpdateLogsTab:AddLabel("12/20/24 - Added Kill Aura in Fun Tab!")
local infiniteStaminaEnabled = false
local heartbeatConnection = nil
local animTrack = nil
local player = game.Players.LocalPlayer
local userInputService = game:GetService("UserInputService")
local runService = game:GetService("RunService")
local sprintingSpeed = 16
local defaultSpeed = sprintingSpeed
local isSprinting = false
local infiniteStaminaToggle = GameSettingsTab:AddToggle({
    Name = "Infinite Stamina",
    Default = infiniteStaminaEnabled,
    Callback = function(state)
        infiniteStaminaEnabled = state
        if infiniteStaminaEnabled then
            local function setupCharacter(character)
                local humanoid = character:WaitForChild("Humanoid")
                local animation = Instance.new("Animation")
                animation.AnimationId = "rbxassetid://18954159936"
                animTrack = humanoid:LoadAnimation(animation)
                defaultSpeed = humanoid.WalkSpeed
                local function onInputBegan(input, gameProcessed)
                    if gameProcessed then
                        return
                    end
                    if
                        input.UserInputType == Enum.UserInputType.Keyboard
                        and input.KeyCode == Enum.KeyCode.LeftShift
                    then
                        humanoid.WalkSpeed = sprintingSpeed
                        if not isSprinting then
                            animTrack:Play()
                            isSprinting = true
                        end
                    end
                end
                local function onInputEnded(input)
                    if
                        input.UserInputType == Enum.UserInputType.Keyboard
                        and input.KeyCode == Enum.KeyCode.LeftShift
                    then
                        if isSprinting then
                            animTrack:Stop()
                            isSprinting = false
                        end
                        humanoid.WalkSpeed = defaultSpeed
                    end
                end
                heartbeatConnection = runService.Heartbeat:Connect(function()
                    if
                        infiniteStaminaEnabled
                        and userInputService:IsKeyDown(Enum.KeyCode.LeftShift)
                    then
                        humanoid.WalkSpeed = sprintingSpeed
                    elseif
                        not infiniteStaminaEnabled
                        and userInputService:IsKeyDown(Enum.KeyCode.LeftShift)
                    then
                        humanoid.WalkSpeed = defaultSpeed
                        if isSprinting then
                            animTrack:Stop()
                            isSprinting = false
                        end
                    end
                end)
                userInputService.InputBegan:Connect(onInputBegan)
                userInputService.InputEnded:Connect(onInputEnded)
            end
            player.CharacterAdded:Connect(setupCharacter)
            if player.Character then
                setupCharacter(player.Character)
            end
            local staminaValue = player:FindFirstChild("Stamina")
            if staminaValue then
                staminaValue.Value = 100
                game:GetService("RunService").Heartbeat:Connect(function()
                    staminaValue.Value = 100
                end)
            end
            OrionLib:MakeNotification({
                Name = "Infinite Stamina Enabled",
                Content = "Your stamina is now infinite.",
                Time = 3,
            })
        else
            local staminaValue = player:FindFirstChild("Stamina")
            if staminaValue then
                staminaValue.Value = staminaValue.MaxValue
            end
            if heartbeatConnection then
                heartbeatConnection:Disconnect()
                heartbeatConnection = nil
            end
            local humanoid = player.Character and player.Character:FindFirstChild("Humanoid")
            if humanoid then
                humanoid.WalkSpeed = defaultSpeed
            end
            if animTrack then
                animTrack:Stop()
                isSprinting = false
            end
            OrionLib:MakeNotification({
                Name = "Infinite Stamina Disabled",
                Content = "Infinite Stamina OFF",
                Time = 3,
            })
        end
    end,
})
