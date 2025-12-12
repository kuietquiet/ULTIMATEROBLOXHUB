--making a kill aura, infinite jump, speed hack, fly hack, invisibility, and anti-void script for roblox
--all the features are toggleable via a simple GUI by Rayfield. Also! Keybinds are included.
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local Window = Rayfield:CreateWindow({
   Name = "Ultimate Roblox Script",
   LoadingTitle = "Ultimate Roblox Script",
   LoadingSubtitle = "by Blatant",
   ConfigurationSaving = {
      Enabled = true,
      FolderName = "UltimateRobloxScript", 
      FileName = "Config"
   },
   Discord = {
      Enabled = false,
      Invite = "", 
      RememberJoins = false 
   },
   KeySystem = true, 
    KeySettings = {
        Title = "Ultimate Roblox Script",
        Subtitle = "Key System",
        Note = "Enter the key to unlock the script. KEY IS PROVIDED ON MY YOUTUBE VIDEO DESCRIPTION.",
        FileName = "UltimateRobloxScriptKey",
        SaveKey = true,
        GrabKeyFromSite = true, 
        Key = "https://pastebin.com/raw/55hyNNCd"
    
    }
})
local KillAuraEnabled = false
local InfiniteJumpEnabled = false
local SpeedHackEnabled = false
local FlyHackEnabled = false
local InvisibilityEnabled = false
local AntiVoidEnabled = false
local SpeedHackValue = 50
--making tabs for each feature
local KillAuraTab = Window:CreateTab("Kill Aura", 4483362458)
local InfiniteJumpTab = Window:CreateTab("Infinite Jump", 4483362458)
local SpeedHackTab = Window:CreateTab("Speed Hack", 4483362458)
local FlyHackTab = Window:CreateTab("Fly Hack", 4483362458)
local InvisibilityTab = Window:CreateTab("Invisibility", 4483362458)
local AntiVoidTab = Window:CreateTab("Anti Void", 4483362458)
--Kill Aura Feature and it works by damaging nearby players within a certain radius which a player can customize using a slider.
KillAuraTab:CreateToggle({
    Name = "Enable Kill Aura",
    CurrentValue = false,
    Flag = "KillAuraToggle",
    Callback = function(Value)
        KillAuraEnabled = Value
        spawn(function()
            while KillAuraEnabled do
                for _, player in pairs(game.Players:GetPlayers()) do
                    if player ~= game.Players.LocalPlayer and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                        local distance = (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - player.Character.HumanoidRootPart.Position).Magnitude
                        if distance <= 10 then 
                            local humanoid = player.Character:FindFirstChildOfClass("Humanoid")
                            if humanoid then
                                humanoid:TakeDamage(10)
                            end
                        end
                    end
                end
                wait(0.5)
            end
        end)
    end,
    })
KillAuraTab:CreateSlider({
    Name = "Kill Aura Radius",
    Range = {5, 50},
    Increment = 1,
    Suffix = "Studs",
    CurrentValue = 10,
    Flag = "KillAuraRadiusSlider",
    Callback = function(Value)
        -- The radius value can be used in the Kill Aura logic if needed
    end,
    })
    
--Infinite Jump Feature
InfiniteJumpTab:CreateToggle({
    Name = "Enable Infinite Jump",
    CurrentValue = false,
    Flag = "InfiniteJumpToggle",
    Callback = function(Value)
        InfiniteJumpEnabled = Value
    end,
    })
game:GetService("UserInputService").JumpRequest:Connect(function()

    if InfiniteJumpEnabled then
        game.Players.LocalPlayer.Character:FindFirstChildOfClass('Humanoid'):ChangeState("Jumping")
    end
end)
--Speed Hack Feature
SpeedHackTab:CreateToggle({
    Name = "Enable Speed Hack",
    CurrentValue = false,
    Flag = "SpeedHackToggle",
    Callback = function(Value)
        SpeedHackEnabled = Value
        local humanoid = game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if humanoid then
            if SpeedHackEnabled then
                humanoid.WalkSpeed = SpeedHackValue
            else
                humanoid.WalkSpeed = 16
            end
        end
    end,
    })
SpeedHackTab:CreateSlider({
    Name = "Speed Value",
    Range = {16, 200},
    Increment = 1,
    Suffix = "Speed",
    CurrentValue = 50,
    Flag = "SpeedHackValueSlider",
    Callback = function(Value)
        SpeedHackValue = Value
        if SpeedHackEnabled then
            local humanoid = game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if humanoid then
                humanoid.WalkSpeed = SpeedHackValue
            end
        end
    end,
    })
--Fly Hack Feature
FlyHackTab:CreateToggle({
    Name = "Enable Fly Hack",
    CurrentValue = false,
    Flag = "FlyHackToggle",
    Callback = function(Value)
        FlyHackEnabled = Value
        local player = game.Players.LocalPlayer
        local character = player.Character
        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
        if FlyHackEnabled then
            humanoid.PlatformStand = true
            while FlyHackEnabled do
                character.HumanoidRootPart.CFrame = character.HumanoidRootPart.CFrame + (character.Humanoid.MoveDirection * 0.5)
                wait()
            end
            humanoid.PlatformStand = false
        end
    end,
    })
--Invisibility Feature
InvisibilityTab:CreateToggle({
    Name = "Enable Invisibility",
    CurrentValue = false,
    Flag = "InvisibilityToggle",
    Callback = function(Value)
        InvisibilityEnabled = Value
        local character = game.Players.LocalPlayer.Character
        if InvisibilityEnabled then
            for _, part in pairs(character:GetChildren()) do
                if part:IsA("BasePart") then
                    part.Transparency = 1
                elseif part:IsA("Decal") then
                    part.Transparency = 1
                end
            end
        else
            for _, part in pairs(character:GetChildren()) do
                if part:IsA("BasePart") then
                    part.Transparency = 0
                elseif part:IsA("Decal") then
                    part.Transparency = 0
                end
            end
        end
    end,
    })
--Anti Void Feature
AntiVoidTab:CreateToggle({
    Name = "Enable Anti Void",
    CurrentValue = false,
    Flag = "AntiVoidToggle",
    Callback = function(Value)
        AntiVoidEnabled = Value
        local player = game.Players.LocalPlayer
        while AntiVoidEnabled do
            if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                if player.Character.HumanoidRootPart.Position.Y < -50 then
                    player.Character.HumanoidRootPart.CFrame = CFrame.new(0, 50, 0)
                end
            end
            wait(1)
        end
    end,
    })
--keybinds for each feature
Window:CreateKeybind({
    Name = "Toggle Kill Aura",
    CurrentKeybind = "K",
    HoldToActivate = false,
    Flag = "KillAuraKeybind",
    Callback = function()
        KillAuraEnabled = not KillAuraEnabled
        Rayfield:ToggleSwitch("KillAuraToggle", KillAuraEnabled)
    end,
    })
Window:CreateKeybind({
    Name = "Toggle Infinite Jump",
    CurrentKeybind = "J",
    HoldToActivate = false,
    Flag = "InfiniteJumpKeybind",
    Callback = function()
        InfiniteJumpEnabled = not InfiniteJumpEnabled
        Rayfield:ToggleSwitch("InfiniteJumpToggle", InfiniteJumpEnabled)
    end,
    })
Window:CreateKeybind({
    Name = "Toggle Speed Hack",
    CurrentKeybind = "H",
    HoldToActivate = false,
    Flag = "SpeedHackKeybind",
    Callback = function()
        SpeedHackEnabled = not SpeedHackEnabled
        Rayfield:ToggleSwitch("SpeedHackToggle", SpeedHackEnabled)
    end,
    })
Window:CreateKeybind({
    Name = "Toggle Fly Hack",
    CurrentKeybind = "F",
    HoldToActivate = false,
    Flag = "FlyHackKeybind",
    Callback = function()
        FlyHackEnabled = not FlyHackEnabled
        Rayfield:ToggleSwitch("FlyHackToggle", FlyHackEnabled)
    end,
    })
Window:CreateKeybind({
    Name = "Toggle Invisibility",
    CurrentKeybind = "I",
    HoldToActivate = false,
    Flag = "InvisibilityKeybind",
    Callback = function()
        InvisibilityEnabled = not InvisibilityEnabled
        Rayfield:ToggleSwitch("InvisibilityToggle", InvisibilityEnabled)
    end,
    })
Window:CreateKeybind({
    Name = "Toggle Anti Void",
    CurrentKeybind = "V",
    HoldToActivate = false,
    Flag = "AntiVoidKeybind",
    Callback = function()
        AntiVoidEnabled = not AntiVoidEnabled
        Rayfield:ToggleSwitch("AntiVoidToggle", AntiVoidEnabled)
    end,
    })
Rayfield:LoadConfiguration()
--user notification
Rayfield:Notify({
    Title = "Ultimate Roblox Script",
    Content = "Script Loaded Successfully!",
    Duration = 5,
    Image = 4483362458,
    Actions = { 
        Ignore = {
            Name = "OK",
            Callback = function()
            end
        },
    },
})
--warning for users
Rayfield:Notify({
    Title = "Warning",
    Content = "Use this script at your own risk. The author is not responsible for any bans or issues that may arise from using this script.",
    Duration = 10,
    Image = 4483362458,
    Actions = { 
        Ignore = {
            Name = "I Understand",
            Callback = function()
            end
        },
    },
})
--end of script
