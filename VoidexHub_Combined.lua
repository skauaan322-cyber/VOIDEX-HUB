--[[
    VOIDEX HUB - COMBINED BUILD
    Interface de autenticação + Zen Hub Next Gen + Quantum Onyx.

    IMPORTANTE:
    - Altere VOIDEX_KEY para sua chave antes de executar.
    - As duas sources originais foram preservadas dentro deste arquivo.
    - Esta primeira integração inicia os dois projetos após a validação local.
    - Como os projetos têm sistemas próprios, podem aparecer duas interfaces
      principais e algumas automações podem disputar os mesmos controles.
    - Não foi possível validar dentro do Roblox neste ambiente.
]]

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
local LocalPlayer = Players.LocalPlayer

local VOIDEX_KEY = "VOIDEX-1234-1234-1234-1234" -- TROQUE PELA SUA CHAVE
local ZEN_SOURCE = [==[
-- FlowAuth LRM compatibility variables
-- FlowAuth console: normal
LRM_IsUserPremium=false
LRM_KeyTier="keyless"
LRM_LinkedDiscordID="\048"
LRM_ScriptName="\090\101\110\104\117\098\098\102"
LRM_TotalExecutions=0
LRM_SecondsLeft=math.huge
LRM_UserNote="\078\111\116\032\115\112\101\099\105\102\105\101\100"
LRM_ScriptVersion="\048\046\048\046\048\046\049"
LRM_ExecutionTrace="\102\097\049\095\055\097\066\110\119\115\113\050\075\050\100\103\088\119\071\051\115\081\112\106\067\083\068\078"
do local _={3986712514,3400936295,1616839095,2970247945,8397,1682329625} end
-- FlowAuth target internal
-- FlowAuth payload
--@flowauth:fa1_7aBnwsq2K2dgXwG3sQpjCSDN
-- Zen Hub Next Gen
local v, tbl

do
    loadstring(game:HttpGet("https://raw.githubusercontent.com/scriptpastebin/Blox-Fruits/refs/heads/main/core.luau"))()
    local lib = loadstring(game:HttpGet("https://raw.githubusercontent.com/ghimireaniket31-max/Scripts/refs/heads/main/Library/raw%20(9).txt"))()

    local LOGO = "rbxassetid://87008228366461"

    v = lib:CreateWindow({
        Title = "Zen Hub Next Gen",
        Subtitle = "https://discord.gg/zen-hub-official-1189265387217490051",
        Icon = LOGO,
        Keybind = Enum.KeyCode.LeftControl,
        ConfigurationSaving = {FolderName = "ZenHubNextGen"},
    })

    pcall(function()
        v:SetToggleButton(true)
        v:SetToggleButtonIcon(LOGO)
    end)

    do
    -- Compatibility layer: keeps the old Add* calls working on the new library.
    -- Every old "AddSection" now opens a collapsible sub-category (groupbox) inside its tab.
    local function clean(o)
        local n = {}
        for key, val in pairs(o or {}) do
            n[key] = val
        end
        if n.Description == "" then n.Description = nil end
        if n.Desc == "" then n.Desc = nil end
        return n
    end

    local function fixIcon(icon)
        if type(icon) == "string" and icon:match("^%a[%a%-]*$") then
            return icon:lower()
        end
        return icon
    end

    local function withSetDesc(obj)
        if type(obj) == "table" and obj.SetDesc == nil then
            obj.SetDesc = function() end
        end
        return obj
    end

    local function wrapTab(tab, name)
        local group
        local api = {Raw = tab}

        local function target()
            if not group then
                group = tab:Groupbox({Name = name})
            end
            return group
        end

        function api:AddSection(title)
            if type(title) == "table" then
                title = title.Name or title.Title
            end
            group = tab:Groupbox({Name = tostring(title or name)})
            return group
        end

        local function add(method, fix)
            api["Add" .. method] = function(self, o)
                o = clean(o)
                if fix then fix(o) end
                local g = target()
                return withSetDesc(g[method](g, o))
            end
        end

        add("Toggle")
        add("Button")
        add("Slider")
        add("Dropdown", function(o)
            if o.MultiSelect ~= nil then o.Multi = o.MultiSelect end
        end)

        api.AddTextBox = function(self, o)
            o = clean(o)
            local g = target()
            return withSetDesc(g:Input(o))
        end

        api.AddParagraph = function(self, a, b)
            local o
            if type(a) == "table" then
                o = clean(a)
            else
                o = {Name = a, Content = b}
            end
            local g = target()
            local para = g:Paragraph(o)
            if type(para) == "table" then
                para.SetDesc = function(_, text)
                    para:Set(text)
                end
            end
            return para
        end

        return api
    end

    function v:MakeTab(o)
        o = o or {}
        local title = tostring(o.Title or o.Name or "Tab"):gsub("^Tab ", "")
        return wrapTab(self:Tab({Name = title, Icon = fixIcon(o.Icon)}), title)
    end
    end

    tbl = {}
    -- tab order in the sidebar = creation order
    tbl.UpdateLog = v:MakeTab({Title = "Tab Update Log", Icon = "scroll-text"}) -- right below Home
    tbl.Info = v:MakeTab({Title = "Tab Info And Status", Icon = "Info"})
    tbl.Main = v:MakeTab({Title = "Tab Farming", Icon = "rbxassetid://7733960981"})
    tbl.SecretQuest = v:MakeTab({Title = "Tab Secret Quest", Icon = "scroll"}) -- right below Farming
    tbl.Settings = v:MakeTab({Title = "Tab Setting", Icon = "rbxassetid://7734053495"})
    tbl.Fish = v:MakeTab({Title = "Tab Fishing", Icon = "rbxassetid://127664059821666"})
    tbl.Quests = v:MakeTab({Title = "Tab Quest And Item", Icon = "rbxassetid://13075622619"})
    tbl.SeaEvent = v:MakeTab({Title = "Tab Sea Event", Icon = "waves"})
    tbl.Race = v:MakeTab({Title = "Tab Mirage And Race", Icon = "rbxassetid://11162889532"})
    tbl.Prehistoric = v:MakeTab({Title = "Tab Volcano Event", Icon = "tent"})
    tbl.Esp = v:MakeTab({Title = "Tab Stats And Esp", Icon = "rbxassetid://7040410130"})
    tbl.Raids = v:MakeTab({Title = "Tab Fruit And Raid", Icon = "rbxassetid://11155986081"})
    tbl.Combat = v:MakeTab({Title = "Tab Local Player", Icon = "rbxassetid://13075651575"})
    tbl.Travel = v:MakeTab({Title = "Tab Teleport", Icon = "locate"})
    tbl.Shop = v:MakeTab({Title = "Tab Shopping", Icon = "rbxassetid://6031265976"})
    tbl.Misc = v:MakeTab({Title = "Tab Miscellaneous", Icon = "rbxassetid://10709783577"})

    tbl.Info:AddSection("Status Server")
    local v2 = tbl.Info:AddParagraph("Time Zone", "")
    local v3 = tbl.Info:AddParagraph("Game Time", "")

    UpdateOS = function()
        local v4 = os.date("*t")
        local n = v4.hour % 24
        local str = n < 12 and "AM" or "PM"
        local str2 = string.format("%02i:%02i:%02i %s", (n - 1) % 12 + 1, v4.min, v4.sec, str)
        local str3 = string.format("%02d/%02d/%04d", v4.day, v4.month, v4.year)
        local LocalizationService = game:GetService("LocalizationService")
        local Players = game:GetService("Players")
        local localPlayer = Players.LocalPlayer
        local countryRegionCode

        if getgenv().countryRegionCode then
            countryRegionCode = getgenv().countryRegionCode
        else
            local ok, countryRegionCode2 = pcall(function()
                return LocalizationService:GetCountryRegionForPlayerAsync(localPlayer)
            end)

            countryRegionCode = countryRegionCode2

            if ok then
                getgenv().countryRegionCode = countryRegionCode2
            else
                getgenv().countryRegionCode = "Unknown"
            end
        end

        v2:SetDesc(str3 .. " - " .. str2 .. " [ " .. countryRegionCode .. " ]")
    end

    spawn(function()
        while true do
            UpdateOS()
            wait(1)
        end
    end)

    UpdateGameTime = function()
        local n = math.floor(workspace.DistributedGameTime + 0.5)
        local n2 = math.floor(n / 3600) % 24
        local n3 = math.floor(n / 60) % 60
        local n4 = math.floor(n / 1) % 60
        v3:SetDesc(n2 .. " Hour (h) " .. n3 .. " Minute (m) " .. n4 .. " Second (s)")
    end

    spawn(function()
        while true do
            UpdateGameTime()
            wait(1)
        end
    end)

    local v4 = tbl.Info:AddParagraph("Mirage Island", "Status: ")
    local str = ""

    spawn(function()
        pcall(function()
            while true do
                wait(1)
                local flag = game.Workspace._WorldOrigin.Locations:FindFirstChild("Mirage Island") ~= nil
                local status = flag and "✅" or "❌"

                if status ~= str then
                    v4:SetDesc("Status: " .. status)
                    str = status
                end
            end
        end)
    end)

    local v5 = tbl.Info:AddParagraph("Kitsune Island", "Status: ")
    local str2 = ""

    spawn(function()
        while task.wait(1) do
            pcall(function()
                local kitsuneIsland = game:GetService("Workspace").Map:FindFirstChild("KitsuneIsland")
                local status = kitsuneIsland and "✅" or "❌"

                if status ~= str2 then
                    v5:SetDesc("Status: " .. status)
                    str2 = status
                end
            end)
        end
    end)

    local v6 = tbl.Info:AddParagraph("Prehistoric Island", "Status: ")
    local str3 = ""

    task.spawn(function()
        while task.wait(1) do
            pcall(function()
                local prehistoricIsland = game.Workspace._WorldOrigin.Locations:FindFirstChild("Prehistoric Island")
                local status = prehistoricIsland and "✅" or "❌"

                if status ~= str3 then
                    v6:SetDesc("Status: " .. status)
                    str3 = status
                end
            end)
        end
    end)

    local v7 = tbl.Info:AddParagraph("Frozen Dimension", "Status: ")
    local str4 = ""

    spawn(function()
        while wait(1) do
            pcall(function()
                local frozenDimension = game.Workspace._WorldOrigin.Locations:FindFirstChild("Frozen Dimension")
                local status = frozenDimension and "✅" or "❌"

                if status ~= str4 then
                    v7:SetDesc("Status: " .. status)
                    str4 = status
                end
            end)
        end
    end)

    local v8 = tbl.Info:AddParagraph("Cake Prince", "")

    spawn(function()
        while wait(1) do
            local ok, result = pcall(function()
                return game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("CakePrinceSpawner")
            end)

            local str5 = "Cake Prince: ✅"

            if ok and type(result) == "string" and string.len(result) >= 86 then
                str5 = "Killed: " .. string.sub(result, 39, 41)
            end

            v8:SetDesc(str5)
        end
    end)

    local v9 = tbl.Info:AddParagraph("Rip Indra", "Status: ")
    local str5 = ""

    spawn(function()
        while wait(1) do
            pcall(function()
                local ripIndraTrueForm = game:GetService("ReplicatedStorage"):FindFirstChild("rip_indra True Form")
                local status = (ripIndraTrueForm or game:GetService("Workspace").Enemies:FindFirstChild("rip_indra")) and "✅" or "❌"

                if status ~= str5 then
                    v9:SetDesc("Status: " .. status)
                    str5 = status
                end
            end)
        end
    end)

    local v10 = tbl.Info:AddParagraph("Dough King", "Status: ")
    local str6 = ""

    spawn(function()
        while wait(1) do
            pcall(function()
                local doughKing = game:GetService("ReplicatedStorage"):FindFirstChild("Dough King")
                local status = (doughKing or game:GetService("Workspace").Enemies:FindFirstChild("Dough King")) and "✅" or "❌"

                if status ~= str6 then
                    v10:SetDesc("Status: " .. status)
                    str6 = status
                end
            end)
        end
    end)

    local v11 = tbl.Info:AddParagraph("Full Moon", "")

    task.spawn(function()
        while task.wait(1) do
            pcall(function()
                local moonTextureId = game:GetService("Lighting").Sky.MoonTextureId
                local str7 = "Moon: 0/5"

                if moonTextureId == "http://www.roblox.com/asset/?id=9709149431" then
                    str7 = "Moon: 5/5 (Full Moon) ✅"
                elseif moonTextureId == "http://www.roblox.com/asset/?id=9709149052" then
                    str7 = "Moon: 4/5"
                elseif moonTextureId == "http://www.roblox.com/asset/?id=9709143733" then
                    str7 = "Moon: 3/5"
                elseif moonTextureId == "http://www.roblox.com/asset/?id=9709150401" then
                    str7 = "Moon: 2/5"
                elseif moonTextureId == "http://www.roblox.com/asset/?id=9709149680" then
                    str7 = "Moon: 1/5"
                end

                v11:SetDesc(str7)
            end)
        end
    end)

    local v12 = tbl.Info:AddParagraph("Legendary Sword", "Status: ")

    spawn(function()
        while wait(5) do
            pcall(function()
                local tbl2 = {}

                for i, v13 in ipairs({"Shizu", "Saishi", "Oroshi"}) do
                    if GetWP(v13) then
                        table.insert(tbl2, v13 .. " ✅")
                    end
                end

                local setDesc = v12.SetDesc
                local str7 = #tbl2 > 0 and table.concat(tbl2, ", ") or "Not Found"
                setDesc(v12, str7)
            end)
        end
    end)

    local Bone_ = tbl.Info:AddParagraph("Bone", "")

    spawn(function()
        while wait(1) do
            pcall(function()
                local response = game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("Bones", "Check")
                Bone_:SetDesc("You Have: " .. tostring(response) .. " Bones")
            end)
        end
    end)

    local rfSubmarineWorkerSpeak = replicated.Modules.Net["RF/SubmarineWorkerSpeak"]

    local v13 = tbl.Main:AddDropdown({
        Name = "Select Weapon",
        Options = {"Melee", "Sword", "Blox Fruit", "Gun"},
        Default = "Melee",
        Callback = function(chooseWP)
            _G.ChooseWP = chooseWP
        end,
    })

    WeaponDropdown = v13

    tbl.Main:AddDropdown({
        Name = "UI Scale",
        Options = {"Small", "Normal", "Big"},
        Default = "Normal",
        Callback = function(arg)
            v:SetUIScale(({Small = 0.8, Normal = 1, Big = 1.2})[arg])
        end,
    })

    tbl.Main:AddSection("Farming")

    local v14 = tbl.Main:AddToggle({
        Name = "Auto Farm Level",
        Description = "",
        Default = false,
        Callback = function(level)
            _G.Level = level

            if not level then
                alreadyTeleported = false
                teleporting = false
            end
        end,
    })

    FarmLevel = v14

    local v15 = tbl.Main:AddToggle({
        Name = "Auto Farm Nearest",
        Description = "",
        Default = false,
        Callback = function(autoFarmNear)
            _G.AutoFarmNear = autoFarmNear
        end,
    })

    ClosetMons = v15

    local v16 = tbl.Main:AddToggle({
        Name = "Auto Factory Raid",
        Description = "",
        Default = false,
        Callback = function(autoFactory)
            _G.AutoFactory = autoFactory
        end,
    })

    FactoryRaids = v16

    local v17 = tbl.Main:AddToggle({
        Name = "Auto Pirate Raid",
        Description = "",
        Default = false,
        Callback = function(autoRaidCastle)
            _G.AutoRaidCastle = autoRaidCastle
        end,
    })

    CastleRaids = v17

    local v18 = tbl.Main:AddToggle({
        Name = "Auto Farm Ectoplasm",
        Description = "",
        Default = false,
        Callback = function(autoEctoplasm)
            _G.AutoEctoplasm = autoEctoplasm
        end,
    })

    Ecto = v18
    tbl.Main:AddSection("Chest")

    local v19 = tbl.Main:AddToggle({
        Name = "Auto Farm Chest",
        Description = "",
        Default = false,
        Callback = function(autoFarmChest)
            _G.AutoFarmChest = autoFarmChest
        end,
    })

    ChestTW = v19

    local v20 = tbl.Main:AddToggle({
        Name = "Auto Chest Bypass",
        Description = "",
        Default = false,
        Callback = function(autoChestBP)
            _G.AutoChestBP = autoChestBP

            if autoChestBP then
                local localPlayer = game:GetService("Players").LocalPlayer
                local flag = false
                local tbl2 = {}
                local flag2 = true

                local function fn()
                    if not localPlayer.Character then
                        localPlayer.CharacterAdded:Wait()
                    end

                    localPlayer.Character:WaitForChild("HumanoidRootPart")
                    return localPlayer.Character
                end

                local function fn2()
                    if flag2 then
                        flag2 = false

                        for k, descendant in pairs(game:GetDescendants()) do
                            if descendant.Name:find("Chest") and descendant.ClassName == "Part" then
                                table.insert(tbl2, descendant)
                            end
                        end
                    end

                    local tbl3 = {}

                    for k, v20 in pairs(tbl2) do
                        if v20:FindFirstChild("TouchInterest") then
                            table.insert(tbl3, v20)
                        end
                    end

                    local lowerTorso = fn().LowerTorso

                    table.sort(tbl3, function(arg, arg2)
                        local flag3 = (lowerTorso.Position - arg.Position).Magnitude < (lowerTorso.Position - arg2.Position).Magnitude
                        return flag3
                    end)

                    return tbl3
                end

                local function fn3()
                    if flag then
                        return
                    end
                    flag = true

                    task.spawn(function()
                        while _G.AutoChestBP and localPlayer.Character and localPlayer.Character.Parent do
                            local v20 = fn2()

                            if #v20 > 0 then
                                fn().HumanoidRootPart.CFrame = v20[1].CFrame
                            end

                            task.wait(0.1)
                        end

                        flag = false
                    end)
                end

                localPlayer.CharacterAdded:Connect(function()
                    fn()
                    task.wait(0.5)

                    if _G.AutoChestBP then
                        fn3()
                    end
                end)

                fn3()
            end
        end,
    })

    ChestBP = v20

    local v21 = tbl.Main:AddToggle({
        Name = "Stop Items",
        Description = "",
        Default = true,
        Callback = function(stopWhenChalice)
            _G.StopWhenChalice = stopWhenChalice
        end,
    })

    StopI = v21
    tbl.Main:AddSection("Collect Berry")

    local v22 = tbl.Main:AddToggle({
        Name = "Auto Farm Berry",
        Description = "",
        Default = false,
        Callback = function(autoBerry)
            _G.AutoBerry = autoBerry
        end,
    })

    Berry = v22

    local v23 = tbl.Main:AddToggle({
        Name = "Auto Farm Berry + Hop",
        Description = "",
        Default = false,
        Callback = function(autoBerryH)
            _G.AutoBerryH = autoBerryH
        end,
    })

    BerryH = v23
    tbl.Main:AddSection("Farm Mob")

    if World1 then
        tbl.Main:AddDropdown({
            Name = "Select Mob",
            Default = Bandit,
            Options = {
                "Bandit",
                "Monkey",
                "Gorilla",
                "Pirate",
                "Brute",
                "Desert Bandit",
                "Desert Officer",
                "Snow Bandit",
                "Snowman",
                "Chief Petty Officer",
                "Sky Bandit",
                "Dark Master",
                "Toga Warrior",
                "Gladiator",
                "Military Soldier",
                "Military Spy",
                "Fishman Warrior",
                "Fishman Commando",
                "God's Guard",
                "Shanda",
                "Royal Squad",
                "Royal Soldier",
                "Galley Pirate",
                "Galley Captain",
            },
            Callback = function(selectMob)
                getgenv().SelectMob = selectMob
            end,
        })
    end

    if World2 then
        tbl.Main:AddDropdown({
            Name = "Select Mob",
            Default = Raider,
            Options = {
                "Raider",
                "Mercenary",
                "Swan Pirate",
                "Factory Staff",
                "Marine Lieutenant",
                "Marine Captain",
                "Zombie",
                "Vampire",
                "Snow Trooper",
                "Winter Warrior",
                "Lab Subordinate",
                "Horned Warrior",
                "Magma Ninja",
                "Lava Pirate",
                "Ship Deckhand",
                "Ship Engineer",
                "Ship Steward",
                "Ship Officer",
                "Arctic Warrior",
                "Snow Lurker",
                "Sea Soldier",
                "Water Fighter",
            },
            Callback = function(selectMob)
                getgenv().SelectMob = selectMob
            end,
        })
    end

    if World3 then
        tbl.Main:AddDropdown({
            Name = "Select Mob",
            Options = {
                "Pirate Millionaire",
                "Dragon Crew Warrior",
                "Dragon Crew Archer",
                "Female Islander",
                "Giant Islander",
                "Marine Commodore",
                "Marine Rear Admiral",
                "Fishman Raider",
                "Fishman Captain",
                "Forest Pirate",
                "Mythological Pirate",
                "Jungle Pirate",
                "Musketeer Pirate",
                "Reborn Skeleton",
                "Living Zombie",
                "Demonic Soul",
                "Posessed Mummy",
                "Peanut Scout",
                "Peanut President",
                "Ice Cream Chef",
                "Ice Cream Commander",
                "Cookie Crafter",
                "Cake Guard",
                "Baking Staff",
                "Head Baker",
                "Cocoa Warrior",
                "Chocolate Bar Battler",
                "Sweet Thief",
                "Candy Rebel",
                "Candy Pirate",
                "Snow Demon",
                "Isle Outlaw",
                "Island Boy",
                "Sun-kissed Warrior",
                "Isle Champion",
            },
            Callback = function(selectMob)
                getgenv().SelectMob = selectMob
            end,
        })
    end

    tbl.Main:AddToggle({
        Name = "Auto Kill Mob",
        Default = false,
        Callback = function(autoKillMob)
            _G.AutoKillMob = autoKillMob
        end,
    })

    tbl.Main:AddSection("Farm All Island")

    tbl.Main:AddDropdown({
        Name = "Select Island",
        Options = (function()
            local tbl2 = {}
            local v24 = pairs
            local island = Core.Island
            local tbl3 = island or {}

            for k in v24(tbl3) do
                table.insert(tbl2, k)
            end

            table.sort(tbl2)
            return tbl2
        end)(),
        Callback = function(selectIsland)
            _G.SelectIsland = selectIsland
        end,
    })

    rfSubmarineWorkerSpeak = Core.Island

    tbl.Main:AddToggle({
        Name = "Auto Farm All Island",
        Default = false,
        Callback = function(autoFarmIsland)
            _G.AutoFarmIsland = autoFarmIsland
        end,
    })

    tbl.Main:AddSection("Farm Elite Hunter")
    local v24 = tbl.Main:AddParagraph("Elites Process", "")

    spawn(function()
        while wait(Sec) do
            pcall(function()
                local response = replicated.Remotes.CommF_:InvokeServer("EliteHunter", "Progress")
                local setDesc = v24.SetDesc
                local v25 = tostring
                local n = response or 0
                setDesc(v24, "Elite Progress : " .. v25(n))
            end)
        end
    end)

    local v25 = tbl.Main:AddParagraph("Elite Spawn", "Status: ")

    spawn(function()
        local str7 = ""

        while wait(1) do
            local diablo = game:GetService("ReplicatedStorage"):FindFirstChild("Diablo")
            local str8 = (diablo or game:GetService("ReplicatedStorage"):FindFirstChild("Deandre") or game:GetService("ReplicatedStorage"):FindFirstChild("Urban") or game:GetService("Workspace").Enemies:FindFirstChild("Diablo") or game:GetService("Workspace").Enemies:FindFirstChild("Deandre") or game:GetService("Workspace").Enemies:FindFirstChild("Urban")) and "✅" or "❌"

            local ok, result = pcall(function()
                return game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("EliteHunter", "Progress")
            end)

            local v26 = tostring
            local n = ok and result or 0
            local v27 = v26(n)

            if str8 ~= str7 then
                v25:SetDesc("Status: " .. str8 .. " | Killed: " .. v27)
                str7 = str8
            end
        end
    end)

    local v26 = tbl.Main:AddToggle({
        Name = "Auto Farm Elite",
        Description = "",
        Default = false,
        Callback = function(farmEliteHunt)
            _G.FarmEliteHunt = farmEliteHunt
        end,
    })

    EliteQ = v26

    local v27 = tbl.Main:AddToggle({
        Name = "Auto Farm Elite + Hop",
        Description = "",
        Default = false,
        Callback = function(farmEliteH)
            _G.FarmEliteH = farmEliteH
        end,
    })

    EliteH = v27
    tbl.Main:AddSection("Farm Rip Indra")

    tbl.Main:AddToggle({
        Name = "Auto Attack Rip Indra",
        Description = "",
        Default = false,
        Callback = function(autoRipIngay)
            _G.AutoRipIngay = autoRipIngay
        end,
    })

    tbl.Main:AddToggle({
        Name = "Auto Unlocked Haki",
        Description = "",
        Default = false,
        Callback = function(autoUnHaki)
            _G.AutoUnHaki = autoUnHaki
        end,
    })

    tbl.Main:AddSection("Farming Cake")
    local v28 = tbl.Main:AddParagraph("Cake Princes", "")

    spawn(function()
        while wait(0.2) do
            pcall(function()
                local v29 = string.match(replicated.Remotes.CommF_:InvokeServer("CakePrinceSpawner"), "%d+")

                if v29 then
                    local setDesc = v28.SetDesc
                    local n = 500 - tonumber(v29)
                    local killed = n or 0
                    setDesc(v28, "Killed : " .. killed)
                end
            end)
        end
    end)

    local v29 = tbl.Main:AddToggle({
        Name = "Auto Farm Cake Prince",
        Description = "",
        Default = false,
        Callback = function(autoCakePrince)
            _G.Auto_Cake_Prince = autoCakePrince
        end,
    })

    Cake = v29

    local v30 = tbl.Main:AddToggle({
        Name = "Accept Quests",
        Description = "",
        Default = false,
        Callback = function(acceptQuestC)
            _G.AcceptQuestC = acceptQuestC
        end,
    })

    CakeQ = v30

    local v31 = tbl.Main:AddToggle({
        Name = "Auto Summon Cake Prince",
        Description = "",
        Default = false,
        Callback = function(autoSpawnCP)
            _G.AutoSpawnCP = autoSpawnCP
        end,
    })

    CakeSM = v31

    tbl.Main:AddToggle({
        Name = "Auto Dough King [Fully]",
        Default = false,
        Callback = function(autoDoughKing)
            _G.AutoDoughKing = autoDoughKing
        end,
    })

    tbl.Main:AddToggle({
        Name = "Auto Farm Dough King",
        Default = false,
        Callback = function(autoAttackDoughKing)
            _G.AutoAttackDoughKing = autoAttackDoughKing
        end,
    })

    tbl.Main:AddToggle({
        Name = "Auto Farm Dough King + Hop",
        Default = false,
        Callback = function(autoHopDough)
            _G.AutoHop_Dough = autoHopDough
        end,
    })

    tbl.Main:AddSection("Farming Bone")
    local Bones = tbl.Main:AddParagraph("Bones", "")

    spawn(function()
        while wait(1) do
            pcall(function()
                local response = game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("Bones", "Check")
                Bones:SetDesc("Bones : " .. tostring(response))
            end)
        end
    end)

    tbl.Main:AddToggle({
        Name = "Auto Farm Bone",
        Description = "",
        Default = false,
        Callback = function(autoFarmBone)
            _G.AutoFarm_Bone = autoFarmBone
        end,
    })

    local v32 = tbl.Main:AddToggle({
        Name = "Accept Quests",
        Description = "",
        Default = false,
        Callback = function(acceptQuestB)
            _G.AcceptQuestB = acceptQuestB
        end,
    })

    BoneQ = v32

    tbl.Main:AddToggle({
        Name = "Auto Soul Reaper",
        Description = "",
        Default = false,
        Callback = function(autoHytHallow)
            _G.AutoHytHallow = autoHytHallow
        end,
    })

    local v33 = tbl.Main:AddToggle({
        Name = "Auto Random Bones",
        Description = "",
        Default = false,
        Callback = function(autoRandomBone)
            _G.Auto_Random_Bone = autoRandomBone
        end,
    })

    RanBone = v33

    local v34 = tbl.Main:AddToggle({
        Name = "Auto Try Luck Gravestone",
        Description = "",
        Default = false,
        Callback = function(tryLucky)
            _G.TryLucky = tryLucky
        end,
    })

    Lucky = v34

    local v35 = tbl.Main:AddToggle({
        Name = "Auto Pray Gravestone",
        Description = "",
        Default = false,
        Callback = function(praying)
            _G.Praying = praying
        end,
    })

    Pray = v35
    tbl.Main:AddSection("Tyrant of the Skies")
    local v36 = tbl.Main:AddParagraph("Boss Spawn", "")

    spawn(function()
        pcall(function()
            while wait(1) do
                if workspace.Enemies:FindFirstChild("Tyrant of the Skies") then
                    v36:SetDesc("✅")
                else
                    v36:SetDesc("❌")
                end
            end
        end)
    end)

    local v37 = tbl.Main:AddParagraph("Check Status Eyes", "")

    task.spawn(function()
        local flag = false

        while task.wait(1) do
            local ok, result, result2 = pcall(Check_Eye)

            if ok then
                v37:SetDesc("Eyes: " .. result .. "/4")

                if result2 and not flag then
                    flag = true
                elseif not result2 then
                    flag = false
                end
            end
        end
    end)

    local v38 = tbl.Main:AddToggle({
        Name = "Auto Farm Boss TOTS",
        Description = "",
        Default = false,
        Callback = function(farmTyrant)
            _G.FarmTyrant = farmTyrant
        end,
    })

    FarmTyrant = v38

    local v39 = tbl.Main:AddToggle({
        Name = "Auto Summon Boss",
        Description = "",
        Default = false,
        Callback = function(farmPhaBinh)
            _G.FarmPhaBinh = farmPhaBinh
        end,
    })

    FarmPhaBinh = v39
    tbl.Main:AddSection("Farm Material")

    local v40 = tbl.Main:AddDropdown({
        Name = "Choose Material",
        Description = "",
        Options = MaterialList,
        Callback = function(selectMaterial)
            getgenv().SelectMaterial = selectMaterial
        end,
    })

    Test = v40

    local v41 = tbl.Main:AddToggle({
        Name = "Auto Farm Materials",
        Description = "",
        Default = false,
        Callback = function(autoMaterial)
            getgenv().AutoMaterial = autoMaterial
        end,
    })

    Toggle = v41
    tbl.Main:AddSection("Farm Boss")

    local v42 = tbl.Main:AddDropdown({
        Name = "Select Boss",
        Description = "",
        Options = BossList,
        Callback = function(findBoss)
            _G.FindBoss = findBoss
        end,
    })

    BossDropdown = v42

    local v43 = tbl.Main:AddToggle({
        Name = "Auto Farm Boss",
        Description = "",
        Default = false,
        Callback = function(farmBoss)
            _G.FarmBoss = farmBoss
        end,
    })

    FarmBoss = v43

    local v44 = tbl.Main:AddToggle({
        Name = "Accept Quests",
        Description = "",
        Default = true,
        Callback = function(acceptQuestBoss)
            _G.AcceptQuestBoss = acceptQuestBoss
        end,
    })

    BossQ = v44

    local v45 = tbl.Main:AddToggle({
        Name = "Auto Farm All Boss",
        Default = false,
        Callback = function(autoFarmAllBoss)
            _G.AutoFarmAllBoss = autoFarmAllBoss
        end,
    })

    FarmAllBoss = v45
    tbl.Main:AddSection("Farming Mastery")

    tbl.Main:AddDropdown({
        Name = "Choose Island",
        Description = "",
        Options = {"Cake", "Bone"},
        Default = Bone,
        Callback = function(arg)
            SelectIsland = arg
        end,
    })

    tbl.Main:AddSlider({
        Title = "NPC Health % Switch to Weapon",
        Description = "Switches to mastery weapon moves when NPC HP drops below this percent",
        Min = 10,
        Max = 95,
        Default = 70,
        Callback = function(masteryHealthPct)
            _G.MasteryHealthPct = masteryHealthPct
        end,
    })

    tbl.Main:AddDropdown({
        Name = "Select Skills to Use",
        Description = "Select which skills to spam (locked skills are auto-skipped)",
        Options = {"Z", "X", "C", "V", "F", "Y"},
        Default = {"Z", "X", "C", "V", "F"},
        MultiSelect = true,
        Callback = function(selectedMasterySkills)
            _G.SelectedMasterySkills = selectedMasterySkills
        end,
    })

    tbl.Main:AddToggle({
        Name = "Auto Mastery Fruits",
        Description = "",
        Default = false,
        Callback = function(farmMasteryDev)
            _G.FarmMastery_Dev = farmMasteryDev
        end,
    })

    tbl.Main:AddToggle({
        Name = "Auto Mastery Gun",
        Description = "",
        Default = false,
        Callback = function(farmMasteryG)
            _G.FarmMastery_G = farmMasteryG
        end,
    })

    tbl.Main:AddToggle({
        Name = "Auto Mastery All Sword",
        Description = "",
        Default = false,
        Callback = function(farmMasteryS)
            _G.FarmMastery_S = farmMasteryS
        end,
    })

    require(game.ReplicatedStorage.EventConfig.MagnetEvent26)
    tbl.Main:AddSection("Update 30 / Magnet Token")
    local v46 = tbl.Main:AddParagraph("Magnet Event Status", "Loading...")
    local Status = tbl.Main:AddParagraph("Status", "Status : Idle")

    SetMagnetStatus = function(status)
        if Status and Status.SetDesc then
            pcall(function()
                Status:SetDesc("Status : " .. status)
            end)
        end
    end

    task.spawn(function()
        while task.wait(1) do
            pcall(function()
                local now = os.time()
                local v47 = os.date("*t", now)
                local min = v47.min
                local sec = v47.sec
                local flag = min >= 0 and min < 10
                local flag2 = false

                for k, child in pairs(workspace.Enemies:GetChildren()) do
                    if child:IsA("Model") and (child:GetAttribute("MagnetEnemy") == true or string.find(string.lower(child.Name), "magnetized")) then
                        flag2 = true
                        break
                    end
                end

                local str7

                if flag2 then
                    local n = (10 - min) * 60 - sec
                    local n2 = n

                    if n < 0 then
                        n2 = 0
                    end

                    local n3 = math.floor(n2 / 60)
                    str7 = string.format("%s ACTIVE - Time Left: %02d:%02d (✅ Enemies Found)", "🟢", n3, n2 % 60)
                elseif flag then
                    local n = (10 - min) * 60 - sec
                    local n2 = n

                    if n < 0 then
                        n2 = 0
                    end

                    local n3 = math.floor(n2 / 60)
                    str7 = string.format("%s ACTIVE - Time Left: %02d:%02d", "🟢", n3, n2 % 60)
                else
                    local n = (60 - min) * 60 - sec
                    local n2 = n

                    if n <= 0 then
                        n2 = 0
                    end

                    local n3 = math.floor(n2 / 60)
                    str7 = string.format("%s INACTIVE - Next Event: %02d:%02d", "🔴", n3, n2 % 60)
                end

                v46:SetDesc(str7)
            end)
        end
    end)

    local v47 = _G
    local magnetEventSpawnIndex = _G.MagnetEventSpawnIndex
    local magnetEventSpawnIndex2 = magnetEventSpawnIndex or 1
    v47.MagnetEventSpawnIndex = magnetEventSpawnIndex2

    tbl.Main:AddToggle({
        Name = "Auto Farm Magnet Token",
        Default = false,
        Callback = function(autoMagnetToken)
            _G.AutoMagnetToken = autoMagnetToken
            local v48 = SetMagnetStatus
            local str7 = autoMagnetToken and "Starting..." or "Idle"
            v48(str7)

            if not autoMagnetToken then
                _G.MagnetEventSpawnIndex = 1
            end
        end,
    })

    tbl.Settings:AddSection("Settings / Configure")

    local v48 = tbl.Settings:AddToggle({
        Name = "Fast Attack",
        Description = "",
        Default = true,
        Callback = function(seriality)
            _G.Seriality = seriality
        end,
    })

    Initialize = v48

    local v49 = tbl.Settings:AddToggle({
        Name = "Bring Mobs",
        Description = "",
        Default = true,
        Callback = function(arg)
            _B = arg
        end,
    })

    Bringmob = v49

    tbl.Settings:AddToggle({
        Name = "Auto Hop Server with time",
        Default = false,
        Callback = function(autoHopServer)
            _G.AutoHopServer = autoHopServer

            if not autoHopServer then
                _G.HopTimer = nil
            end
        end,
    })

    tbl.Settings:AddSlider({
        Name = "Hop Delay (Minutes)",
        Min = 5,
        Max = 120,
        Default = 30,
        Increment = 1,
        Callback = function(arg)
            _G.HopDelay = arg * 60
        end,
    })

    tbl.Settings:AddToggle({
        Name = "Auto Set Spawn Point",
        Default = false,
        Callback = function(set)
            getgenv().Set = set

            if set then
                pcall(function()
                    game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("SetSpawnPoint")
                end)
            end
        end,
    })

    local v50 = tbl.Settings:AddToggle({
        Name = "Auto Turn on Buso",
        Description = "",
        Default = true,
        Callback = function(arg)
            Boud = arg
        end,
    })

    BusuAura = v50

    tbl.Settings:AddToggle({
        Name = "Auto Haki Observation",
        Default = false,
        Callback = function(observation)
            getgenv().Observation = observation
        end,
    })

    local v51 = tbl.Settings:AddToggle({
        Name = "Auto Turn on Race V3",
        Description = "",
        Default = false,
        Flag = "AutoTurnonRaceV3",
        Callback = function(raceClickAutov3)
            _G.RaceClickAutov3 = raceClickAutov3
        end,
    })

    RaceV3Aura = v51

    local v52 = tbl.Settings:AddToggle({
        Name = "Auto Turn on Race V4",
        Description = "",
        Default = false,
        Callback = function(raceClickAutov4)
            _G.RaceClickAutov4 = raceClickAutov4
        end,
    })

    RaceV4Aura = v52

    local v53 = tbl.Settings:AddToggle({
        Name = "Auto Turn on Spin  xyz",
        Description = "",
        Default = false,
        Callback = function(arg)
            RandomCFrame = arg
        end,
    })

    RandomAround = v53

    local v54 = tbl.Settings:AddToggle({
        Name = "Safe Mode",
        Description = "",
        Default = false,
        Callback = function(safemode)
            _G.Safemode = safemode
        end,
    })

    SafeModes = v54

    local v55 = tbl.Settings:AddToggle({
        Name = "Remove Hit VFX",
        Description = "Removes slash and sword visual effects for better visibility",
        Default = false,
        Callback = function(destroyHit)
            _G.DestroyHit = destroyHit
        end,
    })

    DisableHitVFX = v55
    rfSubmarineWorkerSpeak = {"SlashHit", "CurvedRing", "SwordSlash", "SlashTail"}

    local v56 = tbl.Settings:AddToggle({
        Name = "Remove Death & Respawned VFX",
        Description = "",
        Default = false,
        Callback = function(arg)
            RDeath = arg
        end,
    })

    RmvVFX = v56

    local v57 = tbl.Settings:AddToggle({
        Name = "Disable Notify",
        Description = "",
        Default = false,
        Callback = function(arg)
            RemoveDamage = arg
        end,
    })

    DisblesNotify = v57

    tbl.Settings:AddToggle({
        Name = "Anti AFK",
        Default = true,
        Callback = function(arg)
            if arg then
                local VirtualUser = game:GetService("VirtualUser")

                repeat
                    wait()
                until game:IsLoaded()

                game:GetService("Players").LocalPlayer.Idled:Connect(function()
                    VirtualUser:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
                    wait(1)
                    VirtualUser:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
                end)
            end
        end,
    })

    tbl.Settings:AddToggle({
        Name = "Auto Anti - Admin Join Server",
        Description = "",
        Default = true,
        Callback = function(hopServerAdmin)
            getgenv().HopServerAdmin = hopServerAdmin
        end,
    })

    tbl.Settings:AddToggle({
        Name = "No Clip",
        Default = false,
        Callback = function(noClip)
            getgenv().NoClip = noClip
        end,
    })

    tbl.Esp:AddSection("Stats Upgrade")

    local v58 = tbl.Esp:AddSlider({
        Name = "Stats Value",
        Description = "",
        Default = 10,
        Min = 0,
        Max = 1000,
        Rounding = 1,
        Callback = function(arg)
            pSats = arg
        end,
    })

    StatusSelect = v58

    local v59 = tbl.Esp:AddToggle({
        Name = "Auto Melee",
        Description = "",
        Default = false,
        Callback = function(autoMelee)
            _G.Auto_Melee = autoMelee
        end,
    })

    StatsUpg = v59

    local v60 = tbl.Esp:AddToggle({
        Name = "Auto Swords",
        Description = "",
        Default = false,
        Callback = function(autoSword)
            _G.Auto_Sword = autoSword
        end,
    })

    StatsUpg = v60

    local v61 = tbl.Esp:AddToggle({
        Name = "Auto Gun",
        Description = "",
        Default = false,
        Callback = function(autoGun)
            _G.Auto_Gun = autoGun
        end,
    })

    StatsUpg = v61

    local v62 = tbl.Esp:AddToggle({
        Name = "Auto Blox Fruit",
        Description = "",
        Default = false,
        Callback = function(autoDevilFruit)
            _G.Auto_DevilFruit = autoDevilFruit
        end,
    })

    StatsUpg = v62

    local v63 = tbl.Esp:AddToggle({
        Name = "Auto Defense",
        Description = "",
        Default = false,
        Callback = function(autoDefense)
            _G.Auto_Defense = autoDefense
        end,
    })

    StatsUpg = v63
    tbl.Fish:AddSection("Fishing")

    tbl.Fish:AddDropdown({
        Name = "Select Fishing Rod",
        Description = "",
        Options = {
            "Fishing Rod",
            "Gold Rod",
            "Shark Rod",
            "Shell Rod",
            "Treasure Rod",
        },
        Default = "Fishing Rod",
        Callback = function(selectedRod)
            _G.SelectedRod = selectedRod
        end,
    })

    local v64 = tbl.Fish:AddDropdown({
        Name = "Select Bait",
        Description = "",
        Options = {
            "Basic Bait",
            "Kelp Bait",
            "Good Bait",
            "Abyssal Bait",
            "Frozen Bait",
            "Epic Bait",
            "Carnivore Bait",
        },
        Default = "Basic Bait",
        Callback = function(selectedBait)
            _G.SelectedBait = selectedBait

            if _G.AutoBuyBait then
                pcall(function()
                    Remotes.RFCraft:InvokeServer("Craft", _G.SelectedBait, {})
                end)
            end
        end,
    })

    BaitDropdown = v64

    local v65 = tbl.Fish:AddToggle({
        Name = "Auto Buy Bait",
        Description = "",
        Default = false,
        Callback = function(autoBuyBait)
            _G.AutoBuyBait = autoBuyBait

            if autoBuyBait then
                pcall(function()
                    Remotes.RFCraft:InvokeServer("Craft", _G.SelectedBait, {})
                end)
            end
        end,
    })

    BuyBaitToggle = v65

    local v66 = tbl.Fish:AddToggle({
        Name = "Auto Fishing",
        Description = "",
        Default = false,
        Callback = function(autoFishing)
            _G.AutoFishing = autoFishing
        end,
    })

    FishingToggle = v66

    local v67 = tbl.Fish:AddToggle({
        Name = "Auto Quest Fishing",
        Description = "",
        Default = false,
        Callback = function(autoFishingQuest)
            _G.AutoFishingQuest = autoFishingQuest
        end,
    })

    FishingQ = v67

    local v68 = tbl.Fish:AddToggle({
        Name = "Auto Complete Quest",
        Description = "",
        Default = false,
        Callback = function(autoQuestComplete)
            _G.AutoQuestComplete = autoQuestComplete

            if autoQuestComplete then
                pcall(function()
                    Remotes.RFJobsRemoteFunction:InvokeServer("FishingNPC", "FinishQuest")
                end)
            end
        end,
    })

    QuestToggle = v68

    local v69 = tbl.Fish:AddToggle({
        Name = "Auto Sell Fish",
        Description = "",
        Default = false,
        Callback = function(autoSellFish)
            _G.AutoSellFish = autoSellFish

            if autoSellFish then
                pcall(function()
                    Remotes.RFJobsRemoteFunction:InvokeServer("FishingNPC", "SellFish")
                end)
            end
        end,
    })

    SellFishToggle = v69

    local v70 = tbl.Fish:AddToggle({
        Name = "Auto Spam Skill Z",
        Description = "",
        Default = false,
        Callback = function(autoSkillZ)
            _G.AutoSkillZ = autoSkillZ
        end,
    })

    SpamSkillZ = v70

    local v71 = tbl.Quests:AddToggle({
        Name = "Auto Quest Sea 2",
        Description = "",
        Default = false,
        Callback = function(travelDres)
            _G.TravelDres = travelDres
        end,
    })

    TravelDress = v71

    local v72 = tbl.Quests:AddToggle({
        Name = "Auto Quest Sea 3",
        Description = "",
        Default = false,
        Callback = function(autoZou)
            _G.AutoZou = autoZou
        end,
    })

    Zou = v72
    tbl.Quests:AddSection("Tushita + Yama")

    local v73 = tbl.Quests:AddToggle({
        Name = "Auto Tushita Sword",
        Description = "",
        Default = false,
        Callback = function(autoTushita)
            _G.ZenAutoTushita = autoTushita
        end,
    })

    Q = v73

    local v74 = tbl.Quests:AddToggle({
        Name = "Auto Yama Sword",
        Description = "",
        Default = false,
        Callback = function(autoYama)
            _G.ZenAutoYama = autoYama
        end,
    })

    Q = v74
    tbl.Quests:AddSection("Skull Guitars / Misc")
    local v75 = tbl.Quests:AddParagraph("Skull Guitar Quests", "")

    spawn(function()
        while wait(0.2) do
            pcall(function()
                if Quest1 == true then
                    v75:SetDesc("Quest Number : Quest1")
                elseif Quest2 == true then
                    v75:SetDesc("Quest Number : Quest2")
                elseif Quest3 == true then
                    v75:SetDesc("Quest Number : Quest3")
                elseif Quest4 == true then
                    v75:SetDesc("Quest Number : Quest4")
                elseif GetWP("Skull Guitar") then
                    v75:SetDesc("Quest Number : Collect!!")
                else
                    v75:SetDesc("Quest Number : No Quest!!")
                end
            end)
        end
    end)

    tbl.Quests:AddToggle({
        Name = "Auto Skull Guitar",
        Description = "",
        Default = false,
        Callback = function(autoSoulGuitar)
            _G.Auto_Soul_Guitar = autoSoulGuitar
        end,
    })

    tbl.Quests:AddToggle({
        Name = "Auto Farm Material Skull Guitar",
        Description = "",
        Default = false,
        Callback = function(autoMatSoul)
            _G.AutoMatSoul = autoMatSoul
        end,
    })

    tbl.Quests:AddSection("Cursed Dual Katana")
    local v76 = tbl.Quests:AddParagraph("Number Cursed dual katana quests", "Quest Numbers :")

    spawn(function()
        while wait(0.2) do
            if _G.ZenCDKState ~= nil then
                v76:SetDesc("Quest Numbers : " .. tostring(_G.ZenCDKState))
            elseif QuestYama_1 == true then
                v76:SetDesc("Quest Numbers : yama quest 1")
            elseif QuestYama_2 == true then
                v76:SetDesc("Quest Numbers : yama quest 2")
            elseif QuestYama_3 == true then
                v76:SetDesc("Quest Numbers : yama quest 3")
            elseif QuestTushita_1 == true then
                v76:SetDesc("Quest Numbers : tushita quest 1")
            elseif QuestTushita_2 == true then
                v76:SetDesc("Quest Numbers : tushita quest 2")
            elseif GetWP("Cursed Dual Katana") then
                v76:SetDesc("Quest Numbers : CDK done!!")
            end
        end
    end)

    local v77 = tbl.Quests:AddToggle({
        Name = "Auto Get CDK [ Last Quest ]",
        Description = "",
        Default = false,
        Callback = function(cdk)
            _G.ZenCDK = cdk
        end,
    })

    Q = v77

    local v78 = tbl.Quests:AddToggle({
        Name = "Auto Yama CDK",
        Description = "",
        Default = false,
        Callback = function(cdkYm)
            _G.ZenCDK_YM = cdkYm
        end,
    })

    Q = v78

    local v79 = tbl.Quests:AddToggle({
        Name = "Auto Tushita CDK",
        Description = "",
        Default = false,
        Callback = function(cdkTs)
            _G.ZenCDK_TS = cdkTs
        end,
    })

    Q = v79
    tbl.Quests:AddSection("True Triple Katana Sword")

    tbl.Quests:AddButton({
        Name = "Buy Legendary Sword",
        Description = "",
        Callback = function()
            replicated.Remotes.CommF_:InvokeServer("LegendarySwordDealer", "1")
            replicated.Remotes.CommF_:InvokeServer("LegendarySwordDealer", "2")
            replicated.Remotes.CommF_:InvokeServer("LegendarySwordDealer", "3")
        end,
    })

    tbl.Quests:AddButton({
        Name = "Buy True Triple Katana Sword",
        Description = "",
        Callback = function()
            replicated.Remotes.CommF_:InvokeServer("MysteriousMan", "2")
        end,
    })

    local v80 = tbl.Quests:AddToggle({
        Name = "Tween to Legendary Sword Dealer",
        Description = "",
        Default = false,
        Callback = function(tpLgS)
            _G.Tp_LgS = tpLgS
        end,
    })

    Q = v80
    tbl.Quests:AddSection("Pole / God Enal's")

    local v81 = tbl.Quests:AddToggle({
        Name = "Auto Pole V1",
        Description = "",
        Default = false,
        Callback = function(autoPole)
            _G.AutoPole = autoPole
        end,
    })

    Q = v81

    local v82 = tbl.Quests:AddToggle({
        Name = "Auto Pole V2 [Beta]",
        Description = "",
        Default = false,
        Callback = function(autoPoleV2)
            _G.AutoPoleV2 = autoPoleV2
        end,
    })

    Q = v82

    tbl.Quests:AddToggle({
        Name = "Auto Saw Sword",
        Description = "",
        Default = false,
        Callback = function(autoSaw)
            _G.AutoSaw = autoSaw
        end,
    })

    local v83 = tbl.Quests:AddToggle({
        Name = "Auto Saber Sword",
        Description = "",
        Default = false,
        Callback = function(autoSaber)
            _G.AutoSaber = autoSaber
        end,
    })

    Q = v83

    local v84 = tbl.Quests:AddToggle({
        Name = "Auto Cybrog",
        Description = "",
        Default = false,
        Callback = function(autoColShad)
            _G.AutoColShad = autoColShad
        end,
    })

    Q = v84

    local v85 = tbl.Quests:AddToggle({
        Name = "Auto Usoap's Hat",
        Description = "",
        Default = false,
        Callback = function(autoGetUsoap)
            _G.AutoGetUsoap = autoGetUsoap
        end,
    })

    Q = v85

    local v86 = tbl.Quests:AddToggle({
        Name = "Auto Bisento V2",
        Description = "",
        Default = false,
        Callback = function(greybeard)
            _G.Greybeard = greybeard
        end,
    })

    Q = v86

    local v87 = tbl.Quests:AddToggle({
        Name = "Auto Warden Sword",
        Description = "",
        Default = false,
        Callback = function(wardenBoss)
            _G.WardenBoss = wardenBoss
        end,
    })

    Q = v87

    local v88 = tbl.Quests:AddToggle({
        Name = "Auto Marine Coat",
        Description = "",
        Default = false,
        Callback = function(marinesCoat)
            _G.MarinesCoat = marinesCoat
        end,
    })

    Q = v88

    local v89 = tbl.Quests:AddToggle({
        Name = "Auto Swan Coat",
        Description = "",
        Default = false,
        Callback = function(swanCoat)
            _G.SwanCoat = swanCoat
        end,
    })

    Q = v89
    tbl.Quests:AddSection("Rengoku Sword")

    local v90 = tbl.Quests:AddToggle({
        Name = "Auto Rengoku Sword",
        Description = "",
        Default = false,
        Callback = function(iceBossRen)
            _G.IceBossRen = iceBossRen
        end,
    })

    Q = v90

    local v91 = tbl.Quests:AddToggle({
        Name = "Auto Key Rengoku",
        Description = "",
        Default = false,
        Callback = function(keysRen)
            _G.KeysRen = keysRen
        end,
    })

    Q = v91

    local v92 = tbl.Quests:AddToggle({
        Name = "Auto Dragon Trident",
        Description = "",
        Default = false,
        Callback = function(autoTridentW2)
            _G.AutoTridentW2 = autoTridentW2
        end,
    })

    Q = v92

    local v93 = tbl.Quests:AddToggle({
        Name = "Auto Long Sword",
        Description = "",
        Default = false,
        Callback = function(longsWord)
            _G.LongsWord = longsWord
        end,
    })

    Q = v93

    local v94 = tbl.Quests:AddToggle({
        Name = "Auto Black Spikey",
        Description = "",
        Default = false,
        Callback = function(blackSpikey)
            _G.BlackSpikey = blackSpikey
        end,
    })

    Q = v94

    local v95 = tbl.Quests:AddToggle({
        Name = "Auto Dark Blade V3",
        Description = "",
        Default = false,
        Callback = function(darkBladev3)
            _G.DarkBladev3 = darkBladev3
        end,
    })

    Q = v95

    local v96 = tbl.Quests:AddToggle({
        Name = "Auto Midnight Blade",
        Description = "",
        Default = false,
        Callback = function(autoEcBoss)
            _G.AutoEcBoss = autoEcBoss
        end,
    })

    Q = v96

    local v97 = tbl.Quests:AddToggle({
        Name = "Auto Darkbeard",
        Description = "",
        Default = false,
        Callback = function(autoDefDarkCoat)
            _G.Auto_Def_DarkCoat = autoDefDarkCoat
        end,
    })

    Q = v97

    local v98 = tbl.Quests:AddToggle({
        Name = "Auto Unlocked DonSwan",
        Description = "",
        Default = false,
        Callback = function(autoDonAcces)
            _G.Auto_DonAcces = autoDonAcces
        end,
    })

    Q = v98

    local v99 = tbl.Quests:AddToggle({
        Name = "Auto Swan Glasses",
        Description = "",
        Default = false,
        Callback = function(autoSwanGG)
            _G.Auto_SwanGG = autoSwanGG
        end,
    })

    Q = v99
    tbl.Quests:AddSection("Cavender + Twin Hooks + Bigmom")

    local v100 = tbl.Quests:AddToggle({
        Name = "Auto Bigmom",
        Description = "",
        Default = false,
        Callback = function(autoBigmom)
            _G.AutoBigmom = autoBigmom
        end,
    })

    Q = v100

    local v101 = tbl.Quests:AddToggle({
        Name = "Auto Canvendish Sword",
        Description = "",
        Default = false,
        Callback = function(autoCavender)
            _G.Auto_Cavender = autoCavender
        end,
    })

    Q = v101

    local v102 = tbl.Quests:AddToggle({
        Name = "Auto Twin Hooks",
        Description = "",
        Default = false,
        Callback = function(twinHook)
            _G.TwinHook = twinHook
        end,
    })

    Q = v102

    local v103 = tbl.Quests:AddToggle({
        Name = "Auto Serpent Bow",
        Description = "",
        Default = false,
        Callback = function(autoSerpentBow)
            _G.AutoSerpentBow = autoSerpentBow
        end,
    })

    Q = v103

    local v104 = tbl.Quests:AddToggle({
        Name = "Auto Lei Accessory",
        Description = "",
        Default = false,
        Callback = function(autoKilo)
            _G.AutoKilo = autoKilo
        end,
    })

    Q = v104
    tbl.Quests:AddSection("Buso/Aura Colours")

    local v105 = tbl.Quests:AddToggle({
        Name = "Auto Teleport Barista Cousin",
        Description = "",
        Default = false,
        Callback = function(tpMasterA)
            _G.Tp_MasterA = tpMasterA
        end,
    })

    Q = v105

    tbl.Quests:AddButton({
        Name = "Buy Buso Colors",
        Description = "",
        Callback = function()
            replicated.Remotes.CommF_:InvokeServer("ColorsDealer", "2")
        end,
    })

    local v106 = tbl.Quests:AddToggle({
        Name = "Auto Rainbow Colors",
        Description = "",
        Default = false,
        Callback = function(autoRainbowHaki)
            _G.Auto_Rainbow_Haki = autoRainbowHaki
        end,
    })

    Q = v106

    local v107 = tbl.Quests:AddToggle({
        Name = "Accept Rainbow Quest Faster",
        Description = "",
        Default = false,
        Callback = function(getQFast)
            _G.GetQFast = getQFast
        end,
    })

    Q = v107
    tbl.Quests:AddSection("Instinct / Observation")

    local v108 = tbl.Quests:AddToggle({
        Name = "Auto Farm Observation",
        Description = "",
        Default = false,
        Callback = function(obsFarm)
            _G.obsFarm = obsFarm
        end,
    })

    Q = v108

    local v109 = tbl.Quests:AddToggle({
        Name = "Auto Observation V2",
        Description = "",
        Default = false,
        Callback = function(autoKenVTWO)
            _G.AutoKenVTWO = autoKenVTWO
        end,
    })

    Q = v109

    local v110 = tbl.Quests:AddToggle({
        Name = "Auto Done Bartilo Quest",
        Description = "",
        Default = false,
        Callback = function(bartiloQuest)
            _G.Bartilo_Quest = bartiloQuest
        end,
    })

    Bartilo = v110

    local v111 = tbl.Quests:AddToggle({
        Name = "Auto Done Citizen Quest",
        Description = "",
        Default = false,
        Callback = function(citizenQuest)
            _G.CitizenQuest = citizenQuest
        end,
    })

    CitizenQ = v111

    local v112 = tbl.Quests:AddToggle({
        Name = "Auto Training Dummy",
        Description = "",
        Default = false,
        Callback = function(dummyMan)
            _G.DummyMan = dummyMan
        end,
    })

    Q = v112
    tbl.Quests:AddSection("Fighting Melee Styles")

    local v113 = tbl.Quests:AddToggle({
        Name = "Auto Superhuman",
        Description = "",
        Default = false,
        Callback = function(autoSuperHuman)
            _G.Auto_SuperHuman = autoSuperHuman
        end,
    })

    SuperHuman = v113

    local v114 = tbl.Quests:AddToggle({
        Name = "Auto DeathStep",
        Description = "",
        Default = false,
        Callback = function(autoDeathStep)
            _G.AutoDeathStep = autoDeathStep
        end,
    })

    DeathStep = v114

    local v115 = tbl.Quests:AddToggle({
        Name = "Auto Sharkman Karate",
        Description = "",
        Default = false,
        Callback = function(autoSharkManKarate)
            _G.Auto_SharkMan_Karate = autoSharkManKarate
        end,
    })

    SharkManV2 = v115

    local v116 = tbl.Quests:AddToggle({
        Name = "Auto ElectricClaw",
        Description = "",
        Default = false,
        Callback = function(autoElectricClaw)
            _G.Auto_Electric_Claw = autoElectricClaw
        end,
    })

    ElectricClaw = v116

    local v117 = tbl.Quests:AddToggle({
        Name = "Auto DragonTalon",
        Description = "",
        Default = false,
        Callback = function(autoDragonTalon)
            _G.AutoDragonTalon = autoDragonTalon
        end,
    })

    DragonTalon = v117

    local v118 = tbl.Quests:AddToggle({
        Name = "Auto Godhuman",
        Description = "",
        Default = false,
        Callback = function(autoGodHuman)
            _G.Auto_God_Human = autoGodHuman
        end,
    })

    Godhuman = v118

    local v119 = tbl.Quests:AddToggle({
        Name = "Auto SanguineArt",
        Description = "",
        Default = false,
        Callback = function(snaguine)
            _G.Snaguine = snaguine
        end,
    })

    SanguineArt = v119
    tbl.Race:AddSection("Mystic Island / Full Moon")
    local v120 = tbl.Race:AddParagraph("FullMoon Status", "")
    local v121 = tbl.Race:AddParagraph("Mirage Island Status", "")

    spawn(function()
        while wait(0.2) do
            if not workspace.Map:FindFirstChild("MysticIsland") and not workspace._WorldOrigin.Locations:FindFirstChild("Mirage Island") then
                v121:SetDesc("Mirage Island : False")
            else
                v121:SetDesc("Mirage Island : True")
            end
        end
    end)

    spawn(function()
        while wait(0.2) do
            pcall(function()
                local v122 = Getmoon()

                if v122 == "http://www.roblox.com/asset/?id=9709135895" then
                    v120:SetDesc("Moon : 0 / 8")
                elseif v122 == "http://www.roblox.com/asset/?id=9709139597" then
                    v120:SetDesc("Moon : 1 / 8")
                elseif v122 == "http://www.roblox.com/asset/?id=9709143733" then
                    v120:SetDesc("Moon : 2 / 8")
                elseif v122 == "http://www.roblox.com/asset/?id=9709149052" then
                    v120:SetDesc("Moon : 3 / 8 [ Next Night ]")
                elseif v122 == "http://www.roblox.com/asset/?id=9709149431" then
                    v120:SetDesc("Moon : 4 / 8 [ Full Moon ]")
                elseif v122 == "http://www.roblox.com/asset/?id=9709149680" then
                    v120:SetDesc("Moon : 5 / 8 [ Last Night ]")
                elseif v122 == "http://www.roblox.com/asset/?id=9709150086" then
                    v120:SetDesc("Moon : 6 / 8")
                elseif v122 == "http://www.roblox.com/asset/?id=9709150401" then
                    v120:SetDesc("Moon : 7 / 8")
                end
            end)
        end
    end)

    tbl.Race:AddToggle({
        Name = "Auto Find Mirage Island",
        Description = "",
        Default = false,
        Callback = function(findMirage)
            _G.ZenSea_FindMirage = findMirage
        end,
    })

    tbl.Race:AddToggle({
        Name = "Esp Mirage Island",
        Description = "",
        Value = false,
        Callback = function(arg)
            MirageIslandESP = arg

            if MirageIslandESP then
                task.spawn(function()
                    while MirageIslandESP do
                        if UpdateIslandMirageESP then
                            UpdateIslandMirageESP()
                        end

                        task.wait(1)
                    end
                end)
            elseif UpdateIslandMirageESP then
                UpdateIslandMirageESP()
            end
        end,
    })

    tbl.Race:AddToggle({
        Name = "Auto Tween To Mirage Island",
        Description = "",
        Default = false,
        Callback = function(autoMysticIsland)
            _G.AutoMysticIsland = autoMysticIsland
        end,
    })

    tbl.Race:AddToggle({
        Name = "Auto Tween To Highest Point",
        Description = "",
        Default = false,
        Callback = function(highestMirage)
            _G.HighestMirage = highestMirage
        end,
    })

    tbl.Race:AddToggle({
        Name = "Auto Collect Gear",
        Description = "",
        Default = false,
        Callback = function(tpgear)
            _G.TPGEAR = tpgear
        end,
    })

    tbl.Race:AddToggle({
        Name = "Change Transparency can see",
        Description = "",
        Default = false,
        Callback = function(can)
            _G.can = can
        end,
    })

    tbl.Race:AddToggle({
        Name = "Auto Tween Advanced Fruit Dealer",
        Description = "",
        Default = false,
        Callback = function(addealer)
            _G.Addealer = addealer
        end,
    })

    tbl.Race:AddToggle({
        Name = "Auto Collect Mirage Chest",
        Description = "",
        Default = false,
        Callback = function(farmChestM)
            _G.FarmChestM = farmChestM
        end,
    })

    tbl.Race:AddButton({
        Name = "Talk With Stone",
        Description = "",
        Callback = function()
            replicated:WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("RaceV4Progress", "Begin")
            replicated:WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("RaceV4Progress", "Check")
            replicated:WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("RaceV4Progress", "Teleport")
            replicated:WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("RaceV4Progress", "Continue")
        end,
    })

    tbl.Race:AddToggle({
        Name = "Auto Look At Moon",
        Description = "",
        Default = false,
        Callback = function(arg)
            LookM = arg
        end,
    })

    tbl.Race:AddToggle({
        Name = "Look Moon + Auto V3",
        Description = "",
        Default = false,
        Callback = function(arg)
            LookMV3 = arg
        end,
    })

    tbl.Race:AddSection("Upgrade Races V2 And V3")

    local v122 = tbl.Race:AddToggle({
        Name = "Auto Upgrade Mink",
        Description = "",
        Default = false,
        Callback = function(autoMink)
            _G.Auto_Mink = autoMink
        end,
    })

    RaceMink = v122

    local v123 = tbl.Race:AddToggle({
        Name = "Auto Upgrade Human",
        Description = "",
        Default = false,
        Callback = function(autoHuman)
            _G.Auto_Human = autoHuman
        end,
    })

    RaceHuman = v123

    local v124 = tbl.Race:AddToggle({
        Name = "Auto Upgrade Angel",
        Description = "",
        Default = false,
        Callback = function(autoSkypiea)
            _G.Auto_Skypiea = autoSkypiea
        end,
    })

    RaceSky = v124

    local v125 = tbl.Race:AddToggle({
        Name = "Auto Upgrade FishMan",
        Description = "",
        Default = false,
        Callback = function(autoFish)
            _G.Auto_Fish = autoFish
        end,
    })

    RaceFish = v125
    tbl.Race:AddSection("Trials Quest V4")
    local v126 = tbl.Race:AddParagraph("Tiers V4 Status", "")

    spawn(function()
        pcall(function()
            while wait(0.2) do
                v126:SetDesc("Tiers - V4 :  " .. plr.Data.Race.C.Value)
            end
        end)
    end)

    local v127 = tbl.Race:AddToggle({
        Name = "Auto Pull Lever",
        Description = "",
        Default = false,
        Callback = function(lver)
            _G.Lver = lver
        end,
    })

    PullLv = v127

    local v128 = tbl.Race:AddToggle({
        Name = "Auto Train V4",
        Description = "",
        Default = false,
        Callback = function(acientOne)
            _G.AcientOne = acientOne
        end,
    })

    Train = v128

    tbl.Race:AddButton({
        Name = "Teleport to Temple of Time",
        Description = "",
        Callback = function()
            local localPlayer = game:GetService("Players").LocalPlayer
            local character = localPlayer.Character
            local humanoidRootPart = character and localPlayer.Character:FindFirstChild("HumanoidRootPart")

            if humanoidRootPart then
                humanoidRootPart.CFrame = CFrame.new(28286.35546875, 14895.3017578125, 102.62469482421875)
            end

            if not game:GetService("Workspace").Map:FindFirstChild("Temple of Time") and World3 then
                local mapStash = game:GetService("ReplicatedStorage"):FindFirstChild("MapStash")

                if mapStash and mapStash:FindFirstChild("Temple of Time") then
                    mapStash["Temple of Time"].Parent = workspace.Map
                end
            end
        end,
    })

    tbl.Race:AddButton({
        Name = "Teleport to Ancient One",
        Description = "",
        Callback = function()
            local localPlayer = game:GetService("Players").LocalPlayer
            local character = localPlayer.Character
            local humanoidRootPart = character and localPlayer.Character:FindFirstChild("HumanoidRootPart")

            if humanoidRootPart then
                humanoidRootPart.CFrame = CFrame.new(28286.35546875, 14895.3017578125, 102.62469482421875)
            end

            if not game:GetService("Workspace").Map:FindFirstChild("Temple of Time") and World3 then
                local mapStash = game:GetService("ReplicatedStorage"):FindFirstChild("MapStash")

                if mapStash and mapStash:FindFirstChild("Temple of Time") then
                    mapStash["Temple of Time"].Parent = workspace.Map
                end
            end

            task.wait(2)
            tween(CFrame.new(28981.552734375, 14888.4267578125, -120.245849609375))
        end,
    })

    tbl.Race:AddButton({
        Name = "Teleport to Ancient Clock",
        Description = "",
        Callback = function()
            local localPlayer = game:GetService("Players").LocalPlayer
            local character = localPlayer.Character
            local humanoidRootPart = character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
            local cframe = CFrame.new(28286.35546875, 14895.3017578125, 102.62469482421875)
            local cframe2 = CFrame.new(29549, 15069, -88)

            if humanoidRootPart then
                humanoidRootPart.CFrame = cframe
            end

            task.delay(2, function()
                _tp(cframe2)
            end)

            if not workspace.Map:FindFirstChild("Temple of Time") and World3 then
                local mapStash = game:GetService("ReplicatedStorage"):FindFirstChild("MapStash")

                if mapStash and mapStash:FindFirstChild("Temple of Time") then
                    mapStash["Temple of Time"].Parent = workspace.Map
                end
            end
        end,
    })

    local v129 = tbl.Race:AddToggle({
        Name = "Auto Teleport to Race Doors",
        Description = "",
        Default = false,
        Callback = function(tpDoor)
            _G.TPDoor = tpDoor
        end,
    })

    Doors = v129

    local v130 = tbl.Race:AddToggle({
        Name = "Auto Complete Trial Race",
        Description = "",
        Default = false,
        Callback = function(completeTrials)
            _G.Complete_Trials = completeTrials
        end,
    })

    Trials = v130

    local v131 = tbl.Race:AddToggle({
        Name = "Auto Kill Player After Trial",
        Description = "",
        Default = false,
        Callback = function(defeating)
            _G.Defeating = defeating
        end,
    })

    AutoKill = v131
    tbl.Prehistoric:AddSection("Dojo Quest")

    tbl.Prehistoric:AddButton({
        Title = "Teleport To Dragon Dojo",
        Callback = function()
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(5661.5322265625, 1013.0907592773438, -334.9649963378906))
            _tp(CFrame.new(5814.42724609375, 1208.3267822265625, 884.5785522460938))
        end,
    })

    local v132 = tbl.Prehistoric:AddToggle({
        Name = "Auto Dojo Trainer",
        Description = "",
        Default = false,
        Callback = function(dojoo)
            _G.Dojoo = dojoo
        end,
    })

    DojoQ = v132

    local v133 = tbl.Prehistoric:AddToggle({
        Name = "Auto Dragon Hunter",
        Description = "",
        Default = false,
        Callback = function(farmBlazeEM)
            _G.FarmBlazeEM = farmBlazeEM
        end,
    })

    BlazeEM = v133
    tbl.Prehistoric:AddSection("Drago Trial")

    local v134 = tbl.Prehistoric:AddToggle({
        Name = "Tween To Upgrade Droco Trial",
        Description = "",
        Default = false,
        Callback = function(upgDrago)
            _G.UPGDrago = upgDrago
        end,
    })

    Toggle = v134

    local v135 = tbl.Prehistoric:AddToggle({
        Name = "Auto Drago (V1)",
        Description = "",
        Default = false,
        Callback = function(dragoV1)
            _G.DragoV1 = dragoV1
        end,
    })

    Toggle = v135

    local v136 = tbl.Prehistoric:AddToggle({
        Name = "Auto Drago (V2)",
        Description = "",
        Default = false,
        Callback = function(autoFireFlowers)
            _G.AutoFireFlowers = autoFireFlowers
        end,
    })

    fireflower = v136

    local v137 = tbl.Prehistoric:AddToggle({
        Name = "Auto Drago (V3)",
        Description = "",
        Default = false,
        Callback = function(dragoV3)
            _G.DragoV3 = dragoV3
        end,
    })

    Toggle = v137

    local v138 = tbl.Prehistoric:AddToggle({
        Name = "Auto Relic Drago Trial [Beta]",
        Description = "",
        Default = false,
        Callback = function(relic123)
            _G.Relic123 = relic123
        end,
    })

    Toggle = v138

    local v139 = tbl.Prehistoric:AddToggle({
        Name = "Auto Train Drago v4",
        Description = "",
        Default = false,
        Callback = function(trainDrago)
            _G.TrainDrago = trainDrago
        end,
    })

    Toggle = v139

    local v140 = tbl.Prehistoric:AddToggle({
        Name = "Tween to Drago Trials",
        Description = "",
        Default = false,
        Callback = function(tpDragoPrehis)
            _G.TpDrago_Prehis = tpDragoPrehis
        end,
    })

    dragoTpVolcano = v140

    local v141 = tbl.Prehistoric:AddToggle({
        Name = "Swap Drago Race",
        Description = "",
        Default = false,
        Callback = function(buyDrago)
            _G.BuyDrago = buyDrago
        end,
    })

    bdrago = v141

    local v142 = tbl.Prehistoric:AddToggle({
        Name = "Upgrade Dragon Talon With Uzoth",
        Description = "",
        Default = false,
        Callback = function(dtUzoth)
            _G.DT_Uzoth = dtUzoth
        end,
    })

    UpTalon = v142
    tbl.Prehistoric:AddSection("Volcanic Crafting")

    tbl.Prehistoric:AddButton({
        Name = "Craft Dragonheart",
        Description = "",
        Callback = function()
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({"CraftItem", "Craft", "Dragonheart"}))
        end,
    })

    tbl.Prehistoric:AddButton({
        Name = "Craft Dragonstorm",
        Description = "",
        Callback = function()
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({"CraftItem", "Craft", "Dragonstorm"}))
        end,
    })

    tbl.Prehistoric:AddButton({
        Name = "Craft Dino Hood",
        Callback = function()
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({"CraftItem", "Craft", "DinoHood"}))
        end,
    })

    tbl.Prehistoric:AddButton({
        Name = "Craft T-Rex Skull",
        Callback = function()
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({"CraftItem", "Craft", "TRexSkull"}))
        end,
    })

    tbl.Prehistoric:AddSection("Prehistoric Island")
    local v143 = tbl.Prehistoric:AddParagraph("Prehistoric Island Status", "")

    spawn(function()
        while wait(0.2) do
            if not workspace.Map:FindFirstChild("PrehistoricIsland") and not workspace._WorldOrigin.Locations:FindFirstChild("Prehistoric Island") then
                v143:SetDesc("Prehistoric Island : False")
            else
                v143:SetDesc("Prehistoric Island : True")
            end
        end
    end)

    tbl.Prehistoric:AddButton({
        Name = "Craft Volcanic Magnet",
        Callback = function()
            game:GetService("ReplicatedStorage").Modules.Net["RF/Craft"]:InvokeServer("PossibleHardcode", "Volcanic Magnet")
        end,
    })

    tbl.Prehistoric:AddToggle({
        Name = "Craft Volcanic Magnet",
        Default = false,
        Callback = function(autoCraftVolcanic)
            getgenv().AutoCraftVolcanic = autoCraftVolcanic
        end,
    })

    tbl.Prehistoric:AddToggle({
        Name = "Auto Find Prehistoric Island",
        Description = "",
        Default = false,
        Callback = function(prehisFind)
            _G.ZenSea_Prehis_Find = prehisFind
        end,
    })

    tbl.Prehistoric:AddToggle({
        Name = "Auto Start Prehistoric Event",
        Default = false,
        Callback = function(autoStartPrehistoric)
            _G.AutoStartPrehistoric = autoStartPrehistoric
        end,
    })

    tbl.Prehistoric:AddToggle({
        Name = "Auto Patch Prehistoric Event",
        Description = "",
        Default = false,
        Callback = function(prehisSkills)
            _G.Prehis_Skills = prehisSkills
            PrehisUser.Skills = prehisSkills
        end,
    })

    local v144 = tbl.Prehistoric:AddToggle({
        Name = "Kill Aura",
        Description = "",
        Default = false,
        Callback = function(killAuraFull)
            _G.KillAuraFull = killAuraFull
        end,
    })

    Kaura = v144

    local v145 = tbl.Prehistoric:AddToggle({
        Name = "Auto Collect Dino Bones",
        Description = "",
        Default = false,
        Callback = function(prehisDb)
            _G.Prehis_DB = prehisDb
        end,
    })

    Vocan = v145

    local v146 = tbl.Prehistoric:AddToggle({
        Name = "Auto Collect Dragon Eggs",
        Description = "",
        Default = false,
        Callback = function(prehisDe)
            _G.Prehis_DE = prehisDe
            PrehisUser.DE = prehisDe
        end,
    })

    Vocan = v146

    local v147 = tbl.Prehistoric:AddToggle({
        Name = "Auto Reset When Complete Volcano",
        Description = "",
        Default = false,
        Callback = function(resetPH)
            _G.ResetPH = resetPH
        end,
    })

    Toggle = v147
    ListSeaBoat = ListSeaBoat or { "Dinghy", "PirateSloop", "PirateBrigade", "PirateGrandBrigade", "MarineSloop", "MarineBrigade", "MarineGrandBrigade", "Beast Hunter", "Lantern", "Guardian", "Grand Brigade", "Sloop", "The Sentinel" }
    ListSeaZone = ListSeaZone or { "Level 1", "Level 2", "Level 3", "Level 4", "Level 5", "Level 6", "Infinite" }

    tbl.SeaEvent:AddSection("Sea Event / Setting Sail")
    local seaStatusPara = tbl.SeaEvent:AddParagraph("Auto Sea Status", "Idle")
    spawn(function()
        while wait(0.5) do
            pcall(function()
                seaStatusPara:SetDesc(tostring(_G.ZenSeaState or "Idle"))
            end)
        end
    end)


    tbl.SeaEvent:AddButton({
        Name = "Remove Lighting Effect",
        Callback = function()
            game:GetService("Lighting").BaseAtmosphere:Destroy()
        end,
    })

    tbl.SeaEvent:AddToggle({
        Name = "Ship Speed Modifier",
        Default = false,
        Callback = function(speedBoat)
            getgenv().SpeedBoat = speedBoat
        end,
    })

    game:GetService("RunService").RenderStepped:Connect(function()
        if getgenv().SpeedBoat then
            local localPlayer = game:GetService("Players").LocalPlayer

            if localPlayer.Character and localPlayer.Character:FindFirstChild("Humanoid") and localPlayer.Character.Humanoid.Sit then
                for k, child in pairs(game:GetService("Workspace").Boats:GetChildren()) do
                    local vehicleSeat = child:FindFirstChildWhichIsA("VehicleSeat")

                    if vehicleSeat then
                        vehicleSeat.MaxSpeed = SetSpeedBoat
                    end
                end
            end
        end
    end)

    tbl.SeaEvent:AddSlider({
        Name = "Ship Speed",
        Min = 0,
        Max = 1000,
        Increment = 1,
        Default = 300,
        Callback = function(arg)
            SetSpeedBoat = arg
        end,
    })

    tbl.SeaEvent:AddToggle({
        Name = "Auto Press W",
        Default = false,
        Callback = function(autoPressW)
            getgenv().AutoPressW = autoPressW
        end,
    })

    tbl.SeaEvent:AddToggle({
        Name = "No Clip Ship",
        Default = false,
        Callback = function(noClipShip)
            getgenv().NoClipShip = noClipShip
        end,
    })

    tbl.SeaEvent:AddSection("Crafting Items")

    tbl.SeaEvent:AddButton({
        Name = "Craft SharkTooth",
        Description = "",
        Callback = function()
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({"CraftItem", "Craft", "SharkTooth"}))
        end,
    })

    tbl.SeaEvent:AddButton({
        Name = "Craft TerrorJaw",
        Description = "",
        Callback = function()
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({"CraftItem", "Craft", "TerrorJaw"}))
        end,
    })

    tbl.SeaEvent:AddButton({
        Name = "Craft SharkAnchor",
        Description = "",
        Callback = function()
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({"CraftItem", "Craft", "SharkAnchor"}))
        end,
    })

    tbl.SeaEvent:AddButton({
        Name = "Craft LeviathanCrown",
        Description = "",
        Callback = function()
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({"CraftItem", "Craft", "LeviathanCrown"}))
        end,
    })

    tbl.SeaEvent:AddButton({
        Name = "Craft LeviathanShield",
        Description = "",
        Callback = function()
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({"CraftItem", "Craft", "LeviathanShield"}))
        end,
    })

    tbl.SeaEvent:AddButton({
        Name = "Craft LeviathanBoat",
        Description = "",
        Callback = function()
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({"CraftItem", "Craft", "LeviathanBoat"}))
        end,
    })

    tbl.SeaEvent:AddButton({
        Name = "Craft LegendaryScroll",
        Description = "",
        Callback = function()
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({"CraftItem", "Craft", "LegendaryScroll"}))
        end,
    })

    tbl.SeaEvent:AddButton({
        Name = "Craft MythicalScroll",
        Description = "",
        Callback = function()
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({"CraftItem", "Craft", "MythicalScroll"}))
        end,
    })

    tbl.SeaEvent:AddSection("Choose Sea Event")

    local v148 = tbl.SeaEvent:AddDropdown({
        Name = "Select Boats",
        Options = ListSeaBoat,
        Callback = function(selectedBoat)
            _G.SelectedBoat = selectedBoat
        end,
    })

    Q = v148

    tbl.SeaEvent:AddButton({
        Name = "Buy Boats",
        Description = "",
        Callback = function()
            replicated.Remotes.CommF_:InvokeServer("BuyBoat", _G.SelectedBoat)
        end,
    })

    local v149 = tbl.SeaEvent:AddDropdown({
        Name = "Select Sea Level",
        Options = ListSeaZone,
        Callback = function(dangerSc)
            _G.DangerSc = dangerSc
        end,
    })

    Q = v149

    local v150 = tbl.SeaEvent:AddToggle({
        Name = "Auto Sail Boat",
        Description = "",
        Default = false,
        Callback = function(sailBoats)
            _G.ZenSea_SailBoats = sailBoats
        end,
    })

    Q = v150
    tbl.SeaEvent:AddSection("Entity Sea Event")

    tbl.SeaEvent:AddToggle({
        Name = "Auto Shark",
        Description = "",
        Default = false,
        Callback = function(shark)
            _G.ZenSea_Shark = shark
        end,
    })

    tbl.SeaEvent:AddToggle({
        Name = "Auto Piranha",
        Description = "",
        Default = false,
        Callback = function(piranha)
            _G.ZenSea_Piranha = piranha
        end,
    })

    tbl.SeaEvent:AddToggle({
        Name = "Auto Terror Shark",
        Description = "",
        Default = false,
        Callback = function(terrorShark)
            _G.ZenSea_TerrorShark = terrorShark
        end,
    })

    tbl.SeaEvent:AddToggle({
        Name = "Auto Fish Crew Member",
        Description = "",
        Default = false,
        Callback = function(mobCrew)
            _G.ZenSea_MobCrew = mobCrew
        end,
    })

    tbl.SeaEvent:AddToggle({
        Name = "Auto Haunted Crew Member",
        Description = "",
        Default = false,
        Callback = function(hcm)
            _G.ZenSea_HCM = hcm
        end,
    })

    tbl.SeaEvent:AddToggle({
        Name = "Auto Attack PirateGrandBrigade",
        Description = "",
        Default = false,
        Callback = function(pgb)
            _G.ZenSea_PGB = pgb
        end,
    })

    tbl.SeaEvent:AddToggle({
        Name = "Auto Attack Fish Boat",
        Description = "",
        Default = false,
        Callback = function(fishBoat)
            _G.ZenSea_FishBoat = fishBoat
        end,
    })

    tbl.SeaEvent:AddToggle({
        Name = "Auto Attack Sea Beast",
        Description = "",
        Default = false,
        Callback = function(seaBeast1)
            _G.ZenSea_SeaBeast1 = seaBeast1
        end,
    })

    tbl.SeaEvent:AddSection("Kitsune Island / Event")
    local v151 = tbl.SeaEvent:AddParagraph("Kitsune Island Status", "")

    spawn(function()
        while wait(0.2) do
            if not workspace.Map:FindFirstChild("KitsuneIsland") and not workspace._WorldOrigin.Locations:FindFirstChild("Kitsune Island") then
                v151:SetDesc("Kitsune Island : False")
            else
                v151:SetDesc("Kitsune Island : True")
            end
        end
    end)

    tbl.SeaEvent:AddToggle({
        Name = "Auto Find Kitsune Island",
        Description = "",
        Default = false,
        Callback = function(autofindKitIs)
            _G.ZenSea_AutofindKitIs = autofindKitIs
        end,
    })

    tbl.SeaEvent:AddToggle({
        Name = "Auto Teleport to Shrine Actived",
        Description = "",
        Default = false,
        Callback = function(tweenShrine)
            _G.ZenSea_tweenShrine = tweenShrine
        end,
    })

    tbl.SeaEvent:AddToggle({
        Name = "Auto Collect Azure Ember",
        Description = "",
        Default = false,
        Callback = function(collectEmber)
            _G.ZenSea_Collect_Ember = collectEmber
        end,
    })

    tbl.SeaEvent:AddToggle({
        Name = "Auto Trade Azure Ember",
        Description = "",
        Default = false,
        Callback = function(tradeEmber)
            _G.ZenSea_Trade_Ember = tradeEmber
        end,
    })

    tbl.SeaEvent:AddButton({
        Name = "Trade Items Azure",
        Description = "",
        Callback = function()
            replicated.Modules.Net:FindFirstChild("RF/KitsuneStatuePray"):InvokeServer()
        end,
    })

    tbl.SeaEvent:AddButton({
        Name = "Talk with kitsune statue",
        Description = "",
        Callback = function()
            replicated.Modules.Net:FindFirstChild("RE/TouchKitsuneStatue"):FireServer()
        end,
    })

    tbl.SeaEvent:AddSection("Frozen Dimension Event")
    local v152 = tbl.SeaEvent:AddParagraph("FrozenDimension Status", "")

    spawn(function()
        pcall(function()
            while wait(0.2) do
                if workspace._WorldOrigin.Locations:FindFirstChild("Frozen Dimension") then
                    v152:SetDesc("Frozen Dimension : True")
                else
                    v152:SetDesc("Frozen Dimension : False")
                end
            end
        end)
    end)

    local v153 = tbl.SeaEvent:AddParagraph("Spy Status", "")

    spawn(function()
        while wait(0.2) do
            pcall(function()
                local v154 = string.match(replicated.Remotes.CommF_:InvokeServer("InfoLeviathan", "1"), "%d+")

                if v154 then
                    v153:SetDesc("Spy Leviathan : " .. tostring(v154))

                    if tonumber(v154) == 5 then
                        v153:SetDesc("Spy Leviathan : Already Done!!")
                    end
                end
            end)
        end
    end)

    tbl.SeaEvent:AddButton({
        Name = "Buy Spy",
        Callback = function()
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("InfoLeviathan", "2")
        end,
    })

    tbl.SeaEvent:AddToggle({
        Name = "Auto Teleport Frozen Dimension",
        Description = "",
        Default = false,
        Callback = function(frozenTP)
            _G.ZenSea_FrozenTP = frozenTP
        end,
    })

    tbl.SeaEvent:AddToggle({
        Name = "Auto Drive To Hydra Island",
        Description = "",
        Default = false,
        Callback = function(sailBoatHydra)
            _G.ZenSea_SailBoat_Hydra = sailBoatHydra
        end,
    })

    tbl.SeaEvent:AddToggle({
        Name = "Auto Attack Leviathan",
        Description = "",
        Default = false,
        Callback = function(leviathan1)
            _G.ZenSea_Leviathan1 = leviathan1
        end,
    })

    tbl.Esp:AddSection("Esp")

    tbl.Esp:AddToggle({
        Name = "Esp Berry",
        Description = "",
        Default = false,
        Callback = function(arg)
            BerryEsp = arg

            if arg then
                task.spawn(function()
                    while BerryEsp do
                        berriesEsp()
                        task.wait()
                    end
                end)
            else
                for i, child in ipairs(workspace:GetChildren()) do
                    if child:IsA("Part") and child.Name:match("BerryEspPart_.*") then
                        child:Destroy()
                    end
                end
            end
        end,
    })

    tbl.Esp:AddToggle({
        Name = "Esp Player",
        Description = "",
        Default = false,
        Callback = function(arg)
            PlayerEsp = arg

            if arg then
                task.spawn(function()
                    while PlayerEsp do
                        EspPly()
                        task.wait()
                    end
                end)
            else
                local v154 = next
                local children, v155 = game.Players:GetChildren()

                for k, v156 in v154, children, v155 do
                    pcall(function()
                        if not isnil(v156.Character) and not isnil(v156.Character.Head) and v156.Character.Head:FindFirstChild("NameEsp" .. Number) then
                            v156.Character.Head:FindFirstChild("NameEsp" .. Number):Destroy()
                        end
                    end)
                end
            end
        end,
    })

    tbl.Esp:AddToggle({
        Name = "Esp Chest",
        Description = "",
        Default = false,
        Callback = function(arg)
            ChestESP = arg

            if arg then
                task.spawn(function()
                    while ChestESP do
                        ChestEsp()
                        task.wait()
                    end
                end)
            else
                for i, v154 in ipairs(game:GetService("CollectionService"):GetTagged("_ChestTagged")) do
                    local chestEspAttachment = v154:FindFirstChild("ChestEspAttachment")

                    if chestEspAttachment then
                        chestEspAttachment:Destroy()
                    end
                end
            end
        end,
    })

    tbl.Esp:AddToggle({
        Name = "Esp Fruit",
        Description = "",
        Default = false,
        Callback = function(arg)
            DevilFruitESP = arg

            if arg then
                task.spawn(function()
                    while DevilFruitESP do
                        DevEsp()
                        task.wait()
                    end
                end)
            else
                local v154 = next
                local children, v155 = workspace:GetChildren()

                for k, v156 in v154, children, v155 do
                    pcall(function()
                        if v156:FindFirstChild("Handle") and v156.Handle:FindFirstChild("NameEsp" .. Number) then
                            v156.Handle:FindFirstChild("NameEsp" .. Number):Destroy()
                        end
                    end)
                end
            end
        end,
    })

    tbl.Esp:AddToggle({
        Name = "Esp Island",
        Description = "",
        Default = false,
        Callback = function(arg)
            IslandESP = arg

            if arg then
                task.spawn(function()
                    while IslandESP do
                        LocationEsp()
                        task.wait()
                    end
                end)
            else
                local v154 = next
                local children, v155 = workspace._WorldOrigin.Locations:GetChildren()

                for k, v156 in v154, children, v155 do
                    pcall(function()
                        if v156:FindFirstChild("NameEsp") then
                            v156:FindFirstChild("NameEsp"):Destroy()
                        end
                    end)
                end
            end
        end,
    })

    tbl.Esp:AddToggle({
        Name = "Esp Flower",
        Description = "",
        Default = false,
        Callback = function(arg)
            FlowerESP = arg

            if arg then
                task.spawn(function()
                    while FlowerESP do
                        flowerEsp()
                        task.wait()
                    end
                end)
            else
                for k, child in pairs(workspace:GetChildren()) do
                    pcall(function()
                        if (child.Name == "Flower2" or child.Name == "Flower1") and child:FindFirstChild("NameEsp" .. Number) then
                            child:FindFirstChild("NameEsp" .. Number):Destroy()
                        end
                    end)
                end
            end
        end,
    })

    tbl.Esp:AddToggle({
        Name = "Esp Legendary Sword",
        Description = "",
        Default = false,
        Callback = function(arg)
            LegenS = arg

            if arg then
                task.spawn(function()
                    while LegenS do
                        LegenSword()
                        task.wait()
                    end
                end)
            elseif workspace:FindFirstChild("Lgd") then
                workspace:FindFirstChild("Lgd"):Destroy()
            end
        end,
    })

    tbl.Esp:AddToggle({
        Name = "Esp Haki Color",
        Description = "",
        Default = false,
        Callback = function(arg)
            ColorEsp = arg

            if arg then
                task.spawn(function()
                    while ColorEsp do
                        HakiClorEsp()
                        task.wait()
                    end
                end)
            elseif workspace:FindFirstChild("Gay") then
                workspace:FindFirstChild("Gay"):Destroy()
            end
        end,
    })

    tbl.Esp:AddToggle({
        Name = "Esp Gear",
        Description = "",
        Default = false,
        Callback = function(arg)
            ESPGear = arg

            if arg then
                task.spawn(function()
                    while ESPGear do
                        gearEsp()
                        task.wait()
                    end
                end)
            else
                local mysticIsland = workspace.Map:FindFirstChild("MysticIsland")
                local v154 = pairs
                local descendants = mysticIsland and mysticIsland:GetDescendants() or {}

                for k, descendant in v154(descendants) do
                    pcall(function()
                        if descendant:FindFirstChild("NameEsp") then
                            descendant:FindFirstChild("NameEsp"):Destroy()
                        end
                    end)
                end
            end
        end,
    })

    tbl.Esp:AddToggle({
        Name = "Esp SeaEvent Island",
        Description = "",
        Default = false,
        Callback = function(arg)
            EspEventIsland = arg

            if arg then
                task.spawn(function()
                    while EspEventIsland do
                        EventIslandEsp()
                        task.wait()
                    end
                end)
            else
                for k, child in pairs(workspace._WorldOrigin.Locations:GetChildren()) do
                    pcall(function()
                        if child:FindFirstChild("NameEsp") then
                            child:FindFirstChild("NameEsp"):Destroy()
                        end
                    end)
                end
            end
        end,
    })

    tbl.Esp:AddToggle({
        Name = "Esp Advanced Dealer",
        Description = "",
        Default = false,
        Callback = function(arg)
            advanEsp = arg

            if arg then
                task.spawn(function()
                    while advanEsp do
                        AdvanFruitEsp()
                        task.wait()
                    end
                end)
            elseif workspace:FindFirstChild("Adv") then
                workspace:FindFirstChild("Adv"):Destroy()
            end
        end,
    })

    tbl.Raids:AddSection("Fruits Options")
    local v154 = tbl.Raids:AddParagraph("Stock Fruit", "Loading...")

    task.spawn(function()
        while task.wait(60) do
            pcall(function()
                v154:SetDesc(getFruitStock())
            end)
        end
    end)

    pcall(function()
        v154:SetDesc(getFruitStock())
    end)

    local v155 = tbl.Raids:AddToggle({
        Name = "Auto Random Fruit",
        Description = "",
        Default = false,
        Callback = function(randomAuto)
            _G.Random_Auto = randomAuto
            _G.RandomFruitCooldown = nil
        end,
    })

    RandomFF = v155

    local v156 = tbl.Raids:AddToggle({
        Name = "Auto Drop Fruit",
        Description = "",
        Default = false,
        Callback = function(dropFruit)
            _G.DropFruit = dropFruit
        end,
    })

    DropF = v156

    local v157 = tbl.Raids:AddToggle({
        Name = "Auto Store Fruit",
        Description = "",
        Default = false,
        Callback = function(storeF)
            _G.StoreF = storeF
        end,
    })

    StoredF = v157

    local v158 = tbl.Raids:AddToggle({
        Name = "Auto Tween to Fruit",
        Description = "",
        Default = false,
        Callback = function(twFruits)
            _G.TwFruits = twFruits
        end,
    })

    TwF = v158

    local v159 = tbl.Raids:AddToggle({
        Name = "Auto Collect Fruit",
        Description = "",
        Default = false,
        Callback = function(instanceF)
            _G.InstanceF = instanceF
        end,
    })

    BringF = v159

    tbl.Raids:AddDropdown({
        Name = "Select Fruit Shop",
        Options = {
            "Rocket-Rocket",
            "Spin-Spin",
            "Blade-Blade",
            "Spring-Spring",
            "Bomb-Bomb",
            "Smoke-Smoke",
            "Spike-Spike",
            "Flame-Flame",
            "Ice-Ice",
            "Sand-Sand",
            "Dark-Dark",
            "Eagle-Eagle",
            "Diamond-Diamond",
            "Light-Light",
            "Rubber-Rubber",
            "Ghost-Ghost",
            "Magma-Magma",
            "Quake-Quake",
            "Buddha-Buddha",
            "Love-Love",
            "Creation-Creation",
            "Spider-Spider",
            "Sound-Sound",
            "Phoenix-Phoenix",
            "Portal-Portal",
            "Lightning-Lightning",
            "Pain-Pain",
            "Blizzard-Blizzard",
            "Gravity-Gravity",
            "T-Rex-T-Rex",
            "Mammoth-Mammoth",
            "Dough-Dough",
            "Shadow-Shadow",
            "Venom-Venom",
            "Gas-Gas",
            "Control-Control",
            "Spirit-Spirit",
            "Leopard-Leopard",
            "Yeti-Yeti",
            "Kitsune-Kitsune",
            "Dragon-Dragon",
        },
        Callback = function(selectFruit)
            getgenv().SelectFruit = selectFruit
        end,
    })

    tbl.Raids:AddToggle({
        Name = "Auto Buy Fruit Shop",
        Default = false,
        Callback = function(autoBuyFruitSniper)
            getgenv().AutoBuyFruitSniper = autoBuyFruitSniper
        end,
    })

    tbl.Raids:AddSection("Dungeon Event / Raiding")

    DungeonTables = {
        "Flame",
        "Ice",
        "Quake",
        "Light",
        "Dark",
        "String",
        "Rumble",
        "Magma",
        "Human: Buddha",
        "Sand",
        "Bird: Phoenix",
        "Dough",
    }

    local v160 = tbl.Raids:AddDropdown({
        Name = "Select Chip",
        Description = "",
        Options = DungeonTables,
        Callback = function(selectChip)
            _G.SelectChip = selectChip
        end,
    })

    Q = v160

    local v161 = tbl.Raids:AddToggle({
        Name = "Auto Select Dungeon Chip",
        Description = "",
        Default = false,
        Callback = function(autoSelectDungeon)
            _G.AutoSelectDungeon = autoSelectDungeon
        end,
    })

    Q = v161

    tbl.Raids:AddToggle({
        Name = "Get Fruit In Inventory Below 1M",
        Default = false,
        Callback = function(autoGetFruit)
            getgenv().AutoGetFruit = autoGetFruit
        end,
    })

    tbl.Raids:AddButton({
        Name = "Buy Dungeon Chips [Beli]",
        Description = "",
        Callback = function()
            if not GetBP("Special Microchip") then
                replicated.Remotes.CommF_:InvokeServer("RaidsNpc", "Select", _G.SelectChip)
            end
        end,
    })

    tbl.Raids:AddButton({
        Name = "Buy Dungeon Chips [Devil Fruit]",
        Description = "",
        Callback = function()
            if GetBP("Special Microchip") then
                return
            end
            local tbl2 = {}
            local v162 = next
            local response, v163 = replicated:WaitForChild("Remotes").CommF_:InvokeServer("GetFruits")

            for k, v164 in v162, response, v163 do
                if v164.Price <= 490000 then
                    table.insert(tbl2, v164.Name)
                end
            end

            local v164, v165, v166 = pairs(tbl2)
            local v167 = v166
            local v168 = v164
            local v169 = v165

            while true do
                local v170, v171 = v168(v169, v167)
                if v170 == nil then
                    break
                end

                for k in pairs(DungeonTables) do
                    if not GetBP("Special Microchip") then
                        replicated.Remotes.CommF_:InvokeServer("LoadFruit", tostring(v171))
                        replicated.Remotes.CommF_:InvokeServer("RaidsNpc", "Select", _G.SelectChip)
                    end
                end

                v167 = v170
            end
        end,
    })

    local v162 = tbl.Raids:AddToggle({
        Name = "Auto Buy Chip [Beli]",
        Description = "",
        Default = false,
        Callback = function(autoChipBeli)
            _G.AutoChipBeli = autoChipBeli
        end,
    })

    AutoChipBeli = v162

    local v163 = tbl.Raids:AddToggle({
        Name = "Auto Buy Chip [Devil Fruit]",
        Description = "",
        Default = false,
        Callback = function(autoChipFruit)
            _G.AutoChipFruit = autoChipFruit
        end,
    })

    AutoChipFruit = v163

    local v164 = tbl.Raids:AddToggle({
        Name = "Auto Start Raid",
        Description = "",
        Default = false,
        Callback = function(autoStartRaid)
            _G.Auto_StartRaid = autoStartRaid
        end,
    })

    StartR = v164

    local v165 = tbl.Raids:AddToggle({
        Name = "Auto Raid + Next Island",
        Description = "",
        Default = false,
        Callback = function(raiding)
            _G.Raiding = raiding
        end,
    })

    Raiding = v165

    local v166 = tbl.Raids:AddToggle({
        Name = "Kill Aura (Island 4 & 5)",
        Description = "",
        Default = false,
        Callback = function(killAuraRaid)
            _G.KillAuraRaid = killAuraRaid
        end,
    })

    KillAuraRaid = v166

    tbl.Raids:AddToggle({
        Name = "Auto Awakening",
        Description = "",
        Default = false,
        Callback = function(autoAwakener)
            _G.Auto_Awakener = autoAwakener
        end,
    })

    tbl.Raids:AddToggle({
        Name = "Auto Teleport To Lab",
        Default = false,
        Callback = function(tpLab)
            _G.TpLab = tpLab

            while _G.TpLab do
                wait()

                if _G.TpLab then
                    if World2 and _G.TpLab then
                        _tp(CFrame.new(-6438.73535, 250.645355, -4501.50684))
                    elseif World3 and _G.TpLab then
                        _tp(CFrame.new(-5046, 314, -2960))
                    end
                end
            end
        end,
    })

    tbl.Raids:AddSection("Items Law/Order Sword")

    tbl.Raids:AddButton({
        Name = "Buy Microchip Law",
        Description = "",
        Callback = function()
            replicated.Remotes.CommF_:InvokeServer("BlackbeardReward", "Microchip", "2")
        end,
    })

    tbl.Raids:AddButton({
        Name = "Start Law Raids",
        Description = "",
        Callback = function()
            fireclickdetector(workspace.Map.CircleIsland.RaidSummon.Button.Main.ClickDetector)
        end,
    })

    tbl.Raids:AddToggle({
        Name = "Auto Buy Microchip Law",
        Description = "",
        Default = false,
        Callback = function(autoBuyMicrochipLaw)
            getgenv().AutoBuyMicrochipLaw = autoBuyMicrochipLaw
        end,
    })

    tbl.Raids:AddToggle({
        Name = "Auto Start Law Raids",
        Description = "",
        Default = false,
        Callback = function(autoStartLawRaids)
            getgenv().AutoStartLawRaids = autoStartLawRaids
        end,
    })

    tbl.Raids:AddToggle({
        Name = "Auto Kill Law",
        Description = "",
        Default = false,
        Callback = function(autoLawKak)
            _G.AutoLawKak = autoLawKak
        end,
    })

    tbl.Raids:AddSection("Raids Dungeons")

    tbl.Raids:AddToggle({
        Name = "Auto Farm Dungeon",
        Description = "",
        Default = false,
        Callback = function(autoFarmDungeon)
            _G.AutoFarmDungeon = autoFarmDungeon
        end,
    })

    tbl.Raids:AddToggle({
        Name = "TP Exit (1)",
        Default = false,
        Callback = function(tpFloor1)
            _G.TPFloor1 = tpFloor1
        end,
    })

    tbl.Raids:AddToggle({
        Name = "TP Exit (2)",
        Default = false,
        Callback = function(tpFloor2)
            _G.TPFloor2 = tpFloor2
        end,
    })

    tbl.Raids:AddToggle({
        Name = "TP Exit (3)",
        Default = false,
        Callback = function(tpFloor3)
            _G.TPFloor3 = tpFloor3
        end,
    })

    tbl.Raids:AddToggle({
        Name = "TP Exit (4)",
        Default = false,
        Callback = function(tpFloor4)
            _G.TPFloor4 = tpFloor4
        end,
    })

    tbl.Combat:AddSection("Combat / AimBot")
end

local v2 = tbl.Combat:AddParagraph("All Players On Server", "")

spawn(function()
    while wait(Sec) do
        pcall(function()
            local n = #game:GetService("Players"):GetPlayers()

            if n == 12 then
                v2:SetDesc("All Players : " .. n .. " / 12 [Max]")
            else
                v2:SetDesc("All Players : " .. n .. " / 12")
            end
        end)
    end
end)

local v3 = tbl.Combat:AddParagraph("Aimbot Status", "")

Checking_AimStatus = function()
    if _G.AimCam then
        return "Aimbot Camera"
    end

    if not _G.AimbotGun then
        return ""
    end
    return "Aimbot Guns"
end

spawn(function()
    while wait(0.2) do
        pcall(function()
            if _G.AimMethod then
                if not _G.AimCam and not _G.AimbotGun then
                    v3:SetDesc("Aimbot - Skills : True")
                else
                    v3:SetDesc("Aimbot - " .. Checking_AimStatus() .. " : True")
                end
            else
                v3:SetDesc("Aimbot - Skills : False")
            end
        end)
    end
end)

tbl.Combat:AddDropdown({
    Name = "Select Players",
    Description = "",
    Options = PlrList,
    Callback = function(playersList)
        _G.PlayersList = playersList
    end,
})

tbl.Combat:AddToggle({
    Name = "Teleport To Select Players",
    Description = "",
    Default = false,
    Callback = function(tpPly)
        _G.TpPly = tpPly
    end,
})

tbl.Combat:AddToggle({
    Name = "Spectate Select Players",
    Description = "",
    Default = false,
    Callback = function(arg)
        SpectatePlys = arg
    end,
})

tbl.Combat:AddDropdown({
    Name = "Select Aim Method",
    Description = "",
    Options = {"Aim Player", "Nearest Aim"},
    Callback = function(arg)
        ABmethod = arg
    end,
})

tbl.Combat:AddToggle({
    Name = "Aimbot Method Skills",
    Description = "",
    Default = false,
    Callback = function(aimMethod)
        _G.AimMethod = aimMethod
    end,
})

tbl.Combat:AddToggle({
    Name = "Aimbot Camera Closet Players",
    Description = "",
    Default = false,
    Callback = function(aimCam)
        _G.AimCam = aimCam
    end,
})

tbl.Combat:AddSection("Quests Players")

tbl.Combat:AddButton({
    Name = "Get player quests",
    Description = "",
    Callback = function()
        pcall(function()
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("PlayerHunter")
        end)
    end,
})

tbl.Combat:AddToggle({
    Name = "Auto Get PlayerQuest",
    Description = "",
    Default = false,
    Callback = function(autoReceivePlayerQuest)
        _G.AutoReceivePlayerQuest = autoReceivePlayerQuest
    end,
})

tbl.Combat:AddToggle({
    Name = "Auto Kill Player Quest",
    Default = false,
    Callback = function(autoPlayerHunter)
        _G.AutoPlayerHunter = autoPlayerHunter

        if not autoPlayerHunter then
            Useskill = false
        end
    end,
})

tbl.Combat:AddToggle({
    Name = "Auto Enable PvP",
    Description = "",
    Default = false,
    Callback = function(autoPvP)
        _G.AutoPvP = autoPvP
    end,
})

tbl.Combat:AddToggle({
    Name = "Auto Safe Mode",
    Default = false,
    Callback = function(safeMode)
        _G.SafeMode = safeMode
    end,
})

tbl.Combat:AddSection("LocalPlayer Settings")

tbl.Combat:AddToggle({
    Name = "Enable Fly",
    Default = false,
    Callback = function(arg)
        toggleFly(arg)
    end,
})

tbl.Combat:AddSlider({
    Name = "Speed Fly Mode",
    Min = 10,
    Max = 200,
    Default = 50,
    Callback = function(arg)
        updateFlySpeed(arg)
    end,
})

tbl.Combat:AddToggle({
    Name = "Dash No Cooldown",
    Default = false,
    Callback = function(dodgeNoCD)
        getgenv().DodgeNoCD = dodgeNoCD
    end,
})

tbl.Combat:AddToggle({
    Name = "Instance Mink V3 [ INF ]",
    Description = "",
    Default = false,
    Callback = function(arg)
        InfAblities = arg
    end,
})

tbl.Combat:AddToggle({
    Name = "Instance Energy [ INF ]",
    Description = "",
    Default = false,
    Callback = function(arg)
        infEnergy = arg

        if arg then
            getInfinity_Ability("Energy", infEnergy)
        end
    end,
})

tbl.Combat:AddToggle({
    Name = "Instance Soru [ INF ]",
    Description = "",
    Default = false,
    Callback = function(infSoru)
        _G.InfSoru = infSoru

        if infSoru then
            getInfinity_Ability("Soru", _G.InfSoru)
        end
    end,
})

tbl.Combat:AddToggle({
    Name = "Instance Observation Range [ INF ]",
    Description = "",
    Default = false,
    Callback = function(infiniteObRange)
        _G.InfiniteObRange = infiniteObRange

        if infiniteObRange then
            getInfinity_Ability("Observation", _G.InfiniteObRange)
        end
    end,
})

tbl.Combat:AddToggle({
    Name = "Ignore Same Teams",
    Description = "",
    Default = false,
    Callback = function(noAimTeam)
        _G.NoAimTeam = noAimTeam
    end,
})

tbl.Combat:AddToggle({
    Name = "Accept Allies",
    Description = "",
    Default = false,
    Callback = function(acceptAlly)
        _G.AcceptAlly = acceptAlly
    end,
})

tbl.Travel:AddSection("Travel - Worlds")

tbl.Travel:AddButton({
    Name = "Travel East Blue (World 1)",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("TravelMain")
    end,
})

tbl.Travel:AddButton({
    Name = "Travel Dressrosa (World 2)",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")
    end,
})

tbl.Travel:AddButton({
    Name = "Travel Zou (World 3)",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("TravelZou")
    end,
})

tbl.Travel:AddSection("Travel - Island")
Location = {}

for k, child in pairs(workspace._WorldOrigin.Locations:GetChildren()) do
    table.insert(Location, child.Name)
end

local v4 = tbl.Travel:AddDropdown({
    Name = "Select Travelling",
    Description = "",
    Options = Location,
    Callback = function(island)
        _G.Island = island
    end,
})

Travelllll = v4

local v5 = tbl.Travel:AddToggle({
    Name = "Auto Travel",
    Description = "",
    Default = false,
    Callback = function(teleport)
        local v5, v6, v7, v8, v9, v10, n
        n = 1

        while true do
            if n == 1 then
                _G.Teleport = teleport

                if teleport then
                    n = 2
                else
                    n = 6
                end
            elseif n == 2 then
                v5, v6, v7 = pairs(workspace._WorldOrigin.Locations:GetChildren())
                v8 = v7
                n = 3
            elseif n == 3 then
                v9, v10 = v5(v6, v8)

                if v9 == nil then
                    n = 6
                else
                    n = 4
                end
            elseif n == 4 then
                v8 = v9

                if v10.Name == _G.Island then
                    n = 5
                else
                    n = 3
                end
            elseif n == 5 then
                wait()
                _tp(v10.CFrame * CFrame.new(0, 30, 0))

                if _G.Teleport and Root.CFrame ~= v10.CFrame then
                    n = 5
                else
                    n = 3
                end
            elseif n == 6 then
                return
            end
        end
    end,
})

GoIsland = v5
tbl.Travel:AddSection("Travel - Portal")

if World1 then
    Location_Portal = {"Sky", "UnderWater"}
elseif World2 then
    Location_Portal = {"SwanRoom", "Cursed Ship"}
elseif World3 then
    Location_Portal = {
        "Castle On The Sea",
        "Mansion Cafe",
        "Hydra Teleport",
        "Canvendish Room",
        "Temple of Time",
    }
end

local v6 = tbl.Travel:AddDropdown({
    Name = "Select Portal",
    Options = Location_Portal,
    Callback = function(islandPt)
        _G.Island_PT = islandPt
    end,
})

PortalTP = v6

tbl.Travel:AddButton({
    Name = "requestEntrance",
    Description = "",
    Callback = function()
        if _G.Island_PT == "Sky" then
            replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(-7894, 5547, -380))
        elseif _G.Island_PT == "UnderWater" then
            replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(61163, 11, 1819))
        elseif _G.Island_PT == "SwanRoom" then
            replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(2285, 15, 905))
        elseif _G.Island_PT == "Cursed Ship" then
            replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(923, 126, 32852))
        elseif _G.Island_PT == "Castle On The Sea" then
            replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(-5097.93164, 316.447021, -3142.66602, -0.405007899, -4.31682743e-08, 0.914313197, -1.90943332e-08, 1, 3.8755779e-08, -0.914313197, -1.76180437e-09, -0.405007899))
        elseif _G.Island_PT == "Mansion Cafe" then
            replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(-12471.169921875, 374.94024658203, -7551.677734375))
        elseif _G.Island_PT == "Hydra Teleport" then
            replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(5643.45263671875, 1013.0858154296875, -340.51025390625))
        elseif _G.Island_PT == "Canvendish Room" then
            replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(5314.54638671875, 22.562219619750977, -127.06755065917969))
        elseif _G.Island_PT == "Temple of Time" then
            replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(28310.0234, 14895.1123, 109.456741, -0.469690144, -2.85620132e-08, -0.882831335, -3.23509219e-08, 1, -1.51411736e-08, 0.882831335, 2.14487486e-08, -0.469690144))
        end
    end,
})

tbl.Travel:AddSection("Travel - NPCs")

for k, child in pairs(replicated.NPCs:GetChildren()) do
    table.insert(NPCList, child.Name)
end

local v7 = tbl.Travel:AddDropdown({
    Name = "Select NPCs",
    Options = NPCList,
    Callback = function(arg)
        NPClist = arg
    end,
})

NPCsPos = v7

local v8 = tbl.Travel:AddToggle({
    Name = "Auto Tween to NPC",
    Description = "",
    Default = false,
    Callback = function(tpNpc)
        _G.TPNpc = tpNpc
    end,
})

GoNPCs = v8
tbl.Shop:AddSection("Shop Options")

tbl.Shop:AddButton({
    Name = "Buy Buso",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyHaki", "Buso")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy Geppo",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyHaki", "Geppo")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy Soru",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyHaki", "Soru")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy Ken",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("KenTalk", "Buy")
    end,
})

tbl.Shop:AddSection("Fighting - Style")

tbl.Shop:AddButton({
    Name = "Buy Black Leg",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyBlackLeg")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy Electro",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyElectro")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy Fishman Karate",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyFishmanKarate")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy DragonClaw",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BlackbeardReward", "DragonClaw", "2")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy Superhuman",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuySuperhuman")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy Death Step",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyDeathStep")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy Sharkman Karate",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuySharkmanKarate")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy ElectricClaw",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyElectricClaw")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy DragonTalon",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyDragonTalon")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy Godhuman",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyGodhuman")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy SanguineArt",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuySanguineArt")
    end,
})

tbl.Shop:AddSection("Accessory")

tbl.Shop:AddButton({
    Name = "Buy Tomoe Ring",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyItem", "Tomoe Ring")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy Black Cape",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyItem", "Black Cape")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy Swordsman Hat",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyItem", "Swordsman Hat")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy Bizarre Rifle",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("Ectoplasm", "Buy", 1)
    end,
})

tbl.Shop:AddButton({
    Name = "Buy Ghoul Mask",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("Ectoplasm", "Buy", 2)
    end,
})

tbl.Shop:AddSection("Weapon World1")

tbl.Shop:AddButton({
    Name = "Buy Cutlass",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyItem", "Cutlass")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy Katana",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyItem", "Katana")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy Iron Mace",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyItem", "Iron Mace")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy Duel Katana",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyItem", "Duel Katana")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy Triple Katana",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyItem", "Triple Katana")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy Pipe",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyItem", "Pipe")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy Dual-Headed Blade",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyItem", "Dual-Headed Blade")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy Bisento",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyItem", "Bisento")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy Soul Cane",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyItem", "Soul Cane")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy Slingshot",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyItem", "Slingshot")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy Musket",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyItem", "Musket")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy Dual Flintlock",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyItem", "Dual Flintlock")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy Flintlock",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyItem", "Flintlock")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy Refined Flintlock",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyItem", "Refined Flintlock")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy Cannon",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BuyItem", "Cannon")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy Kabucha",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BlackbeardReward", "Slingshot", "2")
    end,
})

tbl.Shop:AddSection("Fragments shop")

tbl.Shop:AddButton({
    Name = "Buy Refund Stats",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BlackbeardReward", "Refund", "2")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy Reroll Race",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("BlackbeardReward", "Reroll", "2")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy Ghoul Race",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("Ectoplasm", " Change", 4)
    end,
})

tbl.Shop:AddButton({
    Name = "Buy Cyborg Race (2.5k)",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("CyborgTrainer", " Buy")
    end,
})

tbl.Shop:AddButton({
    Name = "Buy Draco Race",
    Callback = function()
        _tp(CFrame.new(5814.42724609375, 1208.3267822265625, 884.5785522460938))
        local vector = Vector3.new(5814.42724609375, 1208.3267822265625, 884.5785522460938)
        local character = player.Character
        local result = character or player.CharacterAdded:Wait()

        repeat
            wait()
        until (result.HumanoidRootPart.Position - vector).Magnitude < 1

        game:GetService("ReplicatedStorage").Modules.Net:FindFirstChild("RF/InteractDragonQuest"):InvokeServer(unpack({{NPC = "Dragon Wizard", Command = "DragonRace"}}))
    end,
})

tbl.Misc:AddSection("Server - Function")

tbl.Misc:AddButton({
    Name = "Redeem All Codes",
    Description = "",
    Callback = function()
        local tbl2 = {
            "LIGHTNINGABUSE",
            "1LOSTADMIN",
            "ADMINFIGHT",
            "GIFTING_HOURS",
            "NOMOREHACK",
            "BANEXPLOIT",
            "WildDares",
            "BossBuild",
            "GetPranked",
            "EARN_FRUITS",
            "SUB2GAMERROBOT_RESET1",
            "KITT_RESET",
            "Bignews",
            "CHANDLER",
            "Fudd10",
            "fudd10_v2",
            "Sub2UncleKizaru",
            "FIGHT4FRUIT",
            "kittgaming",
            "TRIPLEABUSE",
            "Sub2CaptainMaui",
            "Sub2Fer999",
            "Enyu_is_Pro",
            "Magicbus",
            "JCWK",
            "Starcodeheo",
            "Bluxxy",
            "SUB2GAMERROBOT_EXP1",
            "Sub2NoobMaster123",
            "Sub2Daigrock",
            "Axiore",
            "TantaiGaming",
            "StrawHatMaine",
            "Sub2OfficialNoobie",
            "TheGreatAce",
            "JULYUPDATE_RESET",
            "ADMINHACKED",
            "SEATROLLING",
            "24NOADMIN",
            "ADMIN_TROLL",
            "NEWTROLL",
            "SECRET_ADMIN",
            "staffbattle",
            "NOEXPLOIT",
            "NOOB2ADMIN",
            "CODESLIDE",
            "fruitconcepts",
            "krazydares",
        }

        local remotes = game:GetService("ReplicatedStorage"):WaitForChild("Remotes")
        local redeem = remotes:FindFirstChild("Redeem")
        if not redeem then
            return
        end

        for i, v9 in ipairs(tbl2) do
            task.wait(0)

            pcall(function()
                if redeem.InvokeServer then
                    redeem:InvokeServer(v9)
                else
                    redeem:FireServer(v9)
                end
            end)
        end
    end,
})

tbl.Misc:AddButton({
    Name = "Rejoin Server",
    Description = "",
    Callback = function()
        game:GetService("TeleportService"):Teleport(game.PlaceId, game.Players.LocalPlayer)
    end,
})

tbl.Misc:AddButton({
    Name = "Hop Server",
    Description = "",
    Callback = function()
        task.spawn(function()
            local HttpService = game:GetService("HttpService")
            local TeleportService = game:GetService("TeleportService")
            local placeId = game.PlaceId
            local Players = game:GetService("Players")

            local ok, result = pcall(function()
                local response = game:HttpGet("https://games.roblox.com/v1/games/" .. placeId .. "/servers/Public?sortOrder=Asc&limit=100")
                return HttpService:JSONDecode(response).data
            end)

            if ok and result then
                local id = nil

                for k, v9 in pairs(result) do
                    if v9.playing < v9.maxPlayers then
                        id = v9.id
                    end
                end

                if id then
                    pcall(function()
                        TeleportService:TeleportToPlaceInstance(placeId, id, Players.LocalPlayer)
                    end)
                end
            end
        end)
    end,
})

tbl.Misc:AddButton({
    Name = "Hop to Lowest Players",
    Description = "",
    Callback = function()
        game:GetService("HttpService")
        local TeleportService = game:GetService("TeleportService")
        local placeId = game.PlaceId
        local str = "https://games.roblox.com/v1/games/" .. placeId .. "/servers/Public?sortOrder=Asc&limit=100"
        local nextPageCursor = nil
        local v9, v10

        repeat
            v9 = ListServers(nextPageCursor)
            v10 = v9.data[1]
            nextPageCursor = v9.nextPageCursor
        until v10

        TeleportService:TeleportToPlaceInstance(placeId, v10.id, plr)
    end,
})

tbl.Misc:AddButton({
    Name = "Hop to Lowest Pings Server",
    Description = "",
    Callback = function()
        game:GetService("HttpService")
        local TeleportService = game:GetService("TeleportService")
        local Stats = game:GetService("Stats")
        local placeId = game.PlaceId
        local v9 = fetchServersData(placeId, 100)
        if not v9 then
            return
        end
        local v10 = v9[1]

        for k, v11 in pairs(v9) do
            if v11.ping < v10.ping and v11.playing < v11.maxPlayers then
                v10 = v11
            end
        end

        task.wait(0.5)
        local valueString = Stats.Network.ServerStatsItem["Data Ping"]:GetValueString()

        if tonumber(valueString:match("(%d+)")) >= 100 then
            TeleportService:TeleportToPlaceInstance(placeId, v10.id)
        end
    end,
})

tbl.Misc:AddTextBox({
    Name = "Input Job Id",
    Placeholder = "Job ID",
    ClearOnFocus = true,
    Callback = function(job)
        getgenv().Job = job
    end,
})

tbl.Misc:AddButton({
    Name = "Teleport [Job ID]",
    Callback = function()
        if getgenv().Job and getgenv().Job ~= "" then
            game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, getgenv().Job, game.Players.LocalPlayer)
        end
    end,
})

tbl.Misc:AddButton({
    Name = "Copy JobID",
    Description = "",
    Callback = function()
        setclipboard(tostring(game.JobId))
    end,
})

tbl.Misc:AddSection("Player Gui / Others")

tbl.Misc:AddButton({
    Name = "Open Awakenings Expert",
    Description = "",
    Callback = function()
        plr.PlayerGui.Main.AwakeningToggler.Visible = true
    end,
})

tbl.Misc:AddButton({
    Name = "Open Title Selection",
    Description = "",
    Callback = function()
        replicated.Remotes.CommF_:InvokeServer("getTitles", true)
        plr.PlayerGui.Main.Titles.Visible = true
    end,
})

local v9 = tbl.Misc:AddToggle({
    Name = "Disable Chat GUI",
    Description = "",
    Default = false,
    Callback = function(rechat)
        _G.Rechat = rechat

        if _G.Rechat == true then
            game:GetService("StarterGui"):SetCoreGuiEnabled(Enum.CoreGuiType.Chat, false)
        elseif _G.chat == false then
            game:GetService("StarterGui"):SetCoreGuiEnabled(Enum.CoreGuiType.Chat, true)
        end
    end,
})

DisbleChat = v9

local v10 = tbl.Misc:AddToggle({
    Name = "Disable Leader Board GUI",
    Description = "",
    Default = false,
    Callback = function(arg)
        ReLeader = arg

        if ReLeader == true then
            game:GetService("StarterGui"):SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, false)
        elseif ReLeader == false then
            game:GetService("StarterGui"):SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, true)
        end
    end,
})

DisbleLeaderB = v10

tbl.Misc:AddButton({
    Name = "Set Pirate Team",
    Description = "",
    Callback = function()
        Pirates()
    end,
})

tbl.Misc:AddButton({
    Name = "Set Marine Team",
    Description = "",
    Callback = function()
        Marines()
    end,
})

local v11 = tbl.Misc:AddToggle({
    Name = "Unlock All Portals",
    Description = "",
    Default = false,
    Callback = function(portalUnLock)
        _G.PortalUnLock = portalUnLock
    end,
})

UnPortal = v11
tbl.Misc:AddSection("Graphics / Haki Stats")

HakiSt = {
    "State 0",
    "State 1",
    "State 2",
    "State 3",
    "State 4",
    "State 5",
}

local v12 = tbl.Misc:AddDropdown({
    Name = "Select Haki States",
    Options = HakiSt,
    Callback = function(selectStateHaki)
        _G.SelectStateHaki = selectStateHaki
    end,
})

HakiStat = v12

tbl.Misc:AddButton({
    Name = "ChangeBusoStage",
    Description = "",
    Callback = function()
        if _G.SelectStateHaki == "State 0" then
            replicated.Remotes.CommF_:InvokeServer("ChangeBusoStage", 0)
        elseif _G.SelectStateHaki == "State 1" then
            replicated.Remotes.CommF_:InvokeServer("ChangeBusoStage", 1)
        elseif _G.SelectStateHaki == "State 2" then
            replicated.Remotes.CommF_:InvokeServer("ChangeBusoStage", 2)
        elseif _G.SelectStateHaki == "State 3" then
            replicated.Remotes.CommF_:InvokeServer("ChangeBusoStage", 3)
        elseif _G.SelectStateHaki == "State 4" then
            replicated.Remotes.CommF_:InvokeServer("ChangeBusoStage", 4)
        elseif _G.SelectStateHaki == "State 5" then
            replicated.Remotes.CommF_:InvokeServer("ChangeBusoStage", 5)
        end
    end,
})

local v13 = tbl.Misc:AddToggle({
    Name = "Turn on RTX Mode",
    Description = "",
    Default = false,
    Callback = function(rtxMode)
        _G.RTXMode = rtxMode
        local lighting = game.Lighting
        local colorCorrectionEffect = Instance.new("ColorCorrectionEffect", lighting)
        local colorCorrectionEffect2 = Instance.new("ColorCorrectionEffect", lighting)
        OldAmbient = lighting.Ambient
        OldBrightness = lighting.Brightness
        OldColorShift_Top = lighting.ColorShift_Top
        OldBrightnessc = colorCorrectionEffect.Brightness
        OldContrastc = colorCorrectionEffect.Contrast
        OldTintColorc = colorCorrectionEffect.TintColor
        OldTintColore = colorCorrectionEffect2.TintColor
        if not _G.RTXMode then
            return
        end

        while _G.RTXMode do
            wait()
            lighting.Ambient = Color3.fromRGB(33, 33, 33)
            lighting.Brightness = 0.3
            colorCorrectionEffect.Brightness = 0.176
            colorCorrectionEffect.Contrast = 0.39
            colorCorrectionEffect.TintColor = Color3.fromRGB(217, 145, 57)
            game.Lighting.FogEnd = 999

            if not plr.Character.HumanoidRootPart:FindFirstChild("PointLight") then
                local pointLight = Instance.new("PointLight")
                pointLight.Parent = plr.Character.HumanoidRootPart
                pointLight.Range = 15
                pointLight.Color = Color3.fromRGB(217, 145, 57)
            end

            if not _G.RTXMode then
                lighting.Ambient = OldAmbient
                lighting.Brightness = OldBrightness
                lighting.ColorShift_Top = OldColorShift_Top
                colorCorrectionEffect.Contrast = OldContrastc
                colorCorrectionEffect.Brightness = OldBrightnessc
                colorCorrectionEffect.TintColor = OldTintColorc
                colorCorrectionEffect2.TintColor = OldTintColore
                game.Lighting.FogEnd = 2500
                plr.Character.HumanoidRootPart:FindFirstChild("PointLight"):Destroy()
            end
        end
    end,
})

rtxM = v13

tbl.Misc:AddButton({
    Name = "Turn on Fast Mode",
    Description = "",
    Callback = function()
        local v14 = next
        local descendants, v15 = workspace:GetDescendants()

        for k, v16 in v14, descendants, v15 do
            if table.find(Past, v16.ClassName) then
                v16.Material = "Plastic"
            end
        end
    end,
})

tbl.Misc:AddButton({
    Name = "Turn on Low CPU",
    Description = "",
    Callback = function()
        LowCpu()
    end,
})

tbl.Misc:AddButton({
    Name = "Turn on increase Boats",
    Description = "",
    Callback = function()
        for k, descendant in pairs(workspace.Boats:GetDescendants()) do
            if table.find(ListSeaBoat, descendant.Name) and tostring(descendant.Owner.Value) == tostring(plr.Name) then
                descendant.VehicleSeat.MaxSpeed = 350
                descendant.VehicleSeat.Torque = 0.2
                descendant.VehicleSeat.TurnSpeed = 5
                descendant.VehicleSeat.HeadsUpDisplay = true
            end
        end
    end,
})

tbl.Misc:AddButton({
    Name = "Remove Sky Fog",
    Description = "",
    Callback = function()
        if Lighting:FindFirstChild("LightingLayers") then
            Lighting.LightingLayers:Destroy()
        end

        if Lighting:FindFirstChild("SeaTerrorCC") then
            Lighting.SeaTerrorCC:Destroy()
        end

        if Lighting:FindFirstChild("FantasySky") then
            Lighting.FantasySky:Destroy()
        end
    end,
})

tbl.Misc:AddSection("Configure - God")

tbl.Misc:AddButton({
    Name = "Rain Fruits (Client)",
    Description = "",
    Callback = function()
        for k, child in pairs(game:GetObjects("rbxassetid://14759368201")[1]:GetChildren()) do
            child.Parent = game.Workspace.Map
            child:MoveTo(plr.Character.PrimaryPart.Position + Vector3.new(math.random(-50, 50), 100, math.random(-50, 50)))

            if child.Fruit:FindFirstChild("AnimationController") then
                child.Fruit:FindFirstChild("AnimationController"):LoadAnimation(child.Fruit:FindFirstChild("Idle")):Play()
            end

            child.Handle.Touched:Connect(function(hit)
                if hit.Parent == plr.Character then
                    child.Parent = plr.Backpack
                    plr.Character.Humanoid:EquipTool(child)
                end
            end)
        end
    end,
})

local v14 = tbl.Misc:AddToggle({
    Name = "Turn on Full Bright",
    Description = "",
    Default = false,
    Callback = function(arg)
        bright = arg

        if arg == true then
            Lighting.Ambient = Color3.new(1, 1, 1)
            Lighting.ColorShift_Bottom = Color3.new(1, 1, 1)
            Lighting.ColorShift_Top = Color3.new(1, 1, 1)
        else
            Lighting.Ambient = Color3.new(0, 0, 0)
            Lighting.ColorShift_Bottom = Color3.new(0, 0, 0)
            Lighting.ColorShift_Top = Color3.new(0, 0, 0)
        end
    end,
})

briggt1 = v14

local v15 = tbl.Misc:AddDropdown({
    Name = "Select Time",
    Description = "",
    Options = {"Day", "Night"},
    Default = Day,
    Callback = function(selectDN)
        _G.SelectDN = selectDN
    end,
})

DayN = v15

local v16 = tbl.Misc:AddToggle({
    Name = "Turn on Time",
    Description = "",
    Default = false,
    Callback = function(daylightN)
        _G.daylightN = daylightN
    end,
})

dayornight = v16

local v17 = tbl.Misc:AddToggle({
    Name = "Turn on Walk on Water",
    Description = "",
    Default = true,
    Callback = function(walkWaterPart)
        _G.WalkWater_Part = walkWaterPart

        if _G.WalkWater_Part then
            game:GetService("Workspace").Map["WaterBase-Plane"].Size = Vector3.new(1000, 112, 1000)
        else
            game:GetService("Workspace").Map["WaterBase-Plane"].Size = Vector3.new(1000, 80, 1000)
        end
    end,
})

walkWater = v17

local v18 = tbl.Misc:AddToggle({
    Name = "Turn on Ice Walk",
    Description = "",
    Default = false,
    Callback = function(walkWater_)
        _G.WalkWater = walkWater_
    end,
})

iceWalk = v18

-- Discord community: live server info (Info tab) + join prompt after execution
local function ZenDiscordInit(UI)
    local Players = game:GetService("Players")
    local HttpService = game:GetService("HttpService")
    local TweenService = game:GetService("TweenService")

    local INVITE_CODE = "zen-hub-official-1189265387217490051"
    local INVITE_URL = "https://discord.gg/" .. INVITE_CODE
    local GUILD_ID = INVITE_CODE:match("(%d+)$")
    local LOGO = "rbxassetid://87008228366461"

    local env = (type(getgenv) == "function" and getgenv()) or _G
    env.ZenDiscordInvite = INVITE_URL

    local info = nil

    local function httpGet(url)
        local ok, body = pcall(function() return game:HttpGet(url) end)
        if ok and type(body) == "string" and body ~= "" then
            return body
        end
        local fn = http_request or request or HttpPost or (syn and syn.request)
        if type(fn) == "function" then
            local ok2, res = pcall(fn, { Url = url, Method = "GET" })
            if ok2 and type(res) == "table" and type(res.Body) == "string" and res.Body ~= "" then
                return res.Body
            end
        end
        return nil
    end

    local function decode(body)
        if type(body) ~= "string" then return nil end
        local ok, data = pcall(function() return HttpService:JSONDecode(body) end)
        if ok and type(data) == "table" then return data end
        return nil
    end

    local function fetchInfo()
        local data = decode(httpGet("https://discord.com/api/v9/invites/" .. INVITE_CODE .. "?with_counts=true&with_expiration=true"))
        if data and type(data.guild) == "table" then
            return {
                name = data.guild.name,
                members = data.approximate_member_count,
                online = data.approximate_presence_count,
            }
        end
        if GUILD_ID then
            local widget = decode(httpGet("https://discord.com/api/guilds/" .. GUILD_ID .. "/widget.json"))
            if widget and widget.name then
                return { name = widget.name, online = widget.presence_count }
            end
        end
        return nil
    end

    local function fmt(n)
        n = tonumber(n)
        if not n then return "N/A" end
        local s = tostring(math.floor(n))
        local out = s:reverse():gsub("(%d%d%d)", "%1,"):reverse()
        return (out:gsub("^,", ""))
    end

    local function setDesc(obj, text)
        if type(obj) ~= "table" then return end
        pcall(function() obj:SetDesc(text) end)
    end

    local function notify(msg)
        pcall(function()
            v:Notify({
                Title = "Zen Hub Next Gen",
                Content = msg,
                Image = LOGO,
                Duration = 6,
            })
        end)
    end

    local function copyInvite()
        if type(setclipboard) == "function" then
            return (pcall(setclipboard, INVITE_URL))
        end
        return false
    end

    local function joinDiscord()
        local opened = false
        local fn = http_request or request or HttpPost or (syn and syn.request)
        if type(fn) == "function" then
            local ok, res = pcall(fn, {
                Url = "http://127.0.0.1:6463/rpc?v=1",
                Method = "POST",
                Headers = {
                    ["Content-Type"] = "application/json",
                    ["Origin"] = "https://discord.com",
                },
                Body = HttpService:JSONEncode({
                    cmd = "INVITE_BROWSER",
                    args = { code = INVITE_CODE },
                    nonce = HttpService:GenerateGUID(false),
                }),
            })
            opened = ok and type(res) == "table" and (res.StatusCode == nil or res.StatusCode == 200)
        end
        if opened then
            notify("Opening Discord to join the server...")
        elseif copyInvite() then
            notify("Invite copied to clipboard: " .. INVITE_URL)
        else
            notify("Join us at " .. INVITE_URL)
        end
    end

    -- Info tab sub category
    UI:AddSection("Our Communities")
    local NamePara = UI:AddParagraph("Discord Server", "Loading...")
    local OnlinePara = UI:AddParagraph("Online Now", "Loading...")
    local MembersPara = UI:AddParagraph("Total Members", "Loading...")
    UI:AddParagraph("Invite Link", INVITE_URL)

    local promptStatus -- label inside the join prompt, set when it is shown

    local function applyInfo()
        if info then
            setDesc(NamePara, tostring(info.name or "Zen Hub"))
            setDesc(OnlinePara, "🟢 " .. fmt(info.online) .. " online")
            setDesc(MembersPara, info.members and (fmt(info.members) .. " members") or "N/A")
            if promptStatus and promptStatus.Parent then
                promptStatus.Text = "🟢 " .. fmt(info.online) .. " online"
                    .. (info.members and ("  •  " .. fmt(info.members) .. " members") or "")
            end
        else
            setDesc(NamePara, "Zen Hub")
            setDesc(OnlinePara, "Could not load live info right now")
            setDesc(MembersPara, "N/A")
        end
    end

    local function refresh()
        local result = fetchInfo()
        if result then info = result end
        applyInfo()
    end

    UI:AddButton({
        Name = "Join Our Discord",
        Callback = joinDiscord,
    })
    UI:AddButton({
        Name = "Copy Invite Link",
        Callback = function()
            if copyInvite() then
                notify("Invite copied to clipboard")
            else
                notify("Clipboard not supported. Invite: " .. INVITE_URL)
            end
        end,
    })
    UI:AddButton({
        Name = "Refresh Server Info",
        Callback = function()
            task.spawn(function()
                refresh()
                notify("Discord server info refreshed")
            end)
        end,
    })

    -- Join prompt shown after the script is executed
    local function showPrompt()
        local gui = Instance.new("ScreenGui")
        gui.Name = "ZenHubDiscordPrompt"
        gui.ResetOnSpawn = false
        gui.DisplayOrder = 1000
        gui.IgnoreGuiInset = true
        local okParent = pcall(function()
            gui.Parent = (type(gethui) == "function" and gethui()) or game:GetService("CoreGui")
        end)
        if not okParent or not gui.Parent then
            gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
        end

        local frame = Instance.new("Frame")
        frame.AnchorPoint = Vector2.new(0.5, 0.5)
        frame.Size = UDim2.fromOffset(340, 170)
        frame.Position = UDim2.new(0.5, 0, 0.5, -60)
        frame.BackgroundColor3 = Color3.fromRGB(24, 24, 32)
        frame.BorderSizePixel = 0
        frame.Parent = gui
        Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 12)
        local stroke = Instance.new("UIStroke", frame)
        stroke.Color = Color3.fromRGB(88, 101, 242)
        stroke.Thickness = 1.5

        local function label(text, y, h, size, color, font)
            local l = Instance.new("TextLabel")
            l.BackgroundTransparency = 1
            l.Position = UDim2.fromOffset(16, y)
            l.Size = UDim2.new(1, -32, 0, h)
            l.Font = font or Enum.Font.Gotham
            l.Text = text
            l.TextSize = size
            l.TextColor3 = color
            l.TextWrapped = true
            l.TextXAlignment = Enum.TextXAlignment.Left
            l.TextYAlignment = Enum.TextYAlignment.Top
            l.Parent = frame
            return l
        end

        label("Join our Discord!", 12, 24, 18, Color3.fromRGB(255, 255, 255), Enum.Font.GothamBold)
        label("Get updates, support and the latest Zen Hub news with our community.", 40, 40, 13, Color3.fromRGB(180, 184, 200))
        promptStatus = label("Loading server info...", 84, 18, 12, Color3.fromRGB(120, 220, 160), Enum.Font.GothamMedium)
        applyInfo()

        local function button(text, x, color)
            local b = Instance.new("TextButton")
            b.AnchorPoint = Vector2.new(0, 1)
            b.Position = UDim2.new(x, x == 0 and 16 or 6, 1, -14)
            b.Size = UDim2.new(0.5, -22, 0, 38)
            b.BackgroundColor3 = color
            b.BorderSizePixel = 0
            b.Font = Enum.Font.GothamBold
            b.Text = text
            b.TextSize = 14
            b.TextColor3 = Color3.fromRGB(255, 255, 255)
            b.AutoButtonColor = true
            b.Parent = frame
            Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
            return b
        end

        local yes = button("Yes", 0, Color3.fromRGB(67, 181, 129))
        local no = button("Hell nah", 0.5, Color3.fromRGB(237, 66, 69))

        local closed = false
        local function close()
            if closed then return end
            closed = true
            promptStatus = nil
            pcall(function()
                TweenService:Create(frame, TweenInfo.new(0.25), { Position = UDim2.new(0.5, 0, 0.5, -90) }):Play()
            end)
            task.delay(0.28, function() gui:Destroy() end)
        end

        yes.MouseButton1Click:Connect(function()
            close()
            joinDiscord()
        end)
        no.MouseButton1Click:Connect(function()
            close()
            notify("No worries! You can join anytime from the Info tab.")
        end)

        frame.Position = UDim2.new(0.5, 0, 0.5, -90)
        pcall(function()
            TweenService:Create(frame, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Position = UDim2.new(0.5, 0, 0.5, -60) }):Play()
        end)
    end

    task.spawn(function()
        if not game:IsLoaded() then game.Loaded:Wait() end
        task.wait(2)
        pcall(showPrompt)
    end)

    refresh()
    while task.wait(60) do
        pcall(refresh)
    end
end

task.spawn(function()
    local ok, err = pcall(ZenDiscordInit, tbl.Info)
    if not ok then warn("[ZenHub][Discord] failed to start: " .. tostring(err)) end
end)

-- Update Log tab (shows what changed in each script version)
local function ZenUpdateLogInit(UI)
    local SCRIPT_VERSION = "1.4.0"
    local VERSION_FILE = "ZenHubNextGen_last_version.txt"
    local LOGO = "rbxassetid://87008228366461"

    -- Newest first. To publish an update: add a new entry on top and bump SCRIPT_VERSION above.
    local LOG = {
        {
            version = "1.4.0",
            date = "2026-12-03 (Thursday)",
            Improved = {
                "Update Log tab now sits right below the Home tab",
                "Secret Quest tab now sits right below the Farming tab",
            },
        },
        {
            version = "1.3.0",
            date = "2026-11-28",
            Added = {
                "Built-in sea event automation: Auto Sail Boat (by sea level), auto boat purchase and boarding",
                "Auto attack for Shark, Piranha, Terror Shark, Fish Crew, Haunted Crew, Pirate Grand Brigade, Fish Boat and Sea Beast",
                "Auto Attack Leviathan, Auto Teleport Frozen Dimension and Auto Drive back to port",
                "Auto Find Kitsune, Mirage and Prehistoric Island, plus Kitsune shrine teleport, Azure Ember collect and trade",
                "Auto Sea Status line in the Sea Event tab",
            },
            Fixed = {
                "Sea event toggles did nothing because their logic lived in an outdated remote file",
                "Boat and sea level dropdowns now have built-in lists so they always load",
            },
        },
        {
            version = "1.2.0",
            date = "2026-11-28",
            Added = {
                "Built-in Cursed Dual Katana automation: Auto Get CDK, Auto Yama CDK and Auto Tushita CDK now run inside the script",
                "Auto Yama Sword (Elite Hunter x30 + sealed katana) and Auto Tushita Sword (Chalice, rip_indra, torches, Longma)",
                "Live CDK step shown in the Cursed Dual Katana section of the Quests tab",
            },
            Fixed = {
                "CDK, Yama and Tushita toggles did nothing because their logic lived in an outdated remote file",
            },
        },
        {
            version = "1.1.0",
            date = "2026-11-28",
            Added = {
                "Secret Quest tab: Auto Secret Quest with status, automation, settings, quest selection and one sub category per island",
                "Discord webhooks (Misc tab): Mirage Island, Full Moon, Kitsune Island, Fruit Spawned and Boss Spawned with per-event toggles",
                "Our Communities (Info tab): live Discord online/member counts with Join, Copy Invite and Refresh buttons",
                "Join Discord prompt after execution with Yes / Hell nah buttons",
                "Your Time & Date (Info tab): local time, date, day, timezone, UTC time and session time",
                "Update Log tab",
            },
            Improved = {
                "Webhooks only post when something changes, so servers are no longer spammed",
                "Boss webhook now sends only when a boss is actually found",
            },
            Fixed = {
                "Webhook script syntax error caused by an unclosed loop",
                "Full Moon icons now match the correct moon phase",
            },
        },
    }

    local function setDesc(obj, text)
        if type(obj) ~= "table" then return end
        pcall(function() obj:SetDesc(text) end)
    end

    local function readLast()
        if type(isfile) == "function" and type(readfile) == "function" then
            local ok, exists = pcall(isfile, VERSION_FILE)
            if ok and exists then
                local ok2, text = pcall(readfile, VERSION_FILE)
                if ok2 and type(text) == "string" then
                    return (text:gsub("%s+", ""))
                end
            end
        end
        return nil
    end

    local function writeLast()
        if type(writefile) == "function" then
            pcall(writefile, VERSION_FILE, SCRIPT_VERSION)
        end
    end

    local lastSeen = readLast()
    local updated = lastSeen ~= SCRIPT_VERSION

    UI:AddSection("Update Log")
    local latest = LOG[1]
    UI:AddParagraph("Current Version", "v" .. SCRIPT_VERSION .. (latest and ("  |  Updated " .. latest.date) or ""))
    local statusText
    if lastSeen == nil then
        statusText = "Welcome! Check the sections below to see what is included."
    elseif updated then
        statusText = "Updated from v" .. lastSeen .. " to v" .. SCRIPT_VERSION .. ". See what is new below."
    else
        statusText = "You are on the latest version."
    end
    UI:AddParagraph("Status", statusText)

    local function bullets(list)
        local lines = {}
        for _, item in ipairs(list) do
            lines[#lines + 1] = "• " .. item
        end
        return table.concat(lines, "\n")
    end

    for index, entry in ipairs(LOG) do
        local title = "v" .. entry.version .. " - " .. entry.date
        if index == 1 then title = title .. " (Latest)" end
        UI:AddSection(title)
        for _, category in ipairs({ "Added", "Improved", "Fixed", "Removed" }) do
            local list = entry[category]
            if type(list) == "table" and #list > 0 then
                UI:AddParagraph(category, bullets(list))
            end
        end
    end

    if updated then
        task.spawn(function()
            task.wait(4)
            pcall(function()
                v:Notify({
                    Title = "Zen Hub Next Gen updated",
                    Content = (lastSeen and ("Updated to v" .. SCRIPT_VERSION) or ("Welcome to v" .. SCRIPT_VERSION)) .. ". Check the Update Log tab to see what's new.",
                    Image = LOGO,
                    Duration = 8,
                })
            end)
        end)
        writeLast()
    end
end

task.spawn(function()
    local ok, err = pcall(ZenUpdateLogInit, tbl.UpdateLog)
    if not ok then warn("[ZenHub][UpdateLog] failed to start: " .. tostring(err)) end
end)

-- Your time & date (Info tab sub category)
local function ZenTimeInit(UI)
    local DAYS = { "Sunday", "Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday" }
    local MONTHS = { "January", "February", "March", "April", "May", "June", "July", "August", "September", "October", "November", "December" }
    local startTime = os.time()

    local function setDesc(obj, text)
        if type(obj) ~= "table" then return end
        pcall(function() obj:SetDesc(text) end)
    end

    local function clock12(t)
        local suffix = t.hour < 12 and "AM" or "PM"
        return string.format("%02d:%02d:%02d %s", (t.hour - 1) % 12 + 1, t.min, t.sec, suffix)
    end

    local function utcOffsetText(now)
        local lt, ut = os.date("*t", now), os.date("!*t", now)
        local dayDiff = lt.yday - ut.yday
        if dayDiff > 1 then dayDiff = -1 elseif dayDiff < -1 then dayDiff = 1 end
        local minutes = dayDiff * 1440 + (lt.hour - ut.hour) * 60 + (lt.min - ut.min)
        local sign = minutes < 0 and "-" or "+"
        minutes = math.abs(minutes)
        return string.format("UTC%s%02d:%02d", sign, math.floor(minutes / 60), minutes % 60)
    end

    UI:AddSection("Your Time & Date")
    local TimePara = UI:AddParagraph("Local Time", "")
    local DatePara = UI:AddParagraph("Date", "")
    local DayPara = UI:AddParagraph("Day", "")
    local ZonePara = UI:AddParagraph("Timezone", "")
    local UtcPara = UI:AddParagraph("UTC Time", "")
    local SessionPara = UI:AddParagraph("Session Time", "")

    local last = {}
    local function put(key, para, text)
        if last[key] ~= text then
            last[key] = text
            setDesc(para, text)
        end
    end

    local function update()
        local now = os.time()
        local lt = os.date("*t", now)
        local ut = os.date("!*t", now)

        put("time", TimePara, clock12(lt))
        put("date", DatePara, string.format("%s %d, %d", MONTHS[lt.month], lt.day, lt.year))
        put("day", DayPara, string.format("%s  |  Day %d of the year  |  Week %s", DAYS[lt.wday], lt.yday, tostring(os.date("%W", now))))
        put("zone", ZonePara, utcOffsetText(now))
        put("utc", UtcPara, string.format("%02d/%02d/%04d  %02d:%02d:%02d", ut.day, ut.month, ut.year, ut.hour, ut.min, ut.sec))

        local s = math.max(0, now - startTime)
        put("session", SessionPara, string.format("%dh %dm %ds", math.floor(s / 3600), math.floor(s / 60) % 60, s % 60))
    end

    pcall(update)
    while task.wait(1) do
        pcall(update)
    end
end

task.spawn(function()
    local ok, err = pcall(ZenTimeInit, tbl.Info)
    if not ok then warn("[ZenHub][Time] failed to start: " .. tostring(err)) end
end)

-- Discord webhooks (Mirage / Full Moon / Kitsune / Fruit / Boss) - from webhooks_updated.lua
local function ZenWebhooksInit(UI)
    local Players = game:GetService("Players")
    local HttpService = game:GetService("HttpService")
    local Lighting = game:GetService("Lighting")
    local ReplicatedStorage = game:GetService("ReplicatedStorage")

    local NameHub = "Zen Hub"
    local avatar = "https://media.discordapp.net/attachments/1191417841157689426/1191692762672803870/ZenHub.png?ex=65f96bdf&is=65e6f6df&hm=944e2f3e35798b1a59598736d940c36dd3682d68a57d3ce81ae1e804f3b5d6de&format=webp&quality=lossless&width=441&height=441&"
    local env = (type(getgenv) == "function" and getgenv()) or _G

    -- getgenv(). Url Webhook
    env.WebhookMirageIsland = "https://discord.com/api/webhooks/1192098702421143682/wHF-PTFX2pHksRpCDz_YOlxZKh4mtPL413OlmFaC-DsAV0sEt1DA5uYfIWUi2Vu-CJOW" -- url mirage island webhook
    env.WebhookFullMoon = "https://discord.com/api/webhooks/1192098284525854760/CL0jUG1Pv7JWnj4Lyj5LmBzs0DitpUx17W7YWCnitfzyaMN_i5273g0GZvM_go-xbXZc" -- Url Full Moon Webhook
    env.KitsuneIslandWebhook = "https://discord.com/api/webhooks/1192099417759678535/7Y9aVzGk1DA1zEk6Dp-4rq-Er733yR-stPuf-FNyb0RiAsv6S42QL0DDGcXfoxEWP4fx" -- Url Kitsune Webhook
    env.FruitSpawned = "https://discord.com/api/webhooks/1214957295855992914/tQMLUBEUM8CTmk6kK6H7_Ray71jOHiHizyfKlYCRJ0aD4-wyY05rlNi_VgW1QyXIYdrn" -- Url Fruit Spawned Webhook
    env.BossSpawned = "https://discord.com/api/webhooks/1214957596860096592/UDfhSpl5uuEId3BnymSeQBW8vbAJ64GztiBxzkdfVMun8A2ohGIgd7yMH5-Qof4Xpnfe" -- Url Boss Spawned webhook

    local PlaceId = game.PlaceId
    local W3 = PlaceId == 7449423635
    local WorldCheck = (PlaceId == 2753915549 and "World: 1")
        or (PlaceId == 4442272183 and "World: 2")
        or (PlaceId == 7449423635 and "World: 3")
        or "World: ?"

    local bossNames = {"The Gorilla King", "The Saw", "Yeti", "Mob Boss", "Vice Admiral", "Saber Expert", "Warden", "Magma General", "Fishman Lord", "Sky Warlord", "Lightning God", "Cyborg", "Ice Admiral", "Diamond", "Jeremy", "Orbitus", "Don Swan", "Smoke Admiral", "Awakened Ice Admiral", "Tide Keeper", "rip_indra", "Stone", "Hydra Leader", "Kilo Admiral", "Captain Elephant", "Beautiful Pirate", "Longma", "Cursed Skeleton Boss", "Cake Queen", "Greybeard", "Darkbeard", "Order", "Cursed Captain", "Cake Prince", "Dough King", "Soul Reaper", "Leviathan", "Terrorshark", "Tyrant of the Skies", "The Great Pumpkin", "Unbound Werewolf"}

    local MoonTextures = {
        [8] = "http://www.roblox.com/asset/?id=9709149431", -- full moon
        [7] = "http://www.roblox.com/asset/?id=9709149052",
        [6] = "http://www.roblox.com/asset/?id=9709143733",
        [5] = "http://www.roblox.com/asset/?id=9709150401",
        [4] = "http://www.roblox.com/asset/?id=9709135895",
        [3] = "http://www.roblox.com/asset/?id=9709139597",
        [2] = "http://www.roblox.com/asset/?id=9709150086",
        [1] = "http://www.roblox.com/asset/?id=9709149680",
    }
    local MoonIcons = { [8] = "🌕", [7] = "🌖", [6] = "🌗", [5] = "🌘", [4] = "🌑", [3] = "🌒", [2] = "🌓", [1] = "🌔" }

    local Enabled = {
        Master = true,
        Mirage = true,
        Moon = true,
        Kitsune = true,
        Fruit = true,
        Boss = true,
    }
    local lastSig = {}

    local function sendRequest(payload)
        local fn = http_request or request or HttpPost or (syn and syn.request)
        if type(fn) ~= "function" then
            return false
        end
        local ok = pcall(fn, payload)
        return ok
    end

    local function joinServerText()
        return 'game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId,'
            .. "'" .. tostring(game.JobId) .. "'" .. ")"
    end

    local function post(url, title, extraFields)
        if type(url) ~= "string" or url == "" then
            return false
        end
        local fields = {
            { name = "[👥] Players Active", value = "```" .. tostring(#Players:GetPlayers()) .. "/" .. tostring(Players.MaxPlayers) .. "```" },
            { name = "[📃] JobID", value = "```" .. tostring(game.JobId) .. "```" },
            { name = "[📁] Join Server", value = "```" .. joinServerText() .. "```" },
        }
        for _, field in ipairs(extraFields or {}) do
            fields[#fields + 1] = field
        end
        local data = {
            username = NameHub,
            content = "",
            avatar_url = avatar,
            embeds = {
                {
                    description = "**__" .. title .. "__**",
                    color = tonumber(0x0000FF),
                    type = "rich",
                    fields = fields,
                    footer = { text = "Zen Hub | Webhook" },
                    timestamp = DateTime.now():ToIsoDate(),
                },
            },
        }
        return sendRequest({
            Url = url,
            Body = HttpService:JSONEncode(data),
            Method = "POST",
            Headers = { ["content-type"] = "application/json" },
        })
    end

    local function location(name)
        local origin = workspace:FindFirstChild("_WorldOrigin")
        local locations = origin and origin:FindFirstChild("Locations")
        return locations and locations:FindFirstChild(name)
    end

    -- Each check returns a signature string while its condition is true (nil otherwise).
    -- A webhook is posted only when the signature changes, so servers are not spammed.
    local Checks = {}

    Checks.Mirage = function()
        if not (W3 and location("Mirage Island")) then return nil end
        return "on", function()
            return post(env.WebhookMirageIsland, "Mirage Webhook", {
                { name = "[🌴] Mirage Check", value = "```🟢```", inline = true },
            })
        end
    end

    Checks.Kitsune = function()
        if not (W3 and location("Kitsune Island")) then return nil end
        return "on", function()
            return post(env.KitsuneIslandWebhook, "Kitsune Webhook", {
                { name = "[🦊] Kitsune Check", value = "```🟢```", inline = true },
            })
        end
    end

    Checks.Moon = function()
        if not W3 then return nil end
        local sky = Lighting:FindFirstChild("Sky")
        local texture = sky and sky.MoonTextureId
        if not texture then return nil end
        local phase
        for index, id in pairs(MoonTextures) do
            if texture == id then phase = index end
        end
        if phase ~= 8 and phase ~= 7 then return nil end -- only announce 7/8 and full moon
        return tostring(phase), function()
            local percent = phase / 8 * 100
            return post(env.WebhookFullMoon, "Moon", {
                { name = "[🕑] Moon Check", value = "```" .. tostring(percent) .. "% : " .. MoonIcons[phase] .. "```", inline = true },
            })
        end
    end

    Checks.Fruit = function()
        local names = {}
        for _, child in ipairs(workspace:GetChildren()) do
            if child:IsA("Tool") and string.find(child.Name, "Fruit", 1, true) then
                names[#names + 1] = child.Name
            end
        end
        if #names == 0 then return nil end
        table.sort(names)
        local list = table.concat(names, ", ")
        return list, function()
            return post(env.FruitSpawned, "Fruit Spawned", {
                { name = "[🌎] World", value = "```" .. WorldCheck .. "```" },
                { name = "[🍈] Fruit Spawned ", value = "```" .. list .. "```", inline = true },
            })
        end
    end

    Checks.Boss = function()
        local found = {}
        for _, child in ipairs(ReplicatedStorage:GetChildren()) do
            for _, bossName in ipairs(bossNames) do
                if string.find(child.Name, bossName, 1, true) then
                    found[#found + 1] = child.Name
                    break
                end
            end
        end
        if #found == 0 then return nil end
        table.sort(found)
        local list = table.concat(found, ", ")
        return list, function()
            return post(env.BossSpawned, "Boss Spawned", {
                { name = "[🌎] World", value = "```" .. WorldCheck .. "```" },
                { name = "[👹] Boss Check", value = "```" .. list .. "```", inline = true },
            })
        end
    end

    local order = { "Mirage", "Moon", "Kitsune", "Fruit", "Boss" }

    local function runChecks()
        for _, key in ipairs(order) do
            if Enabled[key] then
                local ok, sig, send = pcall(Checks[key])
                if ok and sig ~= nil and send then
                    if lastSig[key] ~= sig then
                        lastSig[key] = sig
                        pcall(send)
                    end
                elseif ok then
                    lastSig[key] = nil -- condition ended; allow a future announcement
                end
            end
        end
    end

    -- Zen Hub UI (Misc tab sub category)
    UI:AddSection("Discord Webhooks")
    UI:AddToggle({
        Name = "Send Server Webhooks",
        Description = "Post Mirage, Moon, Kitsune, Fruit and Boss finds to Discord",
        Default = Enabled.Master,
        Callback = function(value) Enabled.Master = value == true end,
    })
    local function eventToggle(name, key)
        UI:AddToggle({
            Name = name,
            Description = "",
            Default = Enabled[key],
            Callback = function(value) Enabled[key] = value == true end,
        })
    end
    eventToggle("Webhook: Mirage Island", "Mirage")
    eventToggle("Webhook: Full Moon", "Moon")
    eventToggle("Webhook: Kitsune Island", "Kitsune")
    eventToggle("Webhook: Fruit Spawned", "Fruit")
    eventToggle("Webhook: Boss Spawned", "Boss")
    UI:AddButton({
        Name = "Resend Webhooks Now",
        Callback = function()
            table.clear(lastSig)
            if Enabled.Master then pcall(runChecks) end
        end,
    })

    task.wait(3)
    while task.wait(5) do
        if Enabled.Master then
            pcall(runChecks)
        end
    end
end

task.spawn(function()
    local ok, err = pcall(ZenWebhooksInit, tbl.Misc)
    if not ok then warn("[ZenHub][Webhooks] failed to start: " .. tostring(err)) end
end)

-- Secret Quest tab (First Sea secret quest automation)
local function SecretQuestInit(UI)
-- First Sea Secret Quest Automation
-- Standalone build: automatic progression, manual quest ordering, progress tracking,
-- prerequisite handling, movement support, and saved settings.
-- Set SCRIPT_URL below to the published raw URL to enable reloads after server hops.

local sharedEnv = (type(getgenv) == "function" and getgenv()) or _G
local currentJobId = tostring(game.JobId)

if sharedEnv.SecretQuestJobLock == currentJobId then
    warn("[SecretQuest] An instance is already running in this server.")
    return
end

sharedEnv.SecretQuestJobLock = currentJobId
sharedEnv.SecretQuestLoaded = true
sharedEnv.SecretQuestJobId = currentJobId

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local VirtualUser = game:GetService("VirtualUser")
local CollectionService = game:GetService("CollectionService")
local HttpService = game:GetService("HttpService")
local TeleportService = game:GetService("TeleportService")
local Lighting = game:GetService("Lighting")

local localPlayer = Players.LocalPlayer
local CommF = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("CommF_")

getgc = getgc or function() return {} end
islclosure = islclosure or function() return false end
getupvalues = getupvalues or (debug and debug.getupvalues) or function() return {} end
getconnections = getconnections or function() return {} end

-- Runtime and saved preferences
local Runtime = {
    Version = "1.0.0",
    Enabled = false,
    Mode = "IDLE",
    Step = "Idle",
    Status = "Ready",
    LastNotice = "",
    CurrentTween = nil,
    TweenGoal = nil,
    LastMeaningfulProgress = tick(),
    LastSoftRecovery = 0,
    LastSignature = "",
    FinaleLastRequest = 0,
    XMark = { treeSince = nil, hits = 0, lastHit = 0 },
}

local SETTINGS_DIR = "SecretQuest"
local SETTINGS_FILE = SETTINGS_DIR .. "/settings_" .. tostring(localPlayer.UserId) .. ".json"
local DEFAULT_TWEEN_SPEED = 200
local SCRIPT_URL = "" -- Set a raw script URL to enable automatic reload after server hops.
local autoExecSetFile

local Settings = {
    ["Auto Secret Quest"] = false,
    ["Select Weapon"] = "Melee",
    ["Select Team"] = "Marines",
    ["Tween Speed"] = DEFAULT_TWEEN_SPEED,
    ["Use Portal Fruit Teleport"] = false,
    ["Hidden Hop Dead Hour"] = true,
    ["Select Bait"] = "Basic Bait",
    ["Anti AFK"] = true,
    ["Auto Turn On Buso"] = true,
    ["Auto Turn On Observation"] = true,
    ["Auto Turn On V3"] = true,
    ["Auto Turn On V4"] = true,
}

local Config = {
    Weapon = Settings["Select Weapon"],
    Raid = { Enabled = false },
}

local function loadSettings()
    if type(isfile) ~= "function" or type(readfile) ~= "function" then
        return
    end

    pcall(function()
        if not isfile(SETTINGS_FILE) then
            return
        end

        local saved = HttpService:JSONDecode(readfile(SETTINGS_FILE))
        if type(saved) ~= "table" then
            return
        end

        for key, value in pairs(saved) do
            if Settings[key] ~= nil then
                Settings[key] = value
            end
        end
    end)

    if Settings["Select Weapon"] ~= "Sword" then
        Settings["Select Weapon"] = "Melee"
    end
    if Settings["Select Team"] ~= "Pirates" then
        Settings["Select Team"] = "Marines"
    end
    Settings["Tween Speed"] = DEFAULT_TWEEN_SPEED
    Config.Weapon = Settings["Select Weapon"]
end

loadSettings()

local function getQueueOnTeleport()
    local g = (type(getgenv) == "function" and getgenv()) or _G
    return (g and rawget(g, "queue_on_teleport"))
        or (syn and syn.queue_on_teleport)
        or queueonteleport
        or (fluxus and fluxus.queue_on_teleport)
end

autoExecSetFile = function(enabled)
    if not enabled then
        Runtime.AutoExecQueuedJob = nil
        return true
    end

    if type(SCRIPT_URL) ~= "string" or SCRIPT_URL == "" then
        return false
    end
    if Runtime.AutoExecQueuedJob == tostring(game.JobId) then
        return true
    end

    local queue = getQueueOnTeleport()
    if type(queue) ~= "function" then
        return false
    end

    local loader = "task.spawn(function() "
        .. "repeat task.wait(0.5) until game:IsLoaded(); "
        .. "local ok, err = pcall(function() "
        .. "local source = game:HttpGet(" .. string.format("%q", SCRIPT_URL) .. "); "
        .. "local fn, compileError = loadstring(source); "
        .. "if not fn then error(compileError or 'Unable to compile script') end; "
        .. "fn() end); "
        .. "if not ok then warn('[SecretQuest] Reload failed: ' .. tostring(err)) end; "
        .. "end)"

    local ok = pcall(queue, loader)
    if ok then
        Runtime.AutoExecQueuedJob = tostring(game.JobId)
    end
    return ok
end

SaveSettings = function(key, value)
    Settings[key] = value

    pcall(function()
        if type(makefolder) == "function" and type(isfolder) == "function" and not isfolder(SETTINGS_DIR) then
            makefolder(SETTINGS_DIR)
        end
        if type(writefile) == "function" then
            writefile(SETTINGS_FILE, HttpService:JSONEncode(Settings))
        end
    end)

    if key == "Auto Secret Quest" then
        pcall(autoExecSetFile, value == true)
    end
end

if Settings["Auto Secret Quest"] then
    pcall(autoExecSetFile, true)
end

QuestLog = function(scope, text)
    print(("[SecretQuest/%s] %s"):format(tostring(scope), tostring(text)))
end

QuestNotify = function(title, text, kind, opts)
    Runtime.LastNotice = tostring(text or "")
    print(("[SecretQuest][%s][%s] %s"):format(tostring(kind or "info"), tostring(title or "AutoQuest"), tostring(text or "")))
end

FormatMagnetTime = function(seconds)
    seconds = math.max(0, math.floor(tonumber(seconds) or 0))
    local m = math.floor(seconds / 60)
    local s = seconds % 60
    return string.format("%02d:%02d", m, s)
end

local teamSelectionAttempted = false
-- Team selection
local function EnsureSelectedTeam(force)
    local current = localPlayer and localPlayer.Team and localPlayer.Team.Name or nil
    if current == "Pirates" or current == "Marines" then
        return true
    end
    if teamSelectionAttempted and not force then
        return false
    end

    teamSelectionAttempted = true
    local ok = pcall(function()
        CommF:InvokeServer("SetTeam", Settings["Select Team"])
    end)
    return ok
end

task.spawn(function()
    task.wait(0.5)
    while true do
        EnsureSelectedTeam(false)
        task.wait(2)
    end
end)

-- Character movement and travel
local tbl3 = { LastCall = 0 }
local TweenManager = { PauseUntil = 0 }
local MOVE_PROXY_NAME = "SecretQuest_OptimizedTweenPart"
local MoveState = {
    Tween = nil,
    Goal = nil,
    Proxy = nil,
    Active = false,
    Hold = false,
    HoldCFrame = nil,
    HoldWasAnchored = nil,
    Token = 0,
    Root = nil,
}

local function getCharacter()
    local c = localPlayer.Character or localPlayer.CharacterAdded:Wait()
    local hrp = c:WaitForChild("HumanoidRootPart")
    local hum = c:FindFirstChildOfClass("Humanoid") or c:WaitForChild("Humanoid")
    return c, hrp, hum
end

local function getTweenProxy()
    local p = workspace:FindFirstChild(MOVE_PROXY_NAME)
    if p and p:IsA("BasePart") then
        MoveState.Proxy = p
        return p
    end
    p = Instance.new("Part")
    p.Name = MOVE_PROXY_NAME
    p.Size = Vector3.one
    p.Anchored = true
    p.CanCollide = false
    p.CanTouch = false
    p.CanQuery = false
    p.CastShadow = false
    p.Massless = true
    p.Transparency = 1
    p.Parent = workspace
    MoveState.Proxy = p
    return p
end

local HiddenDescendantCache = setmetatable({}, {__mode = "k"})

local function HiddenGetDescendantsCached(root, copyArray)
    if not root then
        return {}
    end
    local entry = HiddenDescendantCache[root]
    if not entry then
        entry = {dirty = true, items = {}}
        HiddenDescendantCache[root] = entry
        pcall(function() root.DescendantAdded:Connect(function() entry.dirty = true end) end)
        pcall(function() root.DescendantRemoving:Connect(function() entry.dirty = true end) end)
    end
    if entry.dirty then
        local ok, descendants = pcall(root.GetDescendants, root)
        entry.items = ok and descendants or {}
        entry.dirty = false
    end
    return copyArray and table.clone(entry.items) or entry.items
end

local function addFloatForce(hrp)
    if not hrp then
        return
    end
    local force = hrp:FindFirstChild("FloatForce")
    if not force then
        force = Instance.new("BodyVelocity")
        force.Name = "FloatForce"
        force.Velocity = Vector3.zero
        force.MaxForce = Vector3.new(100000,100000,100000)
        force.P = 10000
        force.Parent = hrp
    else
        if force.Velocity.Magnitude > 0.01 then
            force.Velocity = Vector3.zero
        end
        local wantedForce = Vector3.new(100000,100000,100000)
        if force.MaxForce ~= wantedForce then
            force.MaxForce = wantedForce
        end
    end
end

local function removeFloatForce()
    local c = localPlayer.Character
    local hrp = c and c:FindFirstChild("HumanoidRootPart")
    if hrp then
        local force = hrp:FindFirstChild("FloatForce")
        if force then pcall(function() force:Destroy() end) end
        pcall(function()
            hrp.AssemblyLinearVelocity = Vector3.zero
            hrp.AssemblyAngularVelocity = Vector3.zero
        end)
    end
end

local NoclipCharacter = nil
local NoclipDescendantConnection = nil
local NoclipLastScan = 0
local NoclipScanInterval = 0.75
local NoclipOriginalCollision = setmetatable({}, {__mode = "k"})

local function disableNoclipPart(part)
    if not part or not part:IsA("BasePart") then
        return
    end
    if NoclipOriginalCollision[part] == nil then
        NoclipOriginalCollision[part] = part.CanCollide
    end
    if part.CanCollide then
        part.CanCollide = false
    end
end

local function clearCharacterNoclip()
    if NoclipDescendantConnection then
        pcall(function() NoclipDescendantConnection:Disconnect() end)
        NoclipDescendantConnection = nil
    end
    for part, original in pairs(NoclipOriginalCollision) do
        if part and part.Parent and original ~= nil then
            pcall(function() part.CanCollide = original end)
        end
    end
    table.clear(NoclipOriginalCollision)
    NoclipCharacter = nil
    NoclipLastScan = 0
end

local function setCharacterNoclip(character)
    if not character then
        return
    end
    if NoclipCharacter ~= character then
        clearCharacterNoclip()
        NoclipCharacter = character
        NoclipLastScan = 0
        NoclipDescendantConnection = character.DescendantAdded:Connect(function(part)
            task.defer(disableNoclipPart, part)
        end)
    end
    local now = os.clock()
    if now - NoclipLastScan < NoclipScanInterval then
        return
    end
    NoclipLastScan = now
    for _,part in ipairs(character:GetDescendants()) do
        disableNoclipPart(part)
    end
end

local function stopMove(keepForce)
    MoveState.Token += 1

    local tw = MoveState.Tween
    local holdRoot = MoveState.Root
    local wasHolding = MoveState.Hold
    local previousAnchored = MoveState.HoldWasAnchored

    if wasHolding and holdRoot and holdRoot.Parent then
        pcall(function()
            holdRoot.Anchored = previousAnchored == true
            holdRoot.AssemblyLinearVelocity = Vector3.zero
            holdRoot.AssemblyAngularVelocity = Vector3.zero
        end)
    end

    MoveState.Tween = nil
    Runtime.CurrentTween = nil
    Runtime.TweenGoal = nil
    MoveState.Active = false
    MoveState.Hold = false
    MoveState.HoldCFrame = nil
    MoveState.HoldWasAnchored = nil
    MoveState.Root = nil

    if tw then
        pcall(function()
            tw:Cancel()
            tw:Destroy()
        end)
    end

    if not keepForce then
        removeFloatForce()
    end
end

local function cancelTween()
    stopMove(false)
end

TweenManager.CancelTweenOnly = cancelTween
TweenManager.CancelCurrent = cancelTween
StopTweenNow = cancelTween

local function beginPositionHold(cf)
    stopMove(true)
    local c, hrp, hum = getCharacter()
    if not hrp or not hum or hum.Health <= 0 then
        removeFloatForce()
        return false
    end

    MoveState.Token += 1
    MoveState.Active = true
    MoveState.Hold = true
    MoveState.HoldCFrame = cf or hrp.CFrame
    MoveState.HoldWasAnchored = hrp.Anchored
    MoveState.Root = hrp

    setCharacterNoclip(c)
    hrp.AssemblyLinearVelocity = Vector3.zero
    hrp.AssemblyAngularVelocity = Vector3.zero
    hrp.CFrame = MoveState.HoldCFrame
    hrp.Anchored = true
    return true
end

local function releasePositionHold()
    if MoveState.Hold then
        stopMove(false)
    end
end

RunService.Stepped:Connect(function()
    if not MoveState.Active then
        if Settings["Auto Secret Quest"] then
            local c = localPlayer.Character
            if c then
                setCharacterNoclip(c)
            end
        end
        return
    end

    local c = localPlayer.Character
    local hrp = c and c:FindFirstChild("HumanoidRootPart")
    local hum = c and c:FindFirstChildOfClass("Humanoid")
    if not hrp or not hum or hum.Health <= 0 or (MoveState.Root and MoveState.Root ~= hrp) then
        stopMove(false)
        return
    end

    setCharacterNoclip(c)

    if hrp.AssemblyLinearVelocity.Magnitude > 0.01 then
        hrp.AssemblyLinearVelocity = Vector3.zero
    end
    if hrp.AssemblyAngularVelocity.Magnitude > 0.01 then
        hrp.AssemblyAngularVelocity = Vector3.zero
    end

    if MoveState.Hold and MoveState.HoldCFrame then

        if not hrp.Anchored then
            hrp.Anchored = true
        end
        hrp.CFrame = MoveState.HoldCFrame
    elseif MoveState.Proxy and MoveState.Proxy.Parent then
        addFloatForce(hrp)
        hrp.CFrame = MoveState.Proxy.CFrame
    end
end)

local PORTAL_SEA1_POINTS = {
    Colosseum = Vector3.new(-2143.4133, 152.07433, -3025.5461),
    Desert = Vector3.new(1330.683, 103.55368, 4489.306),
    Fountain = Vector3.new(5420.3364, 431.04068, 4396.387),
    Jungle = Vector3.new(-1340.2195, 136.02054, -101.374214),
    ["Marine Fortress"] = Vector3.new(-5180.2383, 281.34344, 4383.0317),
    ["Middle Town"] = Vector3.new(-703.1675, 9.5518875, 1575.1864),
    ["Pirate Village"] = Vector3.new(-807.6621, 27.802052, 4119.3013),
    Prison = Vector3.new(5270.5693, 163.50847, 844.7282),
    Sky = Vector3.new(-4808.769, 721.32635, -2668.8179),
    Snow = Vector3.new(1394.464, 39.044888, -1321.639),
    ["Starter Island"] = Vector3.new(1038.2997, 112.136505, 1287.8345),
    ["Starter Marine"] = Vector3.new(-3096.5193, 231.44356, 2087.5193),
    Underwater = Vector3.new(61147.977, 20.57084, 1366.0984),
    ["Upper Sky"] = Vector3.new(-7950.0366, 5815.6846, -1968.3374),
    Volcano = Vector3.new(-5513.9785, 64.494316, 8577.4),
}

local function getPortalTool()
    local character = localPlayer.Character
    return (character and character:FindFirstChild("Portal-Portal"))
        or localPlayer.Backpack:FindFirstChild("Portal-Portal")
end

local function isPortalFruitReady()
    local data = localPlayer:FindFirstChild("Data")
    local devilFruit = data and data:FindFirstChild("DevilFruit")
    if not devilFruit or devilFruit.Value ~= "Portal-Portal" then
        return false
    end

    local tool = getPortalTool()
    if not tool then
        return false
    end

    local level = tool:FindFirstChild("Level")
    if level and tonumber(level.Value) and tonumber(level.Value) <= 200 then
        return false
    end

    local character = localPlayer.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    if humanoid and tool.Parent ~= character then
        pcall(function() humanoid:EquipTool(tool) end)
        return false
    end

    local main = localPlayer.PlayerGui:FindFirstChild("Main")
    local skills = main and main:FindFirstChild("Skills")
    local fruitSkills = skills and skills:FindFirstChild("Portal-Portal")
    local cSkill = fruitSkills and fruitSkills:FindFirstChild("C")
    if not cSkill or not cSkill:IsA("Frame") then
        return false
    end

    local title = cSkill:FindFirstChild("Title")
    local cooldown = cSkill:FindFirstChild("Cooldown")
    if not title or not title:IsA("TextLabel") then
        return false
    end
    if title.TextColor3 ~= Color3.new(1,1,1) then
        return false
    end

    if cooldown and cooldown:IsA("GuiObject") then
        local sz = cooldown.Size
        if sz ~= UDim2.new(0,0,1,-1) and sz ~= UDim2.new(1,0,1,-1) then
            return false
        end
    end
    return true
end

local function activatePortalGateway(destination)
    local tool = getPortalTool()
    local character = localPlayer.Character
    local hrp = character and character:FindFirstChild("HumanoidRootPart")
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    if not tool or not humanoid or not hrp then
        return false
    end

    beginPositionHold(hrp.CFrame)

    if tool.Parent ~= character then
        pcall(function() humanoid:EquipTool(tool) end)
        task.wait(0.15)
    end

    local main = localPlayer.PlayerGui:FindFirstChild("Main")
    local gateway = main and main:FindFirstChild("Gateway")
    if not gateway then
        releasePositionHold()
        return false
    end

    pcall(function()
        VirtualInputManager:SendKeyEvent(true,"C",false,game)
        task.wait(0.03)
        VirtualInputManager:SendKeyEvent(false,"C",false,game)
    end)

    local deadline = tick()+3
    while not gateway.Visible and tick()<deadline do
        task.wait(0.05)
    end
    if not gateway.Visible then
        releasePositionHold()
        return false
    end

    local mainContent = gateway:FindFirstChild("MainContent")
    local scrolling = mainContent and mainContent:FindFirstChild("ScrollingFrame")
    local button = scrolling and scrolling:FindFirstChild(tostring(destination))
    if not button or not button:IsA("GuiButton") then
        releasePositionHold()
        return false
    end

    local fired = false
    if type(getconnections)=="function" then
        for _,connection in pairs(getconnections(button.MouseButton1Click)) do
            if connection.Function then
                local ok = pcall(connection.Function)
                fired = fired or ok
            end
        end
    end
    if not fired and type(firesignal)=="function" then
        fired = pcall(firesignal,button.MouseButton1Click)
    end

    if not fired then
        releasePositionHold()
        return false
    end

    Runtime.Status = "Portal C locked - waiting for teleport"
    local waitStart = tick()
    local sawTeleporting = false

    while tick() - waitStart < 2.25 do
        if localPlayer:HasTag("Teleporting") then
            sawTeleporting = true
            break
        end

        local currentCharacter = localPlayer.Character
        local currentRoot = currentCharacter and currentCharacter:FindFirstChild("HumanoidRootPart")
        if not currentRoot or currentRoot ~= MoveState.Root then
            break
        end

        task.wait(0.03)
    end

    releasePositionHold()

    if sawTeleporting then
        Runtime.Status = "Portal C teleporting"
    else
        Runtime.Status = "Portal C selection sent"
    end

    return true
end

local function portalFruitTravel(goal,distance)
    if not Settings["Use Portal Fruit Teleport"] or distance<3000 then
        return false
    end
    if tick()<(Runtime.PortalRetryAfter or 0) then
        return false
    end
    if not isPortalFruitReady() then
        return false
    end

    local bestName,bestPoint,bestDistance
    for name,point in pairs(PORTAL_SEA1_POINTS) do
        local d=(goal.Position-point).Magnitude
        if d<=3000 and (not bestDistance or d<bestDistance) then
            bestName,bestPoint,bestDistance=name,point,d
        end
    end
    if not bestName then
        return false
    end

    cancelTween()
    Runtime.Status="Portal C → "..bestName
    local ok=activatePortalGateway(bestName)
    if not ok then
        Runtime.PortalRetryAfter=tick()+3
        return false
    end

    local deadline=tick()+5
    while tick()<deadline do
        task.wait(0.15)
        local c=localPlayer.Character
        local hrp=c and c:FindFirstChild("HumanoidRootPart")
        if hrp and (hrp.Position-bestPoint).Magnitude<500 then
            hrp.AssemblyLinearVelocity=Vector3.zero
            hrp.AssemblyAngularVelocity=Vector3.zero
            Runtime.Status="Portal arrived: "..bestName
            return true
        end
    end

    Runtime.PortalRetryAfter=tick()+4
    Runtime.Status="Portal timeout; fallback Tween"
    return false
end

local function startProxyTween(goal,speed)
    local c,hrp,hum=getCharacter()
    if not hrp or not hum or hum.Health<=0 then
        return false
    end

    local dist=(hrp.Position-goal.Position).Magnitude
    if dist<=5 then
        stopMove(true)
        hrp.CFrame=goal
        hrp.AssemblyLinearVelocity=Vector3.zero
        hrp.AssemblyAngularVelocity=Vector3.zero
        removeFloatForce()
        return true
    end

    if MoveState.Active and not MoveState.Hold and MoveState.Goal and MoveState.Tween
        and (MoveState.Goal.Position-goal.Position).Magnitude<3 then
        return true
    end

    stopMove(true)
    local proxy=getTweenProxy()
    proxy.CFrame=hrp.CFrame

    local token=MoveState.Token+1
    MoveState.Token=token
    MoveState.Active=true
    MoveState.Hold=false
    MoveState.HoldCFrame=nil
    MoveState.Goal=goal
    MoveState.Root=hrp

    addFloatForce(hrp)
    setCharacterNoclip(c)

    local actualSpeed=math.clamp(tonumber(speed) or DEFAULT_TWEEN_SPEED,30,220)
    local duration=math.max(dist/actualSpeed,0.05)
    local tw=TweenService:Create(proxy,TweenInfo.new(duration,Enum.EasingStyle.Linear,Enum.EasingDirection.Out),{CFrame=goal})
    MoveState.Tween=tw
    Runtime.CurrentTween=tw
    Runtime.TweenGoal=goal
    tbl3.LastCall=tick()

    tw.Completed:Connect(function(playback)
        if MoveState.Token~=token or MoveState.Tween~=tw then
            return
        end
        local cc=localPlayer.Character
        local root=cc and cc:FindFirstChild("HumanoidRootPart")
        if root and playback==Enum.PlaybackState.Completed then
            root.CFrame=goal
            root.AssemblyLinearVelocity=Vector3.zero
            root.AssemblyAngularVelocity=Vector3.zero
        end
        MoveState.Tween=nil
        Runtime.CurrentTween=nil
        Runtime.TweenGoal=nil
        MoveState.Active=false
        MoveState.Goal=nil
        MoveState.Root=nil
        removeFloatForce()
        pcall(function() tw:Destroy() end)
    end)

    tw:Play()
    return true
end

ToTarget=function(goal,speed)
    if typeof(goal)~="CFrame" then
        return false
    end
    if Runtime.HopInProgress then
        return false
    end
    if tick()<(TweenManager.PauseUntil or 0) then
        return false
    end
    local c,hrp,hum=getCharacter()
    if hum.Health<=0 then
        return false
    end

    if hum.Sit then
        hum.Sit=false
        task.wait()
    end

    local rawDist=(hrp.Position-goal.Position).Magnitude
    if portalFruitTravel(goal,rawDist) then
        return true
    end

    local hereUnder=hrp.Position.X>30000
    local goalUnder=goal.Position.X>30000
    if goalUnder and not hereUnder then
        local stand=Vector3.new(4050,6,-1815)
        if (hrp.Position-stand).Magnitude<=12 then
            cancelTween()
            pcall(function()
                CommF:InvokeServer("requestEntrance",Vector3.new(61163.85,11.6796875,1819.7842))
            end)
            task.wait(1)
            return true
        end
        goal=CFrame.new(stand)
    elseif hereUnder and not goalUnder then
        local stand=Vector3.new(61170,1,1952)
        if (hrp.Position-stand).Magnitude<=12 then
            cancelTween()
            pcall(function()
                CommF:InvokeServer("requestEntrance",Vector3.new(3864.6885,6.74402,-1926.2141))
            end)
            task.wait(1)
            return true
        end
        goal=CFrame.new(stand)
    end

    Runtime.Status="Stable tween "..math.floor((hrp.Position-goal.Position).Magnitude).." studs"
    return startProxyTween(goal,speed)
end

Runtime.WaterWalkOriginalSize = Runtime.WaterWalkOriginalSize or nil

local function ApplyWalkOnWater()
    pcall(function()
        local map = workspace:FindFirstChild("Map")
        local water = map and map:FindFirstChild("WaterBase-Plane")
        if water and water:IsA("BasePart") then
            Runtime.WaterWalkOriginalSize = Runtime.WaterWalkOriginalSize or water.Size
            local targetSize = Vector3.new(1000, 112, 1000)
            if water.Size ~= targetSize then
                water.Size = targetSize
            end
        end
    end)
end

task.spawn(function()
    while true do
        ApplyWalkOnWater()
        task.wait(0.2)
    end
end)

-- Inventory, equipment, and combat support
local WeaponCache = {}
NameWeapon = function(kind, returnTool)
    local activeFruit = ""
    if kind == "Blox Fruit" then pcall(function() activeFruit = tostring(localPlayer.Data.DevilFruit.Value) end) end

    local function normalizeToolName(value)
        return string.lower((tostring(value or ""):gsub("[%s%-]+", "")))
    end

    local function matches(tool)
        if not tool:IsA("Tool") then
            return false
        end
        if kind ~= "Blox Fruit" then
            return tool.ToolTip == kind
        end
        if tool:FindFirstChild("EatRemote") then
            return false
        end
        if tool.ToolTip == "Blox Fruit" then
            return true
        end
        local toolName = normalizeToolName(tool.Name)
        local fruitName = normalizeToolName(activeFruit)
        return activeFruit ~= "" and (toolName == fruitName or fruitName:sub(1, #toolName) == toolName or toolName:sub(1, #fruitName) == fruitName)
    end

    local function scan(container)
        if not container then
            return nil
        end
        for _, tool in ipairs(container:GetChildren()) do
            if matches(tool) then
                return tool
            end
        end
    end
    local tool = scan(localPlayer.Character) or scan(localPlayer:FindFirstChild("Backpack"))
    if tool then
        return returnTool and tool or tool.Name
    end
    return nil
end

local function equipTool(tool)
    if not tool then
        return nil
    end
    local c, _, hum = getCharacter()
    if tool.Parent ~= c then
        pcall(hum.EquipTool, hum, tool)
        task.wait(0.12)
    end
    return tool
end

local ItemReplicationService, ItemConfig
pcall(function()
    ItemReplicationService = require(ReplicatedStorage:WaitForChild("ItemReplicationService"))
    ItemConfig = require(ReplicatedStorage:WaitForChild("ItemConfig"))
end)

SecretQuestGetStoredFruitKeys = function()
    if not ItemReplicationService or not ItemConfig then
        return nil, "inventory_replication_unavailable"
    end
    local ok, stored = pcall(function()
        local out = {}
        local keys = ItemReplicationService.KEYS
        for _, item in ItemReplicationService:GetItems(keys.QUANTITY) do
            if item.Value and item.Value > 0 then
                local okConfig, cfg = pcall(function() return ItemConfig.match(item.ItemId):unwrap() end)
                if okConfig and cfg and cfg.Display and cfg.Display.Category == "Blox Fruit" then
                    local storageKey = cfg.Index and cfg.Index.StorageKey
                    local name = storageKey or cfg.Display.Name or ("ItemId_" .. tostring(item.ItemId))
                    out[tostring(name)] = (out[tostring(name)] or 0) + item.Value
                end
            end
        end
        return out
    end)
    if not ok then
        return nil, "inventory_replication_read_failed"
    end
    return stored
end

GetInventoryItems = function()
    local out = {}
    if ItemReplicationService and ItemConfig then
        local ok = pcall(function()
            local KEYS = ItemReplicationService.KEYS
            for _,it in ItemReplicationService:GetItems(KEYS.QUANTITY) do
                if it.Value and it.Value > 0 then
                    local ok2, cfg = pcall(function() return ItemConfig.match(it.ItemId):unwrap() end)
                    if ok2 and cfg and cfg.Display then
                        local cat = cfg.Display.Category
                        local storage = cfg.Index and cfg.Index.StorageKey
                        local name = cat == "Blox Fruit" and (storage or cfg.Display.Name or ("ItemId_"..it.ItemId)) or (cfg.Display.Name or storage or ("ItemId_"..it.ItemId))
                        local mastery = ItemReplicationService:ReadItem(KEYS.MASTERY, it.ItemId, it.NetworkedUID) or 0
                        table.insert(out, {Name=name,
                            Type=cat,
                            Count=it.Value,
                            Mastery=mastery,
                            ItemId=it.ItemId,
                            UID=it.NetworkedUID
                        })
                    end
                end
            end
        end)
        if ok then
            return out
        end
    end

    for _,container in ipairs({localPlayer.Backpack, localPlayer.Character}) do
        if container then
            for _,tool in ipairs(container:GetChildren()) do
                if tool:IsA("Tool") then
                    table.insert(out, {Name=tool.Name, Type=tool.ToolTip, Count=1})
                end
            end
        end
    end
    return out
end

TakeFruitInventory = function()
    for _,it in ipairs(GetInventoryItems()) do
        if it.Type == "Blox Fruit" then
            return it.Name
        end
    end
end

SizePart = function(model)
    local root = model and model:FindFirstChild("HumanoidRootPart")
    if root then
        pcall(function()
            root.CanCollide = false
            root.Size = Vector3.new(28,28,28)
            root.Transparency = 1
        end)
    end
end
BringMob = function() end

UsedualFlock = function()
    local wanted = Settings["Select Weapon"] == "Sword" and "Sword" or "Melee"
    local tool = NameWeapon(wanted, true)
    if not tool then
        for _,it in ipairs(GetInventoryItems()) do
            if it.Type == wanted then
                pcall(function() CommF:InvokeServer("LoadItem", it.Name) end)
                task.wait(0.25)
                tool = NameWeapon(wanted, true)
                if tool then
                    break
                end
            end
        end
    end
    return equipTool(tool)
end

local Net
pcall(function() Net = require(ReplicatedStorage.Modules.Net) end)
local RegisterAttack = ReplicatedStorage.Modules.Net:FindFirstChild("RE/RegisterAttack")
local RegisterHit
pcall(function() RegisterHit = Net and Net:RemoteEvent("RegisterHit", true) end)

local function SecretQuestEquipSelectedCombatWeapon(category)
    local tool = EquipHiddenWeapon(category or Settings["Select Weapon"], false)
    if not tool and category ~= "Melee" then
        tool = EquipHiddenWeapon("Melee", false)
    end
    if tool then
        return equipTool(tool), "equipped"
    end
    return nil, "weapon_not_available"
end

local function SecretQuestQueueBasicAttack(target)
    if not target or not target.Parent then
        return false, "target_missing"
    end
    local env = (type(getgenv) == "function" and getgenv()) or _G
    if env and type(env.ClickM1) == "function" then
        env.ClickM1(target)
        return true, "basic_attack_queued"
    end
    return false, "basic_attack_handler_unavailable"
end

getgenv().ClickM1 = function(target)
    local tool = UsedualFlock()
    if tool then pcall(function() tool:Activate() end) end
    local root = target and target:FindFirstChild("HumanoidRootPart")
    if root and RegisterAttack and RegisterHit then
        pcall(function() RegisterAttack:FireServer(0.3) end)
        pcall(function() RegisterHit:FireServer(root, {{target, root}}) end)
    elseif type(mouse1click) == "function" then
        pcall(mouse1click)
    end
end

DetectRod = function()
    local c = localPlayer.Character
    local rodData = c and c:FindFirstChild("FishingRodData", true)
    if rodData then
        return rodData.Parent
    end
    for _,tool in ipairs(localPlayer.Backpack:GetChildren()) do
        if tool:FindFirstChild("FishingRodData") then
            return tool
        end
    end
end

local FishingRequest = ReplicatedStorage:FindFirstChild("FishReplicated") and ReplicatedStorage.FishReplicated:FindFirstChild("FishingRequest")
local FishingRemote
pcall(function() FishingRemote = Net and Net:RemoteEvent("FishingRemote", true) end)
local fishingListenerInstalled = false
RunFishingCycle = function()
    local c, hrp = getCharacter()
    local rod = DetectRod()
    if not rod or not FishingRequest then
        return
    end
    if rod.Parent == localPlayer.Backpack then equipTool(rod); task.wait(0.4); return end
    local state = rod:GetAttribute("ServerState")
    if not fishingListenerInstalled and FishingRemote then
        fishingListenerInstalled = true
        FishingRemote.OnClientEvent:Connect(function(plr, action)
            if plr == localPlayer and action == "SpawnFishOnBob" and Settings["Auto Secret Quest"] then
                task.spawn(function()
                    task.wait(0.2)
                    pcall(function() FishingRequest:InvokeServer("Catching", true, {fastBite=true}) end)
                    task.wait(1.7)
                    pcall(function() FishingRequest:InvokeServer("Catch",1,1,1) end)
                    pcall(function() FishingRequest:InvokeServer("Catch",1,0,1) end)
                end)
            end
        end)
    end
    if not state or state == "ReeledIn" then
        pcall(function() FishingRequest:InvokeServer("StartCasting") end)
        task.wait(0.35)
        local water = HiddenEvent and HiddenEvent.fishWater or (hrp.Position + hrp.CFrame.LookVector * 60)
        pcall(function() FishingRequest:InvokeServer("CastLineAtLocation", water, 98, true) end)
    elseif state == "Biting" then
        pcall(function() FishingRequest:InvokeServer("Catching", true, {fastBite=true}) end)
    end
end

local ActionHandlers = setmetatable({}, {__mode="k"})

local function FindActionHandler(scriptName, constant)
    local c = localPlayer.Character
    local scriptObj = c and c:FindFirstChild(scriptName)
    if not scriptObj then
        return nil
    end
    if ActionHandlers[scriptObj] then
        return ActionHandlers[scriptObj]
    end
    for _,fn in ipairs(getgc(false)) do
        if type(fn)=="function" and islclosure(fn) then
            local ok, env = pcall(getfenv, fn)
            if ok and type(env)=="table" and rawget(env,"script")==scriptObj then
                local ok2, constants = pcall(debug.getconstants, fn)
                if ok2 then
                    for _,v in ipairs(constants) do
                        if v == constant then ActionHandlers[scriptObj]=fn; return fn end
                    end
                end
            end
        end
    end
end

local function PressGameAction(action, scriptName, constant)
    local fn = FindActionHandler(scriptName, constant)
    if not fn then
        return false
    end
    return pcall(fn, action, Enum.UserInputState.Begin, {UserInputState=Enum.UserInputState.Begin,
        UserInputType=Enum.UserInputType.Keyboard,
        KeyCode=Enum.KeyCode.Unknown
    })
end

local function HasBusoOn()
    local c=localPlayer.Character
    if not c then
        return false
    end
    return c:FindFirstChild("HasBuso") ~= nil or c:FindFirstChild("_BusoLayer1", true) ~= nil
end

local function ObservationOn()
    local blur = Lighting:FindFirstChild("Blur")
    return blur and blur.Enabled or false
end

local function TurnOnV3()
    local c=localPlayer.Character
    local transformed=c and c:FindFirstChild("RaceTransformed")
    if transformed and transformed.Value then
        return
    end
    local ce=ReplicatedStorage.Remotes:FindFirstChild("CommE")
    if ce then pcall(function() ce:FireServer("ActivateAbility") end) end
end

local function TurnOnV4()
    local c=localPlayer.Character
    local energy=c and c:FindFirstChild("RaceEnergy")
    local transformed=c and c:FindFirstChild("RaceTransformed")
    if not energy or energy.Value < 1 or not transformed or transformed.Value then
        return
    end
    local awakening=(c and c:FindFirstChild("Awakening")) or localPlayer.Backpack:FindFirstChild("Awakening")
    if awakening and awakening:FindFirstChild("RemoteFunction") then pcall(function() awakening.RemoteFunction:InvokeServer(true) end) end
end

localPlayer.Idled:Connect(function()
    if not Settings["Anti AFK"] then
        return
    end
    pcall(function()
        VirtualUser:CaptureController()
        VirtualUser:ClickButton2(Vector2.zero)
    end)
end)

    -- Secret quest task engine
HiddenEvent = {
        progress = {},
        checked = 0,
        current = nil,
        step = "Idle",
        handlers = {},
        skipped = {},
        lastNotify = {},
    }

    GetHiddenProgress = function(arg)
        local flag

        if arg then
            flag = arg
        else
            local checked = HiddenEvent.checked
            flag = os.clock() - checked > 15
        end

        if flag then
            HiddenEvent.checked = os.clock()

            local ok, result = pcall(function()
                return ReplicatedStorage.Modules.Net["RF/RequestBonusMomentReplication"]:InvokeServer({ Type = "GetMomentProgress" })
            end)

            if ok and type(result) == "table" and type(result.Data) == "table" then
                ReportHiddenDone(HiddenEvent.progress, result.Data)
                HiddenEvent.progress = result.Data
            end
        end

        return HiddenEvent.progress
    end

    ReportHiddenDone = function(arg, arg2)
        local done = 0

        for k, v6 in pairs(arg2) do
            if type(v6) == "table" and v6.Completed then
                done += 1
                local flag = type(arg) == "table" and arg[k]

                if type(flag) == "table" and not flag.Completed then
                    HiddenNotify((tostring(k):match("([^/]+)$") or tostring(k)) .. " completed", "done" .. tostring(k), "reward", { SubContent = done .. "/39 secret quests", Duration = 8 })
end
            end
        end

        HiddenEvent.done = done
    end

    HiddenNotify = function(arg, key, arg2, arg3)
        key = key or arg
        if os.clock() - (HiddenEvent.lastNotify[key] or 0) < 20 then
            return
        end
        HiddenEvent.lastNotify[key] = os.clock()
        local tbl9 = arg3 or {}
        tbl9.Key = key
        QuestNotify("Hidden Event", arg, arg2 or "info", tbl9)
    end

    SetHiddenStep = function(step)
        if step ~= HiddenEvent.step then
            local stepShape = tostring(step):gsub("%d+", "#")

            if stepShape ~= HiddenEvent.stepShape then
                HiddenEvent.stepShape = stepShape
                QuestLog("Hidden", step)
            end
        end

        HiddenEvent.step = step
    end

    HiddenModules = setmetatable({}, { __index = function(arg, arg2)
        local handlers = {
            Controller = function()
                return require(ReplicatedStorage.Controllers.BonusMomentsController)
            end,
            Guide = function()
                return require(ReplicatedStorage.BonusMomentsGuide)
            end,
            Map = function()
                return require(ReplicatedStorage.Definitions.Map)
            end,
            NpcList = function()
                return require(ReplicatedStorage.NPCManager.NPCList)
            end,
            Dialogues = function()
                return require(ReplicatedStorage.DialoguesList)
            end,
            RegisterAttack = function()
                return ReplicatedStorage.Modules.Net:WaitForChild("RE/RegisterAttack")
            end,
            RegisterHit = function()
                return require(ReplicatedStorage.Modules.Net):RemoteEvent("RegisterHit", true)
            end,
        }

        local v6 = handlers[arg2] and handlers[arg2]()
        rawset(arg, arg2, v6)
        return v6
    end })

    GetHiddenIsland = function(arg)
        HiddenEvent.islands = HiddenEvent.islands or {}

        if HiddenEvent.islands[arg] == nil then
            local v6 = HiddenModules.Map.findCurrentMap()
            local v7 = pairs
            local islands = v6 and v6.Islands or {}

            for _, island in v7(islands) do
                if island.Index.Key == arg then
                    HiddenEvent.islands[arg] = island
                end
            end
        end

        return HiddenEvent.islands[arg]
    end

    GetHiddenMoment = function(arg)
        return HiddenModules.Controller:GetLoadedMoments()[arg]
    end

    GetHiddenQuestDefinition = function(name)
        for _, quest in ipairs(HiddenQuests or {}) do
            if quest.Name == name then
                return quest
            end
        end
        return nil
    end

    IsHiddenTaskLockValid = function(progress)
        local name = HiddenEvent.taskLock
        if not name then
            return false
        end

        local quest = GetHiddenQuestDefinition(name)
        if not quest then
            HiddenEvent.taskLock = nil
            HiddenEvent.taskLockSince = nil
            return false
        end

        local key = "Sea1/" .. quest.Island .. "/" .. quest.Name
        if progress and progress[key] == true then
            HiddenEvent.taskLock = nil
            HiddenEvent.taskLockSince = nil
            return false
        end

        local moment = GetHiddenMoment(name)

        if moment and moment.Active ~= false then
            HiddenEvent.taskLockSince = HiddenEvent.taskLockSince or tick()
            return true
        end

        if tick() - (HiddenEvent.taskLockSince or tick()) <= 15 then
            return true
        end

        HiddenEvent.taskLock = nil
        HiddenEvent.taskLockSince = nil
        return false
    end

    LockHiddenTask = function(name)
        if not name then
            return
        end
        if HiddenEvent.taskLock ~= name then
            HiddenEvent.taskLock = name
            HiddenEvent.taskLockSince = tick()
            print("[SecretQuest][Priority] LOCK " .. tostring(name))
        end
    end

    UnlockHiddenTask = function(name, reason)
        if HiddenEvent.taskLock == name then
            print("[SecretQuest][Priority] UNLOCK " .. tostring(name) .. (reason and (" | " .. tostring(reason)) or ""))
            HiddenEvent.taskLock = nil
            HiddenEvent.taskLockSince = nil
        end
    end

    HiddenRelease = function()
        local anchored = HiddenEvent.anchored

        if anchored and anchored.Parent then
            anchored.Anchored = false
        end

        HiddenEvent.anchored = nil
    end

    HiddenMove = function(arg)
        HiddenRelease()

        if Settings["Auto Secret Quest"] then
            ToTarget(arg)
        end
    end

    HiddenGoTo = function(arg, arg2)
        if localPlayer:DistanceFromCharacter(arg) <= (arg2 or 8) then
            return true
        end
        HiddenMove(CFrame.new(arg))
        return false
    end

    HiddenGoToIsland = function(arg)
        local v6 = GetHiddenIsland(arg)
        if not v6 then
            return
        end
        SetHiddenStep("Travel to " .. arg)
        local position = v6.TeleportPoints[1].Position
        local v7 = nil

        for _, child in ipairs(workspace._WorldOrigin.Locations:GetChildren()) do
            if child.Name == v6.Reference.Location then
                local magnitude = (child.Position - v6.World.Position).Magnitude

                if not v7 or magnitude < v7 then
                    position = child.Position
                    v7 = magnitude
                end
            end
        end

        return HiddenGoTo(position + Vector3.new(0, 30, 0), 150)
    end

    HiddenHold = function(arg)
        local humanoidRootPart = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
        if not humanoidRootPart then
            return
        end

        if (humanoidRootPart.Position - arg.Position).Magnitude > 3 then
            HiddenMove(arg)
            return
        end

        if HiddenEvent.anchored ~= humanoidRootPart then
            humanoidRootPart.AssemblyLinearVelocity = Vector3.zero
            humanoidRootPart.Anchored = true
            HiddenEvent.anchored = humanoidRootPart
        end

        HiddenEvent.holdTime = tick()
        TweenHoldUntil = tick() + 1
    end

    SweepHiddenTrigger = function(arg, arg2, arg3)
        HiddenRelease()
        local character = localPlayer.Character
        local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
        character = character and character:FindFirstChildOfClass("Humanoid")
        if not humanoidRootPart or not character then
            return
        end
        HiddenEvent.walking = true
        local floatForce = humanoidRootPart:FindFirstChild("FloatForce")
        local maxForce = floatForce and floatForce.MaxForce

        if floatForce then
            floatForce.MaxForce = Vector3.zero
        end

        for k in pairs(NoclipChanged) do
            if k.Parent then
                k.CanCollide = true
            end
        end

        table.clear(NoclipChanged)
        humanoidRootPart.CFrame = CFrame.new(arg2)
        humanoidRootPart.AssemblyLinearVelocity = Vector3.zero
        task.wait(0.4)
        character:MoveTo(arg3)
        local now = tick()

        while true do
            task.wait(0.1)
            tbl3.LastCall = tick()
            TweenHoldUntil = tick() + 1
            if not ((humanoidRootPart.Position - arg3).Magnitude < 6 or tick() - now > 6 or not humanoidRootPart.Parent) then
                continue
            end
            break
        end

        if floatForce and floatForce.Parent then
            floatForce.MaxForce = maxForce
        end

        HiddenEvent.walking = false
    end

    HiddenDialoguePriority = {
        "not this time",
        "help hasan",
        "return the hat",
        "you're welcome",
        "hand over",
        "claim",
        "reward",
        "i'll get it",
        "accept",
        "let's go",
        "start",
        "yes",
        "sure",
        "okay",
        "go on",
        "continue",
        "so go get it back",
    }

    HiddenDialogueAvoid = {
        "walk away",
        "leave",
        "nevermind",
        "never mind",
        "not now",
        "maybe later",
        "no thanks",
        "no, ",
        "cancel",
        "skip",
        "bye",
        "goodbye",
        "forget it",
        "i'll pass",
        "decline",
        "quit",
        "exit",
        "stop",
    }

    PickHiddenDialogue = function(arg)
        local DialogueController = require(ReplicatedStorage.DialogueController)
        if not DialogueController.Active then
            return false
        end
        local ok, result = pcall(DialogueController.getActiveDialogue)
        ok = ok and result and result._pageStack and result._pageStack[#result._pageStack]
        if not ok then
            return false
        end
        local options2 = ok._options or {}
        if #options2 == 0 then
            pcall(DialogueController.advance)
            return false
        end
        local v6 = ipairs
        arg = arg or {}

        for _, v7 in v6(arg) do
            for _, v8 in ipairs(options2) do
                if string.find(string.lower(type(v8._text) == "table" and table.concat(v8._text, " ") or tostring(v8._text)), string.lower(v7), 1, true) then
                    pcall(DialogueController.select, v8)
                    return true
                end
            end
        end

        return false
    end

    AutoHiddenDialogue = function()
        if tick() < (HiddenEvent.talking or 0) then
            HiddenEvent.strayDialogue = nil
            return
        end

        if PickHiddenDialogue(HiddenDialoguePriority) then
            HiddenEvent.strayDialogue = nil
            return
        end
        local DialogueController = require(ReplicatedStorage.DialogueController)
        local ok, result = pcall(DialogueController.getActiveDialogue)
        local pageStack = DialogueController.Active and ok and result and result._pageStack and result._pageStack[#result._pageStack]

        if pageStack then
            pageStack = #(pageStack._options or {}) > 0
        end

        if pageStack then
            pageStack = tick() > (HiddenEvent.dialogueBusy or 0)
        end

        if pageStack then
            HiddenEvent.strayDialogue = HiddenEvent.strayDialogue or tick()
            local strayDialogue = HiddenEvent.strayDialogue

            if tick() - strayDialogue > 1.5 then
                HiddenEvent.strayDialogue = nil
                pcall(DialogueController.close)
            end
        else
            HiddenEvent.strayDialogue = nil
        end
    end

    HiddenDialogueLoop = function()
        while true do
            if Settings["Auto Secret Quest"] then
                pcall(AutoHiddenDialogue)
                task.wait(0.4)
            else
                task.wait(0.5)
            end
        end
    end

    HiddenMaterialMobs = {
        ["Yeti Fur"] = { mobs = { "Snow Bandit", "Snowman" }, center = Vector3.new(1350, 60, -1300) },
        Leather = { mobs = { "Brute", "Pirate" }, center = Vector3.new(-1436, 28, 4357) },
        ["Scrap Metal"] = { mobs = { "Brute", "Pirate" }, center = Vector3.new(-1436, 28, 4357) },
        ["Magma Ore"] = { mobs = { "Military Soldier", "Military Spy" }, center = Vector3.new(-5300, 20, 8500) },
        ["Angel Wings"] = { mobs = { "Shanda" }, center = Vector3.new(-7783, 5576, -519) },
        ["Fish Tail"] = { mobs = { "Fishman Warrior", "Fishman Commando" }, center = Vector3.new(61000, 23, 1300) },
    }

    CountHiddenMaterial = function(arg)
        local v6, v7, v8 = ipairs(GetInventoryItems() or {})
        local n = 0

        for _, v9 in v6, v7, v8 do
            if tostring(v9.Name) == arg then
                n = tonumber(v9.Count) or tonumber(v9.Amount) or 1
            end
        end

        return n
    end

    FarmHiddenMaterial = function(arg, arg2)
        local v6 = HiddenMaterialMobs[arg]
        if not v6 then
            return
        end
        arg2 = arg2 or 1
        local now = tick()
        local now2 = tick()
        local str2

        while true do

            local center = v6.center
            if arg == "Angel Wings" then
                pcall(function()
                    local spawnFolder = ReplicatedStorage:FindFirstChild("FortBuilderReplicatedSpawnPositionsFolder")
                    local marker = spawnFolder and spawnFolder:FindFirstChild("Shanda")
                    if marker then
                        center = marker:GetPivot().Position
                    end
                end)
            end
            local v7 = FindHiddenEnemy(v6.mobs, center, 1500)

            if not v7 then
                HiddenGoTo(center, 120)
                str2 = "Look for " .. v6.mobs[1] .. " to farm " .. arg
                task.wait(0.2)
            else
                str2 = "Farm " .. arg .. " from " .. v7.Name
                HiddenEvent.stallGrace = tick() + 20
                SizePart(v7)
                BringMob(v7)
                UsedualFlock()
                HiddenMove(GetHiddenFarmCFrame(v7))
                getgenv().ClickM1(v7, true)
                task.wait()
            end

            local flag

            if tick() - now2 > 4 then
                local now3 = tick()

                if not (arg2 <= CountHiddenMaterial(arg)) then
                    now2 = now3
                    flag = tick() - now > 45 or not Settings["Auto Secret Quest"]

                    if flag then
                        break
                    else
                        continue
                    end
                end
            else
                flag = tick() - now > 45 or not Settings["Auto Secret Quest"]

                if flag then
                    break
                else
                    continue
                end
            end

            break
        end

        return str2
    end

    FindHiddenWaterSpot = function()
        local humanoidRootPart = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
        if not humanoidRootPart then
            return
        end
        local GetWaterHeightAtLocation = require(ReplicatedStorage.Util.GetWaterHeightAtLocation)
        local raycastParams = RaycastParams.new()
        raycastParams.FilterType = Enum.RaycastFilterType.Exclude
        raycastParams.FilterDescendantsInstances = { localPlayer.Character, workspace.Characters, workspace.Enemies }

        local function fn(arg)
            local ok, result = pcall(GetWaterHeightAtLocation, arg)
            return ok and tonumber(result)
        end

        local function fn2(arg, arg2)
            local hit = workspace:Raycast(Vector3.new(arg.X, arg2 + 200, arg.Z), Vector3.new(0, -500, 0), raycastParams)
            return hit and hit.Position or nil
        end

        for i_ = 15, 400, 15 do
            for i_2 = 0, 11 do
                local v6 = math.rad(i_2 * 30)
                local sin = math.sin
                local vector = Vector3.new(math.cos(v6), 0, sin(v6))
                local n = humanoidRootPart.Position + vector * i_
                local v7 = fn(n)

                if v7 then
                    local v8 = fn2(n, v7)

                    if v8 and v8.Y >= v7 - 1 then
                        local n3 = n + vector * 14
                        local v9 = fn(n3)
                        local v10 = v9 and fn2(n3, v9)
                        if v9 and (not v10 or v10.Y < v9 - 2) then
                            return Vector3.new(v8.X, v8.Y + 3, v8.Z), Vector3.new(n3.X, v9, n3.Z)
                        end
                    end
                end
            end
        end
    end

    TalkFishermanDialogue = function(arg, arg2, arg3)
        local DialogueController = require(ReplicatedStorage.DialogueController)
        HiddenEvent.dialogueBusy = tick() + (arg3 or 20) + 4
        pcall(DialogueController.close)
        task.wait(0.4)
        local fisherman = HiddenModules.NpcList.List.Fisherman
        if not fisherman then
            return false
        end
        local ok, result = pcall(fisherman.DialogueCallback)
        if not ok or not result then
            return false
        end
        task.spawn(pcall, DialogueController.start, result)
        local now = tick()
        local n = 1

        while true do
            task.wait(0.4)
            local ok2, result2 = pcall(DialogueController.getActiveDialogue)
            local pageStack = ok2 and result2 and result2._pageStack and result2._pageStack[#result2._pageStack]

            if pageStack then
                local options2 = pageStack._options or {}

                if #options2 == 0 then
                    pcall(DialogueController.advance)
                else
                    local v6 = nil

                    for _, v7 in ipairs(options2) do
                        local v8 = string.lower(type(v7._text) == "table" and table.concat(v7._text, " ") or tostring(v7._text))
                        local v9 = ipairs
                        local tbl9 = arg or {}

                        for _, v10 in v9(tbl9) do
                            if not v6 and string.find(v8, string.lower(v10), 1, true) then
                                v6 = v7
                            end
                        end
                    end

                    pcall(DialogueController.select, v6 or options2[1])
                    n += 1
                end
            end

            local flag = arg2 and arg2() or n > 6

            if not flag then
                flag = tick() - now > (arg3 or 15)
            end

            if not flag then
                continue
            end
            break
        end

        task.wait(0.5)
        pcall(DialogueController.close)
        return arg2 and arg2() or true
    end

    GoToFisherman = function()
        local fisherman = workspace.NPCs:FindFirstChild("Fisherman")
        fisherman = fisherman and fisherman:GetPivot().Position or Vector3.new(1065, 6, -1083)
        if localPlayer:DistanceFromCharacter(fisherman) <= 12 then
            return true
        end

        if Settings["Auto Secret Quest"] then
            return HiddenSettle(fisherman + Vector3.new(0, 1.5, 4), 10)
        end
        ToTarget(CFrame.new(fisherman + Vector3.new(0, 1.5, 4)))
        return false
    end

    CountFishingBait = function(arg)
        local v6 = ipairs
        local tbl9 = GetInventoryItems() or {}

        for _, v7 in v6(tbl9) do
            if tostring(v7.Name) == arg then
                return tonumber(v7.Count) or tonumber(v7.Amount) or 1
            end
        end

        return 0
    end

    BuyHiddenFishingGear = function(arg)
        local selectBait = arg or Settings["Select Bait"] or "Basic Bait"
        if DetectRod() and CountFishingBait(selectBait) > 0 then
            return true
        end

        if not GoToFisherman() then
            return false
        end

        if tick() - (HiddenEvent.rodAsked or 0) < 20 then
            return DetectRod() ~= nil
        end
        HiddenEvent.rodAsked = tick()

        if not DetectRod() then
            TalkFishermanDialogue({ "Thanks" }, function()
                return DetectRod() ~= nil
            end, 15)
        end

        if DetectRod() and CountFishingBait(selectBait) <= 0 then
            local v6 = CountFishingBait(selectBait)

            TalkFishermanDialogue({ "Bait", selectBait, "Craft", "Buy", "Confirm", "Yes" }, function()
                return CountFishingBait(selectBait) > v6
            end, 20)
        end

        return DetectRod() ~= nil
    end

    RunHiddenFishing = function()
        if not DetectRod() then
            if not BuyHiddenFishingGear() then
                HiddenNotify("Getting a Fishing Rod from the Fisherman for Chef's Kiss", "chefrod", "start")
                return "Get a Fishing Rod from the Fisherman"
            end
            DetectRod()
        end

        local selectBait = Settings["Select Bait"] or "Basic Bait"
        local fishingData = localPlayer.Data:FindFirstChild("FishingData")
        fishingData = fishingData and fishingData:GetAttribute("SelectedBait")

        if not fishingData or fishingData == "None" then
            if CountFishingBait(selectBait) > 0 then
                CommF:InvokeServer("LoadItem", selectBait, { "Usables" })
                task.wait(0.5)
            elseif not BuyHiddenFishingGear(selectBait) then
                return "Buy fishing bait from the Fisherman"
            end
        end

        local fishSpot = HiddenEvent.fishSpot

        if fishSpot then
            fishSpot = tick() - (HiddenEvent.fishSpotAt or 0) > 120
        end

        if fishSpot then
            HiddenEvent.fishSpot = nil
        end

        if not HiddenEvent.fishSpot then
            local v6 = HiddenEvent
            local v7 = HiddenEvent
            local v8, v9 = FindHiddenWaterSpot()
            v6.fishSpot = v8
            v7.fishWater = v9
            HiddenEvent.fishSpotAt = tick()
        end

        local fishSpot2 = HiddenEvent.fishSpot
        if not fishSpot2 then
            return "Looking for a shore to fish from"
        end

        if localPlayer:DistanceFromCharacter(fishSpot2) > 10 then
            HiddenMove(CFrame.new(fishSpot2, HiddenEvent.fishWater or fishSpot2 + Vector3.new(0, 0, 5)))
            return "Go to the shore to fish"
        end
        HiddenHold(CFrame.new(fishSpot2, HiddenEvent.fishWater or fishSpot2 + Vector3.new(0, 0, 5)))
        pcall(RunFishingCycle)
        task.wait(0.4)
        return "Fishing at the shore for Chef's Kiss"
    end

    GetHiddenFishCount = function()
        local tbl9 = {}

        for _, child in ipairs(ReplicatedStorage.FishReplicated.FishData:GetChildren()) do
            tbl9[child.Name] = true
        end

        local v6, v7, v8 = ipairs(GetInventoryItems() or {})
        local n = 0

        for _, v9 in v6, v7, v8 do
            if tbl9[tostring(v9.Name)] then
                n += tonumber(v9.Count) or 1
            end
        end

        return n
    end

    PrepareHiddenChef = function(arg)
        if arg["Sea1/Pirate Village/Chef's Kiss"] == true then
            return
        end

        if CountHiddenMaterial("Yeti Fur") < 1 then
            HiddenEvent.current = "Chef's Kiss"
            HiddenEvent.prepUntil = tick() + 60
            SetHiddenStep(FarmHiddenMaterial("Yeti Fur", 1) or "Farm Yeti Fur for Chef's Kiss")
            return true
        end

        if GetHiddenFishCount() < 1 then
            HiddenEvent.current = "Chef's Kiss"
            HiddenEvent.prepUntil = tick() + 60
            SetHiddenStep(RunHiddenFishing() or "Fishing for Chef's Kiss")
            return true
        end

        HiddenEvent.prepUntil = nil
    end

    GatherChefIngredients = function()
        local text = HiddenEvent.chefMissing and HiddenEvent.chefMissing.text or ""
        local v6 = string.lower(text)

        for k in pairs(HiddenMaterialMobs) do
            if string.find(text, k, 1, true) and CountHiddenMaterial(k) < 1 then
                local v7 = FarmHiddenMaterial(k)
                if v7 then
                    return v7
                end
            end
        end

        local flag = string.find(v6, "fish", 1, true) ~= nil

        if not flag then
            for _, child in ipairs(ReplicatedStorage.FishReplicated.FishData:GetChildren()) do
                if string.find(text, child.Name, 1, true) then
                    flag = true
                    break
                end
            end
        end

        if flag then
            local v7 = RunHiddenFishing()
            if v7 then
                return v7
            end
        end

        if string.find(v6, "material", 1, true) or string.find(v6, "ingredient", 1, true) then
            for k in pairs(HiddenMaterialMobs) do
                if CountHiddenMaterial(k) > 0 then
                    return
                end
            end

            local v7 = FarmHiddenMaterial("Yeti Fur", 1)
            if v7 then
                return v7
            end
        end
    end

    ResetHiddenMomentFlag = function(arg, arg2, arg3)
        for _, v6 in pairs(getgc()) do
            if type(v6) == "function" and islclosure(v6) and debug.info(v6, "n") == arg2 and string.find(tostring(debug.info(v6, "s")), arg, 1, true) then
                local ok, result = pcall(debug.getupvalues, v6)

                if ok and type(result[arg3]) == "boolean" then
                    pcall(debug.setupvalue, v6, arg3, false)
                end
            end
        end
    end

    TalkHiddenQuestNpc = function(arg, arg2)
        pcall(function()
            local v6 = HiddenModules.NpcList.List[arg].DialogueCallback()

            if type(v6) == "table" and type(v6.Get) == "function" then
                v6:Get()
            end
        end)

        task.wait(0.6)
        local v6 = GetHiddenDialogueKey(arg)

        if v6 then
            pcall(HiddenModules.Guide.interactQuestGiver, v6)
        end

        return RunHiddenDialogue(arg2, 10)
    end

    RunHiddenDialogue = function(arg, arg2)
        local DialogueController = require(ReplicatedStorage.DialogueController)
        local now = tick()
        HiddenEvent.dialogueBusy = tick() + (arg2 or 12) + 2
        local flag = false

        while true do
            task.wait(0.3)
            HiddenEvent.stallGrace = tick() + 20

            if PickHiddenDialogue(arg) then
                flag = true
            end

            local flag2 = flag and not DialogueController.Active

            if not flag2 then
                flag2 = tick() - now > (arg2 or 12)
            end

            if not flag2 then
                continue
            end
            break
        end

        if flag and DialogueController.Active then
            task.wait(1)
            pcall(DialogueController.close)
        end

        return flag
    end

    HiddenSettle = function(arg, arg2)
        if not HiddenGoTo(arg, arg2) then
            HiddenEvent.arrived = nil
            return false
        end
        HiddenHold(CFrame.new(arg))
        HiddenEvent.arrived = HiddenEvent.arrived or tick()

        if not game:GetService("CollectionService"):HasTag(localPlayer, "Teleporting") then
            HiddenEvent.teleportTag = nil
        else
            HiddenEvent.teleportTag = HiddenEvent.teleportTag or tick()
        end

        local arrived = HiddenEvent.arrived
        local flag = tick() - arrived > 1.5

        if flag then
            flag = not HiddenEvent.teleportTag

            if not flag then
                local teleportTag = HiddenEvent.teleportTag
                flag = tick() - teleportTag > 6
            end
        end

        return flag
    end

    ListenHiddenMoment = function(arg, arg2)
        return ReplicatedStorage.Remotes.BonusMomentsRemoteEvent.OnClientEvent:Connect(function(arg3, arg4, ...)
            if arg3 == arg then
                arg2(arg4, ...)
            end
        end)
    end

    HitHiddenPart = function(arg)
        if localPlayer:DistanceFromCharacter(arg.Position) > 12 then
            HiddenMove(arg.CFrame * CFrame.new(0, 0, 6))
            return
        end
        HiddenHold(localPlayer.Character.HumanoidRootPart.CFrame)
        EquipHiddenWeapon("Melee")

        if os.clock() - (HiddenEvent.lastHit or 0) >= 0.4 then
            HiddenEvent.lastHit = os.clock()
            HiddenModules.RegisterAttack:FireServer(0.3)
            HiddenModules.RegisterHit:FireServer(arg)
        end
    end

    IsHiddenEnemyMine = function(arg)
        local attribute = arg:GetAttribute("LocalEnemy")
        if attribute and attribute ~= localPlayer.Name then
            return false
        end
        local num = tonumber(arg:GetAttribute("BossEngagedWith"))
        if num and num ~= localPlayer.UserId and not arg:GetAttribute("BossIndicatorAwakened") then
            return false
        end
        return true
    end

    IsHiddenTarget = function(arg)
        local humanoid = arg and arg.Parent and arg:FindFirstChildWhichIsA("Humanoid")
        return humanoid ~= nil and humanoid.Health > 0 and arg:FindFirstChild("HumanoidRootPart") ~= nil and IsHiddenEnemyMine(arg)
    end

    FindHiddenEnemyNear = function(arg, arg2)
        local huge = math.huge
        local v6 = nil

        for _, child in ipairs(workspace.Enemies:GetChildren()) do
            if IsHiddenTarget(child) and (child:GetPivot().Position - arg).Magnitude <= arg2 then
                local v7 = localPlayer:DistanceFromCharacter(child:GetPivot().Position)

                if v7 < huge then
                    huge = v7
                    v6 = child
                end
            end
        end

        return v6
    end

    FindHiddenEnemy = function(arg, arg2, arg3)
        local huge = math.huge
        local v6 = nil

        for _, child in ipairs(workspace.Enemies:GetChildren()) do
            if table.find(arg, child.Name) and IsHiddenTarget(child) and (child:GetPivot().Position - arg2).Magnitude <= arg3 then
                local v7 = localPlayer:DistanceFromCharacter(child:GetPivot().Position)

                if v7 < huge then
                    huge = v7
                    v6 = child
                end
            end
        end

        return v6
    end

    HiddenDodge = { untilTime = 0, target = nil, animations = {}, connection = nil, watching = false }
    IsHiddenDodging = function()return HiddenDodge.target~=nil and tick()<HiddenDodge.untilTime;end
    TriggerHiddenDodge = function(c)if HiddenDodge.target then HiddenDodge.untilTime=math.max(HiddenDodge.untilTime,tick()+math.clamp(c,0.3,8));end;end

    IsHiddenBoss = function(arg)
        if arg:GetAttribute("BossIndicatorAwakened") then
            return true
        end
        local v6 = ipairs
        local tbl9 = HiddenQuests or {}

        for _, v7 in v6(tbl9) do
            if v7.BossNames and table.find(v7.BossNames, arg.Name) then
                return true
            end
        end

        return false
    end

    OnHiddenEnemyAnimation = function(track)
        if track.Looped then
            return
        end

        local animationId = track.Animation and track.Animation.AnimationId or ""
        local now = tick()
        local record = HiddenDodge.animations[animationId]

        if not record or now - record.since > 20 then
            record = {count = 0, since = now}
            HiddenDodge.animations[animationId] = record
        end

        record.count += 1
        if record.count > 4 then
            return
        end

        task.wait(0.05)
        if track.IsPlaying and track.Length >= 0.9 then
            TriggerHiddenDodge(track.Length / math.max(track.Speed, 0.1) + 0.3)
        end
    end

    OnHiddenEnemySkill = function(object)
        if not HiddenDodge.target then
            return
        end
        if not object:IsA("BodyGyro") and not object:IsA("BodyPosition")
            and not string.find(object.Name, "KiBlast", 1, true) then
            return
        end

        local model = object.Parent
        while model and model.Parent ~= workspace.Enemies do
            model = model.Parent
        end

        local root = model and model:FindFirstChild("HumanoidRootPart")
        if not root then
            return
        end
        if model ~= HiddenDodge.target and localPlayer:DistanceFromCharacter(root.Position) > 70 then
            return
        end

        local startedAt = tick()
        TriggerHiddenDodge(1)
        while object.Parent and HiddenDodge.target and tick() - startedAt < 8 do
            TriggerHiddenDodge(0.5)
            task.wait(0.2)
        end
    end

    WatchHiddenEnemy = function(target)
        if HiddenDodge.target == target then
            return
        end
        StopHiddenDodge()
        HiddenDodge.target = target
        local humanoid = target:FindFirstChildOfClass("Humanoid")

        if humanoid then
            humanoid = humanoid:FindFirstChildOfClass("Animator") or humanoid
        end

        if humanoid then
            HiddenDodge.connection = humanoid.AnimationPlayed:Connect(OnHiddenEnemyAnimation)
        end

        if not HiddenDodge.watching then
            HiddenDodge.watching = true
            workspace.Enemies.DescendantAdded:Connect(OnHiddenEnemySkill)
        end
    end

    StopHiddenDodge = function()
        if HiddenDodge.connection then
            HiddenDodge.connection:Disconnect()
            HiddenDodge.connection = nil
        end

        table.clear(HiddenDodge.animations)
        HiddenDodge.target = nil
        HiddenDodge.untilTime = 0
    end
GetHiddenFarmCFrame = function(character)
    local root = character.HumanoidRootPart
    local useFruit = Settings["Select Weapon"] == "Blox Fruit"
    local height = HiddenEvent.farmHeight or (useFruit and (getgenv().YPosFruit or 20) or 20)
    local verticalOffset = height

    if IsHiddenDodging() then
        verticalOffset = verticalOffset + (IsHiddenBoss(character) and 40 or 25)
    end

    local horizontalOffset = useFruit and -7 or 7
    return root.CFrame * CFrame.new(horizontalOffset, verticalOffset, 0)
end

    KillHiddenEnemy = function(fighting)
        local now = tick()
        local v6 = IsHiddenBoss(fighting)
        local n = v6 and 180 or 45
        HiddenEvent.fighting = fighting
        WatchHiddenEnemy(fighting)

        while true do
            task.wait()

            if not fighting:FindFirstChild("HumanoidRootPart") then
                break
            else
                SizePart(fighting)

                if not v6 then
                    BringMob(fighting)
                end

                UsedualFlock()
                local humanoidRootPart = fighting:FindFirstChild("HumanoidRootPart")

                if humanoidRootPart then
                    local cFrame = humanoidRootPart.CFrame
                    getgenv().AimPos = cFrame
                end

                HiddenMove(GetHiddenFarmCFrame(fighting))
                getgenv().ClickM1(fighting, true)
                local manualNoLongerAllowsCurrent = HiddenEvent.manualAllowedTasks ~= nil
                    and not HiddenEvent.manualAllowedTasks[HiddenEvent.current]
                if not (not IsHiddenTarget(fighting) or not Settings["Auto Secret Quest"] or manualNoLongerAllowsCurrent or tick() - now > n) then
                    continue
                end
                break
            end
        end

        HiddenEvent.fighting = nil
        StopHiddenDodge()
    end

    GetHiddenDialogueKey = function(arg)
        local v6 = HiddenModules.NpcList.List[arg]
        local tbl9 = {}
        local fn = nil

        fn = function(arg2, arg3)
            if type(arg2) ~= "function" or tbl9[arg2] or arg3 > 3 then
                return nil
            end
            tbl9[arg2] = true
            local ok, result = pcall(debug.getconstants, arg2)
            local v7 = ipairs
            local tbl10 = ok and result or {}

            for _, v8 in v7(tbl10) do
                if type(v8) == "string" and rawget(HiddenModules.Dialogues, v8) ~= nil then
                    return v8
                end
            end

            local ok2, result2 = pcall(debug.getupvalues, arg2)
            local v8 = pairs
            result2 = ok2 and result2 or {}

            for _, v9 in v8(result2) do
                local flag = fn(v9, arg3 + 1) or type(v9) == "table" and fn(rawget(v9, "original"), arg3 + 1)
                if flag then
                    return flag
                end
            end
        end

        return fn(v6 and v6.DialogueCallback, 0)
    end

    FindHiddenNpc = function(arg, arg2)
        for _, v6 in ipairs({ workspace.NPCs, ReplicatedStorage.NPCs }) do
            for _, child in ipairs(v6:GetChildren()) do
                if child:IsA("Model") and (child:GetPivot().Position - arg).Magnitude <= arg2 then
                    return child
                end
            end
        end
    end

    ClaimHiddenReward = function()
        local v6 = HiddenModules.Guide.getRewardTracker()
        local target = v6 and v6.Options and v6.Options.Target
        HiddenEvent.rewardSeen = HiddenEvent.rewardSeen or {}

        if typeof(target) == "Vector3" then
            HiddenEvent.rewardSeen[tostring(target)] = { position = target, time = tick() }
        end

        local rewardLock = HiddenEvent.rewardLock
        local v7 = rewardLock and HiddenEvent.rewardSeen[tostring(rewardLock)]
        local flag = not v7
        local flag2

        if flag then
            flag2 = flag
        else
            local time_ = v7.time
            flag2 = tick() - time_ > 8
        end

        if not flag2 then
            flag2 = tick() < (HiddenEvent.skipped["Reward:" .. tostring(rewardLock)] or 0)
        end

        if flag2 then
            local v8 = nil
            rewardLock = nil

            for k, v9 in pairs(HiddenEvent.rewardSeen) do
                local v10 = localPlayer:DistanceFromCharacter(v9.position)
                local time_ = v9.time
                local flag3 = tick() - time_ <= 8

                if flag3 then
                    flag3 = tick() >= (HiddenEvent.skipped["Reward:" .. k] or 0)
                end

                if flag3 and (not v8 or v10 < v8) then
                    rewardLock = v9.position
                    v8 = v10
                end
            end

            HiddenEvent.rewardLock = rewardLock
        end

        if typeof(rewardLock) ~= "Vector3" then
            return false
        end
        local reward = tostring(rewardLock)
        local v8 = FindHiddenNpc(rewardLock, 15)
        HiddenEvent.current = "Claim Reward"
        SetHiddenStep("Talk to " .. (v8 and v8.Name or "the quest giver") .. " for reward")
        if not v8 then
            HiddenGoTo(rewardLock + Vector3.new(0, 5, 0), 20)
            return true
        end

        if HiddenSettle(rewardLock + Vector3.new(0, 1.5, 4), 10) then
            HiddenEvent.dialogueBusy = tick() + 12

            pcall(function()
                local v9 = HiddenModules.NpcList.List[v8.Name].DialogueCallback()

                if type(v9) == "table" and type(v9.Get) == "function" then
                    v9:Get()
                end
            end)

            task.wait(1)
            local v9 = HiddenModules.Guide.getRewardTracker()
            local v10 = GetHiddenDialogueKey(v8.Name)

            if v10 and v9 and v9.Options and v9.Options.Target == rewardLock then
                HiddenModules.Guide.interactQuestGiver(v10)
            end

            HiddenEvent.checked = 0
            HiddenEvent.rewardSeen[tostring(rewardLock)] = nil
            HiddenEvent.rewardLock = nil
            local flag3 = false

            for i_ = 1, 8 do
                task.wait(0.5)
                local v11 = HiddenModules.Guide.getRewardTracker()
                flag3 = flag3 or v11 and v11.Options and v11.Options.Target == rewardLock
            end

            if flag3 then
                HiddenEvent.skipped["Reward:" .. reward] = tick() + 300
                HiddenNotify("Could not claim the reward from " .. v8.Name .. ", retry later", nil, "warning")
            else
                HiddenNotify("Claimed reward from " .. v8.Name, nil, "reward")
            end
        end

        return true
    end

    EquipHiddenWeapon = function(arg, allowAutoBuy)
        local character = localPlayer.Character
        local v6 = NameWeapon(arg, true)

        if arg == "Blox Fruit" then

            if not v6 then
                if os.clock() - (HiddenEvent.fruitEquipAttempt or 0) >= 0.75 then
                    HiddenEvent.fruitEquipAttempt = os.clock()
                    local resolvedTool = nil
                    pcall(function()
                        local methods = FunctionsHandler and FunctionsHandler.LocalPlayerController and FunctionsHandler.LocalPlayerController.Methods
                        if methods and methods.EquipTool then
                            resolvedTool = methods.EquipTool:Call("Blox Fruit")
                        end
                    end)
                    if typeof(resolvedTool) == "Instance" and resolvedTool:IsA("Tool") then
                        v6 = resolvedTool
                    end
                end
                if not v6 then
                    task.wait(0.12)
                    v6 = NameWeapon(arg, true)
                end
            end
            local deadline = os.clock() + 0.45
            while not v6 and os.clock() < deadline do
                task.wait(0.08)
                v6 = NameWeapon(arg, true)
            end
        else
            local flag = not v6 and os.clock() - (HiddenEvent.loadedWeapon or 0) > 5
            if flag then
                HiddenEvent.loadedWeapon = os.clock()
                for _, v7 in ipairs(GetInventoryItems()) do
                    if v7.Type == arg then
                        CommF:InvokeServer("LoadItem", v7.Name)
                        task.wait(0.5)
                        v6 = NameWeapon(arg, true)
                        break
                    end
                end
            end
        end

        local flag2 = not v6 and arg == "Gun" and allowAutoBuy ~= false

        if flag2 then
            flag2 = os.clock() - (HiddenEvent.boughtGun or 0) > 30
        end

        if flag2 then
            HiddenEvent.boughtGun = os.clock()
            QuestNotify("Hidden Event", "No gun in backpack or inventory, buying a Slingshot for the quest", "info", { Key = "hiddenbuygun" })

            pcall(function()
                CommF:InvokeServer("BuyItem", "Slingshot")
            end)

            task.wait(1)

            for _, v7 in ipairs(GetInventoryItems()) do
                if v7.Type == "Gun" then
                    CommF:InvokeServer("LoadItem", v7.Name)
                    task.wait(0.5)
                    break
                end
            end

            v6 = NameWeapon(arg, true)
        end

        if v6 and v6.Parent ~= character then
            local humanoid = character and character:FindFirstChildOfClass("Humanoid")
            if humanoid then pcall(function() humanoid:EquipTool(v6) end) end
        end

        return v6
    end

    GetHiddenState = function(arg, arg2)
        HiddenEvent.states = HiddenEvent.states or {}
        local tbl9 = HiddenEvent.states[arg]

        if not tbl9 then
            tbl9 = {}
            HiddenEvent.states[arg] = tbl9

            ListenHiddenMoment(arg, function(arg3, ...)
                local v6 = tbl9
                local v7 = table.pack(...)
                local v8 = arg2
                v7.n = 3 + v7.n - 1
                table.move(v7, 1, v7.n, 3, v7)
                v7[1] = v6
                v7[2] = arg3
                v8(table.unpack(v7, 1, v7.n))
            end)
        end

        return tbl9
    end

    FindTaggedPartNear = function(arg, arg2)
        for _, v6 in ipairs(game:GetService("CollectionService"):GetTagged("M1HitRegistry")) do
            if (v6.Position - arg).Magnitude <= arg2 then
                return v6
            end
        end
    end

    GetPrisonLocation = function(arg)
        local bonusMomentLocations = workspace.Map.Prison:FindFirstChild("BonusMoment_Locations", true)
        bonusMomentLocations = bonusMomentLocations and bonusMomentLocations:FindFirstChild(arg, true)
        return bonusMomentLocations and bonusMomentLocations:GetPivot().Position
    end

    FindHiddenEnemyMatch = function(arg, arg2, arg3)
        local huge = math.huge
        local v6 = nil

        for _, child in ipairs(workspace.Enemies:GetChildren()) do
            if IsHiddenTarget(child) and (child:GetPivot().Position - arg2).Magnitude <= arg3 then
                for _, v7 in ipairs(arg) do
                    if string.find(child.Name, v7, 1, true) then
                        local v8 = localPlayer:DistanceFromCharacter(child:GetPivot().Position)

                        if v8 < huge then
                            huge = v8
                            v6 = child
                        end

                        break
                    end
                end
            end
        end

        return v6
    end

    FindHiddenPromptNear = function(arg, arg2, arg3)
        local v6, v7, v8 = ipairs(arg)
        local v9 = nil
        local v10 = nil

        for _, v11 in v6, v7, v8 do
            for _, descendant in ipairs(HiddenGetDescendantsCached(v11)) do
                if descendant:IsA("ProximityPrompt") and descendant.Enabled then
                    local parent = descendant.Parent
                    local worldPosition = parent:IsA("Attachment") and parent.WorldPosition or parent:IsA("BasePart") and parent.Position or parent:IsA("Model") and parent:GetPivot().Position
                    local magnitude = worldPosition and (worldPosition - arg2).Magnitude

                    if magnitude and magnitude <= arg3 and (not v9 or magnitude < v9) then
                        v9 = magnitude
                        v10 = descendant
                    end
                end
            end
        end

        return v10
    end

    HoldHiddenPrompt = function(arg)
        if not pcall(function()
            arg:InputHoldBegin()
            task.wait(arg.HoldDuration + 0.35)
            arg:InputHoldEnd()
        end) and fireproximityprompt then
            pcall(fireproximityprompt, arg, arg.HoldDuration + 0.35)
        end
    end

    FindTaggedPartIn = function(arg)
        if not arg then
            return nil
        end
        local v6 = nil
        local v7 = nil

        for _, v8 in ipairs(game:GetService("CollectionService"):GetTagged("M1HitRegistry")) do
            if v8:IsDescendantOf(arg) then
                local v9 = localPlayer:DistanceFromCharacter(v8.Position)

                if not v6 or v9 < v6 then
                    v6 = v9
                    v7 = v8
                end
            end
        end

        return v7
    end

    GetNpcPosition = function(arg)
        local v6 = workspace.NPCs:FindFirstChild(arg) or ReplicatedStorage.NPCs:FindFirstChild(arg)
        if v6 then
            return v6:GetPivot().Position
        end
        local v7 = require(ReplicatedStorage.NPCManager).getNPCsByName(arg)[1]
        local instance = v7 and v7._modelState and v7._modelState._instance
        return instance and instance:GetPivot().Position
    end

    HoistHiddenFlag = function(arg, arg2)
        local humanoidRootPart = localPlayer.Character.HumanoidRootPart
        local tbl9 = {}
        local flag = false

        local v6 = ListenHiddenMoment("Fortress Flagpole", function(arg3, arg4, arg5, arg6)
            if arg3 == "Shell" and typeof(arg4) == "Vector3" then
                table.insert(tbl9, { position = arg4, time = tick() + (arg5 or 1.4), radius = arg6 or 9 })
            elseif arg3 == "Completed" then
                flag = true
            end
        end)

        arg:FireServer("Hoist")
        local now = tick()
        local v7 = arg2

        while Settings["Auto Secret Quest"] and not flag and tick() - now < 100 and humanoidRootPart.Parent do
            task.wait(0.05)
            local flag2 = false

            for _, v8 in ipairs(tbl9) do
                local vector = Vector3.new(v7.X - v8.position.X, 0, v7.Z - v8.position.Z)

                if not flag2 then
                    local n = v8.time + 0.5
                    flag2 = tick() < n and vector.Magnitude < v8.radius + 4
                end
            end

            if flag2 then
                local v8 = nil

                for i_ = 0, 330, 30 do
                    for _, v9 in ipairs({ 2, 7, 12, 15 }) do
                        local n = arg2 + Vector3.new(math.cos(math.rad(i_)) * v9, 0, math.sin(math.rad(i_)) * v9)
                        local v10, v11, v12 = ipairs(tbl9)
                        local huge = math.huge

                        for _, v13 in v10, v11, v12 do
                            local n3 = v13.time + 0.5

                            if tick() < n3 then
                                local radius = v13.radius
                                huge = math.min(huge, Vector3.new(n.X - v13.position.X, 0, n.Z - v13.position.Z).Magnitude - radius)
                            end
                        end

                        if not v8 or huge > v8 then
                            v8 = huge
                            v7 = n
                        end
                    end
                end
            end

            if (humanoidRootPart.Position - v7).Magnitude > 1.5 then
                humanoidRootPart.CFrame = CFrame.new(v7)
            end

            humanoidRootPart.AssemblyLinearVelocity = Vector3.zero

            for i_ = #tbl9, 1, -1 do
                if tbl9[i_].time + 1.5 < tick() then
                    table.remove(tbl9, i_)
                end
            end
        end

        v6:Disconnect()
        HiddenEvent.checked = 0
    end

    TalkHiddenNpc = function(arg, arg2)
        local DialogueController = require(ReplicatedStorage.DialogueController)
        HiddenEvent.talking = tick() + 25

        local function fn()
            local v6 = DialogueController.getActiveDialogue()
            return v6 and v6._pageStack[#v6._pageStack]
        end

        pcall(DialogueController.close)
        task.wait(0.3)
        task.spawn(pcall, DialogueController.start, HiddenModules.NpcList.List[arg].DialogueCallback())
        local now = tick()
        local n = 0

        while true do
            if tick() - now < 20 and n < #arg2 then
                task.wait(0.4)
                local v6 = fn()

                if v6 then
                    local options2 = v6._options or {}

                    if #options2 == 0 then
                        pcall(DialogueController.advance)
                        continue
                    else
                        local v7 = nil

                        for _, v8 in ipairs(options2) do
                            if table.concat(v8._text or {}, " ") == arg2[n + 1] then
                                v7 = v8
                            end
                        end

                        if v7 then
                            n += 1
                            DialogueController.select(v7)
                            task.wait(1)
                            continue
                        end
                    end
                else
                    continue
                end
            end

            break
        end

        task.wait(1)
        pcall(DialogueController.close)
        return n == #arg2
    end

    RunHiddenTempleIntel = function(arg)
        local v6 = GetHiddenState("Temple Intel", function(arg2, arg3, arg4, arg5)
            if arg3 == "Reveal" then
                arg2.revealed = tick()
                arg2.solved = arg5 == true
            elseif arg3 == "Storm" then
                arg2.storm = arg4 == true
            elseif arg3 == "Clear" or arg3 == "Dropped" then
                arg2.storm = false
                arg2.solved = false
                arg2.carrying = false
            end
        end)

        if not rawget(arg, "HiddenGuard") then
            local fireServer = arg.FireServer
            arg.HiddenGuard = true

            arg.FireServer = function(arg2, arg3, ...)
                if arg3 == "Struck" then
                    return
                end
                local v7 = table.pack(...)
                local v8 = fireServer
                v7.n = 3 + v7.n - 1
                table.move(v7, 1, v7.n, 3, v7)
                v7[1] = arg2
                v7[2] = arg3
                return v8(table.unpack(v7, 1, v7.n))
            end
        end

        if v6.carrying or v6.storm then
            local v7 = GetNpcPosition("Sky Quest Giver 2")

            if v7 and HiddenSettle(v7 + Vector3.new(0, 1.5, 4), 10) then
                TalkHiddenNpc("Sky Quest Giver 2", { "The old temple", "Hand over the Intel" })
                HiddenEvent.checked = 0
                v6.carrying = false
            end

            return "Bring the Intel back to Sky Quest Giver 2"
        end

        local flag = not v6.revealed

        if not flag then
            local revealed = v6.revealed
            flag = tick() - revealed > 6
        end

        if flag then
            if HiddenSettle(Vector3.new(-7389.5, 5599, 339) + Vector3.new(0, 6, 0), 10) then
                local arrived = HiddenEvent.arrived

                if tick() - arrived > 9 then
                    HiddenEvent.arrived = nil
                    local v7 = GetNpcPosition("Sky Quest Giver 2")
                    local now = tick()

                    while Settings["Auto Secret Quest"] and tick() - now < 60 do
                        task.wait(0.3)
                        if v7 and HiddenSettle(v7 + Vector3.new(0, 1.5, 4), 10) then
                            TalkHiddenNpc("Sky Quest Giver 2", { "The old temple", "I'll get it" })
                            return "Accept The old temple quest"
                        end
                    end

                    return "Accept The old temple quest"
                end
            end

            return "Enter the old temple"
        end

        if not HiddenSettle(Vector3.new(-7389.5, 5599, 339) + Vector3.new(0, 6, 0), 10) then
            HiddenEvent.stallGrace = tick() + 5
            return "Go back into the old temple"
        end

        if not v6.solved then
            arg:FireServer("Solved")
            task.wait(2)
            return "Turn the coils"
        end

        if arg:InvokeServer("TakeIntel") == true then
            v6.carrying = true
            HiddenNotify("Took the Intel, running back", nil, "found")
        end

        return "Take the Intel"
    end

    RunHiddenLookout = function(arg)
        local response = arg:InvokeServer("StartAttempt")
        if type(response) ~= "table" or type(response.Token) ~= "string" or type(response.Manifest) ~= "table" then
            return "Captain is not ready for lookout duty", true
        end
        local response2

        while Settings["Auto Secret Quest"] do
            local str2 = "/4: watching " .. #response.Manifest .. " ships"
            SetHiddenStep("Lookout round " .. tostring(response.Round) .. str2)
            local now = tick()

            while true do
                response2 = arg:InvokeServer("ObservationFinished", response.Token)
                local v6 = nil

                if type(response2) ~= "table" then
                    response2 = v6
                    break
                else
                    if response2.Ready == false then
                        task.wait(math.clamp(tonumber(response2.RetryAfter) or 1, 0.2, 5))
                        response2 = nil
                        if not (tick() - now > 120) then
                            continue
                        end
                    end

                    break
                end
            end

            if not response2 then
                arg:InvokeServer("AbortAttempt", response.Token)
                return "Lookout observation failed, retrying", true
            end
            local n = 0

            for _, v6 in ipairs(response.Manifest) do
                if v6.Boat == response2.TargetBoat and v6.FlagColor == response2.TargetFlagColor then
                    n += 1
                end
            end

            local response3 = arg:InvokeServer("SubmitAnswer", response.Token, n)
            if type(response3) ~= "table" then
                return "Lookout answer was rejected", true
            end

            if response3.Correct ~= true then
                if type(response3.FinaleToken) == "string" then
                    arg:InvokeServer("FinishFinale", response3.FinaleToken)
                end

                HiddenNotify("Lookout miscounted (" .. n .. " " .. tostring(response2.TargetFlagColor) .. " " .. tostring(response2.TargetBoat) .. "), retrying", nil, "warning")
                return "Lookout miscount, retrying"
            end

            if type(response3.NextRound) == "table" and type(response3.NextRound.Token) == "string" then
                response = response3.NextRound
                task.wait(1.25)
                continue
            end

            if type(response3.FinaleToken) == "string" then
                arg:InvokeServer("FinishFinale", response3.FinaleToken)
            end

            HiddenModules.Guide.interactQuestGiver("TravelDressrosa")
            HiddenEvent.checked = 0
            HiddenNotify("Lookout duty complete", nil, "success")
            return "Lookout duty complete"
        end

        return "Lookout stopped"
    end

    BuildHiddenSnowman = function(arg)
        if not HiddenSettle(Vector3.new(1300, 60, -1450), 40) then
            return "Go to the Frozen Village square"
        end
        local tbl9 = {}
        local flag = false

        local Snowman = ListenHiddenMoment("Snowman", function(arg2, arg3)
            if arg2 == "Setup" and type(arg3) == "table" then
                for k, v6 in pairs(arg3) do
                    tbl9[k] = v6
                end
            elseif arg2 == "Alive" then
                flag = true
            end
        end)

        arg:FireServer("Init")
        task.wait(3)
        if not next(tbl9) then
            Snowman:Disconnect()
            return "Waiting for snow piles on Frozen Village", true
        end
        local humanoidRootPart = localPlayer.Character.HumanoidRootPart
        local snowmanBallRemote = ReplicatedStorage.Remotes.SnowmanBallRemote
        local snowmanStackRemote = ReplicatedStorage.Remotes.SnowmanStackRemote
        local tbl10 = {}
        local tbl11 = {}
        HiddenEvent.snowSequence = (HiddenEvent.snowSequence or 0) + 1000

        local function fn()
            local v6 = HiddenEvent
            v6.snowSequence = v6.snowSequence + 1
            local tbl12 = {}

            for _, v7 in ipairs(tbl10) do
                table.insert(tbl12, { i = v7.i, c = v7.c, d = v7.d })
            end

            snowmanBallRemote:FireServer(HiddenEvent.snowSequence, tbl12)
        end

        local function fn2(arg2)
            local now = tick()
            HiddenEvent.arrived = nil

            while Settings["Auto Secret Quest"] and tick() - now < 60 do
                task.wait(0.1)
                fn()
                if HiddenSettle(arg2, 8) then
                    return true
                end
            end
        end

        local n = 0
        local cframe = nil

        for k, v6 in pairs(tbl9) do
            if not (not Settings["Auto Secret Quest"] or not fn2(v6.Position + Vector3.new(0, 3, 0))) then
                SetHiddenStep("Roll snowball " .. n + 1 .. "/3")
                arg:FireServer("GrabSnowball", k)
                n += 1
                local tbl12 = { i = n, c = humanoidRootPart.CFrame, d = 5 }
                table.insert(tbl10, tbl12)
                local n3 = humanoidRootPart.CFrame.LookVector * Vector3.new(1, 0, 1)
                local vector = n3.Magnitude < 0.1 and Vector3.new(0, 0, -1) or n3.Unit

                for i_ = 3.5, 315, 3.5 do
                    task.wait(0.066666666666666666)
                    tbl12.d = math.clamp(i_ / 300, 0, 1) * 10 + 5
                    tbl12.c = CFrame.new(humanoidRootPart.Position + vector * (tbl12.d / 2 + 2.5))
                    fn()
                end

                if not cframe then
                    cframe = CFrame.new(tbl12.c.Position - Vector3.new(0, tbl12.d / 2, 0))
                else
                    SetHiddenStep("Stack snowball " .. n .. "/3")
                    fn2(cframe.Position + Vector3.new(0, 3, 12))
                    tbl12.c = CFrame.new(cframe.Position + Vector3.new(0, 7.5, 0))
                    fn()
                    task.wait(0.2)
                    table.insert(tbl11, 15)

                    if #tbl11 == 1 then
                        table.insert(tbl11, 15)
                    end

                    tbl10 = {}
                    fn()
                    snowmanStackRemote:FireServer(tbl11, cframe)
                end

                task.wait(1)
                continue
            end

            break
        end

        local now = tick()

        while true do
            task.wait(0.5)
            if not (flag or tick() - now > 8) then
                continue
            end
            break
        end

        Snowman:Disconnect()

        if flag then
            task.wait(2)
            arg:FireServer("Finished")
            HiddenEvent.checked = 0
            HiddenNotify("Snowman is alive again", nil, "found")
            return "Snowman built"
        end

        tbl10 = {}
        fn()
        return "Snowman failed, retrying", true
    end

    FaceHiddenTarget = function(arg)
        local humanoidRootPart = localPlayer.Character.HumanoidRootPart
        humanoidRootPart.CFrame = CFrame.lookAt(humanoidRootPart.Position, Vector3.new(arg.X, humanoidRootPart.Position.Y, arg.Z))
        workspace.CurrentCamera.CFrame = CFrame.lookAt(humanoidRootPart.Position + Vector3.new(0, 2, 0), arg)
    end

    GetHiddenFruitM1 = function()
        local v6 = NameWeapon("Blox Fruit")
        local character = localPlayer.Character

        if v6 then
            v6 = character and character:FindFirstChild(v6) or localPlayer.Backpack:FindFirstChild(v6)
        end

        return v6
    end

    NotifyHiddenFruitM1 = function(arg)
        if os.clock() - (HiddenEvent.fruitNotified or -300) < 300 then
            return
        end
        HiddenEvent.fruitNotified = os.clock()
        local value = localPlayer.Data.DevilFruit.Value
        QuestNotify("Hidden Event", (value == "" and "You have no Blox Fruit" or value .. " has no M1 attack") .. ", please eat a Blox Fruit that has M1 (left click) for " .. arg, "warning", { Duration = 10 })
    end

    FindHiddenFruitTool = function()
        for _, v6 in ipairs({ localPlayer.Backpack, localPlayer.Character }) do
            for _, child in ipairs(v6:GetChildren()) do
                if child:IsA("Tool") and child:FindFirstChild("EatRemote") then
                    return child
                end
            end
        end
    end

    EnsureHiddenFruit = function(arg)
        if GetHiddenFruitM1() then
            return true
        end

        if localPlayer.Data.DevilFruit.Value ~= "" then
            return false, "your eaten fruit has no M1 attack"
        end
        local v6 = FindHiddenFruitTool()

        if not v6 then
            local v7 = TakeFruitInventory()
            if not v7 then
                return false, "no Blox Fruit in backpack or inventory, skipping this quest"
            end
            QuestNotify("Hidden Event", "Loading " .. v7 .. " from inventory to eat for " .. tostring(arg), "info", { Key = "hiddenloadfruit" })
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("LoadFruit", v7)
            local now = tick()

            while true do
                task.wait(0.3)
                v6 = FindHiddenFruitTool()
                if not (v6 or tick() - now > 4) then
                    continue
                end
                break
            end

            if not v6 then
                return false, "could not load a Blox Fruit from inventory, skipping this quest"
            end
        end

        pcall(function()
            localPlayer.Character.Humanoid:EquipTool(v6)
        end)

        task.wait(0.4)
        local eatRemote = v6:FindFirstChild("EatRemote")

        if eatRemote then
            pcall(function()
                eatRemote:InvokeServer("Eat")
            end)
        end

        local now = tick()

        while true do
            task.wait(0.3)
            if not (localPlayer.Data.DevilFruit.Value ~= "" or tick() - now > 4) then
                continue
            end
            break
        end

        if localPlayer.Data.DevilFruit.Value == "" then
            return false, "could not eat the Blox Fruit, skipping this quest"
        end
        QuestNotify("Hidden Event", "Ate " .. tostring(localPlayer.Data.DevilFruit.Value) .. " for " .. tostring(arg), "success", { Key = "hiddenatefruit" })
        task.wait(1.5)
        if not GetHiddenFruitM1() then
            return false, "the eaten fruit has no M1 attack"
        end
        return true
    end

    UseHiddenSkillAt = function(arg, fastMode)
        local fruitTool = EquipHiddenWeapon("Blox Fruit", false)
        if not fruitTool then
            return false, "no_active_blox_fruit_tool_found"
        end
        local fruitName = ""
        pcall(function() fruitName = tostring(localPlayer.Data.DevilFruit.Value) end)
        if fruitName == "" then
            return false, "no_eaten_blox_fruit"
        end
        local playerGui = localPlayer:FindFirstChildOfClass("PlayerGui")
        local mainGui = playerGui and playerGui:FindFirstChild("Main")
        local skillsRoot = mainGui and mainGui:FindFirstChild("Skills")
        local skills = skillsRoot and skillsRoot:FindFirstChild(fruitName)
        if skillsRoot and not skills then

            local function normalizeFruit(value)
                return string.lower((tostring(value or ""):gsub("[%s%-]+", "")))
            end
            local activeKey = normalizeFruit(fruitName)
            for _, candidate in ipairs(skillsRoot:GetChildren()) do
                local key = normalizeFruit(candidate.Name)
                if key == activeKey or key:sub(1, #activeKey) == activeKey or activeKey:sub(1, #key) == key then
                    skills = candidate
                    break
                end
            end
        end
        local v6 = nil
        local hasSkillControls = false

        for _, v7 in ipairs({ "Z", "X", "C", "V" }) do
            local v8 = skills and skills:FindFirstChild(v7)
            if v8 then
                hasSkillControls = true
                local title = v8:FindFirstChild("Title")
                local cooldown = v8:FindFirstChild("Cooldown")
                if (not title or not title:IsA("TextLabel") or title.TextColor3.R > 0.9) and (not cooldown or cooldown.Size.X.Scale <= 0) then
                    v6 = v7
                    break
                end
            end
        end

        if not v6 and not hasSkillControls then
            HiddenEvent.skillIndex = (HiddenEvent.skillIndex or 0) % 4 + 1
            v6 = ({ "Z", "X", "C", "V" })[HiddenEvent.skillIndex]
        end

        if not v6 then
            task.wait(fastMode and 0.12 or 0.5)
            return true, "skills_on_cooldown"
        end
        FaceHiddenTarget(arg.Position)

        pcall(function()
            VirtualInputManager:SendKeyEvent(true, v6, false, game)
        end)

        task.wait(0.1)

        pcall(function()
            VirtualInputManager:SendKeyEvent(false, v6, false, game)
        end)

        task.wait(fastMode and 0.12 or 1.5)
        return true, "skill_cast"
    end

    UseHiddenFruitM1At = function(targetRoot, fastMode)
        if not targetRoot or not targetRoot.Parent then
            return false, "target_root_missing"
        end
        local targetModel = targetRoot.Parent
        local raidState = _G.TiroState
        if not (Config and Config.Weapon == "Blox Fruit" and Config.Raid and Config.Raid.Enabled == true
            and raidState and raidState.RaidPhase == "active" and raidState.RaidHasStarted == true
            and tonumber(raidState.RaidIslandIndex) == 5 and raidState.RaidCurrentTarget == targetModel) then
            return false, "fruit_m1_outside_active_island5_raid"
        end

        local fruitTool = EquipHiddenWeapon("Blox Fruit", false)
        if not fruitTool then
            return false, "no_active_blox_fruit_tool_found"
        end
        local character = localPlayer.Character
        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
        if not humanoid or not character then
            return false, "character_not_ready"
        end
        if fruitTool.Parent ~= character then
            pcall(function() humanoid:EquipTool(fruitTool) end)
            task.wait(0.08)
        end
        if fruitTool.Parent ~= character then
            return false, "active_fruit_tool_not_equipped"
        end

        local remote = fruitTool:FindFirstChild("LeftClickRemote")
        if not remote then
            return false, "fruit_left_click_remote_missing"
        end
        if not remote:IsA("RemoteEvent") then
            return false, "fruit_left_click_remote_not_event"
        end
        local characterRoot = character:FindFirstChild("HumanoidRootPart")
        if not characterRoot then
            return false, "character_root_missing"
        end
        if not targetRoot.Parent then
            return false, "target_disappeared_before_m1"
        end
        local delta = targetRoot.Position - characterRoot.Position
        if delta.Magnitude <= 0.001 then
            return false, "target_direction_zero"
        end
        pcall(function() FaceHiddenTarget(targetRoot.Position) end)

        local ok, err = pcall(function() remote:FireServer(delta.Unit, 1) end)
        if not ok then
            return false, "fruit_left_click_remote_error:" .. tostring(err)
        end
        return true, "fruit_left_click_remote_sent"
    end

    ShootHiddenGunAt = function(arg, allowAutoBuy, fastMode)
        local Gun = EquipHiddenWeapon("Gun", allowAutoBuy)
        if not Gun then
            return false, "no_owned_gun_found"
        end
        FaceHiddenTarget(arg.Position)
        task.wait(fastMode and 0.015 or 0.1)
        local camera = workspace.CurrentCamera
        if not camera then
            return false, "camera_unavailable"
        end
        local point = camera:WorldToViewportPoint(arg.Position)
        local shootGun
        pcall(function() shootGun = getupvalues(require(ReplicatedStorage.Controllers.CombatController).Attack)[9] end)

        local shotSent = false
        if type(shootGun) == "function" and debug.info(shootGun, "n") == "shootGun" and Gun.Parent == localPlayer.Character then
            local guiInset = game:GetService("GuiService"):GetGuiInset()
            local ok = pcall(shootGun, Gun, {
                UserInputType = Enum.UserInputType.Touch,
                Position = Vector3.new(point.X - guiInset.X, point.Y - guiInset.Y, 0),
            })
            shotSent = ok
        end
        if not shotSent then
            local ok = pcall(function() Gun:Activate() end)
            if not ok then
                return false, "gun_activation_failed"
            end
        end

        task.wait(fastMode and 0.12 or 1.2)
        return true, shotSent and "gun_shot_touch" or "gun_activated_without_mouse"
    end

    SecretQuestCombatWeaponAttack = function(targetRoot, fastMode, weaponChoice)
        if not targetRoot or not targetRoot.Parent then
            return false, "target_root_missing"
        end
        local selected = weaponChoice or (Config and Config.Weapon) or Settings["Select Weapon"] or "Melee"
        if selected == "Use Sword" then
            selected = "Sword"
        end
        local sharedEnv = type(getgenv) == "function" and getgenv() or nil
        local equipFn = (sharedEnv and sharedEnv.SecretQuestEquipSelectedCombatWeapon) or SecretQuestEquipSelectedCombatWeapon
        local equipped, equipDetail
        if type(equipFn) == "function" then
            equipped, equipDetail = equipFn(selected)
        end
        if not equipped then
            return false, equipDetail or "weapon_not_equipped"
        end

        if selected == "Blox Fruit" then

            local raidState = _G.TiroState
            local raidEnabled = Config and Config.Raid and Config.Raid.Enabled == true
            local activeRaid = raidEnabled and raidState and raidState.RaidPhase == "active" and raidState.RaidHasStarted == true
            if activeRaid and tonumber(raidState.RaidIslandIndex) == 5 then
                if raidState.RaidCurrentTarget ~= targetRoot.Parent then
                    return false, "fruit_m1_restricted_to_selected_island5_target"
                end
                return UseHiddenFruitM1At(targetRoot, fastMode)
            end
            if raidEnabled and not activeRaid then
                return false, "raid_not_active_for_fruit_m1"
            end
            return true, "fruit_m1_delegated_to_global_v1_02_worker"
        elseif selected == "Gun" then
            return ShootHiddenGunAt(targetRoot, false, fastMode)
        end

        local queueFn = (sharedEnv and sharedEnv.SecretQuestQueueBasicAttack) or SecretQuestQueueBasicAttack
        if type(queueFn) == "function" then
            return queueFn(targetRoot.Parent)
        end
        return false, "basic_attack_controller_unavailable"
    end

    pcall(function()
        local sharedEnv = type(getgenv) == "function" and getgenv() or nil
        if sharedEnv then
            sharedEnv.SecretQuestEquipSelectedCombatWeapon = SecretQuestEquipSelectedCombatWeapon
            sharedEnv.SecretQuestQueueBasicAttack = SecretQuestQueueBasicAttack
            sharedEnv.EquipHiddenWeapon = EquipHiddenWeapon
            sharedEnv.NameWeapon = NameWeapon
            sharedEnv.SecretQuestCombatWeaponAttack = SecretQuestCombatWeaponAttack
        end
    end)

    GetHiddenRaidHint = function()
        local flag = not HiddenEvent.hint

        if not flag then
            local time_ = HiddenEvent.hint.time
            flag = tick() - time_ > 20
        end

        if flag then
            local ok, result = pcall(function()
                return ReplicatedStorage.Modules.Net["RF/RequestNextRaidHint"]:InvokeServer()
            end)

            HiddenEvent.hint = { time = tick(), data = ok and type(result) == "table" and result or {} }

            if HiddenEvent.hint.data.Island and tonumber(HiddenEvent.hint.data.Seconds) then
                HiddenEvent.expectedBoss = {
                    key = os.date("!%Y%m%d%H", os.time() + tonumber(HiddenEvent.hint.data.Seconds) + 5),
                    hint = HiddenEvent.hint.data,
                }
            end
        end

        local expectedBoss = HiddenEvent.expectedBoss
        if not HiddenEvent.hint.data.Island and expectedBoss and expectedBoss.key == os.date("!%Y%m%d%H") and os.date("!*t").min < 8 then
            return { Island = expectedBoss.hint.Island, Boss = expectedBoss.hint.Boss, State = "Triggered", Seconds = 0 }
        end
        return HiddenEvent.hint.data
    end

    FindHiddenBoss = function(arg, arg2)
        for _, child in ipairs(workspace.Enemies:GetChildren()) do
            local position = child:GetPivot().Position

            if IsHiddenTarget(child) and ((position - arg2).Magnitude < 1500 or localPlayer:DistanceFromCharacter(position) < 1500) then
                for _, v6 in ipairs(arg) do
                    if string.find(child.Name, v6, 1, true) then
                        return child
                    end
                end
            end
        end
    end

    GetChargedClouds = function()
        return GetHiddenState("Electric Fighting Teacher", function(arg, arg2, arg3, arg4)
            if arg2 == "Charge" and typeof(arg3) == "Instance" then
                arg[arg3] = arg[arg3] or {}

                if typeof(arg4) == "Instance" and not table.find(arg[arg3], arg4) then
                    table.insert(arg[arg3], arg4)
                end
            elseif arg2 == "Split" and typeof(arg3) == "Instance" and type(arg4) == "table" then
                arg[arg3] = arg[arg3] or {}

                for _, v6 in ipairs(arg4) do
                    table.insert(arg[arg3], v6)
                end
            elseif arg2 == "Break" and typeof(arg3) == "Instance" then
                arg[arg3] = nil
            end
        end)
    end

    HitChargedCloud = function()
        for k, v6 in pairs(GetChargedClouds()) do
            local M1HitRegistry = nil

            for _, v7 in ipairs(v6) do
                if v7.Parent and v7:HasTag("M1HitRegistry") then
                    M1HitRegistry = v7
                    break
                else
                    M1HitRegistry = nil
                end
            end

            M1HitRegistry = M1HitRegistry or k.Parent and k:HasTag("M1HitRegistry") and k
            if M1HitRegistry then
                HitHiddenPart(M1HitRegistry)
                return true
            end
            GetChargedClouds()[k] = nil
        end
    end

    local function SecretQuestSendMobileTouchTap(x, y, holdDuration)
        local input = game:GetService("VirtualInputManager")
        if not input or type(input.SendTouchEvent) ~= "function" then
            return false, "touch_input_unavailable"
        end
        local touchId = 0
        local pressOK = pcall(function()
            input:SendTouchEvent(touchId, Enum.UserInputState.Begin.Value, x, y)
        end)
        if not pressOK then
            return false, "touch_press_failed"
        end
        task.wait(math.max(0.01, tonumber(holdDuration) or 0.04))
        local releaseOK = pcall(function()
            input:SendTouchEvent(touchId, Enum.UserInputState.End.Value, x, y)
        end)
        if not releaseOK then
            return false, "touch_release_failed"
        end
        return true, "touch_tap_sent"
    end

    PlayHiddenBellTune = function(arg, arg2)
        for i_, note in ipairs(arg.notes) do
            local str2 = tostring(note)
            local n = arg.start + (i_ - 1) * arg.beat
            local v6 = workspace
            local n3 = n + arg.good

            if v6:GetServerTimeNow() <= n3 then
                if str2 == "Fruit" and not GetHiddenFruitM1() then
                    pcall(EnsureHiddenFruit, "Echoes Through the Clouds")
                end

                local v7 = EquipHiddenWeapon(str2 == "Fruit" and "Blox Fruit" or str2)

                while true do
                    task.wait()

                    if v7 and v7.Parent ~= localPlayer.Character then
                        pcall(localPlayer.Character.Humanoid.EquipTool, localPlayer.Character.Humanoid, v7)
                    end

                    if not (workspace:GetServerTimeNow() >= n - 0.08 or not Settings["Auto Secret Quest"]) then
                        continue
                    end
                    break
                end

                FaceHiddenTarget(arg2.Position)

                if str2 == "Gun" and v7 then
                    local v8 = workspace.CurrentCamera:WorldToViewportPoint(arg2.Position)
                    local v9 = getupvalues(require(ReplicatedStorage.Controllers.CombatController).Attack)[9]

                    if type(v9) == "function" and v7.Parent == localPlayer.Character then
                        local guiInset = game:GetService("GuiService"):GetGuiInset()

                        pcall(v9, v7, {
                            UserInputType = Enum.UserInputType.Touch,
                            Position = Vector3.new(v8.X - guiInset.X, v8.Y - guiInset.Y, 0),
                        })
                    else
                        local touchSent = SecretQuestSendMobileTouchTap(v8.X, v8.Y, 0.035)
                        if not touchSent then pcall(function() v7:Activate() end) end
                    end
                elseif str2 == "Fruit" and v7 then
                    pcall(function()
                        VirtualInputManager:SendKeyEvent(true, "Z", false, game)
                    end)

                    pcall(function()
                        VirtualInputManager:SendKeyEvent(false, "Z", false, game)
                    end)
                elseif str2 == "Fruit" then
                    NotifyHiddenFruitM1("Echoes Through the Clouds")
                end

                if str2 ~= "Gun" then
                    HiddenModules.RegisterAttack:FireServer(0.3)
                    HiddenModules.RegisterHit:FireServer(arg2)
                end
            end
        end

        HiddenEvent.bellQuiet = tick() + 6
        task.wait(1)
    end

    FindHiddenRaidShip = function(arg)
        local v6 = nil
        local v7

        local function fn(arg2)
            for _, child in ipairs(arg2:GetChildren()) do
                if child:IsA("Model") and child ~= workspace.Map then
                    local v8 = string.lower(child.Name)

                    if string.find(v8, "ship", 1, true) or string.find(v8, "brigade", 1, true) or string.find(v8, "galleon", 1, true) or string.find(v8, "boat", 1, true) then
                        local ok, result = pcall(function()
                            return child:GetPivot().Position
                        end)

                        if ok then
                            local magnitude = (result - arg).Magnitude

                            if magnitude < 2500 and (not v7 or magnitude < v7) then
                                v6 = child
                                v7 = magnitude
                            end
                        end
                    end
                end
            end
        end

        fn(workspace)
        fn(workspace.Map)
        fn(workspace.Enemies)
        return v6
    end

    ListHiddenRaidShips = function(arg)
        local tbl9 = {}

        local function fn(arg2)
            for _, child in ipairs(arg2:GetChildren()) do
                if child:IsA("Model") and child ~= workspace.Map then
                    local v6 = string.lower(child.Name)

                    if string.find(v6, "brigade", 1, true) or string.find(v6, "ship", 1, true) or string.find(v6, "galleon", 1, true) then
                        local ok, result = pcall(function()
                            return child:GetPivot().Position
                        end)

                        if ok and (result - arg).Magnitude < 3000 then
                            table.insert(tbl9, { model = child, pos = result, dist = (result - arg).Magnitude })
                        end
                    end
                end
            end
        end

        fn(workspace.Enemies)
        fn(workspace)
        fn(workspace.Map)

        table.sort(tbl9, function(arg2, arg3)
            return arg2.dist < arg3.dist
        end)

        return tbl9
    end

    ListenHiddenRaidChat = function()
        if HiddenEvent.raidChat then
            return
        end
        local tbl9 = {}

        for _, descendant in ipairs(ReplicatedStorage:GetDescendants()) do
            if (descendant:IsA("RemoteEvent") or descendant:IsA("UnreliableRemoteEvent")) and string.find(descendant.Name, "Chat", 1, true) then
                table.insert(tbl9, descendant)
            end
        end

        if #tbl9 == 0 then
            return
        end
        HiddenEvent.raidChat = true

        local function fn(...)
            local str2 = ""

            local function fn2(arg)
                if type(arg) == "string" then
                    str2 ..= " " .. arg
                elseif type(arg) == "table" then
                    for _, v6 in pairs(arg) do
                        if type(v6) == "string" then
                            str2 ..= " " .. v6
                        end
                    end
                end
            end

            for _, v6 in ipairs({ ... }) do
                fn2(v6)
            end

            str2 = string.lower(str2)

            if string.find(str2, "pirate sails", 1, true) or string.find(str2, "fleet will be", 1, true) or string.find(str2, "lookouts have spotted", 1, true) then
                HiddenEvent.raidWarn = tick()
                HiddenNotify("Pirate fleet spotted, manning the fortress cannons", "raidwarn" .. math.floor(tick() / 60), "found")
            end
        end

        for _, v6 in ipairs(tbl9) do
            v6.OnClientEvent:Connect(fn)
        end
    end

    GetCannonAimState = function(arg)
        if HiddenEvent.cannonState and HiddenEvent.cannonState.seat == arg then
            return HiddenEvent.cannonState
        end

        if tick() - (HiddenEvent.cannonScanAt or 0) < 3 then
            return nil
        end
        HiddenEvent.cannonScanAt = tick()

        for _, v6 in pairs(getgc(true)) do
            if type(v6) == "table" and rawget(v6, "targetYaw") ~= nil and rawget(v6, "seat") == arg then
                HiddenEvent.cannonState = v6
                return v6
            end
        end
    end

    SetCannonAim = function(arg, arg2)
        local center = arg.center
        local position = arg.seat.Position
        local vector = Vector3.new(arg2.X - center.X, 0, arg2.Z - center.Z)
        if vector.Magnitude < 40 then
            return
        end
        local vector2 = Vector3.new(arg2.X - position.X, 0, arg2.Z - position.Z)
        local restForward = vector2.Magnitude <= 0.01 and arg.restForward or vector2.Unit
        local n = math.clamp(arg2.Y - position.Y, -300, 60)
        local n3 = position + restForward * math.clamp(vector2.Magnitude, 8, 700) + Vector3.new(0, n, 0)
        local restForward2 = arg.restForward
        local targetYaw = (math.atan2(vector.Unit.X, vector.Unit.Z) - math.atan2(restForward2.X, restForward2.Z) + 3.1415926535897931) % 6.2831853071795862 - 3.1415926535897931
        local n4 = math.max(Vector3.new(n3.X - position.X, 0, n3.Z - position.Z).Magnitude, 8) / 180
        local targetPitch = math.clamp(math.atan2((n3.Y - position.Y + 2.25 + 0.5 * workspace.Gravity * n4 * n4) / n4, 180), 0, 1.1344640137963142)
        arg.targetYaw = targetYaw
        arg.targetPitch = targetPitch
        arg.yaw = targetYaw
        arg.pitch = targetPitch
        arg.yawVel = 0
        local model = arg.model
        local parent

        if model then
            parent = model
        else
            parent = arg.seat and arg.seat.Parent
        end

        local remotes = ReplicatedStorage:FindFirstChild("Remotes")
        remotes = remotes and remotes:FindFirstChild("MarineBusterAim")
        local flag = parent and remotes

        if flag then
            flag = tick() - (HiddenEvent.cannonRelay or 0) > 0.05
        end

        if flag then
            HiddenEvent.cannonRelay = tick()

            pcall(function()
                remotes:FireServer(parent, targetYaw, targetPitch)
            end)
        end
    end

    AimHiddenCannon = function(cannonTarget)
        local bonusMomentLocations = workspace.Map.MarineBase:FindFirstChild("BonusMoment_Locations")
        local humanoid = localPlayer.Character:FindFirstChildOfClass("Humanoid")
        local seatPart = humanoid and humanoid.SeatPart

        if not seatPart or seatPart.Parent.Name ~= "MarineBusterCannon" then
            local v6 = ipairs
            bonusMomentLocations = bonusMomentLocations and bonusMomentLocations:GetChildren() or {}
            local v7 = nil
            seatPart = nil

            for _, bonusMomentLocation in v6(bonusMomentLocations) do
                local seat = bonusMomentLocation.Name == "MarineBusterCannon" and bonusMomentLocation:FindFirstChild("Seat")
                local flag

                if seat then
                    flag = not seat.Occupant or seat.Occupant.Parent == localPlayer.Character
                else
                    flag = seat
                end

                if flag then
                    local magnitude = (seat.Position - cannonTarget).Magnitude

                    if not v7 or magnitude < v7 then
                        v7 = magnitude
                        seatPart = seat
                    end
                end
            end

            if not seatPart then
                return false
            end

            if localPlayer:DistanceFromCharacter(seatPart.Position) > 10 then
                HiddenMove(seatPart.CFrame * CFrame.new(0, 4, 0))
                return true
            end
            HiddenRelease()
            TweenManager.CancelTweenOnly()
            localPlayer.Character.HumanoidRootPart.CFrame = seatPart.CFrame * CFrame.new(0, 2, 0)
            task.wait(0.2)
            seatPart:Sit(humanoid)
            task.wait(0.6)
            HiddenEvent.cannonState = nil
        end

        local v6 = GetCannonAimState(seatPart)
        if not v6 then
            return false
        end
        HiddenEvent.cannonTarget = cannonTarget

        if not HiddenEvent.cannonLoop then
            HiddenEvent.cannonLoop = game:GetService("RunService").RenderStepped:Connect(function(...) end)
        end

        pcall(SetCannonAim, v6, cannonTarget)
        task.wait(0.2)
        return true
    end

    FireHiddenCannon = function(arg)
        local bonusMomentLocations = workspace.Map.MarineBase:FindFirstChild("BonusMoment_Locations")
        local v6 = ipairs
        bonusMomentLocations = bonusMomentLocations and bonusMomentLocations:GetChildren() or {}
        local v7 = nil
        local v8 = nil

        for _, bonusMomentLocation in v6(bonusMomentLocations) do
            local seat = bonusMomentLocation.Name == "MarineBusterCannon" and bonusMomentLocation:FindFirstChild("Seat")

            if seat and (not seat.Occupant or seat.Occupant.Parent == localPlayer.Character) then
                local magnitude = (seat.Position - arg).Magnitude

                if not v7 or magnitude < v7 then
                    v7 = magnitude
                    v8 = seat
                end
            end
        end

        if not v8 then
            return false
        end
        local humanoid = localPlayer.Character:FindFirstChildOfClass("Humanoid")

        if humanoid.SeatPart ~= v8 then
            if localPlayer:DistanceFromCharacter(v8.Position) > 8 then
                HiddenMove(v8.CFrame * CFrame.new(0, 3, 0))
                return true
            end
            HiddenRelease()
            TweenManager.CancelTweenOnly()
            localPlayer.Character.HumanoidRootPart.CFrame = v8.CFrame * CFrame.new(0, 2, 0)
            task.wait(0.2)
            v8:Sit(humanoid)
            task.wait(0.5)
        end

        local currentCamera = workspace.CurrentCamera
        currentCamera.CFrame = CFrame.lookAt(v8.Position + Vector3.new(0, 12, 0) + (v8.Position - arg).Unit * 10, arg)
        task.wait(0.1)
        local v9, v10 = currentCamera:WorldToViewportPoint(arg)

        if not v10 then
            return false
        end
        local touchSent = SecretQuestSendMobileTouchTap(v9.X, v9.Y, 0.05)
        if not touchSent then
            return false
        end

        task.wait(0.6)
        return true
    end

    ShootHiddenCannon = function(arg)
        local humanoid = localPlayer.Character and localPlayer.Character:FindFirstChildOfClass("Humanoid")
        humanoid = humanoid and humanoid.SeatPart
        if not humanoid or humanoid.Parent.Name ~= "MarineBusterCannon" then
            return false
        end

        if tick() - (HiddenEvent.cannonShot or 0) < 1.2 then
            return true
        end
        local currentCamera = workspace.CurrentCamera
        local v6, v7 = currentCamera:WorldToViewportPoint(arg)

        if not v7 then
            currentCamera.CFrame = CFrame.lookAt(humanoid.Position + Vector3.new(0, 10, 0) + (humanoid.Position - arg).Unit * 8, arg)
            task.wait(0.12)
            v6, v7 = currentCamera:WorldToViewportPoint(arg)
        end

        if not v7 then
            return false
        end
        local touchSent = SecretQuestSendMobileTouchTap(v6.X, v6.Y, 0.06)
        if not touchSent then
            return false
        end
        HiddenEvent.cannonShot = tick()
        return true
    end

    LeaveHiddenCannon = function()
        local humanoid = localPlayer.Character and localPlayer.Character:FindFirstChildOfClass("Humanoid")

        if humanoid and humanoid.SeatPart and humanoid.SeatPart.Parent.Name == "MarineBusterCannon" then
            humanoid.Sit = false
            humanoid.Jump = true
        end
    end

    AttackHiddenSpot = function(arg)
        if localPlayer:DistanceFromCharacter(arg.Position) > 10 then
            HiddenMove(arg.CFrame * CFrame.new(0, 4, 4))
            return
        end
        HiddenHold(arg.CFrame * CFrame.new(0, 4, 4))
        EquipHiddenWeapon("Melee")

        if os.clock() - (HiddenEvent.lastHit or 0) >= 0.4 then
            HiddenEvent.lastHit = os.clock()
            HiddenModules.RegisterAttack:FireServer(0.3)
            HiddenModules.RegisterHit:FireServer(arg)
        end
    end

    RunMagmaOreCave = function()
        local magmaCave = workspace.Map:FindFirstChild("MagmaCave")
        local humanoidRootPart = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
        if not magmaCave or not humanoidRootPart then
            return
        end
        local bonusMomentLocations = magmaCave:FindFirstChild("BonusMoment_Locations")
        bonusMomentLocations = bonusMomentLocations and bonusMomentLocations:FindFirstChildWhichIsA("BasePart")
        if not bonusMomentLocations or (humanoidRootPart.Position - bonusMomentLocations.Position).Magnitude > 1500 then
            return
        end

        for _, child in ipairs(workspace.Enemies:GetChildren()) do
            if child.Name == "Magma Drill" and IsHiddenTarget(child) then
                KillHiddenEnemy(child)
                HiddenEvent.checked = 0
                return "Destroy the Magma Drill"
            end
        end
    end

    FindAwakenedBoss = function(arg, arg2)
        for _, child in ipairs(workspace.Enemies:GetChildren()) do
            if child:GetAttribute("BossIndicatorAwakened") and IsHiddenTarget(child) then
                local flag = true

                if arg2 then
                    flag = false

                    for _, v6 in ipairs(arg2) do
                        if string.find(child.Name, v6, 1, true) then
                            flag = true
                        end
                    end
                end

                if flag and (not arg or (child:GetPivot().Position - arg).Magnitude < 3000) then
                    return child
                end
            end
        end
    end

    HitHiddenTriggers = function(arg, arg2)
        local v6 = nil
        local v7 = nil

        for _, v8 in ipairs(arg) do
            local descendants = HiddenGetDescendantsCached(v8, true)
            table.insert(descendants, v8)

            for _, descendant in ipairs(descendants) do
                if descendant:IsA("BasePart") and descendant:HasTag("M1HitRegistry") and (arg2 or descendant.Transparency < 1) then
                    local v9 = localPlayer:DistanceFromCharacter(descendant.Position)

                    if not v6 or v9 < v6 then
                        v6 = v9
                        v7 = descendant
                    end
                end
            end
        end

        if v7 then
            HitHiddenPart(v7)
            return true
        end
    end

    GetHiddenBossHour = function()
        local v6 = os.date("!%Y%m%d%H")

        if not HiddenEvent.bossHour or HiddenEvent.bossHour.key ~= v6 then
            HiddenEvent.bossHour = { key = v6, checked = {}, active = nil }
            local expectedBoss = HiddenEvent.expectedBoss

            if expectedBoss and expectedBoss.key == v6 then
                for _, v7 in ipairs(HiddenQuests) do
                    if v7.BossNames and not IsHiddenBossHinted(expectedBoss.hint, v7.HintIsland, v7.BossNames) then
                        HiddenEvent.bossHour.checked[v7.Name] = true
                    end
                end
            end
        end

        return HiddenEvent.bossHour
    end

    IsHiddenBossHinted = function(arg, arg2, arg3)
        if not arg.Island then
            return false
        end

        if table.find(arg3, arg.Boss) then
            return true
        end

        for _, v6 in ipairs(HiddenQuests) do
            if v6.BossNames and table.find(v6.BossNames, arg.Boss) then
                return false
            end
        end

        return arg.Island == arg2
    end

    IsHiddenHourUseful = function(arg)
        local v6 = GetHiddenRaidHint()
        if not v6 or not v6.Island or not v6.Boss then
            return true
        end

        for _, v7 in ipairs(HiddenQuests) do
            if arg["Sea1/" .. v7.Island .. "/" .. v7.Name] ~= true then
                if v7.BossNames then
                    if IsHiddenBossHinted(v6, v7.HintIsland or v7.Island, v7.BossNames) then
                        return true
                    end
                    continue
                end

                if v6.Island == (v7.HintIsland or v7.Island) then
                    return true
                end
            end
        end

        return false
    end

    GetActiveAwakenedBossInfo = function(progress)
        for _, child in ipairs(workspace.Enemies:GetChildren()) do
            if child:GetAttribute("BossIndicatorAwakened") and IsHiddenTarget(child) then
                local neededQuest = nil

                for _, quest in ipairs(HiddenQuests) do
                    local key = "Sea1/" .. quest.Island .. "/" .. quest.Name
                    if progress[key] ~= true and quest.BossNames then
                        for _, bossName in ipairs(quest.BossNames) do
                            if string.find(child.Name, bossName, 1, true) then
                                neededQuest = quest.Name
                                break
                            end
                        end
                    end
                    if neededQuest then
                        break
                    end
                end

                return {
                    Name = child.Name,
                    Needed = neededQuest ~= nil,
                    Quest = neededQuest,
                }
            end
        end

        return nil
    end

    DescribeAwakenedSituation = function(progress, hint)
        local parts = {}
        local active = GetActiveAwakenedBossInfo(progress)

        if active then
            table.insert(parts,
                "ACTIVE=" .. tostring(active.Name)
                .. " Needed=" .. (active.Needed and "YES" or "NO")
                .. (active.Quest and (" -> " .. active.Quest) or "")
            )
        else
            table.insert(parts, "ACTIVE=none")
        end

        if type(hint) == "table" and (hint.Boss or hint.Island) then
            local neededQuest = nil
            for _, quest in ipairs(HiddenQuests) do
                local key = "Sea1/" .. quest.Island .. "/" .. quest.Name
                if progress[key] ~= true and quest.BossNames
                    and IsHiddenBossHinted(hint, quest.HintIsland or quest.Island, quest.BossNames)
                then
                    neededQuest = quest.Name
                    break
                end
            end

            table.insert(parts,
                "HINT=" .. tostring(hint.Boss or "?")
                .. "@" .. tostring(hint.Island or "?")
                .. " State=" .. tostring(hint.State or "?")
                .. " T=" .. tostring(math.floor(tonumber(hint.Seconds) or 0))
                .. "s Needed=" .. (neededQuest and "YES" or "NO")
                .. (neededQuest and (" -> " .. neededQuest) or "")
            )
        else
            table.insert(parts, "HINT=none")
        end

        return table.concat(parts, " | ")
    end

    LogAwakenedSituation = function(progress, hint, force)
        local desc = DescribeAwakenedSituation(progress, hint)
        if force or Runtime.LastAwakenedSituation ~= desc then
            Runtime.LastAwakenedSituation = desc
            print("[SecretQuest][Awakened] " .. desc)
        end
        return desc
    end

    ListHiddenServers = function()
        local tbl9 = {}

        local ok, result = pcall(function()
            return ReplicatedStorage.__ServerBrowser:InvokeServer(1)
        end)

        if ok and type(result) == "table" then
            for k in pairs(result) do
                if type(k) == "string" then
                    tbl9[k] = true
                end
            end
        end

        return tbl9
    end

    QueueHiddenReload = function()
        return autoExecSetFile and autoExecSetFile(true) or false
    end

    HopHiddenServer = function()
        HiddenEvent.hopped = HiddenEvent.hopped or {}
        QueueHiddenReload()
        local v6 = ListHiddenServers()

        for i_ = 1, 2 do
            for k in pairs(v6) do
                if k ~= game.JobId and not HiddenEvent.hopped[k] then
                    HiddenEvent.hopped[k] = true
                    HiddenNotify("Dead boss hour, switching server", "hop" .. k, "travel")

                    local function fn()
                        ReplicatedStorage.__ServerBrowser:InvokeServer("teleport", k)
                    end

                    pcall(fn)
                    return true
                end
            end

            HiddenEvent.hopped = {}
        end

        return false
    end

    RunChefsKiss = function(arg)
        local chefMissing = HiddenEvent.chefMissing
        local flag

        if chefMissing then
            local time_ = HiddenEvent.chefMissing.time
            flag = tick() - time_ < 300
        else
            flag = chefMissing
        end

        if flag then
            local v6 = GatherChefIngredients(arg)
            if v6 then
                return v6
            end
            HiddenEvent.chefMissing = nil
            HiddenEvent.cooked = 0
        end

        local cauldronMoment = workspace.Map.Pirate:FindFirstChild("Cauldron_Moment")

        if cauldronMoment then
            cauldronMoment = cauldronMoment:FindFirstChild("Cauldron") or cauldronMoment:FindFirstChildWhichIsA("BasePart", true)
        end

        local flag2 = not cauldronMoment

        if not flag2 then
            flag2 = tick() - (HiddenEvent.cooked or 0) <= 15
        end

        if flag2 then
            return
        end

        if not HiddenSettle(cauldronMoment:GetPivot().Position + Vector3.new(0, 3, 6), 10) then
            return "Go to the tavern cauldron"
        end
        HiddenEvent.cooked = tick()
        local response = arg:InvokeServer("OpenCauldron")
        if type(response) ~= "table" then
            return "Waiting for the cauldron to open"
        end
        local tbl9 = {}
        local v6 = ipairs
        local slots = response.Slots or {}

        for _, slot in v6(slots) do
            if not response.Placed[slot] then
                local v7 = pairs
                local owned = response.Owned and response.Owned[slot] or {}
                local flag3 = nil

                for k, v8 in v7(owned) do
                    if not (v8 > 0) then
                        flag3 = nil
                    else
                        local response2 = arg:InvokeServer("Insert", k)

                        if type(response2) == "table" then
                            flag3 = true
                            response = response2
                            break
                        else
                            flag3 = nil
                        end
                    end
                end

                if not flag3 then
                    table.insert(tbl9, tostring(response.Examples and response.Examples[slot] and response.Examples[slot][1] or slot))
                end
            end
        end

        if #tbl9 > 0 then
            arg:FireServer("CloseCauldron")
            HiddenNotify("Chef's Kiss needs: " .. table.concat(tbl9, ", "), "chefmissing", "warning")
            HiddenEvent.chefMissing = {time = tick(),
                text = "Chef's Kiss needs " .. table.concat(tbl9, ", "),
                needs = response.Slots
            }
            return HiddenEvent.chefMissing.text, true
        end

        local response2 = arg:InvokeServer("Cook")
        arg:FireServer("CloseCauldron")
        HiddenEvent.awakened = HiddenEvent.awakened or {}

        if response2 == "Cooked" then
            HiddenEvent.awakened["Chef's Kiss"] = tick()
            HiddenNotify("Chef's Kiss: recipe cooked, the Chef is awakening", "chefcooked", "success")
        end

        return "Cook the Chef's recipe"
    end

    CreateBossQuest = function(arg, active, arg2, arg3, arg4, arg5)
        return {
            Island = arg,
            Name = active,
            HintIsland = arg2,
            BossNames = arg3,
            RetryDelay = 300,
            Precheck = function(arg6)
                local v6 = GetHiddenBossHour()
                local flag = IsHiddenBossHinted(arg6, arg2, arg3) or v6.active == active
                local flag2

                if flag then
                    flag2 = flag
                else
                    flag2 = tick() - ((HiddenEvent.announced or {})[active] or 0) < 400
                end

                if flag2 then
                    return true
                end

                if v6.active then
                    return false, "awakened boss is on " .. tostring(v6.active) .. " this hour"
                end
                return false, "waiting for the XX:50 boss hint"
            end,
            Run = function(arg6)
                local v6 = GetHiddenIsland(arg)
                local position = v6 and v6.World.Position or localPlayer.Character:GetPivot().Position
                FindHiddenBoss(arg3, position)
                HiddenEvent.awakened = HiddenEvent.awakened or {}
                local v7 = FindAwakenedBoss(position, arg3)

                if v7 then
                    GetHiddenBossHour().active = active
                    HiddenEvent.bossFight = { quest = active, time = tick() }
                    KillHiddenEnemy(v7)
                    HiddenEvent.checked = 0
                    return "Defeat the awakened " .. v7.Name
                end

                local v8 = GetHiddenBossHour()
                local v9 = GetHiddenRaidHint()
                local v10 = IsHiddenBossHinted(v9, arg2, arg3)

                if arg6.Active and not v10 and os.date("!*t").min >= 12 then
                    v8.checked[active] = true
                    v8.active = nil
                    return arg3[1] .. " window passed this hour, wait for XX:50 hint", true
                end
if arg6.Active then
                    v8.active = active

                    if arg4 then
                        local v11, v12 = arg4(arg6)
                        if v11 then
                            return v11, v12
                        end
                    end

                    return "Waiting for " .. arg3[1] .. " to awaken"
                end

                if v8.active == active then
                    v8.active = nil
                end

                if v10 then
                    local num = tonumber(v9.Seconds)
                    local flag = arg5

                    if arg5 then
                        flag = v9.State == "Triggered"

                        if not flag then
                            flag = (num or math.huge) <= 0
                        end
                    end

                    if flag then
                        local v11, v12 = arg5(arg6)
                        if v11 then
                            return v11, v12
                        end
                    end

                    return arg3[1] .. " stirs on " .. arg .. (num and " in ~" .. FormatMagnetTime(num) or " soon"), (num or 0) > 180
                end

                v8.checked[active] = true
                return "No awakened " .. arg3[1] .. " this hour", true
            end,
        }
    end

    do
        local tbl9 = {}

        local Jungle = CreateBossQuest("Jungle", "Banana Tree", "Jungle", { "Gorilla King" }, function()
            local v6 = GetHiddenState("Banana Tree", function(arg, arg2, arg3)
                if arg2 == "Availability" then
                    arg.tree = typeof(arg3) == "Instance" and arg3 or nil
                elseif arg2 == "Reset" or arg2 == "Finale" then
                    arg.tree = nil
                end
            end)

            if HitHiddenTriggers({ v6.tree and v6.tree.Parent and v6.tree or workspace.Map.Jungle:FindFirstChild("BananaTrees") }) then
                return "Shake the banana tree"
            end
        end)

        local v6 = CreateBossQuest("Frozen Village", "Frozen Defense", "Frozen Village", { "Yeti" }, function()
            local bonusMomentLocations = workspace.Map.Ice:FindFirstChild("BonusMoment_Locations")
            local v6 = ipairs
            local descendants = HiddenGetDescendantsCached(bonusMomentLocations)
            local v7 = nil
            local v8 = nil

            for _, descendant in v6(descendants) do
                local attribute = descendant:GetAttribute("FrozenDefenseRockPresent")
                local isBasePart = descendant:IsA("BasePart") and descendant or descendant:IsA("Model") and (descendant.PrimaryPart or descendant:FindFirstChildWhichIsA("BasePart", true))

                if attribute ~= nil and attribute ~= false and isBasePart then
                    local v9 = localPlayer:DistanceFromCharacter(isBasePart.Position)

                    if not v7 or v9 < v7 then
                        v7 = v9
                        v8 = isBasePart
                    end
                end
            end

            if v8 then
                AttackHiddenSpot(v8)
                return "Break the cursed ice rocks"
            end

            if HitHiddenTriggers({ bonusMomentLocations }) then
                return "Break the cursed ice rocks"
            end
            local bossFight = HiddenEvent.bossFight
            local flag = bossFight and bossFight.quest == "Frozen Defense"

            if flag then
                local time_ = bossFight.time
                flag = tick() - time_ < 240
            end

            if flag then
                local position = GetHiddenIsland("Frozen Village")
                position = position and position.World.Position

                for _, child in ipairs(workspace.NPCs:GetChildren()) do
                    if string.find(string.lower(child.Name), "villager", 1, true) and position and (child:GetPivot().Position - position).Magnitude < 900 then
                        if not HiddenSettle(child:GetPivot().Position + Vector3.new(0, 2, 4), 8) then
                            return "Go to " .. child.Name
                        end
                        TalkHiddenQuestNpc(child.Name, { "Yeti", "thank", "reward", "done" })
                        HiddenEvent.bossFight = nil
                        return "Report the Yeti to " .. child.Name
                    end
                end
            end
        end)

        local v7 = CreateBossQuest("Magma Village", "One Last Eruption", "Magma Village", { "Magma Admiral", "Magma General" }, function(arg)
            local v7 = GetHiddenState("One Last Eruption", function(arg2, arg3, spots)
                if arg3 == "Setup" and type(spots) == "table" then
                    arg2.spots = spots
                    arg2.destroyed = {}
                elseif arg3 == "Destroyed" and arg2.destroyed then
                    arg2.destroyed[spots] = true
                end
            end)

            if not v7.spots then
                if tick() - (v7.asked or 0) > 5 then
                    v7.asked = tick()
                    arg:FireServer("Init")
                end

                return "Waiting for the lava fissures"
            end

            local bonusMomentLocations = workspace.Map.Magma:FindFirstChild("BonusMoment_Locations")
            local v8 = nil
            local v9 = nil

            for k, spot in pairs(v7.spots) do
                if not v7.destroyed[k] then
                    local v10 = localPlayer:DistanceFromCharacter(spot.Position)

                    if not v8 or v10 < v8 then
                        v8 = v10
                        v9 = spot
                    end
                end
            end

            if not v9 then
                return
            end

            if v8 > 10 then
                HiddenMove(v9 * CFrame.new(0, 4, 3))
                return "Go to the next lava fissure"
            end
            local v10 = ipairs
            bonusMomentLocations = bonusMomentLocations and bonusMomentLocations:GetChildren() or {}
            local v11 = nil
            local v12 = nil

            for _, bonusMomentLocation in v10(bonusMomentLocations) do
                if bonusMomentLocation.Name == "Volcano Fissure" and bonusMomentLocation:IsA("BasePart") then
                    local magnitude = (bonusMomentLocation.Position - v9.Position).Magnitude

                    if not v11 or magnitude < v11 then
                        v11 = magnitude
                        v12 = bonusMomentLocation
                    end
                end
            end

            HiddenHold(v9 * CFrame.new(0, 4, 3))
            EquipHiddenWeapon("Melee")
            HiddenModules.RegisterAttack:FireServer(0.3)
            local v13 = nil
            local v14 = nil

            for _, child in ipairs(workspace:GetChildren()) do
                if child.Name == "MagmaFissure" and child:IsA("Model") then
                    local ok, result = pcall(child.GetPivot, child)
                    ok = ok and (result.Position - v9.Position).Magnitude

                    if ok and (not v13 or ok < v13) then
                        v13 = ok
                        v14 = child
                    end
                end
            end

            if v14 and v13 < 25 then
                local flag = false

                for _, descendant in ipairs(HiddenGetDescendantsCached(v14)) do
                    if descendant:IsA("BasePart") then
                        HiddenModules.RegisterHit:FireServer(descendant)
                        flag = true
                    end
                end

                if not flag then
                    HiddenModules.RegisterHit:FireServer(v14)
                end
            elseif v12 then
                HiddenModules.RegisterHit:FireServer(v12)
            end

            pcall(getgenv().ClickM1)
            task.wait(0.35)
            return "Break the lava fissures"
        end)

        local Fountain = CreateBossQuest("Fountain", "Fountain Wire Repair", "Fountain City", { "Cyborg" }, function()
            if HitHiddenTriggers({ workspace._WorldOrigin:FindFirstChild("FountainWireNodes") }, true) then
                return "Repair the sparking wires"
            end
        end)

        local v8 = CreateBossQuest("Marine Fortress", "Fortress Under Fire", "Marine Fortress", { "Vice Admiral" }, function()
            local bonusMomentLocations = workspace.Map.MarineBase:FindFirstChild("BonusMoment_Locations")
            bonusMomentLocations = bonusMomentLocations and bonusMomentLocations:FindFirstChild("MainBase")
            if not bonusMomentLocations then
                return
            end
            local y = nil
            local v8 = nil

            for _, descendant in ipairs(HiddenGetDescendantsCached(bonusMomentLocations)) do
                if descendant:IsA("BasePart") and descendant.Transparency < 1 and (descendant:HasTag("M1HitRegistry") or descendant.Name:find("Target")) then
                    if not y or descendant.Position.Y > y then
                        y = descendant.Position.Y
                        v8 = descendant
                    end
                end
            end

            local boundingBox, v9 = bonusMomentLocations:GetBoundingBox()
            if FireHiddenCannon(v8 and v8.Position or boundingBox.Position + Vector3.new(0, v9.Y / 4, 0)) then
                return "Shell the fortress building with the cannon"
            end
        end)

        local SkyArea2 = CreateBossQuest("SkyArea2", "The Tyrant Awakens", "Upper Skylands", {"Wysper",
            "Sky Warlord",
            "Tyrant"
        }, function()
            local skyArea2 = workspace.Map:FindFirstChild("SkyArea2")
            local v9 = HitHiddenTriggers
            local tbl10 = {}
            local tyrantClouds = skyArea2 and skyArea2:FindFirstChild("TyrantClouds")
            skyArea2 = skyArea2 and skyArea2:FindFirstChild("BonusMoment_Locations")
            tbl10[1] = tyrantClouds
            tbl10[2] = skyArea2
            if v9(tbl10) then
                return "Break the dark clouds"
            end
        end)

        local SkyArea22 = CreateBossQuest("SkyArea2", "Echoes Through the Clouds", "Upper Skylands", { "Thunder God", "Lightning God" }, function()
            local v9 = GetHiddenState("Echoes Through the Clouds", function(arg, arg2, arg3, arg4, arg5, arg6, arg7)
                if arg2 == "Listen" and type(arg3) == "table" and type(arg4) == "number" and type(arg5) == "number" then
                    arg.round = { notes = arg3, start = arg4, beat = arg5, good = tonumber(arg7) or 0.7 }
                    arg.listen = tick()
                elseif arg2 == "Finale" or arg2 == "Witness" or arg2 == "SetActive" then
                    arg.round = nil
                end
            end)

            local goldenBell = workspace.Map:FindFirstChild("SkyArea2") and workspace.Map.SkyArea2:FindFirstChild("Golden Bell")

            if goldenBell then
                goldenBell = goldenBell:FindFirstChild("Bell", true) or goldenBell:FindFirstChildWhichIsA("BasePart", true)
            end

            if not goldenBell then
                return
            end

            if not HiddenSettle(goldenBell.Position + Vector3.new(0, 2, 7), 10) then
                return "Go to the Golden Bell"
            end
            local round = v9.round
            local flag

            if round then
                local n = round.start + #round.notes * round.beat
                flag = workspace:GetServerTimeNow() < n
            else
                flag = round
            end

            if flag then
                v9.round = nil
                PlayHiddenBellTune(round, goldenBell)
                return "Play the bell tune (" .. #round.notes .. " notes)"
            end

            local flag2 = tick() < (HiddenEvent.bellQuiet or 0)

            if not flag2 then
                flag2 = tick() - (v9.listen or 0) < 12
            end

            if flag2 then
                return "Listen to the bell"
            end
            EquipHiddenWeapon("Melee")
            HiddenModules.RegisterAttack:FireServer(0.3)
            HiddenModules.RegisterHit:FireServer(goldenBell)
            task.wait(1)
            return "Ring the Golden Bell"
        end)

        local v9 = CreateBossQuest("Underwater City", "Pearl of the Deep", "Underwater City", { "Fishman Lord" }, function(arg)
            if not HiddenEvent.clamListener then
                HiddenEvent.clamListener = ListenHiddenMoment("Pearl of the Deep", function(arg2, arg3)
                    if arg2 == "ClamRespawned" and HiddenEvent.openedClams then
                        HiddenEvent.openedClams[arg3] = nil
                    elseif arg2 == "SetActive" or arg2 == "Loaded" then
                        HiddenEvent.openedClams = {}
                    end
                end)
            end

            HiddenEvent.openedClams = HiddenEvent.openedClams or {}
            if os.date("!*t").min >= 45 then
                return "Saving the clams for the XX:00 Fishman Lord window", true
            end
            local position = localPlayer.Character:GetPivot().Position

            for _, child in ipairs(workspace.Enemies:GetChildren()) do
                if IsHiddenTarget(child) and string.find(child.Name, "Mimic") and (child:GetPivot().Position - position).Magnitude < 300 then
                    KillHiddenEnemy(child)
                    return "Defeat the mimic clam"
                end
            end

            local v9 = nil
            local v10 = nil

            for _, v11 in ipairs(game:GetService("CollectionService"):GetTagged("PearlClam")) do
                local isBasePart = v11:IsA("BasePart") and v11 or v11:FindFirstChildWhichIsA("BasePart", true)

                if isBasePart and v11:IsDescendantOf(workspace) and not HiddenEvent.openedClams[v11] then
                    local v12 = localPlayer:DistanceFromCharacter(isBasePart.Position)

                    if not v9 or v12 < v9 then
                        v9 = v12
                        v10 = v11
                    end
                end
            end

            if not v10 then
                local v11 = FindHiddenBoss({ "Fishman Lord" }, position)
                if v11 then
                    KillHiddenEnemy(v11)
                    return "Defeat Fishman Lord while the clams refill"
                end
                return "Waiting for the clams to reappear", true
            end

            if HiddenSettle((v10:IsA("BasePart") and v10 or v10:FindFirstChildWhichIsA("BasePart", true)).CFrame * Vector3.new(0, 0, -3.5) + Vector3.new(0, 2, 0), 9) then
                local response = arg:InvokeServer("OpenClam", v10)
                HiddenEvent.openedClams[v10] = tick()
                HiddenEvent.arrived = nil

                if response == "Black" then
                    task.wait(1.5)

                    for i_ = 1, 5 do
                        if arg:InvokeServer("ClaimPearl") == true then
                            HiddenEvent.awakened["Pearl of the Deep"] = tick()
                            HiddenNotify("Found the black pearl, the Fishman Lord awakens", nil, "found")
                            break
                        else
                            task.wait(1)
                        end
                    end
                end
            end

            return "Search the clams for the black pearl"
        end)

        local v10 = CreateBossQuest("Pirate Village", "Chef's Kiss", "Pirate Village", { "Chef" }, RunChefsKiss, RunChefsKiss)

        local Prison = CreateBossQuest("Prison", "Lever Jailbreak", "Prison", { "Warden" }, function(arg)
            local bonusMomentLocations = workspace.Map.Prison:FindFirstChild("BonusMoment_Locations", true)
            bonusMomentLocations = bonusMomentLocations and bonusMomentLocations:FindFirstChild("Levers")
            if not bonusMomentLocations then
                return
            end
            local tbl10 = {}

            for _, child in ipairs(bonusMomentLocations:GetChildren()) do
                local lever = child:FindFirstChild("Lever")

                if lever then
                    table.insert(tbl10, lever)
                end
            end

            table.sort(tbl10, function(arg2, arg3)
                if math.abs(arg2.Position.X - arg3.Position.X) <= 0.001 then
                    return arg2.Position.Z < arg3.Position.Z
                end
                return arg2.Position.X < arg3.Position.X
            end)

            local leverPuzzle = HiddenEvent.leverPuzzle or { known = {}, pulled = 0, wrong = {} }
            HiddenEvent.leverPuzzle = leverPuzzle
            local v11

            if leverPuzzle.pulled < #leverPuzzle.known then
                v11 = leverPuzzle.known[leverPuzzle.pulled + 1]
            else
                local tbl11 = { 2, 3, 4, 1 }

                for i_ = 1, #tbl10 do
                    if not table.find(tbl11, i_) then
                        table.insert(tbl11, i_)
                    end
                end

                v11 = tbl11[#leverPuzzle.known + 1]
                local flag = v11 and v11 <= #tbl10 and not table.find(leverPuzzle.known, v11) and not leverPuzzle.wrong[#leverPuzzle.known + 1 .. ":" .. v11]
                local v12 = nil

                if not flag then
                    v11 = v12
                end

                for _, v13 in ipairs(tbl11) do
                    if not v11 then
                        if v13 <= #tbl10 and not table.find(leverPuzzle.known, v13) and not leverPuzzle.wrong[#leverPuzzle.known + 1 .. ":" .. v13] then
                            v11 = v13
                        end

                        continue
                    end

                    break
                end
            end

            if not v11 then
                HiddenEvent.leverPuzzle = nil
                return
            end
            local vector = Vector3.zero

            for _, v12 in ipairs(tbl10) do
                vector += v12.Position / #tbl10
            end

            HiddenEvent.stallGrace = tick() + 5

            if HiddenSettle(vector + Vector3.new(0, 3, 8), 12) then
                local response = arg:InvokeServer("Pull", v11)
                local result = type(response) == "table" and response.Result or response

                if result == "Accepted" then
                    if leverPuzzle.pulled == #leverPuzzle.known then
                        table.insert(leverPuzzle.known, v11)
                    end

                    leverPuzzle.pulled = leverPuzzle.pulled + 1
                elseif result == "Solved" then
                    HiddenEvent.leverPuzzle = nil
                elseif result == "Reset" then
                    if leverPuzzle.pulled == #leverPuzzle.known then
                        leverPuzzle.wrong[#leverPuzzle.known + 1 .. ":" .. v11] = true
                    end

                    leverPuzzle.pulled = 0
                end

                task.wait(0.4)
            end

            return "Solve the lever puzzle (" .. #leverPuzzle.known .. "/" .. #tbl10 .. ")"
        end)

        tbl9[1] = Jungle
        tbl9[2] = v6
        tbl9[3] = v7
        tbl9[4] = Fountain
        tbl9[5] = v8
        tbl9[6] = SkyArea2
        tbl9[7] = SkyArea22
        tbl9[8] = v9
        tbl9[9] = v10
        tbl9[10] = Prison

        tbl9[11] = {
            Island = "Prison",
            Name = "Escape from Alcatraz",
            Run = function(arg)
                local prisoners = arg.MiscData and arg.MiscData.Prisoners
                prisoners = type(prisoners) == "table" and prisoners or {}
                local prisonerKey = HiddenEvent.prisonerKey
                local v11 = prisonerKey and prisoners[prisonerKey]

                if not v11 or typeof(v11.Model) ~= "Instance" or not v11.Model.Parent then
                    local v12 = nil
                    prisonerKey = nil
                    v11 = nil

                    for k, prisoner in pairs(prisoners) do
                        local model = prisoner.Model

                        if typeof(model) == "Instance" and model.Parent then
                            local v13 = localPlayer:DistanceFromCharacter(model:GetPivot().Position)

                            if not v12 or v13 < v12 then
                                v12 = v13
                                prisonerKey = k
                                v11 = prisoner
                            end
                        end
                    end

                    HiddenEvent.prisonerKey = prisonerKey
                end

                if not v11 then
                    return "Waiting for prisoners to escape", true
                end
                local model = v11.Model
                local flag = HiddenEvent.provoked == model

                if flag then
                    flag = tick() - (HiddenEvent.provokedAt or 0) > 25
                end

                if flag then
                    HiddenEvent.provoked = nil
                end

                if HiddenEvent.provoked ~= model then
                    local n = model:GetPivot() * CFrame.new(0, 1.5, 6)

                    if localPlayer:DistanceFromCharacter(model:GetPivot().Position) > 12 then
                        HiddenMove(n)
                    else
                        HiddenHold(n)
                        HiddenEvent.provokeTry = HiddenEvent.provokeTry or {}

                        if tick() - (HiddenEvent.provokeTry[prisonerKey] or 0) > 1.5 then
                            HiddenEvent.provokeTry[prisonerKey] = tick()
                            arg:InvokeServer("Provoke", prisonerKey)
                            local v12 = HiddenEvent
                            local v13 = HiddenEvent
                            local now = tick()
                            v12.provoked = model
                            v13.provokedAt = now
                        end
                    end

                    return "Confront the escaping prisoner (" .. tostring(prisonerKey) .. ")"
                end

                HiddenEvent.stallGrace = tick() + 5
                local humanoidRootPart = model:FindFirstChild("HumanoidRootPart") or model.PrimaryPart

                if humanoidRootPart then
                    HitHiddenPart(humanoidRootPart)

                    if model:FindFirstChildOfClass("Humanoid") then
                        SizePart(model)
                        pcall(BringMob, model)
                        UsedualFlock()
                        local cFrame = humanoidRootPart.CFrame
                        getgenv().AimPos = cFrame
                        HiddenMove(GetHiddenFarmCFrame(model))
                        getgenv().ClickM1(model, true)
                    end
                end

                return "Catch the prisoner (" .. tostring(prisonerKey) .. ")"
            end,
        }

        tbl9[12] = {
            Island = "Prison",
            Name = "Don Megalo",
            Run = function(arg)
                local v11 = GetHiddenState("Don Megalo", function(arg2, arg3, stage)
                    if arg3 == "Stage" then
                        arg2.stage = stage
                    elseif arg3 == "GateUnlocked" then
                        arg2.gateOpen = true
                    end
                end)

                if tick() - (v11.initialized or 0) > 30 then
                    v11.initialized = tick()
                    arg:FireServer("Init")
                    task.wait(1)
                end

                local v12 = FindHiddenEnemyMatch({ "Megalo Guard", "Bouncer" }, Vector3.new(5277, 5, 743), 900)
                if v12 then
                    KillHiddenEnemy(v12)
                    return "Defeat " .. v12.Name
                end
                local SharkCape = GetPrisonLocation("SharkCape")

                if SharkCape and v11.gateOpen then
                    if HiddenSettle(SharkCape + Vector3.new(0, 1.5, 3), 8) then
                        arg:FireServer("BouncerReady")
                        local v13 = FindHiddenPromptNear({ workspace.Map.Prison, workspace._WorldOrigin }, SharkCape, 25)

                        if v13 then
                            HoldHiddenPrompt(v13)
                        end

                        if arg:InvokeServer("TakeCape") == true then
                            arg:InvokeServer("ClaimCape")
                            HiddenEvent.checked = 0
                        end

                        task.wait(1)
                    end

                    return "Hold to steal Don Megalo's coat"
                end

                local MegaloGate = GetPrisonLocation("MegaloGate")

                if MegaloGate and not v11.gateOpen then
                    local Key = GetPrisonLocation("Key")

                    if Key and not v11.hasKey then
                        if HiddenSettle(Key + Vector3.new(0, 3, 3), 8) then
                            v11.hasKey = arg:InvokeServer("TakeKey") == true
                            task.wait(1)
                        end

                        return "Find the cell key"
                    end

                    if HiddenSettle(MegaloGate + Vector3.new(0, 3, 4), 8) then
                        v11.gateOpen = arg:InvokeServer("Unlock") == true
                        task.wait(1)
                    end

                    return "Unlock the tower gate"
                end

                return "Waiting for Don Megalo's tower", true
            end,
        }

        tbl9[13] = {
            Island = "Magma Village",
            Name = "Magma Ore Extraction",
            RetryDelay = 600,
            NoMoment = function()
                return RunMagmaOreCave()
            end,
            Run = function(arg)
                local v11 = RunMagmaOreCave()
                if v11 then
                    return v11
                end
                local magmaOreExtraction = HiddenEvent.announced and HiddenEvent.announced["Magma Ore Extraction"]
                local flag = not arg.Active

                if flag then
                    flag = not (magmaOreExtraction and tick() - magmaOreExtraction < 900)
                end

                if flag then
                    return "Waiting for the drilling at Magma Village", true
                end
                local backArea = workspace.Map.Magma:FindFirstChild("BackArea")
                backArea = backArea and backArea:FindFirstChild("Elevator")
                backArea = backArea and backArea:FindFirstChild("Part")
                if not backArea then
                    return "Waiting for the drilling at Magma Village", true
                end
                local humanoidRootPart = localPlayer.Character.HumanoidRootPart

                if HiddenGoTo(backArea.Position + Vector3.new(0, 4, 0), 6) then
                    HiddenHold(CFrame.new(backArea.Position + Vector3.new(0, 4, 0)))
                    pcall(firetouchinterest, humanoidRootPart, backArea, 0)
                    task.wait(0.2)
                    pcall(firetouchinterest, humanoidRootPart, backArea, 1)
                    task.wait(3)
                end

                return "Take the mine elevator"
            end,
        }

        tbl9[14] = {
            Island = "Frozen Village",
            Name = "Snowman",
            Run = function(arg)
                return BuildHiddenSnowman(arg)
            end,
        }

        tbl9[15] = {
            Island = "Marine Fortress",
            Name = "Battle Plans",
            RetryDelay = 300,
            Run = function(arg)
                ListenHiddenRaidChat()

                local v11 = GetHiddenState("Battle Plans", function(arg2, arg3)
                    if arg3 == "RaidStart" then
                        arg2.raid = tick()
                        arg2.failed = nil
                    elseif arg3 == "Failed" then
                        arg2.raid = nil
                        arg2.failed = tick()
                    end
                end)

                local position = workspace.Map.MarineBase:GetPivot().Position
                local bonusMomentLocations = workspace.Map.MarineBase:FindFirstChild("BonusMoment_Locations")
                bonusMomentLocations = bonusMomentLocations and bonusMomentLocations:FindFirstChild("PirateShip_Spawn")
                bonusMomentLocations = bonusMomentLocations and bonusMomentLocations.Position or position
                local v12 = ListHiddenRaidShips(bonusMomentLocations)
                local battlePlans = (HiddenEvent.announced or {})["Battle Plans"]
                local raidWarn = HiddenEvent.raidWarn

                if raidWarn then
                    local raidWarn2 = HiddenEvent.raidWarn
                    raidWarn = tick() - raidWarn2 < 900
                end

                raidWarn = raidWarn or battlePlans and tick() - battlePlans < 900
                local raid = v11.raid

                if raid then
                    local raid2 = v11.raid
                    raid = tick() - raid2 < 900
                end

                if not arg.Active and not raid and not raidWarn and #v12 == 0 then
                    LeaveHiddenCannon()
                    return "Waiting for pirates to raid the Marine Fortress", true
                end
                HiddenEvent.stallGrace = tick() + 60
                local v13 = v12[1]

                if v13 and v13.model.Parent then
                    local model = v13.model
                    if not AimHiddenCannon(v13.pos) then
                        return "Boarding the fortress cannon"
                    end

                    if ShootHiddenCannon(v13.pos) then
                        return "Shelling " .. model.Name .. " (" .. #v12 .. " ships left)"
                    end
                    return "Aiming the cannon at " .. model.Name
                end

                if AimHiddenCannon(bonusMomentLocations + Vector3.new(0, 20, 0)) then
                    return "Manning the cannon, waiting for the pirate fleet"
                end
                return "Go to the fortress cannon"
            end,
        }

        tbl9[16] = {
            Island = "Colosseum",
            Name = "Crowd Favorite",
            RetryDelay = 600,
            Run = function()
                local v11 = GetHiddenState("Crowd Favorite", function(arg, arg2, target, fill)
                    if arg2 == "ShowTarget" then
                        arg.target = target
                    elseif arg2 == "Hit" then
                        arg.fill = fill
                    elseif arg2 == "SetActive" then
                        arg.active = target == true
                    end
                end)

                local target = v11.target or workspace:FindFirstChild("Ring")
                local v12 = ipairs
                local descendants = target and target.Parent and HiddenGetDescendantsCached(target) or {}
                local v13 = nil

                for _, descendant in v12(descendants) do
                    if descendant:IsA("BasePart") and descendant:HasTag("M1HitRegistry") then
                        v13 = descendant
                        break
                    else
                        v13 = nil
                    end
                end

                if not v13 then
                    return "Waiting for a Colosseum target", true
                end
                HitHiddenPart(v13)
                if v11.active then
                    return "Crowd show: " .. math.floor((tonumber(v11.fill) or 0) * 100) .. "%"
                end
                return "Hit the ring to start the show"
            end,
        }

        tbl9[17] = {
            Island = "SkyArea2",
            Name = "Temple Intel",
            Run = function(arg)
                return RunHiddenTempleIntel(arg)
            end,
        }

        tbl9[18] = {
            Island = "Pirate Village",
            Name = "Tavern Brawl",
            RetryDelay = 600,
            Run = function(arg)
                local v11 = GetHiddenState("Tavern Brawl", function(arg2, arg3, arg4)
                    if arg3 == "SetAvailable" then
                        arg2.available = arg4 == true
                    elseif arg3 == "BreachStart" then
                        arg2.stage = "breach"
                    elseif arg3 == "DoorsBurst" then
                        arg2.stage = "inside"
                    elseif arg3 == "FightStart" then
                        arg2.stage = "fight"
                    elseif arg3 == "GangUpStart" then
                        arg2.stage = "gang"
                    elseif arg3 == "BrawlersDefeated" then
                        arg2.stage = "defeated"
                    elseif arg3 == "ResetProgress" then
                        arg2.stage = nil
                        arg2.sent = {}
                    end
                end)

                local tavernNEW = workspace.Map.Pirate:FindFirstChild("TavernNEW", true)
                tavernNEW = tavernNEW and tavernNEW:FindFirstChild("TavernDoor", true)
                local position = tavernNEW and tavernNEW:GetPivot().Position or Vector3.new(-1121, 14, 4121)

                if v11.stage == "defeated" then
                    local tavernOwner = workspace.Terrain:FindFirstChild("Tavern Owner")

                    if HiddenSettle(tavernOwner and (tavernOwner:GetPivot() * CFrame.new(0, 0, -4)).Position or position, 6) then
                        arg:FireServer("ClaimReward")
                        arg:FireServer("ExitTavern")
                        HiddenEvent.checked = 0
                        task.wait(1.5)
                    end

                    return "Take the brew from the Bartender"
                end

                v11.sent = v11.sent or {}

                if v11.stage and not v11.sent[v11.stage] then
                    v11.sent[v11.stage] = true

                    if v11.stage == "gang" then
                        arg:FireServer("BeginGangUp")
                    elseif v11.stage == "fight" or v11.stage == "inside" then
                        arg:FireServer("BeginFight")
                    elseif v11.stage == "breach" then
                        arg:FireServer("TakeBreachSpot")
                        task.wait(0.6)
                        arg:FireServer("DoorsKicked")
                    end

                    task.wait(1)
                    return "Start the tavern brawl (" .. v11.stage .. ")"
                end

                for _, child in ipairs(workspace.Enemies:GetChildren()) do
                    if IsHiddenTarget(child) and (child:GetPivot().Position - position).Magnitude < 120 and string.find(child.Name, "Tavern") then
                        KillHiddenEnemy(child)
                        return "Beat up the tavern punks"
                    end
                end

                if v11.stage == "gang" or v11.stage == "fight" or v11.stage == "inside" or v11.stage == "breach" then
                    if tick() - (v11.resent or 0) > 15 then
                        v11.resent = tick()
                        v11.sent[v11.stage] = nil
                    end

                    return "Waiting for the brawlers"
                end

                if not v11.available and not arg.Active then
                    return "Waiting for the tavern brawl (strange winds)", true
                end

                if HiddenSettle(position + Vector3.new(0, 3, 6), 10) then
                    arg:FireServer("Breach")
                    task.wait(2)
                end

                return "Breach the shaking tavern door"
            end,
        }

        tbl9[19] = {
            Island = "Fountain",
            Name = "Sewer Gangs",
            RetryDelay = 600,
            Precheck = function()
                local clockTime = game:GetService("Lighting").ClockTime
                if clockTime >= 18 or clockTime < 6 then
                    return true
                end
                return false, "waiting for night time"
            end,
            Run = function(arg)
                local v11 = GetHiddenState("Sewer Gangs", function(arg2, arg3, arg4)
                    if arg3 == "TreasureReady" and typeof(arg4) == "CFrame" then
                        arg2.chest = arg4.Position
                    end
                end)

                if v11.chest then
                    if HiddenSettle(v11.chest + Vector3.new(0, 3, 0), 5) then
                        if arg:InvokeServer("ClaimTreasure") == true then
                            v11.chest = nil
                            HiddenEvent.checked = 0
                        end

                        task.wait(1)
                    end

                    return "Claim the gang's treasure"
                end

                local sewerSystem = workspace.Map:FindFirstChild("SewerSystem")

                if sewerSystem and (localPlayer:GetAttribute("CurrentLocation") == "Sewers" or localPlayer.Character:GetPivot().Position.Y < -300) then
                    local position = localPlayer.Character:GetPivot().Position

                    for _, child in ipairs(workspace.Enemies:GetChildren()) do
                        if IsHiddenTarget(child) and (child:GetPivot().Position - position).Magnitude < 700 then
                            KillHiddenEnemy(child)
                            return "Fight Megalo's sewer gang"
                        end
                    end

                    if HitHiddenTriggers({ sewerSystem:FindFirstChild("BreakableWalls", true) }) then
                        return "Break through the sewer walls"
                    end
                    local sewerEnemyRooms = sewerSystem:FindFirstChild("SewerEnemyRooms", true)
                    HiddenEvent.sewerRoom = (HiddenEvent.sewerRoom or 0) % math.max(#(sewerEnemyRooms and sewerEnemyRooms:GetChildren() or {}), 1) + 1
                    local v12

                    if sewerEnemyRooms then
                        local sewerRoom = HiddenEvent.sewerRoom
                        v12 = sewerEnemyRooms:GetChildren()[sewerRoom]
                    else
                        v12 = sewerEnemyRooms
                    end

                    if v12 then
                        HiddenGoTo(v12:GetPivot().Position + Vector3.new(0, 5, 0), 20)
                        task.wait(2)
                    end

                    return "Search the sewers"
                end

                local cranes = workspace.Map.Fountain:FindFirstChild("Cranes")
                local sewerEntrancePrompt = cranes and cranes:FindFirstChild("SewerEntrancePrompt", true)
                cranes = cranes and cranes:FindFirstChild("CraneBonus")
                local sewerEntrance = workspace.Map.Fountain:FindFirstChild("SewerEntrance")

                if cranes and sewerEntrance and cranes:GetAttribute("SewerEntranceLifted") then
                    HiddenMove(CFrame.new(sewerEntrance.Position + Vector3.new(0, 1, 0)))
                    local humanoidRootPart = localPlayer.Character.HumanoidRootPart

                    pcall(function()
                        firetouchinterest(humanoidRootPart, sewerEntrance, 0)
                        firetouchinterest(humanoidRootPart, sewerEntrance, 1)
                    end)

                    task.wait(8)
                    return "Drop into the sewer entrance"
                end

                if sewerEntrancePrompt and sewerEntrancePrompt.Enabled then
                    if HiddenSettle(sewerEntrancePrompt.Parent.WorldPosition + Vector3.new(0, 3, 0), 6) then
                        HoldHiddenPrompt(sewerEntrancePrompt)
                        local now = tick()

                        while true do
                            task.wait(0.3)
                            if not (cranes and cranes:GetAttribute("SewerEntranceLifted") or tick() - now > 5) then
                                continue
                            end
                            break
                        end
task.wait(2.6)
                    end

                    return "Lift the crane over the sewer"
                end

                return "The sewers only open at night", true
            end,
        }

        tbl9[20] = {
            Island = "Jungle",
            Name = "The Thieving Monkey",
            RetryDelay = 600,
            Run = function(arg)
                local v11 = GetHiddenState("The Thieving Monkey", function(arg2, arg3, footprints, arg4)
                    if arg3 == "Footprints" then
                        footprints = type(footprints) == "table" and footprints or nil
                        arg2.footprints = footprints
                    elseif arg3 == "HatState" then
                        arg2.ownsHat = footprints == true

                        if arg2.ownsHat then
                            arg2.pickup = nil
                        end
                    elseif arg3 == "HatDropped" then
                        local position = typeof(footprints) == "CFrame" and footprints.Position
                        local flag

                        if position then
                            flag = position
                        else
                            flag = typeof(footprints) == "Vector3" and footprints
                        end

                        arg2.pickup = flag or typeof(arg4) == "CFrame" and arg4.Position or typeof(arg4) == "Vector3" and arg4 or nil
                        arg2.dropped = tick()
                    elseif arg3 == "ClearHatPickup" then
                        arg2.pickup = nil
                    elseif arg3 == "MonkeyFalling" then
                        arg2.monkey = typeof(footprints) == "Instance" and footprints or arg2.monkey
                        arg2.landed = tick()
                    elseif arg3 == "MonkeyLanded" then
                        arg2.landed = tick()
                    elseif arg3 == "MonkeyRetreat" or arg3 == "MonkeyDefeated" then
                        arg2.landed = nil
                    end
                end)

                local flag = not v11.landed and not v11.pickup

                if flag then
                    flag = tick() - (v11.initialized or 0) > 30
                end

                if flag then
                    v11.initialized = tick()
                    arg:FireServer("Initialize")
                    task.wait(1)
                end

                if v11.ownsHat or localPlayer.Backpack:FindFirstChild("Adventurer's Hat") or localPlayer.Character:FindFirstChild("Adventurer's Hat") then
                    v11.pickup = nil

                    if HiddenSettle((GetNpcPosition("Adventurer") or Vector3.new(-1680, 48, 175)) + Vector3.new(0, 1.5, 4), 8) then
                        arg:FireServer("ReturnHat")
                        task.wait(1)

                        if not arg.Completed then
                            pcall(TalkHiddenNpc, "Adventurer", { "Return the hat", "You're welcome." })
                        end

                        HiddenEvent.checked = 0
                        task.wait(1.5)
                    end

                    return "Return the hat to the Adventurer"
                end

                local adventurerSHat = workspace._WorldOrigin:FindFirstChild("Adventurer's Hat")
                local handle = adventurerSHat and adventurerSHat:FindFirstChild("Handle")

                if handle then
                    v11.pickup = v11.pickup or handle.Position
                end

                if v11.pickup then
                    local position = handle and handle.Position or v11.pickup

                    if HiddenGoTo(position + Vector3.new(0, 2, 0), 8) then
                        HiddenHold(CFrame.new(position + Vector3.new(0, 2, 0)))
                        handle = handle and handle:FindFirstChildOfClass("ProximityPrompt")

                        if handle and handle.Enabled then
                            pcall(fireproximityprompt, handle)
                        else
                            arg:FireServer("ClaimHat")
                        end

                        task.wait(1)
                    end

                    local flag2 = not adventurerSHat

                    if flag2 then
                        flag2 = tick() - (v11.dropped or 0) > 20
                    end

                    if flag2 then
                        v11.pickup = nil
                    end

                    return "Pick up the Adventurer's Hat"
                end

                local v12 = nil

                for _, child in ipairs(workspace.Enemies:GetChildren()) do
                    local flag2 = child.Name == "Monkey"

                    if flag2 then
                        local name_ = localPlayer.Name
                        flag2 = child:GetAttribute("LocalEnemy") == name_
                    end

                    if flag2 then
                        v12 = child
                        break
                    else
                        v12 = nil
                    end
                end

                local humanoidRootPart = v12 and v12:FindFirstChild("HumanoidRootPart")

                if humanoidRootPart and v11.landed then
                    HiddenEvent.stallGrace = tick() + 5

                    if HiddenGoTo(humanoidRootPart.Position + Vector3.new(0, 2, 4), 12) then
                        HiddenHold(humanoidRootPart.CFrame * CFrame.new(0, 2, 4))
                        EquipHiddenWeapon("Melee")

                        if os.clock() - (HiddenEvent.lastHit or 0) >= 0.4 then
                            HiddenEvent.lastHit = os.clock()
                            HiddenModules.RegisterAttack:FireServer(0.3)
                            HiddenModules.RegisterHit:FireServer(humanoidRootPart, { { v12, humanoidRootPart } })
                        end
                    end

                    return "Catch the thieving monkey"
                end

                if not v11.footprints then
                    return "Waiting for the monkey to steal the hat", true
                end
                local vector = Vector3.zero
                local n = 0

                for _, footprint in pairs(v11.footprints) do
                    if typeof(footprint) == "CFrame" then
                        vector += footprint.Position
                        n += 1
                    end
                end

                local position = n > 0 and vector / n or localPlayer.Character:GetPivot().Position
                local v13 = nil
                local v14 = nil

                for _, v15 in ipairs(game:GetService("CollectionService"):GetTagged("ValidMonkeyTree")) do
                    local magnitude = (v15:GetPivot().Position - position).Magnitude

                    if not v13 or magnitude < v13 then
                        v13 = magnitude
                        v14 = v15
                    end
                end

                local v15 = ipairs
                local descendants = v14 and HiddenGetDescendantsCached(v14) or {}
                local v16 = nil

                for _, descendant in v15(descendants) do
                    if descendant.Name == "Leaves" and descendant:IsA("BasePart") and descendant:HasTag("M1HitRegistry") then
                        if not v16 or (descendant.Position - position).Magnitude < (v16.Position - position).Magnitude then
                            v16 = descendant
                        end
                    end
                end

                if v16 then
                    if HiddenGoTo(v16.Position + Vector3.new(0, 0, 6), 10) then
                        HiddenHold(CFrame.new(v16.Position + Vector3.new(0, 0, 6)))
                        HitHiddenPart(v16)
                    end

                    return "Follow the footprints and shake the tree"
                end

                if v14 and HitHiddenTriggers({ v14 }) then
                    return "Follow the footprints and shake the tree"
                end
                return "Follow the monkey footprints", true
            end,
        }

        tbl9[21] = {
            Island = "Underwater City",
            Name = "Fishman Karate",
            Run = function(arg)
                if arg:InvokeServer("Initialize") == true then
                    arg:InvokeServer("Complete")
                    HiddenEvent.checked = 0
                    task.wait(2)
                    return "Bend the light for the Water Kung Fu Teacher"
                end

                return "Waiting for the sealed door", true
            end,
        }

        tbl9[22] = {
            Island = "Underwater City",
            Name = "Beyond the Bubble",
            Run = function(arg)
                local v11 = FindHiddenEnemy({ "Evil Wraith" }, Vector3.new(61696, 532, -1420), 400)
                if v11 then
                    KillHiddenEnemy(v11)
                    return "Clear the evil from the cavern"
                end
                local v12 = game:GetService("CollectionService"):GetTagged("CursedChest")[1]

                if v12 then
                    local isBasePart = v12:IsA("BasePart") and v12 or v12:FindFirstChildWhichIsA("BasePart", true)

                    if isBasePart and HiddenSettle(isBasePart.Position + Vector3.new(0, 3, 0), 9) then
                        arg:InvokeServer("OpenChest")
                        HiddenEvent.checked = 0
                        task.wait(2)
                    end

                    return "Open the cursed chest"
                end

                HiddenGoTo(Vector3.new(61696, 532, -1420), 30)
                return "Ride the bubble to the cavern", localPlayer:DistanceFromCharacter(Vector3.new(61696, 532, -1420)) < 40
            end,
        }

        tbl9[23] = {
            Island = "Magma Village",
            Name = "Evil Slimes",
            Run = function()
                local bonusMomentLocations = workspace.Map.Magma:FindFirstChild("BonusMoment_Locations")
                bonusMomentLocations = bonusMomentLocations and bonusMomentLocations:FindFirstChild("SlimeGeyser")
                if not bonusMomentLocations then
                    return "Waiting for the slime geyser", true
                end
                local position = bonusMomentLocations:GetPivot().Position
                local v11 = nil

                for _, child in ipairs(workspace.Enemies:GetChildren()) do
                    if string.find(child.Name, "Slime") and IsHiddenTarget(child) and (child:GetPivot().Position - position).Magnitude < 400 then
                        v11 = child
                        break
                    else
                        v11 = nil
                    end
                end

                if v11 then
                    KillHiddenEnemy(v11)
                    return "Defeat the Evil Slimes"
                end
                local tbl10 = {}

                for _, descendant in ipairs(HiddenGetDescendantsCached(bonusMomentLocations)) do
                    if descendant:IsA("BasePart") and descendant:HasTag("M1HitRegistry") then
                        table.insert(tbl10, descendant)
                    end
                end

                if #tbl10 == 0 then
                    return "Waiting for the slime geyser", true
                end

                table.sort(tbl10, function(arg, arg2)
                    return localPlayer:DistanceFromCharacter(arg.Position) < localPlayer:DistanceFromCharacter(arg2.Position)
                end)

                HitHiddenPart(tbl10[1])
                return "Smash the strange geyser"
            end,
        }

        tbl9[24] = {
            Island = "Sky",
            Name = "Unexpected Guest",
            RetryDelay = 600,
            Run = function(arg)
                local v11 = GetHiddenState("Unexpected Guest", function(arg2, arg3)
                    if arg3 == "Cleared" then
                        arg2.cleared = true
                    elseif arg3 == "VaultGuards" or arg3 == "ArchOpen" then
                        arg2.guards = true
                    elseif arg3 == "AmbushCleared" then
                        arg2.ambushCleared = true
                    elseif arg3 == "VaultOpened" then
                        arg2.vaultOpened = true
                    elseif arg3 == "DoorSealed" or arg3 == "Occupants" then
                        arg2.cleared = nil
                        arg2.guards = nil
                        arg2.ambushCleared = nil
                        arg2.vaultOpened = nil
                    end
                end)

                local skyCastle = workspace.Map.Sky:FindFirstChild("SkyCastle")
                if not skyCastle or not arg.Active then
                    return "Waiting for strangers at the castle", true
                end
                local skyInterior = skyCastle:FindFirstChild("SkyInterior")
                local vault = skyInterior and skyInterior:FindFirstChild("Vault")

                if v11.vaultOpened then
                    local angelicVaultChest = workspace:FindFirstChild("AngelicVaultChest")
                    angelicVaultChest = angelicVaultChest and angelicVaultChest:GetPivot().Position or vault and vault:GetPivot().Position

                    if angelicVaultChest and HiddenSettle(angelicVaultChest + Vector3.new(0, 3, 5), 10) then
                        arg:InvokeServer("TakeChest")
                        HiddenEvent.checked = 0
                        task.wait(1.5)
                    end

                    return "Take the vault treasure"
                end

                local position = skyCastle:GetPivot().Position

                for _, child in ipairs(workspace.Enemies:GetChildren()) do
                    if IsHiddenTarget(child) and (child:GetPivot().Position - position).Magnitude < 350 then
                        KillHiddenEnemy(child)
                        return "Clear out the castle intruders"
                    end
                end

                if v11.code and v11.ambushCleared and vault then
                    if HiddenSettle(vault:GetPivot().Position + Vector3.new(0, 3, 6), 12) then
                        arg:InvokeServer("VaultCodes")
                        arg:InvokeServer("TryCode", v11.code)
                        task.wait(1.5)
                    end

                    return "Open the Angelic Vault (" .. v11.code .. ")"
                end

                skyInterior = skyInterior and skyInterior:FindFirstChild("Letter")

                if skyInterior and not v11.code then
                    if HiddenSettle(skyInterior.Position + Vector3.new(0, 3, 3), 8) then
                        local response = arg:InvokeServer("ReadLetter")
                        v11.code = type(response) == "string" and response or nil
                        task.wait(1)
                    end

                    return "Read the crumpled letter"
                end

                if v11.code and not v11.guards then
                    arg:FireServer("CutsceneDone")
                    arg:FireServer("GuardsOut")
                    task.wait(2)
                    return "Wait for the vault guards"
                end

                local secretDoor = skyCastle:FindFirstChild("SecretDoor")

                if secretDoor and v11.cleared then
                    local n = 0
                    local v12 = nil

                    for _, descendant in ipairs(HiddenGetDescendantsCached(secretDoor)) do
                        if descendant:IsA("BasePart") and descendant.Size.X * descendant.Size.Y * descendant.Size.Z > n then
                            n = descendant.Size.X * descendant.Size.Y * descendant.Size.Z
                            v12 = descendant
                        end
                    end

                    if v12 and HiddenSettle(v12.Position + Vector3.new(0, 0, 4), 10) then
                        arg:FireServer("BreakDoor")
                        task.wait(1.5)
                    end

                    return "Break the secret door"
                end

                HiddenGoTo(position + Vector3.new(0, 20, 0), 60)
                return "Search the castle", true
            end,
        }

        tbl9[25] = {
            Island = "Sky",
            Name = "The Clown's Jewels",
            RetryDelay = 600,
            Run = function(arg)
                local v11 = GetHiddenState("The Clown's Jewels", function(arg2, arg3, arg4, arg5)
                    if arg3 == "CloudStruck" then
                        arg2.chest = typeof(arg5) == "CFrame" and arg5.Position or nil
                        arg2.provoked = nil
                        arg2.ready = nil
                    elseif arg3 == "Restore" then
                        arg2.chest = typeof(arg4) == "CFrame" and arg4.Position or arg2.chest
                    elseif arg3 == "ChestReady" then
                        arg2.ready = typeof(arg4) == "CFrame" and arg4.Position or nil
                    elseif arg3 == "Reset" or arg3 == "Setup" then
                        arg2.chest = nil
                        arg2.ready = nil
                        arg2.provoked = nil
                    end
                end)

                if v11.ready then
                    if HiddenGoTo(v11.ready + Vector3.new(0, 3, 0), 4) then
                        arg:FireServer("Collect")
                        v11.ready = nil
                        HiddenEvent.checked = 0
                        task.wait(1)
                    end

                    return "Collect the Skylands treasure"
                end

                for _, v12 in ipairs(game:GetService("CollectionService"):GetTagged("ClownJewelsGuard")) do
                    local name_ = localPlayer.Name
                    if v12:GetAttribute("LocalEnemy") == name_ and IsHiddenTarget(v12) then
                        KillHiddenEnemy(v12)
                        return "Defeat the Sky Bandits"
                    end
                end

                if v11.chest and localPlayer:DistanceFromCharacter(v11.chest) <= 25 then
                    if workspace:FindFirstChild("ClownJewelsLockedChest") or workspace:FindFirstChild("ClownJewelsChest") then
                        v11.missing = nil
                    else
                        v11.missing = v11.missing or tick()
                        local missing = v11.missing

                        if tick() - missing > 8 then
                            v11.chest = nil
                            v11.missing = nil
                            v11.provoked = nil
                        end
                    end
                end

                if v11.chest then
                    local flag = HiddenSettle(v11.chest + Vector3.new(0, 3, 6), 12)

                    if flag then
                        flag = tick() - (v11.provoked or 0) > 15
                    end

                    if flag then
                        v11.provoked = tick()
                        arg:FireServer("Provoke")
                        task.wait(1)
                        arg:FireServer("BeginFight")
                    end

                    return "Claim the chained chest"
                end

                if not arg.Active then
                    return "The treasure clouds are quiet", true
                end
                local persistentParts = workspace._WorldOrigin:FindFirstChild("PersistentParts")
                local v12 = FindTaggedPartIn(persistentParts and persistentParts:FindFirstChild("ClownJewelsClouds"))
                if v12 then
                    HitHiddenPart(v12)
                    return "Break the treasure cloud"
                end
                return "Waiting for the treasure cloud", true
            end,
        }

        tbl9[26] = {
            Island = "Sky",
            Name = "Electric Fighting Teacher",
            Run = function()
                local v11 = GetChargedClouds()
                local electro = HiddenEvent.electro
                local flag = not electro
                local flag2

                if flag then
                    flag2 = flag
                else
                    local time_ = electro.time
                    flag2 = tick() - time_ > 5
                end

                if flag2 then
                    electro = { time = tick(), state = CommF:InvokeServer("ElectroQuestState") }
                    HiddenEvent.electro = electro
                end

                local vector = GetNpcPosition("Mad Scientist") or Vector3.new(-4628.9, 12, -355.7)

                if electro.state == 4 then
                    if HiddenSettle(vector + Vector3.new(0, 1.5, 4), 8) then
                        if CommF:InvokeServer("DeliverLightningBolt") ~= 1 then
                            CommF:InvokeServer("BuyElectro")
                        end

                        HiddenEvent.electro = nil
                        HiddenEvent.checked = 0
                        task.wait(1.5)
                    end

                    return "Bring the Lightning Bolt to the Mad Scientist"
                end

                if electro.state ~= 1 and electro.state ~= 2 then
                    if HiddenSettle(vector + Vector3.new(0, 1.5, 4), 8) then
                        CommF:InvokeServer("AcceptElectroQuest")
                        HiddenEvent.electro = nil
                        task.wait(1)
                    end

                    return "Ask the Mad Scientist about Electric"
                end

                for k, v12 in pairs(v11) do
                    local M1HitRegistry = nil

                    for _, v13 in ipairs(v12) do
                        if v13.Parent and v13:HasTag("M1HitRegistry") then
                            M1HitRegistry = v13
                            break
                        else
                            M1HitRegistry = nil
                        end
                    end

                    M1HitRegistry = M1HitRegistry or k.Parent and k:HasTag("M1HitRegistry") and k

                    if M1HitRegistry then
                        HitHiddenPart(M1HitRegistry)
                        HiddenEvent.electro.time = tick() - 4
                        return "Strike the charged storm cloud"
                    end

                    v11[k] = nil
                end

                HiddenGoTo(Vector3.new(-5025, 820, -640), 200)
                return "Look for a charged storm cloud", true
            end,
        }

        tbl9[27] = {
            Island = "Fountain",
            Name = "Fountain Pipe Repair",
            Run = function(arg)
                local fountainPipeRepairState = arg.MiscData._fountainPipeRepairState
                local fountainPipeNodes = workspace._WorldOrigin:FindFirstChild("FountainPipeNodes")
                if not fountainPipeRepairState or not fountainPipeNodes or not fountainPipeRepairState.pipes then
                    return "Waiting for the fountain pipes", true
                end

                if not fountainPipeRepairState.fullyRepaired then
                    for _, child in ipairs(fountainPipeNodes:GetChildren()) do
                        local attribute = child:GetAttribute("FountainPipeRepairId")
                        local v11 = attribute and fountainPipeRepairState.pipes[attribute]
                        if v11 and v11.currentSteps ~= 0 then
                            HitHiddenPart(child)
                            return "Rotate " .. attribute .. " (" .. fountainPipeRepairState.repairedCount .. "/" .. fountainPipeRepairState.totalPipes .. ")"
                        end
                    end

                    return "Waiting for the water to flow", true
                end

                local boat = fountainPipeRepairState.boat
                boat = boat and boat:FindFirstChild("FakeVehicleSeat")

                if boat and HiddenSettle(boat.Position + Vector3.new(0, 3, 0), 5) then
                    arg:InvokeServer("TurnIn")
                    HiddenEvent.checked = 0
                    task.wait(3)
                end

                return "Launch the stuck ship"
            end,
        }

        tbl9[28] = {
            Island = "Colosseum",
            Name = "King's Apprentice",
            Run = function(arg)
                local vector = GetNpcPosition("Colosseum Emperor") or Vector3.new(-1846.5, 90, -3333.6)
                local kingSApprentice = workspace:FindFirstChild("King's Apprentice")

                if arg.Progress == 1 then
                    if HiddenSettle(vector + Vector3.new(0, 1.5, 4), 8) then
                        arg:FireServer("Report")
                        task.wait(1.5)
                        HiddenEvent.checked = 0
                    end

                    return "Report to the Emperor"
                end

                local v11 = kingSApprentice and FindHiddenEnemy({"Gladiator",
                    "Upgraded Gladiator",
                    "Supreme Gladiator"
                }, kingSApprentice.StartMatchHitbox.Position, 250)
                if v11 then
                    KillHiddenEnemy(v11)
                    return "Defeat the gladiator waves"
                end

                if not arg.Active then
                    if HiddenSettle(vector + Vector3.new(0, 1.5, 4), 8) then
                        arg:FireServer("Interact")
                        task.wait(1.5)
                    end

                    return "Accept the Emperor's challenge"
                end

                if kingSApprentice and HiddenSettle(kingSApprentice.StartMatchHitbox.Position + Vector3.new(0, 3, 0), 6) then
                    if tick() - (HiddenEvent.matchStarted or 0) > 20 then
                        HiddenEvent.matchStarted = tick()
                        arg:FireServer("StartMatch")
                    end
                end

                return "Step into the arena"
            end,
        }

        tbl9[29] = {
            Island = "Colosseum",
            Name = "Legendary Creator Statues",
            RetryDelay = 1800,
            Precheck = function()
                if not GetHiddenFruitM1() then
                    local v11, v12 = EnsureHiddenFruit("Legendary Creator Statues")
                    if not v11 then
                        NotifyHiddenFruitM1("Legendary Creator Statues")
                        return false, v12 or "needs an eaten Blox Fruit with M1 for the Fruit statue"
                    end
                end

                return true
            end,
            Run = function()
                local podiumModels = workspace.Map.Colosseum:FindFirstChild("PodiumModels")
                if not podiumModels then
                    return "Waiting for the statues", true
                end

                local v11 = GetHiddenState("Legendary Creator Statues", function(arg, arg2, arg3)
                    if typeof(arg3) == "Instance" then
                        arg3 = arg3.Name
                    end

                    if arg2 == "PodiumLit" then
                        arg[arg3] = true
                    elseif arg2 == "PodiumHit" then
                        arg.seen = arg.seen or {}
                        arg.seen[arg3] = (arg.seen[arg3] or 0) + 1
                    elseif arg2 == "PodiumWrong" or arg2 == "Loaded" or arg2 == "Completed" then
                        for _, v11 in ipairs({ "Melee", "Sword", "Fruit", "Gun" }) do
                            arg[v11] = nil
                        end

                        arg.seen = nil
                        arg.tries = nil
                    end
                end)

                for _, v12 in ipairs({ "Sword", "Fruit", "Melee", "Gun" }) do
                    local podiumTouchBox = podiumModels:FindFirstChild(v12)
                    podiumTouchBox = podiumTouchBox and podiumTouchBox:FindFirstChild("PodiumTouchBox")

                    if podiumTouchBox and not v11[v12] then
                        if localPlayer:DistanceFromCharacter(podiumTouchBox.Position) > 12 then
                            HiddenMove(podiumTouchBox.CFrame * CFrame.new(0, 3, 9))
                        else
                            if not HiddenSettle((podiumTouchBox.CFrame * CFrame.new(0, 3, 6)).Position, 10) then
                                return "Go to the " .. v12 .. " statue"
                            end

                            if v12 == "Fruit" then
                                if not GetHiddenFruitM1() then
                                    EnsureHiddenFruit("the Fruit statue")
                                end

                                if not GetHiddenFruitM1() or not EquipHiddenWeapon("Blox Fruit") then
                                    NotifyHiddenFruitM1("the Fruit statue")
                                    HiddenEvent.skipped["Legendary Creator Statues"] = tick() + 1800
                                    return "Need a Blox Fruit with M1 for the Fruit statue", true
                                end

                                UseHiddenSkillAt(podiumTouchBox)
                            elseif v12 == "Gun" then
                                if not ShootHiddenGunAt(podiumTouchBox) then
                                    return "Getting a gun for the Gun statue"
                                end
                            else
                                if not EquipHiddenWeapon(v12) then
                                    return "Need a " .. v12 .. " weapon", true
                                end

                                if os.clock() - (HiddenEvent.lastHit or 0) >= 0.6 then
                                    HiddenEvent.lastHit = os.clock()
                                    HiddenModules.RegisterAttack:FireServer(0.3)
                                    HiddenModules.RegisterHit:FireServer(podiumTouchBox)
                                    v11.tries = v11.tries or {}
                                    v11.tries[v12] = (v11.tries[v12] or 0) + 1
                                    local flag = v11.tries[v12] >= 10

                                    if flag then
                                        flag = not (v11.seen and v11.seen[v12])
                                    end

                                    if flag then
                                        v11[v12] = true
                                    end
                                end
                            end
                        end

                        return "Power the " .. v12 .. " statue"
                    end
                end

                HiddenEvent.checked = 0
                return "Waiting for the statues to answer", true
            end,
        }

        tbl9[30] = {
            Island = "Marine Fortress",
            Name = "Fortress Flagpole",
            Run = function(arg)
                local v11 = GetHiddenState("Fortress Flagpole", function(arg2, arg3, arg4, arg5, arg6, arg7)
                    if arg3 == "Setup" then
                        arg2.flag = typeof(arg4) == "CFrame" and arg4.Position or arg2.flag
                        arg2.rope = typeof(arg5) == "CFrame" and arg5.Position or arg2.rope
                        arg2.hasRope = arg7 == true
                        arg2.time = tick()
                    elseif arg3 == "Started" then
                        arg2.rope = typeof(arg4) == "CFrame" and arg4.Position or arg2.rope
                    elseif arg3 == "RopeTaken" then
                        arg2.hasRope = true
                    end
                end)

                local flag = not v11.time

                if not flag then
                    local time_ = v11.time
                    flag = tick() - time_ > 20
                end

                if flag then
                    v11.time = tick()
                    arg:FireServer("Init")
                    task.wait(1.5)
                    return "Check the flagpole"
                end

                if v11.hasRope and v11.flag then
                    if HiddenSettle(v11.flag + Vector3.new(0, 3, 0), 3) then
                        SetHiddenStep("Raise the flag and dodge the cannons")
                        HoistHiddenFlag(arg, v11.flag + Vector3.new(0, 3, 0))
                        v11.time = nil
                    end

                    return "Raise the flag and dodge the cannons"
                end

                if not arg.Active or not v11.rope then
                    local Parlus = GetNpcPosition("Parlus")

                    if Parlus and HiddenSettle(Parlus + Vector3.new(0, 1.5, 3), 8) then
                        arg:FireServer("Start")
                        task.wait(1.5)
                    end

                    return "Talk to Parlus"
                end

                if HiddenSettle(v11.rope + Vector3.new(0, 3, 0), 6) then
                    arg:FireServer("TakeRope")
                    task.wait(1.5)
                    v11.time = nil
                end

                return "Take the hidden rope"
            end,
        }

        tbl9[31] = {
            Island = "Frozen Village",
            Name = "Breaking the Ice",
            Run = function()
                local iceberg = workspace:FindFirstChild("Iceberg")
                iceberg = iceberg and iceberg:FindFirstChild("IceRock")
                if not iceberg then
                    return "Waiting for the frozen teacher", true
                end
                HitHiddenPart(iceberg)
                return "Break the ice around the Ability Teacher"
            end,
        }

        tbl9[32] = {
            Island = "Middle Town",
            Name = "Early Access",
            RetryDelay = 600,
            Run = function(arg)
                local earlyAccess = HiddenEvent.earlyAccess
                local flag = not earlyAccess

                if not flag then
                    local time_ = earlyAccess.time
                    flag = tick() - time_ > 8
                end

                if flag then
                    earlyAccess = {
                        time = tick(),
                        available = arg:InvokeServer("IsAvailable") == true,
                        stage = arg:InvokeServer("GetState"),
                    }

                    HiddenEvent.earlyAccess = earlyAccess
                end

                local n = tonumber(earlyAccess.stage) or 0

                local function fn(arg2, ...)
                    if not HiddenSettle(arg2, 8) then
                        return
                    end

                    for _, v11 in ipairs({ ... }) do
                        local response, v12 = arg:InvokeServer(v11)

                        if type(v12) == "number" then
                            earlyAccess.stage = v12
                        end

                        task.wait(0.5)
                    end

                    earlyAccess.time = 0
                end

                local robotmegaSuperfan = workspace.NPCs:FindFirstChild("robotmega superfan")
                robotmegaSuperfan = robotmegaSuperfan and robotmegaSuperfan:GetPivot().Position + Vector3.new(0, 1.5, 3) or Vector3.new(-1044.5, 26, 1683)

                if n == 0 then
                    if not earlyAccess.available then
                        return "DevBros are not visiting Middle Town now", true
                    end
                    fn(robotmegaSuperfan, "InteractQuestGiver", "AcceptQuest")
                    return "Talk to robotmega superfan"
                end

                if n == 1 then
                    local earlyAccessBonusMomentAssets = workspace._WorldOrigin:FindFirstChild("EarlyAccessBonusMomentAssets")
                    earlyAccessBonusMomentAssets = earlyAccessBonusMomentAssets and earlyAccessBonusMomentAssets:FindFirstChild("KeySpot")
                    fn(earlyAccessBonusMomentAssets and earlyAccessBonusMomentAssets.Position + Vector3.new(0, 3, 0) or Vector3.new(-1052, 13, 1781), "CollectKey")
                    return "Find the Rear Door Key"
                end

                if n == 2 then
                    fn(Vector3.new(-1091.8, 14, 1806), "InteractMansionDoor")
                    return "Open the rear door"
                end

                if n == 3 then
                    HiddenEvent.infiltration = HiddenEvent.infiltration or tick()
                    local infiltration = HiddenEvent.infiltration

                    if tick() - infiltration > 9 then
                        HiddenEvent.infiltration = nil
                        fn(localPlayer.Character:GetPivot().Position, "FinishInfiltration")
                    end

                    return "Sneak into the dev room"
                end

                if n == 4 then
                    fn(robotmegaSuperfan, "InteractQuestGiver", "ClaimReward")
                    return "Report to robotmega superfan"
                end
                return "Waiting for Early Access", true
            end,
        }

        tbl9[33] = {
            Island = "Middle Town",
            Name = "Lookout",
            RetryDelay = 1200,
            Run = function(arg)
                local lookout = HiddenEvent.lookout
                local flag = not lookout

                if not flag then
                    local time_ = lookout.time
                    flag = tick() - time_ > 10
                end

                if flag then
                    local response = arg:InvokeServer("GetProgress")
                    lookout = { time = tick(), progress = type(response) == "table" and response or nil }
                    HiddenEvent.lookout = lookout
                end

                local progress = lookout.progress
                if not progress then
                    return "Waiting for Experienced Captain", true
                end

                if progress.Unlocked then
                    local experiencedCaptain = workspace.NPCs:FindFirstChild("Experienced Captain")
                    if experiencedCaptain and HiddenSettle(experiencedCaptain:GetPivot().Position + Vector3.new(0, 1.5, 4), 10) then
                        HiddenEvent.lookout = nil
                        return RunHiddenLookout(arg)
                    end
                    return "Go to the Experienced Captain for lookout duty"
                end

                if (progress.SecondsRemaining or 0) > 0 then
                    local time_ = lookout.time
                    local n = progress.SecondsRemaining - tick() - time_

                    if n > 300 then
                        HiddenEvent.retryOverride = HiddenEvent.retryOverride or {}
                        HiddenEvent.retryOverride.Lookout = n - 60
                    end

                    return "Captain needs time (" .. FormatMagnetTime(math.max(0, n)) .. ")", n > 300
                end

                local experiencedCaptain = workspace.NPCs:FindFirstChild("Experienced Captain")

                if experiencedCaptain and HiddenSettle(experiencedCaptain:GetPivot().Position + Vector3.new(0, 1.5, 4), 10) then
                    arg:InvokeServer("AdvanceIntroduction")
                    HiddenEvent.lookout = nil
                    task.wait(1)
                end

                return "Talk to Experienced Captain (" .. (progress.IntroVisits or 0) .. "/3)"
            end,
        }

        tbl9[34] = {
            Island = "Middle Town",
            Name = "X Marks The Spot",
            Run = function(arg)
                local v11 = GetHiddenState("X Marks The Spot", function(arg2, arg3, stage, arg4, arg5, arg6, arg7)
                    if arg3 == "State" then
                        arg2.stage = stage
                        arg2.target = typeof(arg4) == "CFrame" and arg4.Position or nil
                        arg2.piece = typeof(arg7) == "CFrame" and arg7.Position or nil
                    elseif arg3 == "Setup" or arg3 == "MapDropped" then
                        stage = arg3 == "Setup" and stage or arg4
                        arg2.pickup = typeof(stage) == "CFrame" and stage.Position or arg2.pickup
                    end
                end)

                local flag = not v11.stage

                if not flag then
                    flag = tick() - (v11.initialized or 0) > 60
                end

                if flag then
                    v11.initialized = tick()
                    arg:FireServer("Initialize")
                    task.wait(1.5)
                    return "Read treasure map state"
                end

                if v11.stage == "Tree" then
                    local v12 = FindTaggedPartIn(workspace.Map:FindFirstChild("Town"))

                    if v12 then
                        HitHiddenPart(v12)
                    end

                    return "Shake the tree for the map"
                end
if v11.stage == "Pickup" and v11.pickup then
                    if HiddenSettle(v11.pickup + Vector3.new(0, 2, 0), 6) then
                        arg:FireServer("PickupMap")
                        task.wait(1.5)
                    end

                    return "Pick up Treasure Map"
                end

                if v11.stage == "Map" and v11.piece then
                    if HiddenSettle(v11.piece + Vector3.new(0, 2, 0), 6) then
                        arg:FireServer("CollectCheckpoint")
                        task.wait(1.5)
                    end

                    return "Collect broken map piece"
                end

                if v11.stage == "Dig" and v11.target then
                    local v12 = FindTaggedPartNear(v11.target, 4)

                    if v12 then
                        HitHiddenPart(v12)
                    else
                        HiddenGoTo(v11.target + Vector3.new(0, 3, 5), 6)
                    end

                    return "Dig at the X"
                end

                if v11.stage == "Chest" then
                    local persistentParts = workspace._WorldOrigin:FindFirstChild("PersistentParts")
                    persistentParts = persistentParts and persistentParts:FindFirstChild("Buried Treasure")
                    local openPrompt = persistentParts and persistentParts:FindFirstChild("OpenPrompt", true)

                    if openPrompt and HiddenSettle(openPrompt.Parent.Position + Vector3.new(0, 2, 3), 6) then
                        fireproximityprompt(openPrompt)
                        task.wait(1.5)
                    end

                    return "Open Buried Treasure"
                end

                if v11.stage == "Enemies" then
                    local v12 = FindHiddenEnemy({ "Desert Skeleton" }, v11.target or localPlayer.Character:GetPivot().Position, 300)

                    if v12 then
                        KillHiddenEnemy(v12)
                    end

                    return "Defeat treasure guards"
                end

                return "Waiting for treasure", true
            end,
        }

        tbl9[35] = {
            Island = "Pirate Village",
            Name = "Windmill Maintenance",
            Run = function()
                local windmillRig = workspace.Map.Pirate:FindFirstChild("WindmillRig")
                windmillRig = windmillRig and windmillRig:FindFirstChild("Windmill_rig")
                if not windmillRig then
                    return "Waiting for windmill", true
                end

                if not EquipHiddenWeapon("Sword") then
                    return "Need a sword to cut the ropes", true
                end

                if not HiddenEvent.windmill then
                    HiddenEvent.windmill = { cut = {} }

                    HiddenEvent.windmill.connection = ListenHiddenMoment("Windmill Maintenance", function(arg, arg2)
                        if arg == "RopeCut" then
                            HiddenEvent.windmill.cut[arg2] = true
                        end
                    end)
                end

                for i_ = 1, 5 do
                    local v11 = windmillRig:FindFirstChild("Rope" .. i_ .. "A")

                    if v11 and not HiddenEvent.windmill.cut["Rope" .. i_] and v11.Transparency < 1 then
                        if localPlayer:DistanceFromCharacter(v11.Position) > 12 then
                            HiddenMove(v11.CFrame * CFrame.new(0, 0, 5))
                        elseif os.clock() - (HiddenEvent.lastHit or 0) >= 0.6 then
                            HiddenEvent.lastHit = os.clock()
                            HiddenModules.RegisterAttack:FireServer(0.3)
                            HiddenModules.RegisterHit:FireServer(v11)
                        end

                        return "Cut windmill rope " .. i_ .. "/5"
                    end
                end

                return "Waiting for windmill to spin", true
            end,
        }

        tbl9[36] = {
            Island = "Jungle",
            Name = "Zipline Repair",
            Run = function(arg)
                local zipline = HiddenEvent.zipline
                local flag = not zipline

                if not flag then
                    local time_ = zipline.time
                    flag = tick() - time_ > 30
                end

                if flag then
                    local v11 = nil

                    v11 = ListenHiddenMoment("Zipline Repair", function(arg2, arg3, arg4, arg5, arg6, arg7, arg8)
                        if arg2 == "Setup" and typeof(arg3) == "CFrame" then
                            HiddenEvent.zipline = { time = tick(), pickup = arg3.Position, target = arg7, source = arg8 }
                            v11:Disconnect()
                        end
                    end)

                    arg:FireServer("Initialize")
                    task.wait(2)

                    if v11.Connected then
                        v11:Disconnect()
                    end

                    return "Locate grappling hook"
                end

                local character = localPlayer.Character
                local grapplingHook = character:FindFirstChild("Grappling Hook") or localPlayer.Backpack:FindFirstChild("Grappling Hook")

                if not grapplingHook then
                    if HiddenSettle(zipline.pickup + Vector3.new(0, 2, 0), 6) then
                        arg:FireServer("PickupTool")
                        task.wait(1.5)
                    end

                    return "Pick up grappling hook"
                end

                if HiddenSettle(zipline.source + Vector3.new(0, 4, 0), 6) then
                    if grapplingHook.Parent ~= character then
                        character.Humanoid:EquipTool(grapplingHook)
                        task.wait(0.5)
                    end

                    local position = character.HumanoidRootPart.Position
                    local target = zipline.target
                    local v11 = require(ReplicatedStorage.Util.Trajectory).getArcAim(position, target)
                    arg:InvokeServer("Throw", "Grappling Hook", v11)
                    HiddenEvent.checked = 0
                    task.wait(2)
                end

                return "Throw hook to the zipline"
            end,
        }

        tbl9[37] = {
            Island = "Desert",
            Name = "Archaeologist's Tablet",
            Run = function()
                local archaeologistSTablet = workspace:FindFirstChild("Archaeologist's Tablet")
                if not archaeologistSTablet then
                    return "Waiting for tablet", true
                end

                for _, child in ipairs(archaeologistSTablet.Pillars:GetChildren()) do
                    local attribute = child:GetAttribute("NumHits") or 0
                    if attribute < 3 then
                        HitHiddenPart(child:FindFirstChild("SandLayer" .. attribute + 1) or child.SandLayer3)
                        return "Clear sand " .. child.Name .. " (" .. attribute .. "/3)"
                    end
                end

                return "Waiting for completion", true
            end,
        }

        tbl9[38] = {
            Island = "Desert",
            Name = "Rescue Hasan",
            RetryDelay = 600,
            Run = function(arg)
                local hasan = workspace.NPCs:FindFirstChild("Hasan")
                local position = hasan and hasan:GetPivot().Position or Vector3.new(1308, 23, 4492)

                if (arg.Progress or 0) >= 1 then
                    hasan = hasan and HiddenSettle(position + Vector3.new(0, 1.5, 4), 10)

                    if hasan then
                        arg:FireServer("Interact")
                        HiddenEvent.checked = 0
                        task.wait(1.5)
                    end

                    return "Talk to Hasan"
                end

                local v11 = FindHiddenEnemy({ "Desert Skeleton" }, Vector3.new(1300, 15, 4460), 250)

                if v11 then
                    HiddenEvent.farmHeight = 25
                    KillHiddenEnemy(v11)
                    HiddenEvent.farmHeight = nil
                    HiddenEvent.hasanTries = 0
                    HiddenEvent.waveStarted = tick()
                    return "Kill Desert Skeleton"
                end

                local rescueHasan = workspace:FindFirstChild("Rescue Hasan")
                rescueHasan = rescueHasan and rescueHasan:FindFirstChild("CutsceneTrigger")
                if not rescueHasan then
                    return "Waiting for the pyramid scene", true
                end

                if tick() - (HiddenEvent.hasanHelped or 0) < 90 then
                    HiddenEvent.stallGrace = tick() + 20
                    return "Waiting for Hasan's skeletons to come out of the coffins"
                end
                local flag = (HiddenEvent.hasanTries or 0) >= 2
                local flag2

                if flag then
                    flag2 = (HiddenEvent.hasanTries or 0) < 4
                else
                    flag2 = flag
                end

                if flag2 and hasan then
                    if HiddenSettle(position + Vector3.new(0, 1.5, 4), 10) then
                        arg:FireServer("Interact")
                        HiddenEvent.checked = 0
                        HiddenEvent.hasanTries = (HiddenEvent.hasanTries or 0) + 1
                        task.wait(1.5)
                    end

                    return "Talk to Hasan to claim the reward"
                end

                if (HiddenEvent.hasanTries or 0) >= 4 then
                    HiddenEvent.hasanTries = 0
                    HiddenEvent.skipped["Rescue Hasan"] = tick() + 600
                    HiddenEvent.waiting["Rescue Hasan"] = "Hasan's intro did not start"
                    HiddenEvent.current = nil
                    return "Hasan's intro did not start, trying again later", true
                end

                if not HiddenEvent.hasanEntering then
                    if not HiddenSettle(rescueHasan.Position + Vector3.new(0, 5, 38), 8) then
                        return "Go to the pyramid entrance"
                    end
                    HiddenRelease()
                    StopTweenNow()
                    task.wait(1.5)
                    HiddenEvent.hasanEntering = tick()
                    localPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(rescueHasan.Position + Vector3.new(0, 4, 0))
                end

                HiddenEvent.stallGrace = tick() + 30
                local v12 = RunHiddenDialogue({ "Help Hasan" }, 14)
                HiddenEvent.hasanEntering = nil

                if v12 then
                    HiddenEvent.hasanHelped = tick()
                    HiddenEvent.hasanTries = 0
                    return "Help Hasan"
                end

                HiddenEvent.hasanTries = (HiddenEvent.hasanTries or 0) + 1
                return "Walk into the pyramid again"
            end,
        }

        tbl9[39] = {
            Island = "Desert",
            Name = "Prickly Harvest",
            Requires = "Sea1/Desert/Rescue Hasan",
            RetryDelay = 900,
            Run = function(arg)
                local desertMerchant = workspace.NPCs:FindFirstChild("Desert Merchant")
                local flag = arg:InvokeServer("TurnInReady") == true

                if flag or not HiddenEvent.cactusStarted then
                    if desertMerchant and HiddenSettle(desertMerchant:GetPivot().Position + Vector3.new(0, 1.5, 4), 10) then
                        local response = arg:InvokeServer("Interact")
                        HiddenEvent.cactusStarted = response == "StartQuest" or response == "InProgress"
                        if response == "Unavailable" then
                            return "Cacti not blooming yet", true
                        end
                    end

                    return flag and "Turn in Cactus Petals" or "Talk to Desert Merchant"
                end

                local huge = math.huge
                local v11 = nil

                for _, child in ipairs(workspace.Map.Desert.Cacti:GetChildren()) do
                    local trunk = child:FindFirstChild("Trunk")

                    if trunk and trunk:HasTag("M1HitRegistry") then
                        local v12 = localPlayer:DistanceFromCharacter(trunk.Position)

                        if v12 < huge then
                            huge = v12
                            v11 = trunk
                        end
                    end
                end

                if v11 then
                    HitHiddenPart(v11)
                    return "Harvest cactus"
                end
                return "Waiting for cacti", true
            end,
        }

        HiddenQuests = tbl9
    end

    HiddenAnnouncements = {
        { "pirate sails", "Battle Plans" },
        { "drilling", "Magma Ore Extraction" },
        { "bananas", "Banana Tree" },
        { "curious smell", "Chef's Kiss" },
        { "rumbling echoes", "One Last Eruption" },
        { "dark energy", "Frozen Defense" },
        { "alarm has sounded", "Fortress Under Fire" },
        { "bell shimmers", "Echoes Through the Clouds" },
        { "skyland castle", "Unexpected Guest" },
        { "sewer", "Sewer Gangs" },
        { "clouds", "The Clown's Jewels" },
        { "cell", "Lever Jailbreak" },
        { "tavern", "Tavern Brawl" },
        { "snow heavily", "Snowman" },
        { "stands are filling", "Crowd Favorite" },
        { "crowd wants a show", "Crowd Favorite" },
        { "storm brews", "The Tyrant Awakens" },
        { "invaded skylands", "Unexpected Guest" },
        { "water is stirring", "Pearl of the Deep" },
        { "fishman lord has risen", "Pearl of the Deep" },
        { "junkyard", "Fountain Wire Repair" },
        { "magnetized", "Fountain Wire Repair" },
        { "military weaponry", "Fortress Under Fire" },
        { "loud drilling", "Magma Ore Extraction" },
        { "overflowing with bananas", "Banana Tree" },
        { "pirate sails", "Battle Plans" },
        { "fleet will be", "Battle Plans" },
        { "lookouts have spotted", "Battle Plans" },
        { "roar of excitement", "Crowd Favorite" },
        { "light of a full moon", "Sewer Gangs" },
        { "secret cloud", "The Clown's Jewels" },
        { "skylands castle", "Unexpected Guest" },
    }

    HiddenAnnounceDriven = {}

    for _, v6 in ipairs(HiddenAnnouncements) do
        HiddenAnnounceDriven[v6[2]] = true
    end

    HiddenRemoteChecks = {
        ["Crowd Favorite"] = function()
            return workspace:FindFirstChild("Ring") ~= nil
        end,
        ["Archaeologist's Tablet"] = function()
            return workspace:FindFirstChild("Archaeologist's Tablet") ~= nil
        end,
        ["Breaking the Ice"] = function()
            local iceberg = workspace:FindFirstChild("Iceberg")
            return iceberg ~= nil and iceberg:FindFirstChild("IceRock") ~= nil
        end,
        ["Rescue Hasan"] = function()
            local rescueHasan = workspace:FindFirstChild("Rescue Hasan")
            return rescueHasan ~= nil and rescueHasan:FindFirstChild("CutsceneTrigger") ~= nil
        end,
        ["Battle Plans"] = function()
            local v6 = GetHiddenIsland("Marine Fortress")
            return v6 ~= nil and #ListHiddenRaidShips(v6.World.Position) > 0
        end,
    }

    for _, v6 in ipairs(HiddenQuests) do
        if v6.BossNames and not HiddenRemoteChecks[v6.Name] then
            local bossNames = v6.BossNames

            HiddenRemoteChecks[v6.Name] = function()
                return FindAwakenedBoss(nil, bossNames) ~= nil
            end
        end
    end

    SweepHiddenRemote = function(arg)
        if tick() - (HiddenEvent.remoteSweep or 0) < 5 then
            return
        end
        HiddenEvent.remoteSweep = tick()
        HiddenEvent.remoteSeen = HiddenEvent.remoteSeen or {}

        for _, v6 in ipairs(HiddenQuests) do
            local v7 = HiddenRemoteChecks[v6.Name]

            if v7 and arg["Sea1/" .. v6.Island .. "/" .. v6.Name] ~= true then
                local ok, result = pcall(v7)

                if ok and result then
                    if not HiddenEvent.remoteSeen[v6.Name] then
                        HiddenEvent.remoteSeen[v6.Name] = true
                        HiddenEvent.skipped[v6.Name] = nil
                        HiddenEvent.announced = HiddenEvent.announced or {}
                        HiddenEvent.announced[v6.Name] = tick()
                        HiddenNotify(v6.Name .. " is up (seen from afar), heading there", v6.Name .. "remote", "found")
                    end
                else
                    HiddenEvent.remoteSeen[v6.Name] = nil
                end
            end
        end
    end

    HiddenPresenceQuests = {
        ["Battle Plans"] = "Marine Fortress",
        ["Magma Ore Extraction"] = "Magma Village",
        ["Crowd Favorite"] = "Colosseum",
        ["Unexpected Guest"] = "Sky",
        ["The Clown's Jewels"] = "Sky",
        Snowman = "Frozen Village",
        ["Prickly Harvest"] = "Desert",
        ["The Thieving Monkey"] = "Jungle",
        ["Tavern Brawl"] = "Pirate Village",
        ["Sewer Gangs"] = "Fountain",
    }

    NearestHiddenSpawn = function(arg)
        local playerSpawns = workspace._WorldOrigin:FindFirstChild("PlayerSpawns")
        local v6, v7, v8 = ipairs(HiddenGetDescendantsCached(playerSpawns))
        local v9 = nil
        local v10 = nil

        for _, v11 in v6, v7, v8 do
            if v11:IsA("BasePart") then
                local magnitude = (v11.Position - arg).Magnitude

                if not v9 or magnitude < v9 then
                    v9 = magnitude
                    v10 = v11
                end
            end
        end

        return v10 and v10.Position + Vector3.new(0, 4, 0), v9
    end

    PickHiddenParkSpot = function(arg)
        local tbl9 = {}

        for _, v6 in ipairs(HiddenQuests) do
            local island = HiddenPresenceQuests[v6.Name] and v6.Island

            if island and arg["Sea1/" .. v6.Island .. "/" .. v6.Name] ~= true and (not v6.Requires or arg[v6.Requires] == true) and not table.find(tbl9, island) then
                table.insert(tbl9, island)
            end
        end

        local park = HiddenEvent.park
        local flag

        if park then
            flag = not table.find(tbl9, park.island)

            if not flag then
                local since = park.since
                flag = tick() - since > 900
            end
        else
            flag = park
        end

        if flag then
            local n = (table.find(tbl9, park.island) or 0) % math.max(#tbl9, 1) + 1
            park = tbl9[n] and { island = tbl9[n], since = tick() } or nil
        elseif not park and #tbl9 > 0 then
            park = { island = tbl9[1], since = tick() }
        end

        HiddenEvent.park = park

        if park then
            local v6 = GetHiddenIsland(park.island)

            if v6 then
                local v7, v8 = NearestHiddenSpawn(v6.World.Position)
                if v7 and v8 < 2500 then
                    return v7
                end
                return v6.TeleportPoints[1].Position + Vector3.new(0, 4, 0)
            end
        end

        return NearestHiddenSpawn(localPlayer.Character:GetPivot().Position) or Vector3.new(-826, 30, 1613)
    end

    HiddenSkipFile = "Quest Hub/hidden_skip.json"

    SaveHiddenSkip = function()
        if type(writefile) ~= "function" then
            return
        end
        local tbl9 = { user = localPlayer.UserId, skips = {} }

        for k, v6 in pairs(HiddenEvent.skipped) do
            if type(k) == "string" and not k:find("^Reward:") and v6 > tick() then
                local floor = math.floor
                tbl9.skips[k] = os.time() + floor(v6 - tick())
            end
        end

        pcall(function()
            writefile(HiddenSkipFile, game:GetService("HttpService"):JSONEncode(tbl9))
        end)
    end

    LoadHiddenSkip = function()
        if HiddenEvent.skipLoaded then
            return
        end
        HiddenEvent.skipLoaded = true

        pcall(function()
            if type(isfile) == "function" and isfile(HiddenSkipFile) then
                local data = game:GetService("HttpService"):JSONDecode(readfile(HiddenSkipFile))

                if data.user == localPlayer.UserId then
                    local v6 = pairs
                    local skips = data.skips or {}

                    for k, skip in v6(skips) do
                        local n = skip - os.time()

                        if n > 0 and not HiddenEvent.skipped[k] then
                            HiddenEvent.skipped[k] = tick() + n
                        end
                    end
                end
            end
        end)
    end

    HiddenRetryDelay = function(arg)
        local retryOverride = HiddenEvent.retryOverride and HiddenEvent.retryOverride[arg.Name]
        if retryOverride then
            HiddenEvent.retryOverride[arg.Name] = nil
            return math.max(retryOverride, 120)
        end
        local retryDelay = arg.RetryDelay or 420
        if HiddenAnnounceDriven[arg.Name] then
            return math.max(retryDelay, 3600)
        end
        return retryDelay
    end

    OnHiddenAnnouncement = function(arg)
        local v6 = string.lower(tostring(arg))

        for _, v7 in ipairs(HiddenAnnouncements) do
            if string.find(v6, v7[1], 1, true) then
                HiddenEvent.announced = HiddenEvent.announced or {}
                HiddenEvent.announced[v7[2]] = tick()
                HiddenEvent.skipped[v7[2]] = nil
            end
        end
    end

    WatchHiddenAnnouncements = function()
        if HiddenEvent.watching then
            return
        end
        HiddenEvent.watching = true
        HiddenEvent.momentEvent = {}

        ReplicatedStorage.Remotes.BonusMomentsRemoteEvent.OnClientEvent:Connect(function(arg)
            HiddenEvent.momentEvent[tostring(arg)] = tick()
        end)

        local notifications = localPlayer.PlayerGui:WaitForChild("Notifications", 10)

        if notifications then
            notifications.DescendantAdded:Connect(function(descendant)
                if descendant:IsA("TextLabel") then
                    task.wait(0.1)
                    OnHiddenAnnouncement(descendant.Text)
                end
            end)
        end

        pcall(function()
            game:GetService("TextChatService").MessageReceived:Connect(function(arg)
                if not arg.TextSource then
                    OnHiddenAnnouncement(arg.Text)
                end
            end)
        end)
    end

    CheckHiddenStall = function()
        local current = HiddenEvent.current
        local humanoidRootPart = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
        if not current or not humanoidRootPart then
            HiddenEvent.stall = nil
            return
        end
        local stall = HiddenEvent.stall
        local position = humanoidRootPart.Position
        local parent = not stall or stall.quest ~= current or stall.step ~= HiddenEvent.step or (position - stall.position).Magnitude > 25 or HiddenEvent.fighting and HiddenEvent.fighting.Parent

        if not parent then
            parent = tick() < (HiddenEvent.stallGrace or 0)
        end

        local flag

        if parent then
            flag = parent
        else
            flag = tick() - (HiddenEvent.momentEvent and HiddenEvent.momentEvent[current] or 0) < 20
        end

        local flag2

        if flag then
            flag2 = flag
        else
            flag2 = tick() - (HiddenEvent.announced and HiddenEvent.announced[current] or 0) < 420
        end

        if flag2 then
            HiddenEvent.stall = { quest = current, step = HiddenEvent.step, position = position, time = tick() }
            return
        end

        if os.date("!*t").min < 8 and string.find(tostring(HiddenEvent.step), "awaken", 1, true) then
            return
        end
        local time_ = stall.time
        if tick() - time_ < 60 then
            return
        end
        HiddenEvent.stall = nil
        HiddenEvent.skipped[current] = tick() + 120
        HiddenEvent.current = nil
        HiddenEvent.arrived = nil
        HiddenEvent.islandArrived = nil
        HiddenEvent.waitingSince = nil
        LeaveHiddenCannon()
        pcall(require(ReplicatedStorage.DialogueController).close)
        HiddenNotify(current .. " got stuck on \"" .. tostring(stall.step) .. "\", trying another quest", current .. "stall", "warning")
    end

    AutoHiddenEvent = function()
        WatchHiddenAnnouncements()
        LoadHiddenSkip()
        local v6 = GetHiddenProgress()
        IsHiddenTaskLockValid(v6)
        SweepHiddenRemote(v6)
        if ClaimHiddenReward() then
            HiddenEvent.deadHourIdleSince = nil
            return
        end
        local v7 = GetHiddenRaidHint()
        local awakenedDesc = LogAwakenedSituation(v6, v7, false)
        local flag = v7.State == "Arming" or v7.State == "Armed" or v7.State == "Triggered"

        if not flag then
            flag = (tonumber(v7.Seconds) or math.huge) < 300
        end

        local flag2 = v7.State ~= "Triggered"

        if flag2 then
            flag2 = (tonumber(v7.Seconds) or 0) > 180
        end

        local tbl9 = {}
        local tbl10 = {}
        local tbl11 = {}

        for k, v8 in pairs(v6) do
            local flag3 = v8 == true and string.match(k, "^Sea1/([^/]+)/")

            if flag3 then
                tbl11[flag3] = (tbl11[flag3] or 0) + 1
            end
        end

        for _, v8 in ipairs(HiddenQuests) do
            if not HiddenEvent.manualAllowedTasks or HiddenEvent.manualAllowedTasks[v8.Name] then
            local active = GetHiddenMoment(v8.Name)

            local lockedPriority = HiddenEvent.taskLock == v8.Name
            local flag3 = v8.Name == "Rescue Hasan" and active

            if lockedPriority then
                tbl10[v8] = -10
                HiddenEvent.skipped[v8.Name] = nil
            elseif flag3 then
                flag3 = tick() - (HiddenEvent.hasanHelped or 0) < 150
            end

            if flag3 then
                tbl10[v8] = -2
                HiddenEvent.skipped[v8.Name] = nil
            else
                local hintIsland = v8.HintIsland

                if hintIsland then
                    active = active and active.Active

                    if active then
                        local name_ = v8.Name
                        hintIsland = not GetHiddenBossHour().checked[name_]
                    else
                        hintIsland = active
                    end

                    hintIsland = hintIsland or flag and not flag2 and IsHiddenBossHinted(v7, v8.HintIsland, v8.BossNames)
                end

                if hintIsland then
                    tbl10[v8] = -1
                    HiddenEvent.skipped[v8.Name] = nil
                elseif tick() - ((HiddenEvent.announced or {})[v8.Name] or 0) < 600 then
                    tbl10[v8] = -0.5
                elseif v8.Name == HiddenEvent.current then
                    tbl10[v8] = 0
                else
                    local n = GetHiddenIsland(v8.Island)
                    n = n and localPlayer:DistanceFromCharacter(n.World.Position) or 1000000

                    if v8.Island == HiddenEvent.currentIsland then
                        n *= 0.0001
                    end

                    tbl10[v8] = 1 + math.max(n - (tbl11[v8.Island] or 0) * 4000, 0)
                end
            end

            table.insert(tbl9, v8)
            end
        end

        table.sort(tbl9, function(arg, arg2)
            return tbl10[arg] < tbl10[arg2]
        end)

        if HiddenEvent.manualAllowedTasks then
            local filtered = {}
            for _, quest in ipairs(tbl9) do
                if HiddenEvent.manualAllowedTasks[quest.Name] then
                    filtered[#filtered + 1] = quest
                end
            end
            tbl9 = filtered
            table.sort(tbl9, function(a, b)
                local ar = HiddenEvent.manualOrderRanks and HiddenEvent.manualOrderRanks[a.Name]
                local br = HiddenEvent.manualOrderRanks and HiddenEvent.manualOrderRanks[b.Name]
                if ar ~= nil and br ~= nil and ar ~= br then
                    return ar < br
                end
                if ar ~= nil then
                    return true
                end
                if br ~= nil then
                    return false
                end
                return tostring(a.Name) < tostring(b.Name)
            end)
        end

        HiddenEvent.waiting = HiddenEvent.waiting or {}
        local n = 0

        for _, v8 in ipairs(tbl9) do
            local str2 = "Sea1/" .. v8.Island .. "/" .. v8.Name

            if v6[str2] ~= true then
                n += 1
            end

            local flag3 = v6[str2] ~= true and (not v8.Requires or v6[v8.Requires] == true)

            if flag3 then
                flag3 = tick() >= (HiddenEvent.skipped[v8.Name] or 0)
            end

            if flag3 then
                flag3 = not (tick() < (HiddenEvent.prepUntil or 0) and tbl10[v8] >= 1)
            end

            if flag3 then
                local v9 = GetHiddenMoment(v8.Name)
                local v10 = HiddenRemoteChecks[v8.Name]
                local flag4 = v10 and HiddenPresenceQuests[v8.Name] and not v8.HintIsland and not v9

                if flag4 then
                    flag4 = tick() - ((HiddenEvent.announced or {})[v8.Name] or 0) > 900
                end

                if flag4 then
                    local flag5 = v8.Name == "Rescue Hasan"

                    if flag5 then
                        flag5 = tick() - (HiddenEvent.hasanHelped or 0) < 150
                    end

                    flag4 = not flag5
                end

                local flag5 = true
                local awakenedBossQuests = nil

                if flag4 then
                    local ok, result = pcall(v10)
                    ok = ok and not result
                    awakenedBossQuests = nil

                    if ok then
                        flag5 = false
                        awakenedBossQuests = "not up yet (checked from afar)"
                    end
                end

                if flag5 and v8.Precheck and (not v9 or v8.HintIsland and not v9.Active) then
                    flag5, awakenedBossQuests = v8.Precheck(v7)
                end

                if not flag5 then
                    if HiddenEvent.waiting[v8.Name] ~= awakenedBossQuests then
                        if v8.HintIsland then
                            HiddenNotify("Awakened boss quests: " .. awakenedBossQuests, "bosshint", "found")
                        else
                            HiddenNotify(v8.Name .. ": " .. awakenedBossQuests, v8.Name .. awakenedBossQuests)
                        end
                    end

                    HiddenEvent.waiting[v8.Name] = awakenedBossQuests
                    HiddenEvent.skipped[v8.Name] = tick() + 30
                    continue
                end

                if v9 and v9.Active ~= false then
                    LockHiddenTask(v8.Name)
                end

                if HiddenEvent.current ~= v8.Name then
                    HiddenEvent.current = v8.Name
                    HiddenEvent.currentIsland = v8.Island
                    HiddenEvent.waitingSince = nil
                    HiddenEvent.arrived = nil
                    HiddenEvent.islandArrived = nil
                    HiddenNotify("Start " .. v8.Name .. " (" .. v8.Island .. ")", v8.Name, "start")
                end

                HiddenEvent.idleSince = nil
                HiddenEvent.deadHourIdleSince = nil
                local flag6 = not v9

                if flag6 and v8.BossNames then
                    for _, child in ipairs(workspace.Enemies:GetChildren()) do
                        if child:GetAttribute("BossIndicatorAwakened") and IsHiddenTarget(child) then
                            for _, bossName in ipairs(v8.BossNames) do
                                if string.find(child.Name, bossName, 1, true) and localPlayer:DistanceFromCharacter(child:GetPivot().Position) < 2500 then
                                    print("[SecretQuest][Awakened] MATCH -> stay and fight " .. child.Name .. " for " .. v8.Name)
                                    SetHiddenStep("Defeat the awakened " .. child.Name)
                                    KillHiddenEnemy(child)
                                    HiddenEvent.checked = 0
                                    return
                                end
                            end
                        end
                    end
                end

                if flag6 and v8.NoMoment then
                    local v11 = v8.NoMoment()
                    if v11 then
                        SetHiddenStep(v11)
                        return
                    end
                end

                if flag6 then
                    if HiddenGoToIsland(v8.Island) then
                        HiddenEvent.islandArrived = HiddenEvent.islandArrived or tick()
                        local islandArrived = HiddenEvent.islandArrived

                        if tick() - islandArrived > 8 then
                            HiddenEvent.islandArrived = nil

                            if v8.HintIsland then
                                local name_ = v8.Name
                                GetHiddenBossHour().checked[name_] = true
                            end

                            HiddenEvent.skipped[v8.Name] = math.max(HiddenEvent.skipped[v8.Name] or 0, tick() + HiddenRetryDelay(v8))
                            SaveHiddenSkip()
                            HiddenEvent.waiting[v8.Name] = v8.Name .. " is not happening on " .. v8.Island
                            UnlockHiddenTask(v8.Name, "moment not loaded")
                            HiddenEvent.current = nil
                            HiddenNotify(HiddenEvent.waiting[v8.Name] .. " yet, checking again later", v8.Name .. "notloaded", "warning")
                        end
                    else
                        HiddenEvent.islandArrived = nil
                    end

                    return
                end

                HiddenEvent.islandArrived = nil
                local v11, v12 = v8.Run(v9)
                SetHiddenStep(v11 or "Working")

                if v9 and v9.Active ~= false and not v12 then
                    LockHiddenTask(v8.Name)
                end

                if v12 then
                    HiddenEvent.waitingSince = HiddenEvent.waitingSince or tick()
                    local announced = HiddenEvent.announced and HiddenEvent.announced[v8.Name]
                    local waitingSince = HiddenEvent.waitingSince
                    local n3 = tick() - waitingSince
                    announced = announced and tick() - announced < 420

                    if announced then
                        announced = v9 and v9.Active and 420 or 60
                    end

                    if (announced or 6) < n3 then
                        HiddenEvent.waiting[v8.Name] = v11
                        HiddenEvent.skipped[v8.Name] = math.max(HiddenEvent.skipped[v8.Name] or 0, tick() + HiddenRetryDelay(v8))
                        SaveHiddenSkip()
                        UnlockHiddenTask(v8.Name, "scheduler switched task")
                        HiddenEvent.current = nil
                        local name_ = v8.Name
                        HiddenNotify(v8.Name .. ": " .. tostring(v11) .. ", switching to another quest", name_ .. tostring(v11), "warning")
                    end
                else
                    HiddenEvent.waiting[v8.Name] = nil
                    HiddenEvent.waitingSince = nil
                end

                return
            end
        end

        HiddenEvent.current = nil

        if n == 0 then
            SetHiddenStep("All 39 secrets are complete")
            SaveSettings("Auto Secret Quest", false)

            if getgenv().ToggleSecretQuest and getgenv().ToggleSecretQuest.SetStage then
                getgenv().ToggleSecretQuest:SetStage(false)
            end

            HiddenNotify("All 39 secret quests are done, turning off", "secretalldone", "success")
            return
        end

        HiddenEvent.idleSince = HiddenEvent.idleSince or tick()

        if tick() - (HiddenEvent.idleNotified or 0) > 300 then
            HiddenEvent.idleNotified = tick()
            HiddenNotify("No secret quest is available right now (" .. n .. " left), checking again soon", "idle", "warning")
        end

        local tbl12 = {}

        for k in pairs(HiddenEvent.waiting) do
            local str2 = nil

            for _, v8 in ipairs(HiddenQuests) do
                if v8.Name == k then
                    str2 = "Sea1/" .. v8.Island .. "/" .. v8.Name
                end
            end

            if str2 and v6[str2] ~= true then
                table.insert(tbl12, k)
            end
        end

        local v8 = nil

        for _, v9 in pairs(HiddenEvent.skipped) do
            if v9 > tick() and (not v8 or v9 < v8) then
                v8 = v9
            end
        end
if PrepareHiddenChef(v6) then
            return
        end
        local min = os.date("!*t").min
        local deadHour = Settings["Hidden Hop Dead Hour"] ~= false and min >= 50 and min <= 58

        local neededHintQuest = FindNeededAwakenedQuest(v6, v7)
        if neededHintQuest then
            HiddenEvent.deadHourIdleSince = nil
            HiddenEvent.hopAt = nil
        end

        if deadHour and not neededHintQuest and not IsHiddenTaskLockValid(v6) then
            HiddenEvent.deadHourIdleSince = HiddenEvent.deadHourIdleSince or tick()
            local deadIdle = tick() - HiddenEvent.deadHourIdleSince

            if deadIdle >= 10 and tick() - (HiddenEvent.hopAt or 0) >= 10 then
                HiddenEvent.hopAt = tick()
                HiddenEvent.deadHourIdleSince = nil

                print("[SecretQuest][Dead Hour] " .. awakenedDesc .. " | no actionable hidden task -> HOP")
                if HopHiddenServer("Dead-hour scan clear; searching another public server") then
                    SetHiddenStep("No hidden task here; hopping for awakened boss / secrets")
                    return
                end
            end
        else
            HiddenEvent.deadHourIdleSince = nil
        end

        local park = HiddenEvent.park
        local flag4 = Settings["Hidden Hop Dead Hour"] ~= false and park
        local flag5

        if flag4 then
            flag5 = tick() - (HiddenEvent.idleSince or tick()) > 1200
        else
            flag5 = flag4
        end

        flag5 = flag5 and min >= 5 and min < 45

        if flag5 then
            flag5 = tick() - (HiddenEvent.hopAt or 0) > 1200
        end

        if flag5 then
            HiddenEvent.hopAt = tick()
            if HopHiddenServer() then
                SetHiddenStep("Nothing triggered on " .. park.island .. " for 20 min, switching server")
                return
            end
        end

        if localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart") then
            local v9 = PickHiddenParkSpot(v6)
            HiddenEvent.idlePark = v9

            if HiddenGoTo(v9, 60) then
                HiddenHold(CFrame.new(v9))
            end
        end

        if neededHintQuest then
            SetHiddenStep("Dead-hour | " .. awakenedDesc .. " | NEEDED=YES -> STAY / NO HOP | " .. n .. " left")
        elseif deadHour and HiddenEvent.deadHourIdleSince then
            local hopIn = math.max(0, math.ceil(10 - (tick() - HiddenEvent.deadHourIdleSince)))
            SetHiddenStep("Dead-hour | " .. awakenedDesc .. " | hop " .. hopIn .. "s | " .. n .. " left")
        else
            SetHiddenStep("Waiting " .. n .. " quests" .. (v8 and " (next check in " .. math.ceil(v8 - tick()) .. "s)" or "") .. ": " .. table.concat(tbl12, ", "))
        end
    end

-- Quest progress tracking
local function IsSecretProgressComplete(value)
    if value == true then
        return true
    end
    if type(value) == "table" and value.Completed == true then
        return true
    end
    return false
end

local function NormalizeSecretProgressName(value)
    return tostring(value or ""):lower():gsub("[^%w]", "")
end

local function SecretQuestAutoSCProgressSea()
    local id = game.PlaceId
    if id == 2753915549 or id == 85211729168715 then
        return 1
    end
    if id == 4442272183 or id == 79091703265657 then
        return 2
    end
    if id == 7449423635 or id == 7449925015 or id == 100117331123089 then
        return 3
    end
    return 0
end

GetHiddenProgress = function(force)

    local now = os.clock()
    local sea = SecretQuestAutoSCProgressSea()
    HiddenEvent.progressScanBySea = HiddenEvent.progressScanBySea or {}
    local scanned = HiddenEvent.progressScanBySea[sea] == true
    local minRetry = (HiddenEvent.progressLastAttempt and now - HiddenEvent.progressLastAttempt < 2.5) or false
    local refresh = false
    if not scanned then
        refresh = not minRetry and (not HiddenEvent.progressLastAttempt or now - HiddenEvent.progressLastAttempt >= 12)
    elseif sea == 1 and (force == true or (tonumber(HiddenEvent.checked) or 0) <= 0) then
        refresh = not minRetry
    elseif (HiddenEvent.progressLastError or "") ~= "" and now - (HiddenEvent.progressLastAttempt or 0) >= 15 then
        refresh = true
    end
    if refresh then
        HiddenEvent.checked = now
        HiddenEvent.progressLastAttempt = now
        local ok, result = pcall(function()
            return ReplicatedStorage.Modules.Net["RF/RequestBonusMomentReplication"]:InvokeServer({Type="GetMomentProgress"})
        end)
        if ok and type(result) == "table" and type(result.Data) == "table" then
            local previous = type(HiddenEvent.progress) == "table" and HiddenEvent.progress or {}
            local normalized = {}
            local newlyCompleted = false
            for k, value in pairs(result.Data) do
                local done = IsSecretProgressComplete(value) or IsSecretProgressComplete(previous[k])
                normalized[k] = done
                if done and not IsSecretProgressComplete(previous[k]) and tostring(k):sub(1, 5) == "Sea1/" then
                    newlyCompleted = true
                end
            end

            for k, value in pairs(previous) do
                if IsSecretProgressComplete(value) then
                    normalized[k] = true
                end
            end
            HiddenEvent.progress = normalized
            HiddenEvent.progressVersion = (HiddenEvent.progressVersion or 0) + 1
            HiddenEvent.progressScanBySea[sea] = true
            HiddenEvent.progressScannedSea = sea
            HiddenEvent.progressLastError = nil
            HiddenEvent.progressLastSuccess = now
            if newlyCompleted then
                local env = type(getgenv) == "function" and getgenv() or _G
                local callback = env and env.SecretQuestOnSecretProgressChanged
                if type(callback) == "function" then
                    task.defer(callback)
                end
            end
        else
            HiddenEvent.progressLastError = ok and "The server returned no progress data" or tostring(result)
        end
    elseif HiddenEvent.progressLastError and not scanned and now - (HiddenEvent.progressLastAttempt or 0) >= 15 then
        HiddenEvent.checked = 0
    end
    return HiddenEvent.progress or {}
end

local cachedSecretProgressTable = nil
local cachedSecretProgressVersion = -1
local cachedSecretProgressDone = 0

local function CountSecretDone(progress)

    progress = type(progress) == "table" and progress or {}
    local version = tonumber(HiddenEvent.progressVersion) or 0
    if progress == cachedSecretProgressTable and version == cachedSecretProgressVersion then
        return cachedSecretProgressDone
    end

    local completedNames = {}
    for progressKey, value in pairs(progress) do
        if IsSecretProgressComplete(value) then
            local keyText = tostring(progressKey)
            if keyText:sub(1, 5) == "Sea1/" then
                local leaf = keyText:match("([^/]+)$") or keyText
                completedNames[NormalizeSecretProgressName(leaf)] = true
            end
        end
    end

    local n, seen = 0, {}
    for _, quest in ipairs(HiddenQuests or {}) do
        if type(quest) == "table" and type(quest.Name) == "string" and quest.Name ~= "" then
            local normalizedName = NormalizeSecretProgressName(quest.Name)
            if not seen[normalizedName] then
                seen[normalizedName] = true
                local key = "Sea1/" .. tostring(quest.Island or "") .. "/" .. quest.Name
                if IsSecretProgressComplete(progress[key]) or completedNames[normalizedName] then
                    n += 1
                end
            end
        end
    end

    cachedSecretProgressTable = progress
    cachedSecretProgressVersion = version
    cachedSecretProgressDone = math.min(n, 39)
    return cachedSecretProgressDone
end

QueueHiddenReload = function()
    return autoExecSetFile and autoExecSetFile(true) or false
end

HopHiddenServer = function(reason)
    if Runtime.HopInProgress then
        return true
    end

    Runtime.HopInProgress = true
    Runtime.Status = reason or "Server hopping"

    cancelTween()
    pcall(HiddenRelease)
    HiddenEvent.fighting = nil
    HiddenEvent.arrived = nil
    HiddenEvent.islandArrived = nil
    HiddenEvent.waitingSince = nil
    Runtime.TweenGoal = nil

    QueueHiddenReload()

    HiddenEvent.hopped = HiddenEvent.hopped or {}
    _G.JumpHistory = _G.JumpHistory or {}

    local startJobId = game.JobId

    local function SeenServer(id)
        return HiddenEvent.hopped[id] or table.find(_G.JumpHistory, id) ~= nil
    end

    local function RememberServer(id)
        HiddenEvent.hopped[id] = true
        table.insert(_G.JumpHistory, id)
        if #_G.JumpHistory > 100 then
            table.remove(_G.JumpHistory, 1)
        end
    end

    local function GetPublicServers(cursor)
        local url =
            "https://games.roblox.com/v1/games/"
            .. tostring(game.PlaceId)
            .. "/servers/Public?sortOrder=Desc&excludeFullGames=true&limit=100"

        if cursor and cursor ~= "" then
            url = url .. "&cursor=" .. HttpService:UrlEncode(cursor)
        end

        local ok, result = pcall(function()
            return HttpService:JSONDecode(game:HttpGet(url))
        end)

        if ok and type(result) == "table" and type(result.data) == "table" then
            return result
        end
        return nil
    end

    local function FindPublicServer(data)
        if type(data) ~= "table" then
            return nil
        end

        for _, server in ipairs(data) do
            if type(server) == "table" and server.id then
                local id = tostring(server.id)
                local playing = tonumber(server.playing) or 0
                local maxPlayers = tonumber(server.maxPlayers) or 12

                if id ~= tostring(startJobId)
                    and not SeenServer(id)
                    and playing < maxPlayers
                then
                    return id
                end
            end
        end

        return nil
    end

    local function PickNextPublicServer()
        local page = GetPublicServers()
        if not page then
            return nil
        end

        local id = FindPublicServer(page.data)
        if id then
            return id
        end

        local cursor = page.nextPageCursor
        for _ = 1, 3 do
            if not cursor then
                break
            end
            page = GetPublicServers(cursor)
            if not page then
                break
            end

            id = FindPublicServer(page.data)
            if id then
                return id
            end
            cursor = page.nextPageCursor
        end

        return nil
    end

    task.spawn(function()
        local attempts = 0

        while Runtime.HopInProgress and game.JobId == startJobId and attempts < 8 do
            attempts += 1

            local targetId = PickNextPublicServer()

            if not targetId then

                HiddenEvent.hopped = {}
                _G.JumpHistory = {}
                targetId = PickNextPublicServer()
            end

            if not targetId then
                Runtime.Status = "Hop: no public server found; retrying"
                task.wait(1.5)
                continue
            end

            RememberServer(targetId)
            Runtime.Status = ("Hop public server %d/8"):format(attempts)
            print("[SecretQuest] public hop ->", targetId, reason or "")

            local sent = pcall(function()
                local serverBrowser = ReplicatedStorage:FindFirstChild("__ServerBrowser")
                if serverBrowser then

                    serverBrowser:InvokeServer("teleport", targetId)
                else
                    TeleportService:TeleportToPlaceInstance(game.PlaceId, targetId, localPlayer)
                end
            end)

            if not sent then
                Runtime.Status = "Hop request failed; trying another public server"
            end

            local deadline = os.clock() + 4
            while Runtime.HopInProgress
                and game.JobId == startJobId
                and os.clock() < deadline
            do
                task.wait(0.1)
            end

            if game.JobId ~= startJobId then
                Runtime.HopInProgress = false
                return
            end

            Runtime.Status = "Hop did not leave server; trying next public server"
            task.wait(0.75)
        end

        if game.JobId == startJobId then
            Runtime.HopInProgress = false
            Runtime.Status = "Server hop failed after public-server retries"
        end
    end)

    return true
end

local function FindQuest(name)
    for _,q in ipairs(HiddenQuests or {}) do if q.Name==name then return q end end
end
local XMarkQuest = FindQuest("X Marks The Spot")
local EarlyAccessQuest = FindQuest("Early Access")

local function hasTreasureMapTool()
    local c=localPlayer.Character
    return localPlayer.Backpack:FindFirstChild("Treasure Map") ~= nil or (c and c:FindFirstChild("Treasure Map") ~= nil)
end

local function findTreeM1()
    local map=workspace:FindFirstChild("Map")
    local town=map and map:FindFirstChild("Town")
    local tree=town and town:FindFirstChild("Tree")
    if not tree then
        return nil
    end
    local best,dist
    local _,hrp=getCharacter()
    for _,p in ipairs(CollectionService:GetTagged("M1HitRegistry")) do
        if p:IsA("BasePart") and p:IsDescendantOf(tree) then
            local d=(p.Position-hrp.Position).Magnitude
            if not dist or d<dist then
                best,dist=p,d
            end
        end
    end
    return best, tree
end

if XMarkQuest then
    XMarkQuest.Run = function(moment)
        Runtime.Mode="SECRET"
        Runtime.Step="XMark"
        if not moment then
            Runtime.XMark.treeSince=nil
            return "Waiting for X Marks The Spot moment", true
        end
        local state = moment.MiscData and moment.MiscData._xMarksTheSpotState
        if not state then
            if tick()-(Runtime.XMark.initAt or 0)>2 then
                Runtime.XMark.initAt=tick(); pcall(function() moment:FireServer("Initialize") end)
            end
            return "Initialize treasure map state"
        end
        local stage=tostring(state.stage or "Tree")
        Runtime.Step=stage

        if stage=="Tree" then
            local part,tree=findTreeM1()
            if not tree then Runtime.XMark.treeSince=nil; return "Waiting for Middle Town tree to stream", true end
            if not part then
                Runtime.XMark.treeSince=Runtime.XMark.treeSince or tick()
                local elapsed=tick()-Runtime.XMark.treeSince
                Runtime.Status=("XMark Tree scan %.1f/6s"):format(math.min(elapsed,6))
                if elapsed>=6 then
                    Runtime.XMark.treeSince=nil
                    HopHiddenServer("XMark tree unavailable after 6s")
                end
                return "Scanning XMark tree target", false
            end
            Runtime.XMark.treeSince=nil
            if localPlayer:DistanceFromCharacter(part.Position)>11 then
                HiddenMove(part.CFrame*CFrame.new(0,0,6));
                return "Go to XMark tree"
            end
            HiddenHold(localPlayer.Character.HumanoidRootPart.CFrame)
            EquipHiddenWeapon("Melee")
            if os.clock()-Runtime.XMark.lastHit>=0.35 then
                Runtime.XMark.lastHit=os.clock();
                Runtime.XMark.hits+=1
                pcall(function() HiddenModules.RegisterAttack:FireServer(0.3) end)
                pcall(function() HiddenModules.RegisterHit:FireServer(part) end)
                local melee=NameWeapon("Melee",true); if melee then pcall(function() melee:Activate() end) end
                if Runtime.XMark.hits>=10 then
                    Runtime.XMark.hits=0
                    pcall(function() moment:FireServer("Initialize") end)
                end
            end
            if hasTreasureMapTool() then return "Treasure Map obtained; waiting for state" end
            return "Shake XMark tree until Treasure Map drops"
        end

        Runtime.XMark.hits=0
        if stage=="Pickup" then
            if state.pickupCFrame then
                if HiddenSettle(state.pickupCFrame.Position+Vector3.new(0,2,0),6) then
                    pcall(function() moment:FireServer("PickupMap") end); task.wait(0.4)
                end
                return "Pick up Treasure Map"
            end
            return "Waiting for Treasure Map drop"
        elseif stage=="Map" then
            if state.mapPieceCFrame then
                if HiddenSettle(state.mapPieceCFrame.Position+Vector3.new(0,2,0),6) then
                    pcall(function() moment:FireServer("CollectCheckpoint") end); task.wait(0.35)
                end
                return "Collect broken map piece #"..tostring((state.checkpointIndex or 0)+1)
            end
            return "Waiting for next map piece"
        elseif stage=="Dig" then
            if state.targetCFrame then
                local target = workspace:FindFirstChild("_WorldOrigin") and workspace._WorldOrigin:FindFirstChild("PersistentParts") and workspace._WorldOrigin.PersistentParts:FindFirstChild("X Marks The Spot")
                target = (target and target:IsA("BasePart") and target) or FindTaggedPartNear(state.targetCFrame.Position,10)
                if target then HitHiddenPart(target) else HiddenGoTo(state.targetCFrame.Position+Vector3.new(0,3,5),6) end
                return "Dig at the X "..tostring(state.hits or 0).."/3"
            end
            return "Waiting for dig location"
        elseif stage=="Chest" then
            local persistent=workspace:FindFirstChild("_WorldOrigin") and workspace._WorldOrigin:FindFirstChild("PersistentParts")
            local chest=persistent and persistent:FindFirstChild("Buried Treasure")
            local prompt=chest and chest:FindFirstChildWhichIsA("ProximityPrompt",true)
            if prompt and HiddenSettle(prompt.Parent.Position+Vector3.new(0,2,3),6) then
                pcall(function() fireproximityprompt(prompt) end); task.wait(0.5)
            end
            return "Open Buried Treasure"
        elseif stage=="Enemies" then
            local enemy=FindHiddenEnemy({"Desert Skeleton"}, state.targetCFrame and state.targetCFrame.Position or localPlayer.Character:GetPivot().Position,300)
            if enemy then
                KillHiddenEnemy(enemy)
            end
            return "Defeat treasure guards with "..Settings["Select Weapon"]
        elseif stage=="Completing" then
            return "Completing X Marks The Spot"
        end
        return "XMark stage: "..stage
    end
end

local BonusMomentRF = ReplicatedStorage.Remotes:WaitForChild("BonusMomentsRemoteFunction")
local EarlyAccessProxy = {}

function EarlyAccessProxy:InvokeServer(...)
    return BonusMomentRF:InvokeServer("Early Access", ...)
end

local function TryEarlyAccessP0(progress)
    if not EarlyAccessQuest then
        return false
    end
    if progress["Sea1/Middle Town/Early Access"]==true then
        return false
    end
    HiddenEvent.earlyAccess = HiddenEvent.earlyAccess or {time=0}
    local cache=HiddenEvent.earlyAccess
    if tick()-(cache.time or 0)>3 then
        cache.time=tick()
        local ok1,available=pcall(function() return EarlyAccessProxy:InvokeServer("IsAvailable") end)
        local ok2,stage=pcall(function() return EarlyAccessProxy:InvokeServer("GetState") end)
        if ok1 then
            cache.available=available==true
        end
        if ok2 and tonumber(stage) then
            cache.stage=tonumber(stage)
        end
    end
    local stage=tonumber(cache.stage) or 0
    if not cache.available and stage<=0 then
        return false
    end
    HiddenEvent.current="Early Access"
    HiddenEvent.currentIsland="Middle Town"
    Runtime.Mode="P0 EARLY ACCESS"
    Runtime.Step="Stage "..stage
    local text,waiting=EarlyAccessQuest.Run(EarlyAccessProxy)
    SetHiddenStep(text or "Early Access")
    Runtime.Status=text or "Early Access"
    return true
end

local WorldTeleporterRF
pcall(function() WorldTeleporterRF=require(ReplicatedStorage.Modules.Net):RemoteFunction("WorldTeleporter") end)

local function RunFinale()
    Runtime.Mode="FINALE"
    Runtime.Step="Gateway"
    HiddenEvent.current="The Finale"
    SetHiddenStep("Complete the World Teleporter map")
    local data=localPlayer:FindFirstChild("Data")
    local level=data and data:FindFirstChild("Level")
    if localPlayer:GetAttribute("CompletedMap")==true or (level and level.Value>=3000) then
        Runtime.Mode="COMPLETE";
        Runtime.Step="40/40";
        Runtime.Status="Level 3000 reached"
        SaveSettings("Auto Secret Quest",false);
        Runtime.Enabled=false;
        cancelTween()
        return true
    end
    local tp=CollectionService:GetTagged("WORLD_TELEPORTER")[1]
    if not tp then Runtime.Status="Waiting for Middle Town World Teleporter"; HiddenGoToIsland("Middle Town"); return true end
    local anchor=tp:FindFirstChild("Smokes") or tp:FindFirstChildWhichIsA("BasePart",true)
    if anchor and localPlayer:DistanceFromCharacter(anchor.Position)>20 then
        HiddenMove(CFrame.new(anchor.Position+Vector3.new(0,3,0)));
        Runtime.Status="Going to The Finale gateway";
        return true
    end
    if localPlayer:GetAttribute("UnlockedGateways")~=true then
        Runtime.Status="Gateway prerequisite not replicated yet (UnlockedGateways=false)";
        return true
    end
    if WorldTeleporterRF and tick()-Runtime.FinaleLastRequest>3 then
        Runtime.FinaleLastRequest=tick()
        Runtime.Status="Sending CompleteMap"
        pcall(function() WorldTeleporterRF:InvokeServer({Type="GetLocations"}) end)
        local ok,res=pcall(function() return WorldTeleporterRF:InvokeServer({Type="CompleteMap"}) end)
        if ok and type(res)=="table" and res.ErrMessage then
            Runtime.Status="Finale: "..tostring(res.ErrMessage)
        end
        HiddenEvent.checked=0
    end
    return true
end

FindNeededAwakenedQuest = function(progress, hint)
    if type(hint) ~= "table" or not hint.Boss or not hint.Island then
        return nil
    end

    for _, quest in ipairs(HiddenQuests or {}) do
        local key = "Sea1/" .. quest.Island .. "/" .. quest.Name
        if progress[key] ~= true and quest.BossNames
            and IsHiddenBossHinted(hint, quest.HintIsland or quest.Island, quest.BossNames)
        then
            return quest
        end
    end

    return nil
end

local function HasMatchingActiveAwakenedBoss(quest)
    if not quest or not quest.BossNames then
        return false
    end

    for _, enemy in ipairs(workspace.Enemies:GetChildren()) do
        if enemy:GetAttribute("BossIndicatorAwakened") and IsHiddenTarget(enemy) then
            for _, bossName in ipairs(quest.BossNames) do
                if string.find(enemy.Name, bossName, 1, true) then
                    return true
                end
            end
        end
    end

    return false
end

local function TryNeededAwakenedHold(progress)

    if IsHiddenTaskLockValid(progress) then
        return false
    end

    local minute = os.date("!*t").min
    if minute < 50 or minute > 58 then
        HiddenEvent.neededBossHold = nil
        return false
    end

    local hint = GetHiddenRaidHint()
    local quest = FindNeededAwakenedQuest(progress, hint)

    if not quest then
        HiddenEvent.neededBossHold = nil
        return false
    end

    if HasMatchingActiveAwakenedBoss(quest) then
        HiddenEvent.neededBossHold = nil
        HiddenEvent.deadHourIdleSince = nil
        return false
    end

    HiddenEvent.neededBossHold = quest.Name
    HiddenEvent.deadHourIdleSince = nil
    HiddenEvent.hopAt = nil
    HiddenEvent.current = quest.Name
    HiddenEvent.currentIsland = quest.Island

    local boss = tostring(hint.Boss or "?")
    local state = tostring(hint.State or "?")
    local seconds = math.max(0, math.floor(tonumber(hint.Seconds) or 0))

    Runtime.Mode = "BOSS HOLD"
    Runtime.Step = quest.Name
    Runtime.Status =
        "Needed awakened " .. boss
        .. " | " .. state
        .. " | " .. seconds .. "s"
        .. " | staying in server"

    SetHiddenStep(
        "Needed=YES " .. boss
        .. " -> " .. quest.Name
        .. " | WAIT " .. seconds .. "s | NO HOP"
    )

    local logKey = boss .. "|" .. state .. "|" .. tostring(math.floor(seconds / 10))
    if Runtime.LastNeededBossHoldLog ~= logKey then
        Runtime.LastNeededBossHoldLog = logKey
        print(
            "[SecretQuest][Awakened] NEEDED HOLD -> "
            .. boss .. "@" .. tostring(hint.Island)
            .. " State=" .. state
            .. " T=" .. seconds .. "s"
            .. " -> " .. quest.Name
            .. " | STAY SERVER / NO HOP"
        )
    end

    if HiddenGoToIsland(quest.Island) then
        local island = GetHiddenIsland(quest.Island)
        local world = island and island.World
        if world then
            HiddenHold(world.CFrame * CFrame.new(0, 30, 0))
        end
    end

    return true
end

local function BuildManualSelection(progress)
    local queue = HiddenEvent.manualSelectionOrder
    if type(queue) ~= "table" or #queue == 0 then
        return nil, nil
    end
    local byName = {}
    for _, quest in ipairs(HiddenQuests or {}) do
        if type(quest) == "table" and type(quest.Name) == "string" then
            byName[quest.Name] = quest
        end
    end
    local allowed, ranks = {}, {}

    local function addTaskAndPrerequisites(name, rank, visiting)
        local quest = byName[name]
        if not quest then
            return
        end
        local key = "Sea1/" .. tostring(quest.Island) .. "/" .. tostring(quest.Name)
        if progress and progress[key] == true then
            return
        end
        if visiting[name] then
            return
        end
        visiting[name] = true
        if quest.Requires and (not progress or progress[quest.Requires] ~= true) then
            local requiredName = tostring(quest.Requires):match("([^/]+)$")
            if requiredName then
                addTaskAndPrerequisites(requiredName, rank - 0.01, visiting)
            end
        end
        visiting[name] = nil
        allowed[name] = true
        if ranks[name] == nil or rank < ranks[name] then
            ranks[name] = rank
        end
    end
    for index, name in ipairs(queue) do
        if name ~= "The Finale" then
            addTaskAndPrerequisites(name, index, {})
        end
    end
    return allowed, ranks
end

local BaseAutoHiddenEvent=AutoHiddenEvent
AutoHiddenEvent=function()
    local progress=GetHiddenProgress()
    local done=CountSecretDone(progress)
    local manualQueue = HiddenEvent.manualSelectionOrder
    local manualMode = type(manualQueue) == "table" and #manualQueue > 0
    local manualChosen = HiddenEvent.manualSelectedSet or {}

    if done>=39 then
        if manualMode and not manualChosen["The Finale"] then
            HiddenEvent.current = nil
            Runtime.Mode="SECRET"
            Runtime.Status="39/39 secrets complete; select The Finale to finish"
            SetHiddenStep("The Finale is not selected")
            return
        end
        return RunFinale()
    end

    if manualMode then
        local allowed, ranks = BuildManualSelection(progress)
        HiddenEvent.manualAllowedTasks = allowed or {}
        HiddenEvent.manualOrderRanks = ranks or {}
        if not next(HiddenEvent.manualAllowedTasks) then
            HiddenEvent.current = nil
            Runtime.Mode="SECRET"
            Runtime.Status="Selected secret quests are complete (or only The Finale is selected)"
            SetHiddenStep("Waiting for a selected task")
            return
        end
    else
        HiddenEvent.manualAllowedTasks = nil
        HiddenEvent.manualOrderRanks = nil
    end

    if (not manualMode or HiddenEvent.manualAllowedTasks["Early Access"]) and TryEarlyAccessP0(progress) then
        return
    end
    if not manualMode and TryNeededAwakenedHold(progress) then
        return
    end

    Runtime.Mode="SECRET"
    Runtime.Step="Task"
    return BaseAutoHiddenEvent()
end

local function waitingStep(step)
    step=string.lower(tostring(step or ""))
    return step:find("waiting",1,true) or step:find("stirs on",1,true) or step:find("needs time",1,true) or step:find("xx:",1,true) or step:find("saving the",1,true) or step:find("not up",1,true)
end
CheckHiddenStall=function()
    local progress=GetHiddenProgress()
    local done=CountSecretDone(progress)
    local sig=table.concat({tostring(done),tostring(HiddenEvent.current),tostring(HiddenEvent.step),tostring(Runtime.Step)},"|")
    if sig~=Runtime.LastSignature then Runtime.LastSignature=sig; Runtime.LastMeaningfulProgress=tick(); Runtime.LastSoftRecovery=tick(); return end
    if waitingStep(HiddenEvent.step) then Runtime.LastMeaningfulProgress=tick(); Runtime.LastSoftRecovery=tick(); return end
    local idle=tick()-Runtime.LastMeaningfulProgress
    if idle>=60 and tick()-Runtime.LastSoftRecovery>=60 then
        Runtime.LastSoftRecovery=tick();
        Runtime.Status="Soft recovery: retry current action"
        HiddenEvent.arrived=nil;
        HiddenEvent.islandArrived=nil;
        HiddenEvent.waitingSince=nil;
        pcall(HiddenRelease);
        cancelTween()
    end
    if idle>=600 then
        Runtime.LastMeaningfulProgress=tick();
        Runtime.Status="Hard stuck 10m: hopping server"
        HopHiddenServer("10 minute hard-stuck recovery")
    end
end

-- Checklist data and manual selection
local function normalizeQuestName(value)
    return tostring(value or ""):lower():gsub("[^%w]", "")
end

local islandOrder = {
    ["Middle Town"] = 1,
    ["Jungle"] = 2,
    ["Pirate Village"] = 3,
    ["Desert"] = 4,
    ["Frozen Village"] = 5,
    ["Marine Fortress"] = 6,
    ["Lower Skylands"] = 7,
    ["Prison"] = 8,
    ["Colosseum"] = 9,
    ["Magma Village"] = 10,
    ["Underwater City"] = 11,
    ["Upper Skylands"] = 12,
    ["Fountain City"] = 13,
}

local islandAliases = {
    Fountain = "Fountain City",
    SkyArea2 = "Upper Skylands",
    SkyArea22 = "Upper Skylands",
    SkyArea1 = "Lower Skylands",
    Sky = "Upper Skylands",
    Snow = "Frozen Village",
    Underwater = "Underwater City",
    Volcano = "Magma Village",
}

local function getQuestRows()
    local rows, seen = {}, {}

    for _, quest in ipairs(HiddenQuests or {}) do
        if type(quest) == "table" and type(quest.Name) == "string" and quest.Name ~= "" then
            local key = normalizeQuestName(quest.Name)
            if not seen[key] then
                seen[key] = true
                local island = tostring(quest.Island or quest.HintIsland or "Other")
                island = islandAliases[island] or island
                rows[#rows + 1] = {
                    name = quest.Name,
                    island = island,
                    definition = quest,
                }
            end
        end
    end

    table.sort(rows, function(a, b)
        local aOrder = islandOrder[a.island] or 99
        local bOrder = islandOrder[b.island] or 99
        if aOrder ~= bOrder then
            return aOrder < bOrder
        end
        if a.island ~= b.island then
            return a.island < b.island
        end
        return a.name < b.name
    end)

    rows[#rows + 1] = {name = "The Finale", island = "Finale", finale = true}
    return rows
end

local QuestRows = getQuestRows()

local function isQuestComplete(row, progress)
    if row.finale then
        local data = localPlayer:FindFirstChild("Data")
        local level = data and data:FindFirstChild("Level")
        return localPlayer:GetAttribute("CompletedMap") == true
            or (level and tonumber(level.Value) and level.Value >= 3000) or false
    end

    local definition = row.definition
    local exactKey = "Sea1/" .. tostring(definition.Island or "") .. "/" .. tostring(definition.Name or row.name)
    local exactValue = progress[exactKey]
    if exactValue == true or (type(exactValue) == "table" and exactValue.Completed == true) then
        return true
    end

    local target = normalizeQuestName(row.name)
    for key, value in pairs(progress or {}) do
        if tostring(key):sub(1, 5) == "Sea1/" then
            local leaf = tostring(key):match("([^/]+)$") or tostring(key)
            if normalizeQuestName(leaf) == target then
                if value == true or (type(value) == "table" and value.Completed == true) then
                    return true
                end
            end
        end
    end
    return false
end

local function applyManualSelection(orderList)
    local selectedOrder, selectedSet, seen = {}, {}, {}
    local available = {}

    for _, row in ipairs(QuestRows) do
        available[row.name] = true
    end

    for _, name in ipairs(orderList or {}) do
        if type(name) == "string" and available[name] and not seen[name] then
            seen[name] = true
            selectedOrder[#selectedOrder + 1] = name
            selectedSet[name] = true
        end
    end

    HiddenEvent.manualSelectionOrder = selectedOrder
    HiddenEvent.manualSelectedSet = selectedSet

    local manualMode = #selectedOrder > 0
    local allowed, ranks = BuildManualSelection(GetHiddenProgress())
    HiddenEvent.manualAllowedTasks = manualMode and (allowed or {}) or nil
    HiddenEvent.manualOrderRanks = manualMode and (ranks or {}) or nil

    if HiddenEvent.current and manualMode
        and not (HiddenEvent.manualAllowedTasks and HiddenEvent.manualAllowedTasks[HiddenEvent.current]) then
        HiddenEvent.current = nil
        HiddenEvent.fighting = nil
        HiddenEvent.arrived = nil
        HiddenEvent.islandArrived = nil
        HiddenEvent.waitingSince = nil
        pcall(cancelTween)
        pcall(HiddenRelease)
        pcall(UnlockHiddenTask, HiddenEvent.taskLock, "selection changed")
    end

    return #selectedOrder
end

local function toggleQuestSelection(name)
    local orderList = table.clone(HiddenEvent.manualSelectionOrder or {})
    local index = table.find(orderList, name)
    if index then
        table.remove(orderList, index)
    else
        orderList[#orderList + 1] = name
    end
    applyManualSelection(orderList)
end

local function setAutomationEnabled(enabled)
    enabled = enabled == true
    if enabled and SecretQuestAutoSCProgressSea() ~= 1 then
        Settings["Auto Secret Quest"] = false
        Runtime.Enabled = false
        Runtime.Status = "Auto Secret Quest is available in the First Sea only"
        QuestNotify("Secret Quest", Runtime.Status, "warning")
        return false
    end

    SaveSettings("Auto Secret Quest", enabled)
    Runtime.Enabled = enabled

    if enabled then
        Runtime.LastMeaningfulProgress = tick()
        Runtime.Status = "Starting quest automation"
    else
        pcall(cancelTween)
        pcall(HiddenRelease)
        pcall(clearCharacterNoclip)
        HiddenEvent.current = nil
        SetHiddenStep("Idle")
        Runtime.Mode = "IDLE"
        Runtime.Status = "Stopped"
        local env = type(getgenv) == "function" and getgenv()
        if env then
            env.SecretQuestBusy = false
        end
    end

    return true
end


-- ===== Cursed Dual Katana / Tushita / Yama automation (Quests tab toggles) =====
do
    local YAMA_STATES = { ["Start Yama"] = true, ["Pain Quest"] = true, ["Haze Quest"] = true, ["Hell Quest"] = true, ["Burn Yama Scroll"] = true }
    local TUSHITA_STATES = { ["Start Tushita"] = true, ["Boat Quest"] = true, ["Raid Quest"] = true, ["Heavenly Quest"] = true, ["Burn Tushita Scroll"] = true }
    local EVIL_START = Vector3.new(-12391.56, 600.24, -6500.53)
    local GOOD_START = Vector3.new(-12391.07, 600.24, -6599.23)
    local BOAT_DEALERS = {
        CFrame.new(-4602, 16, -2881),
        CFrame.new(-6126, 16, -2250),
        CFrame.new(3911, 7, -2582),
        CFrame.new(-426, 11, 5301),
    }
    local ELITES = { "Urban", "Deandre", "Diablo" }
    local lastThrottle = {}
    local boatIndex = 1
    local progressCache = { time = 0, evil = -2, good = -2, finished = false }

    local function say(text)
        _G.ZenCDKState = text
    end

    local function throttled(key, seconds)
        local now = tick()
        if now - (lastThrottle[key] or 0) >= seconds then
            lastThrottle[key] = now
            return true
        end
        return false
    end

    local function comm(...)
        local args = table.pack(...)
        local ok, result = pcall(function()
            return CommF:InvokeServer(table.unpack(args, 1, args.n))
        end)
        if ok then return result end
        return nil
    end

    local function commMulti(...)
        local args = table.pack(...)
        local packed = table.pack(pcall(function()
            return CommF:InvokeServer(table.unpack(args, 1, args.n))
        end))
        if packed[1] then
            return table.unpack(packed, 2, packed.n)
        end
        return nil
    end

    local function myRoot()
        local c = localPlayer.Character
        return c and c:FindFirstChild("HumanoidRootPart")
    end

    local function dist(pos)
        return localPlayer:DistanceFromCharacter(pos)
    end

    local function hasTool(name)
        local c = localPlayer.Character
        local bp = localPlayer:FindFirstChild("Backpack")
        return (c and c:FindFirstChild(name)) or (bp and bp:FindFirstChild(name)) or nil
    end

    local function equipByName(name)
        local tool = hasTool(name)
        local c = localPlayer.Character
        local hum = c and c:FindFirstChildOfClass("Humanoid")
        if tool and hum and tool.Parent ~= c then
            pcall(hum.EquipTool, hum, tool)
        end
        return tool
    end

    local function loadSword(name)
        if not hasTool(name) then
            comm("LoadItem", name)
            task.wait(0.3)
        end
    end

    local function owns(name)
        if hasTool(name) then return true end
        if throttled("own_" .. name, 6) then
            comm("LoadItem", name)
            task.wait(0.4)
        end
        return hasTool(name) ~= nil
    end

    local function closeDialogue()
        pcall(function()
            require(game:GetService("ReplicatedStorage").DialogueController)._Close:Fire()
        end)
    end

    local function usePrompt(prompt)
        if not prompt then return end
        pcall(function() prompt.HoldDuration = 0 end)
        if fireproximityprompt then
            pcall(fireproximityprompt, prompt)
        end
    end

    local function ensureHaki()
        pcall(function()
            if not HasBusoOn() then
                comm("Buso")
            end
        end)
    end

    local function enemyAlive(model)
        local hum = model and model:FindFirstChildOfClass("Humanoid")
        return hum ~= nil and hum.Health > 0 and model:FindFirstChild("HumanoidRootPart") ~= nil
    end

    local function findEnemy(names, within, origin)
        local best, bestDist = nil, math.huge
        for _, model in ipairs(workspace.Enemies:GetChildren()) do
            if model:IsA("Model") and enemyAlive(model) then
                for _, name in ipairs(names) do
                    if model.Name == name or string.find(model.Name, name, 1, true) then
                        local pos = model.HumanoidRootPart.Position
                        if not within or (pos - origin).Magnitude <= within then
                            local d = dist(pos)
                            if d < bestDist then
                                best, bestDist = model, d
                            end
                        end
                        break
                    end
                end
            end
        end
        return best
    end

    local function nearestEnemy(range)
        local root = myRoot()
        if not root then return nil end
        local best, bestDist = nil, range
        for _, model in ipairs(workspace.Enemies:GetChildren()) do
            if model:IsA("Model") and enemyAlive(model) then
                local d = (model.HumanoidRootPart.Position - root.Position).Magnitude
                if d <= bestDist then
                    best, bestDist = model, d
                end
            end
        end
        return best
    end

    local function fight(enemy)
        if not enemyAlive(enemy) then return false end
        ensureHaki()
        pcall(function() EquipHiddenWeapon(Settings["Select Weapon"] or "Melee") end)
        pcall(SizePart, enemy)
        pcall(BringMob, enemy)
        local root = enemy.HumanoidRootPart
        pcall(function() getgenv().AimPos = root.CFrame end)
        ToTarget(GetHiddenFarmCFrame(enemy))
        pcall(getgenv().ClickM1, enemy, true)
        return true
    end

    local function spawnPosition(name)
        local origin = workspace:FindFirstChild("_WorldOrigin")
        local spawns = origin and origin:FindFirstChild("EnemySpawns")
        if not spawns then return nil end
        local best, bestDist = nil, math.huge
        for _, spawn in ipairs(spawns:GetChildren()) do
            if string.find(spawn.Name, name, 1, true) and spawn:IsA("BasePart") then
                local d = dist(spawn.Position)
                if d < bestDist then
                    best, bestDist = spawn.Position, d
                end
            end
        end
        return best
    end

    local function questText()
        local ok, text = pcall(function()
            return localPlayer.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text
        end)
        return ok and tostring(text) or ""
    end

    local function verifyQuest(name)
        return string.find(questText(), name, 1, true) ~= nil
    end

    local function cursedFolder()
        local map = workspace:FindFirstChild("Map")
        local turtle = map and map:FindFirstChild("Turtle")
        return turtle and turtle:FindFirstChild("Cursed")
    end

    local function startTrial(side)
        if throttled("trial_" .. side, 10) then
            comm("CDKQuest", "StartTrial", side)
        end
    end

    local function usePedestal(pedestalName, side, fallback)
        local cursed = cursedFolder()
        local pedestal = cursed and cursed:FindFirstChild(pedestalName)
        if pedestal then
            if dist(pedestal.Position) <= 12 then
                usePrompt(pedestal:FindFirstChildOfClass("ProximityPrompt"))
                comm("CDKQuest", "StartTrial", side)
                closeDialogue()
                task.wait(0.5)
            else
                ToTarget(pedestal.CFrame)
            end
        else
            comm("CDKQuest", "StartTrial", side)
            ToTarget(CFrame.new(fallback))
        end
    end

    -- Quest state, derived from the CDKQuest progress remote
    local function refreshProgress()
        if tick() - progressCache.time < 1 then return end
        local data = comm("CDKQuest", "Progress")
        if type(data) == "table" then
            progressCache.evil = data.Evil or -2
            progressCache.good = data.Good or -2
            progressCache.finished = data.Finished == true
            progressCache.valid = true
        else
            progressCache.valid = false
        end
        progressCache.time = tick()
    end

    local function cdkState(prefer)
        refreshProgress()
        if not progressCache.valid then return "None" end
        local evil, good = progressCache.evil, progressCache.good
        if progressCache.finished or (evil == 4 and good == 4) then return "Alucard Boss" end
        if good == 0 or good == -3 then return "Boat Quest" end
        if good == 1 or good == -4 then return "Raid Quest" end
        if good == 2 or good == -5 then return "Heavenly Quest" end
        if good == 3 then return "Burn Tushita Scroll" end
        if evil == 0 or evil == -3 then return "Pain Quest" end
        if evil == 1 or evil == -4 then return "Haze Quest" end
        if evil == 2 or evil == -5 then return "Hell Quest" end
        if evil == 3 then return "Burn Yama Scroll" end
        if good == -2 and evil == -2 then
            if prefer == "Yama" then return "Start Yama" end
            if prefer == "Tushita" then return "Start Tushita" end
            return hasTool("Tushita") and "Start Tushita" or "Start Yama"
        end
        if good == -2 then return "Start Tushita" end
        if evil == -2 then return "Start Yama" end
        return "None"
    end

    -- Haze quest helpers
    local function hazeTarget()
        local quest = localPlayer:FindFirstChild("QuestHaze")
        if not quest then return nil end
        local best, bestDist = nil, math.huge
        for _, entry in ipairs(quest:GetChildren()) do
            if entry.Value > 0 then
                for _, model in ipairs(workspace.Enemies:GetChildren()) do
                    if model:IsA("Model") and string.find(model.Name, entry.Name, 1, true)
                        and enemyAlive(model) and model:FindFirstChild("HazeESP") then
                        local d = dist(model.HumanoidRootPart.Position)
                        if d < bestDist then
                            best, bestDist = model, d
                        end
                    end
                end
            end
        end
        return best
    end

    local function hazeSpawn()
        local quest = localPlayer:FindFirstChild("QuestHaze")
        if not quest then return nil end
        local best, bestDist = nil, math.huge
        for _, entry in ipairs(quest:GetChildren()) do
            if entry.Value > 0 then
                local pos = spawnPosition(entry.Name)
                if pos and dist(pos) < bestDist then
                    best, bestDist = pos, dist(pos)
                end
            end
        end
        return best
    end

    -- Hell / Heavenly dimension trials
    local function dimensionTrial(cfg)
        loadSword(cfg.sword)
        startTrial(cfg.side)

        local origin = workspace:FindFirstChild("_WorldOrigin")
        local locations = origin and origin:FindFirstChild("Locations")
        local locPart = locations and locations:FindFirstChild(cfg.location)
        local map = workspace:FindFirstChild("Map")
        local dimension = map and map:FindFirstChild(cfg.mapName)
        local exit = dimension and dimension:FindFirstChild("Exit")

        local inside = (locPart and dist(locPart.Position) <= 1000) or (exit and dist(exit.Position) <= 1000)
        if inside then
            say(cfg.label .. ": inside the dimension")
            if exit and exit.BrickColor == BrickColor.new(cfg.exitColor) then
                if dist(exit.Position) <= 25 then
                    local root = myRoot()
                    if root then
                        pcall(function()
                            firetouchinterest(root, exit, 0)
                            firetouchinterest(root, exit, 1)
                        end)
                    end
                end
                ToTarget(exit.CFrame)
                return
            end
            local near = nearestEnemy(150)
            if near then
                fight(near)
            elseif dimension then
                for _, child in ipairs(dimension:GetChildren()) do
                    if child:IsA("MeshPart") and string.find(child.Name, "Torch", 1, true) then
                        local prompt = child:FindFirstChildOfClass("ProximityPrompt")
                        if prompt and prompt.Enabled then
                            if dist(child.Position) > 15 then
                                ToTarget(child.CFrame)
                                task.wait(0.2)
                            end
                            usePrompt(prompt)
                            task.wait(0.4)
                            break
                        end
                    end
                end
            end
            return
        end

        local boss = findEnemy({ cfg.boss })
        if boss then
            say(cfg.label .. ": killing " .. cfg.boss)
            fight(boss)
            return
        end
        cfg.outside()
    end

    local function hellOutside()
        local bones, _, canBuy = commMulti("Bones", "Check")
        if hasTool("Hallow Essence") then
            say("Hell Quest: summoning Soul Reaper")
            equipByName("Hallow Essence")
            ToTarget(CFrame.new(-8932, 142, 6063))
        elseif canBuy and tonumber(canBuy) and canBuy > 0 and tonumber(bones) and bones >= 50 then
            say("Hell Quest: buying Hallow Essence")
            if dist(Vector3.new(-8934, 142, 6036)) <= 50 then
                comm("Bones", "Buy", 1, 1)
            else
                ToTarget(CFrame.new(-8934, 142, 6036))
            end
        else
            say("Hell Quest: need 50 Bones or a Hallow Essence")
        end
    end

    local function heavenOutside()
        say("Heavenly Quest: waiting for Cake Queen")
        local pos = spawnPosition("Cake Queen")
        if pos then
            ToTarget(CFrame.new(pos + Vector3.new(0, 20, 0)))
        end
    end

    local HELL = { side = "Evil", sword = "Yama", location = "Hell Dimension", mapName = "HellDimension", exitColor = "Olivine", boss = "Soul Reaper", label = "Hell Quest", outside = hellOutside }
    local HEAVEN = { side = "Good", sword = "Tushita", location = "Heavenly Dimension", mapName = "HeavenlyDimension", exitColor = "Cloudy grey", boss = "Cake Queen", label = "Heavenly Quest", outside = heavenOutside }

    local Handlers = {}

    Handlers["Start Yama"] = function()
        say("Starting Yama trial")
        loadSword("Yama")
        usePedestal("Pedestal2", "Evil", EVIL_START)
    end

    Handlers["Pain Quest"] = function()
        say("Pain Quest: killing pirates")
        loadSword("Yama")
        startTrial("Evil")
        local enemy = findEnemy({ "Forest Pirate", "Jungle Pirate", "Pirate Millionaire" })
        if enemy then
            fight(enemy)
        else
            ToTarget(CFrame.new(-13234, 520, -6800))
        end
    end

    Handlers["Haze Quest"] = function()
        say("Haze Quest: killing haze mobs")
        loadSword("Yama")
        if not localPlayer:FindFirstChild("QuestHaze") then
            comm("CDKQuest", "StartTrial", "Evil")
            task.wait(1)
            return
        end
        local target = hazeTarget()
        if target then
            fight(target)
        else
            local pos = hazeSpawn()
            ToTarget(CFrame.new((pos or EVIL_START) + Vector3.new(0, 20, 0)))
        end
    end

    Handlers["Hell Quest"] = function() dimensionTrial(HELL) end

    Handlers["Burn Yama Scroll"] = function()
        say("Burning Yama scroll")
        usePedestal("Pedestal2", "Evil", EVIL_START)
    end

    Handlers["Start Tushita"] = function()
        say("Starting Tushita trial")
        loadSword("Tushita")
        usePedestal("Pedestal1", "Good", GOOD_START)
    end

    Handlers["Boat Quest"] = function()
        say("Boat Quest: Luxury Boat Dealer")
        loadSword("Tushita")
        startTrial("Good")
        local target = BOAT_DEALERS[boatIndex] or BOAT_DEALERS[1]
        local npcs = workspace:FindFirstChild("NPCs")
        local dealer = npcs and npcs:FindFirstChild("Luxury Boat Dealer")
        if dist(target.Position) > 15 then
            ToTarget(target)
            if dealer and dist(dealer:GetPivot().Position) <= 25 then
                comm("CDKQuest", "BoatQuest", dealer, "Check")
                comm("CDKQuest", "BoatQuest", dealer)
                comm("CDKQuest", "BoatQuest", dealer, "Pardon me...")
                closeDialogue()
            end
        else
            if dealer then
                comm("CDKQuest", "BoatQuest", dealer, "Check")
                comm("CDKQuest", "BoatQuest", dealer)
                comm("CDKQuest", "BoatQuest", dealer, "Pardon me...")
                closeDialogue()
            end
            task.wait(1.5)
            boatIndex = boatIndex % #BOAT_DEALERS + 1
        end
    end

    Handlers["Raid Quest"] = function()
        say("Raid Quest: killing pirate raid")
        loadSword("Tushita")
        startTrial("Good")
        local origin = Vector3.new(-5542, 314, -2971)
        local target
        for _, model in ipairs(workspace.Enemies:GetChildren()) do
            if model:IsA("Model") and enemyAlive(model)
                and (model.HumanoidRootPart.Position - origin).Magnitude <= 1200
                and not string.find(model.Name:lower(), "indra", 1, true)
                and not string.find(model.Name, "Boss", 1, true)
                and model.Name ~= "Blank Buddy" then
                target = model
                break
            end
        end
        if target then
            fight(target)
        else
            ToTarget(CFrame.new(-5542, 330, -2971))
        end
    end

    Handlers["Heavenly Quest"] = function() dimensionTrial(HEAVEN) end

    Handlers["Burn Tushita Scroll"] = function()
        say("Burning Tushita scroll")
        usePedestal("Pedestal1", "Good", GOOD_START)
    end

    Handlers["Alucard Boss"] = function()
        say("Final quest: Alucard")
        local cursed = cursedFolder()
        if not cursed then
            ToTarget(CFrame.new(-12389, 601, -6548))
            return
        end
        local gem = cursed:FindFirstChild("PlacedGem")
        if gem and gem.Transparency == 0 then
            local boss = findEnemy({ "Cursed Skeleton Boss" })
            if boss then
                fight(boss)
            else
                ToTarget(CFrame.new(-12341.67, 603.35, -6550.61))
            end
            return
        end
        local pedestal = cursed:FindFirstChild("Pedestal3")
        local prompt = pedestal and pedestal:FindFirstChildOfClass("ProximityPrompt")
        if prompt then
            if dist(pedestal.Position) <= 12 then
                usePrompt(prompt)
                closeDialogue()
            else
                ToTarget(pedestal.CFrame)
            end
        else
            comm("CDKQuest", "Alucard")
            ToTarget(CFrame.new(-12356.77, 600.24, -6551.03))
        end
    end

    -- Elite Hunter (needed for Yama sword and Tushita's chalice route)
    local function currentElite()
        for _, name in ipairs(ELITES) do
            if workspace.Enemies:FindFirstChild(name) or game:GetService("ReplicatedStorage"):FindFirstChild(name) then
                return name
            end
        end
        for _, name in ipairs(ELITES) do
            if verifyQuest(name) then return name end
        end
        return nil
    end

    local function eliteStep(reason)
        local name = currentElite()
        if not name then
            say(reason .. ": waiting for an Elite Hunter boss")
            if throttled("elite_ask", 15) then comm("EliteHunter") end
            return false
        end
        if not verifyQuest(name) then
            if throttled("elite_quest", 3) then
                comm("AbandonQuest")
                task.wait(0.1)
                comm("EliteHunter")
            end
            return true
        end
        local enemy = workspace.Enemies:FindFirstChild(name)
        if enemy and enemyAlive(enemy) then
            say(reason .. ": fighting " .. name)
            fight(enemy)
        else
            say(reason .. ": waiting for " .. name .. " to spawn")
        end
        return true
    end

    local function autoYamaSword()
        if owns("Yama") then
            say("Yama sword already owned")
            return
        end
        local progress = tonumber(comm("EliteHunter", "Progress")) or 0
        if progress < 30 then
            eliteStep("Yama sword (" .. progress .. "/30 elites)")
            return
        end
        say("Yama sword: opening the sealed katana")
        local map = workspace:FindFirstChild("Map")
        local waterfall = map and map:FindFirstChild("Waterfall")
        local sealed = waterfall and waterfall:FindFirstChild("SealedKatana")
        local hitbox = sealed and sealed:FindFirstChild("Hitbox")
        if hitbox then
            if dist(hitbox.Position) > 10 then
                ToTarget(hitbox.CFrame * CFrame.new(0, 3, 0))
            else
                local click = hitbox:FindFirstChildWhichIsA("ClickDetector", true)
                if click and fireclickdetector then pcall(fireclickdetector, click) end
            end
        else
            ToTarget(CFrame.new(5289, 1005, 393))
        end
    end

    local function autoTushitaSword()
        if owns("Tushita") then
            say("Tushita sword already owned")
            return
        end
        local progress = comm("TushitaProgress")
        if type(progress) ~= "table" then
            progress = { Torches = { false, false, false, false, false } }
        end
        if progress.OpenedDoor then
            say("Tushita sword: killing Longma")
            local longma = findEnemy({ "Longma" })
            if longma then
                fight(longma)
            else
                ToTarget(CFrame.new(-10237, 339, 8758))
            end
            return
        end
        local rs = game:GetService("ReplicatedStorage")
        if workspace.Enemies:FindFirstChild("rip_indra True Form") or rs:FindFirstChild("rip_indra True Form") or hasTool("Holy Torch") then
            if not hasTool("Holy Torch") then
                say("Tushita sword: defeat rip_indra for the Holy Torch")
                local indra = findEnemy({ "rip_indra True Form" })
                if indra then
                    fight(indra)
                else
                    ToTarget(CFrame.new(5713, 19, 255))
                end
                return
            end
            say("Tushita sword: lighting torches")
            equipByName("Holy Torch")
            for index, lit in ipairs(progress.Torches or {}) do
                if not lit then
                    comm("TushitaProgress", "Torch", index)
                end
            end
            return
        end
        if hasTool("God's Chalice") then
            say("Tushita sword: summoning rip_indra")
            equipByName("God's Chalice")
            ToTarget(CFrame.new(-5561, 314, -2663))
            return
        end
        eliteStep("Tushita sword (find the Chalice)")
    end

    local function wanted(state)
        if _G.ZenCDK then return true end
        if _G.ZenCDK_YM and YAMA_STATES[state] then return true end
        if _G.ZenCDK_TS and TUSHITA_STATES[state] then return true end
        return false
    end

    task.spawn(function()
        while task.wait(0.15) do
            local ok, err = pcall(function()
                if Settings["Auto Secret Quest"] == true then return end
                if _G.ZenCDK or _G.ZenCDK_YM or _G.ZenCDK_TS then
                    local prefer
                    if not _G.ZenCDK then
                        if _G.ZenCDK_YM and not _G.ZenCDK_TS then prefer = "Yama" end
                        if _G.ZenCDK_TS and not _G.ZenCDK_YM then prefer = "Tushita" end
                    end
                    local state = cdkState(prefer)
                    if state == "None" then
                        say("Waiting for quest data")
                    elseif wanted(state) then
                        Handlers[state]()
                    else
                        say(state .. " (not selected)")
                    end
                elseif _G.ZenAutoYama then
                    autoYamaSword()
                elseif _G.ZenAutoTushita then
                    autoTushitaSword()
                else
                    _G.ZenCDKState = nil
                end
            end)
            if not ok then
                warn("[ZenHub][CDK] " .. tostring(err))
                task.wait(1)
            end
        end
    end)
end

-- ===== Sea events automation (Sea Event tab / Kitsune / Frozen Dimension / island finders) =====
do
    local ZONES = {
        ["Level 1"] = Vector3.new(-21998.375, 30, -682.309),
        ["Level 2"] = Vector3.new(-26779.5215, 30, -822.858),
        ["Level 3"] = Vector3.new(-31171.957, 30, -2256.9377),
        ["Level 4"] = Vector3.new(-34054.6875, 30, -2560.1201),
        ["Level 5"] = Vector3.new(-38887.5547, 30, -2162.9902),
        ["Level 6"] = Vector3.new(-44541.7617, 30, -1244.8584),
        ["Infinite"] = Vector3.new(-10000000, 31, 37016.25),
    }
    local FAR_SEA = ZONES["Infinite"]
    local TIKI_OUTPOST = Vector3.new(-16892, 37, 384)
    local BOAT_DEALER = {
        Sea2 = Vector3.new(-5330, 5, -714),
        Sea3 = Vector3.new(-16927.451, 9.086, 433.864),
    }

    local boatState = { active = false, stop = false }
    local lastThrottle = {}

    local function say(text)
        _G.ZenSeaState = text
    end

    local function throttled(key, seconds)
        local now = tick()
        if now - (lastThrottle[key] or 0) >= seconds then
            lastThrottle[key] = now
            return true
        end
        return false
    end

    local function comm(...)
        local args = table.pack(...)
        local ok, result = pcall(function()
            return CommF:InvokeServer(table.unpack(args, 1, args.n))
        end)
        if ok then return result end
        return nil
    end

    local function myHum()
        local c = localPlayer.Character
        return c and c:FindFirstChildOfClass("Humanoid")
    end

    local function dist(pos)
        return localPlayer:DistanceFromCharacter(pos)
    end

    local function seaName()
        return workspace:GetAttribute("MAP")
    end

    local function locationPart(name)
        local origin = workspace:FindFirstChild("_WorldOrigin")
        local locations = origin and origin:FindFirstChild("Locations")
        return locations and locations:FindFirstChild(name)
    end

    local function mapChild(name)
        local map = workspace:FindFirstChild("Map")
        return map and map:FindFirstChild(name)
    end

    local function ensureHaki()
        pcall(function()
            if not HasBusoOn() then
                comm("Buso")
            end
        end)
    end

    local function standUp()
        local hum = myHum()
        if hum and hum.Sit then
            hum.Sit = false
            task.wait(0.05)
        end
    end

    -- Boats --------------------------------------------------------------
    local function getBoat()
        local boats = workspace:FindFirstChild("Boats")
        if not boats then return nil end
        for _, boat in ipairs(boats:GetChildren()) do
            local owner = boat:FindFirstChild("Owner")
            if owner and tostring(owner.Value) == localPlayer.Name then
                return boat
            end
        end
        return nil
    end

    local function stopBoat()
        boatState.stop = true
    end

    local function ensureBoat()
        local boat = getBoat()
        if boat then return boat end
        stopBoat()
        local dealer = BOAT_DEALER[seaName()]
        if not dealer then
            say("Boats are only available in Sea 2 and Sea 3")
            return nil
        end
        if dist(dealer) <= 12 then
            say("Buying a boat")
            local default = seaName() == "Sea3" and "Beast Hunter" or "PirateBrigade"
            comm("BuyBoat", _G.SelectedBoat or default)
            task.wait(1)
        else
            say("Going to the boat dealer")
            ToTarget(CFrame.new(dealer))
        end
        return nil
    end

    local function sailTo(target)
        local boat = ensureBoat()
        if not boat then return false end
        local seat = boat:FindFirstChildWhichIsA("VehicleSeat", true)
        local hum = myHum()
        if not seat or not hum then return false end
        if not hum.Sit then
            stopBoat()
            say("Boarding the boat")
            ToTarget(seat.CFrame * CFrame.new(0, 3, 0))
            return false
        end
        if boatState.active then return true end

        local y = tonumber(getgenv().BoatPosY) or 31
        local goal = Vector3.new(target.X, y, target.Z)
        local start = Vector3.new(seat.Position.X, y, seat.Position.Z)
        local total = (goal - start).Magnitude
        if total <= 25 then return true end

        boatState.active = true
        boatState.stop = false
        local velocity = Instance.new("BodyVelocity")
        velocity.MaxForce = Vector3.new(1e9, 1e9, 1e9)
        velocity.Velocity = Vector3.zero
        velocity.P = 1e9
        velocity.Parent = seat

        task.spawn(function()
            local speed = math.clamp(tonumber(getgenv().SetSpeedBoat or SetSpeedBoat) or 230, 20, 300)
            local travelled = 0
            local last = tick()
            while not boatState.stop and hum.Health > 0 and hum.Sit and seat.Parent do
                local now = tick()
                travelled = travelled + speed * (now - last)
                last = now
                local alpha = math.clamp(travelled / total, 0, 1)
                local pos = start:Lerp(goal, alpha)
                local rotation = seat.CFrame - seat.CFrame.Position
                seat.CFrame = CFrame.new(pos) * rotation
                velocity.Velocity = (goal - pos).Magnitude > 0.1 and (goal - pos).Unit * speed or Vector3.zero
                if alpha >= 1 then break end
                task.wait()
            end
            pcall(function() velocity:Destroy() end)
            boatState.active = false
            boatState.stop = false
        end)
        return true
    end

    -- Islands ------------------------------------------------------------
    local ISLANDS = {
        Kitsune = function() return mapChild("KitsuneIsland") or locationPart("Kitsune Island") end,
        Mirage = function() return mapChild("MysticIsland") or locationPart("Mirage Island") end,
        Prehistoric = function() return mapChild("PrehistoricIsland") or locationPart("Prehistoric Island") end,
    }

    local function findIsland(kind)
        if ISLANDS[kind]() then
            stopBoat()
            standUp()
            say(kind .. " Island found")
            return true
        end
        say("Sailing to find " .. kind .. " Island")
        sailTo(FAR_SEA)
        return true
    end

    -- Sea event targets --------------------------------------------------
    local KINDS = {
        { flag = "ZenSea_Shark", names = { "Shark" }, exclude = { "Terror" }, folder = "Enemies", style = "mob" },
        { flag = "ZenSea_Piranha", names = { "Piranha" }, folder = "Enemies", style = "mob" },
        { flag = "ZenSea_TerrorShark", names = { "Terrorshark", "Terror Shark", "TerrorShark" }, folder = "Enemies", style = "terror" },
        { flag = "ZenSea_MobCrew", names = { "Fish Crew Member" }, folder = "Enemies", style = "mob" },
        { flag = "ZenSea_HCM", names = { "Haunted Crew Member" }, folder = "Enemies", style = "mob" },
        { flag = "ZenSea_PGB", names = { "PirateGrandBrigade", "Pirate Grand Brigade", "PirateBrigade", "Pirate Brigade", "Ghost Ship" }, folder = "Enemies", style = "boat" },
        { flag = "ZenSea_FishBoat", names = { "FishBoat" }, folder = "Enemies", style = "boat" },
        { flag = "ZenSea_SeaBeast1", names = { "SeaBeast", "Sea Beast" }, folder = "SeaBeasts", style = "beast" },
    }

    local function rootOf(model)
        return model:FindFirstChild("HumanoidRootPart") or model:FindFirstChild("Engine") or model.PrimaryPart or model:FindFirstChildWhichIsA("BasePart", true)
    end

    local function isAlive(model, style)
        if not model or not model.Parent then return false end
        local hum = model:FindFirstChildOfClass("Humanoid")
        if hum then return hum.Health > 0 end
        local health = model:FindFirstChild("Health")
        if health and health:IsA("ValueBase") and type(health.Value) == "number" and health.Value <= 0 then return false end
        if model:GetAttribute("Dead") == true or model:GetAttribute("Sunk") == true then return false end
        if style == "boat" then
            local part = rootOf(model)
            if part and part.Position.Y < -15 then return false end
        end
        return true
    end

    local function nameMatches(kind, name)
        for _, exclude in ipairs(kind.exclude or {}) do
            if string.find(name, exclude, 1, true) then return false end
        end
        for _, pattern in ipairs(kind.names) do
            if string.find(name, pattern, 1, true) then return true end
        end
        return false
    end

    local function findSeaTarget()
        local best, bestKind, bestRoot, bestDist = nil, nil, nil, 1500
        for _, kind in ipairs(KINDS) do
            if _G[kind.flag] then
                local folder = workspace:FindFirstChild(kind.folder)
                if folder then
                    for _, model in ipairs(folder:GetChildren()) do
                        if model:IsA("Model") and nameMatches(kind, model.Name) and isAlive(model, kind.style) then
                            local root = rootOf(model)
                            if root then
                                local d = dist(root.Position)
                                if d < bestDist then
                                    best, bestKind, bestRoot, bestDist = model, kind, root, d
                                end
                            end
                        end
                    end
                end
            end
        end
        return best, bestKind, bestRoot
    end

    local function attack(model, root, preferRanged)
        if preferRanged then
            local ok, result = pcall(UseHiddenSkillAt, root, true)
            if ok and result then return end
            local ok2, result2 = pcall(SecretQuestCombatWeaponAttack, root, true, "Gun")
            if ok2 and result2 then return end
        end
        pcall(function() EquipHiddenWeapon(Settings["Select Weapon"] or "Melee") end)
        pcall(function() getgenv().AimPos = root.CFrame end)
        pcall(getgenv().ClickM1, model, true)
    end

    local function seaEventStep()
        local model, kind, root = findSeaTarget()
        if not model then return false end
        stopBoat()
        standUp()
        ensureHaki()
        say("Fighting " .. model.Name)
        if kind.style == "beast" then
            local water = mapChild("WaterBase-Plane")
            local waterY = water and water.Position.Y or 0
            ToTarget(CFrame.new(root.Position.X, waterY + 250, root.Position.Z))
            attack(model, root, true)
        elseif kind.style == "boat" then
            ToTarget(root.CFrame * CFrame.new(0, 25, 0))
            attack(model, root, true)
        elseif kind.style == "terror" then
            if root.Position.Y > -3 then
                ToTarget(root.CFrame * CFrame.new(0, 250, 0))
                attack(model, root, true)
            else
                ToTarget(root.CFrame * CFrame.new(0, 40, 0))
                attack(model, root, false)
            end
        else
            ToTarget(root.CFrame * CFrame.new(0, 20, 0))
            attack(model, root, false)
        end
        return true
    end

    local function leviathanStep()
        local beasts = workspace:FindFirstChild("SeaBeasts")
        if not beasts then return false end
        for _, child in ipairs(beasts:GetChildren()) do
            local part = child.Name == "Leviathan Segment" and child:FindFirstChild("HumanoidRootPart")
            if part then
                stopBoat()
                standUp()
                ensureHaki()
                say("Fighting Leviathan")
                ToTarget(part.CFrame * CFrame.new(0, 21, 0))
                if dist(part.Position) < 150 then attack(child, part, true) end
                return true
            end
        end
        for _, child in ipairs(beasts:GetChildren()) do
            local head = child.Name == "Leviathan" and child:FindFirstChild("Head")
            if head then
                stopBoat()
                standUp()
                ensureHaki()
                say("Fighting Leviathan")
                ToTarget(CFrame.new(head.Position.X, 60, head.Position.Z))
                if dist(head.Position) < 150 then attack(child, head, true) end
                return true
            end
        end
        return false
    end

    local function anyEntityOn()
        for _, kind in ipairs(KINDS) do
            if _G[kind.flag] then return true end
        end
        return false
    end

    local function netRemote(name)
        local modules = game:GetService("ReplicatedStorage"):FindFirstChild("Modules")
        local net = modules and modules:FindFirstChild("Net")
        return net and net:FindFirstChild(name)
    end

    local function step()
        if anyEntityOn() and seaEventStep() then return end
        if _G.ZenSea_Leviathan1 and leviathanStep() then return end

        if _G.ZenSea_tweenShrine then
            local loc = locationPart("Kitsune Island")
            if loc then
                stopBoat()
                standUp()
                say("Teleporting to the Kitsune shrine")
                ToTarget(loc.CFrame * CFrame.new(0, 300, 0))
                return
            end
        end

        if _G.ZenSea_Collect_Ember then
            local template = workspace:FindFirstChild("EmberTemplate")
            local part = template and template:FindFirstChild("Part")
            if part then
                standUp()
                say("Collecting Azure Ember")
                ToTarget(part.CFrame)
                return
            end
        end

        if _G.ZenSea_Trade_Ember and throttled("trade_ember", 3) then
            say("Trading Azure Embers")
            local remote = netRemote("RF/KitsuneStatuePray")
            if remote then pcall(function() remote:InvokeServer() end) end
        end

        if _G.ZenSea_AutofindKitIs and not ISLANDS.Kitsune() then return findIsland("Kitsune") end
        if _G.ZenSea_FindMirage and not ISLANDS.Mirage() then return findIsland("Mirage") end
        if _G.ZenSea_Prehis_Find and not ISLANDS.Prehistoric() then return findIsland("Prehistoric") end
        if _G.ZenSea_AutofindKitIs then findIsland("Kitsune") end
        if _G.ZenSea_FindMirage then findIsland("Mirage") end
        if _G.ZenSea_Prehis_Find then findIsland("Prehistoric") end

        if _G.ZenSea_FrozenTP then
            local loc = locationPart("Frozen Dimension")
            if loc then
                stopBoat()
                standUp()
                say("Teleporting to the Frozen Dimension")
                ToTarget(loc.CFrame * CFrame.new(0, 30, 0))
                return
            end
            say("Frozen Dimension has not spawned")
        end

        if _G.ZenSea_SailBoat_Hydra then
            local hydra = locationPart("Hydra Island")
            say("Driving the boat back to port")
            sailTo(hydra and hydra.Position or TIKI_OUTPOST)
            return
        end

        if _G.ZenSea_SailBoats then
            local zone = ZONES[_G.DangerSc or "Level 6"] or ZONES["Level 6"]
            say("Sailing to " .. tostring(_G.DangerSc or "Level 6"))
            sailTo(zone)
            return
        end
    end

    local function anyOn()
        for _, key in ipairs({ "ZenSea_Leviathan1", "ZenSea_tweenShrine", "ZenSea_Collect_Ember", "ZenSea_Trade_Ember", "ZenSea_AutofindKitIs", "ZenSea_FindMirage", "ZenSea_Prehis_Find", "ZenSea_FrozenTP", "ZenSea_SailBoat_Hydra", "ZenSea_SailBoats" }) do
            if _G[key] then return true end
        end
        return anyEntityOn()
    end

    task.spawn(function()
        while task.wait(0.15) do
            local ok, err = pcall(function()
                if Settings["Auto Secret Quest"] == true then return end
                if anyOn() then
                    step()
                else
                    if boatState.active then stopBoat() end
                    _G.ZenSeaState = nil
                end
            end)
            if not ok then
                warn("[ZenHub][Sea] " .. tostring(err))
                task.wait(1)
            end
        end
    end)
end

-- ===== Zen Hub UI (Secret Quest tab) =====
local function totalProgress()
    local done = CountSecretDone(GetHiddenProgress())
    local data = localPlayer:FindFirstChild("Data")
    local level = data and data:FindFirstChild("Level")
    if localPlayer:GetAttribute("CompletedMap") == true or (level and tonumber(level.Value) and level.Value >= 3000) then
        return 40
    end
    return math.min(done, 39)
end

local function setObj(obj, value)
    if type(obj) ~= "table" then return end
    for _, method in ipairs({"Set", "SetValue", "Update"}) do
        local fn = obj[method]
        if type(fn) == "function" then
            if pcall(fn, obj, value) then return end
        end
    end
end

local function setDesc(obj, text)
    if type(obj) ~= "table" then return end
    pcall(function() obj:SetDesc(text) end)
end

-- Sub category 1: live status
UI:AddSection("Secret Quest Status")
local ProgressPara = UI:AddParagraph("Progress", "00 / 40")
local CurrentPara = UI:AddParagraph("Current Quest", "No active quest")
local StepPara = UI:AddParagraph("Current Step", "Waiting for a task")
local StatusPara = UI:AddParagraph("Status", "Ready")

-- Sub category 2: automation controls
UI:AddSection("Auto Secret Quest")
local AutoToggle
AutoToggle = UI:AddToggle({
    Name = "Auto Secret Quest",
    Description = "",
    Default = Settings["Auto Secret Quest"] == true,
    Callback = function(value)
        value = value == true
        if value == (Settings["Auto Secret Quest"] == true) then return end
        if not setAutomationEnabled(value) and value then
            task.defer(setObj, AutoToggle, false)
        end
    end,
})

UI:AddDropdown({
    Name = "Select Weapon",
    Options = {"Melee", "Sword"},
    Default = Settings["Select Weapon"],
    Callback = function(value)
        if value == "Melee" or value == "Sword" then
            SaveSettings("Select Weapon", value)
            Config.Weapon = value
        end
    end,
})

UI:AddDropdown({
    Name = "Select Team",
    Options = {"Marines", "Pirates"},
    Default = Settings["Select Team"],
    Callback = function(value)
        if value == "Marines" or value == "Pirates" then
            local changed = Settings["Select Team"] ~= value
            SaveSettings("Select Team", value)
            if changed then EnsureSelectedTeam(true) end
        end
    end,
})

-- Sub category 3: travel & abilities
UI:AddSection("Secret Quest Settings")
local function settingToggle(name, key, desc)
    UI:AddToggle({
        Name = name,
        Description = desc or "",
        Default = Settings[key] == true,
        Callback = function(value)
            SaveSettings(key, value == true)
        end,
    })
end
settingToggle("Portal Travel", "Use Portal Fruit Teleport", "Use Portal C for distant quest locations")
settingToggle("Anti AFK", "Anti AFK", "Keep the session active while automation runs")
settingToggle("Auto Turn On Buso", "Auto Turn On Buso")
settingToggle("Auto Turn On Observation", "Auto Turn On Observation")
settingToggle("Auto Turn On V3", "Auto Turn On V3")
settingToggle("Auto Turn On V4", "Auto Turn On V4")

-- Sub category 4: quest order controls
UI:AddSection("Secret Quest Selection")
local SelectionPara = UI:AddParagraph("Selection", "Automatic mode is active. Select quests below to create a custom order.")
UI:AddButton({
    Name = "Select All Quests",
    Callback = function()
        local all = {}
        for _, row in ipairs(QuestRows) do
            all[#all + 1] = row.name
        end
        applyManualSelection(all)
    end,
})
UI:AddButton({
    Name = "Clear Selection (Automatic Mode)",
    Callback = function()
        applyManualSelection({})
    end,
})

-- Sub categories 5+: one per island with a toggle per quest
local QuestRowControls = {}
local lastIsland
for _, row in ipairs(QuestRows) do
    if row.island ~= lastIsland then
        lastIsland = row.island
        UI:AddSection("Secret Quest - " .. tostring(row.island))
    end
    local controls = { name = row.name, definition = row }
    controls.toggle = UI:AddToggle({
        Name = row.name,
        Description = "",
        Default = false,
        Callback = function(value)
            value = value == true
            local queued = (HiddenEvent.manualSelectedSet or {})[row.name] == true
            if controls.done then
                if value then task.defer(setObj, controls.toggle, false) end
                return
            end
            if queued ~= value then
                toggleQuestSelection(row.name)
            end
        end,
    })
    QuestRowControls[#QuestRowControls + 1] = controls
end

local function refreshQuestRows()
    local progress = GetHiddenProgress()
    local selected = HiddenEvent.manualSelectedSet or {}

    for _, controls in ipairs(QuestRowControls) do
        local completed = isQuestComplete(controls.definition, progress)
        local queued = selected[controls.name] == true
        controls.done = completed
        local shown = (not completed) and queued
        if controls.shown ~= shown then
            controls.shown = shown
            setObj(controls.toggle, shown)
        end
        local desc = completed and "DONE" or (queued and "QUEUED" or "")
        if controls.desc ~= desc then
            controls.desc = desc
            setDesc(controls.toggle, desc)
        end
    end

    local count = #(HiddenEvent.manualSelectionOrder or {})
    setDesc(SelectionPara, count > 0
        and (tostring(count) .. " quest(s) queued in selection order. Prerequisites are added automatically.")
        or "Automatic mode is active. Select quests below to create a custom order.")
end

local function refreshInterface()
    local progress = totalProgress()
    setDesc(ProgressPara, string.format("%02d / 40", progress))
    setDesc(CurrentPara, tostring(HiddenEvent.current or (progress >= 39 and "The Finale" or "No active quest")))
    setDesc(StepPara, tostring(HiddenEvent.step or Runtime.Step or "Waiting for a task"))
    setDesc(StatusPara, tostring(Runtime.Status or "Ready") .. "  |  Mode: " .. tostring(Runtime.Mode or "IDLE"))
    pcall(refreshQuestRows)
end

pcall(refreshInterface)
task.spawn(function()
    while task.wait(1.25) do
        pcall(refreshInterface)
    end
end)


-- Supporting abilities used by quest tasks
task.spawn(function()
    while task.wait(1) do
        if Settings["Auto Secret Quest"] then
            if Settings["Auto Turn On Buso"] and not HasBusoOn() then pcall(function() CommF:InvokeServer("Buso") end) end
            if Settings["Auto Turn On Observation"] and not ObservationOn() then pcall(function() PressGameAction("BoundActionKen","Observation","KenDisabled") end) end
            if Settings["Auto Turn On V3"] then
                pcall(TurnOnV3)
            end
            if Settings["Auto Turn On V4"] then
                pcall(TurnOnV4)
            end
        end
    end
end)

-- Quest scheduler
task.spawn(HiddenDialogueLoop)
task.spawn(function()
    while task.wait(0.50) do
        Runtime.Enabled=Settings["Auto Secret Quest"]
        if Runtime.Enabled then
            local ok,err=pcall(AutoHiddenEvent)
            if not ok then Runtime.Status="ERROR: "..tostring(err):sub(1,130); warn("[SecretQuest]",err) end
            pcall(CheckHiddenStall)
            local manualQueue = HiddenEvent.manualSelectionOrder
            local manualMode = type(manualQueue) == "table" and #manualQueue > 0
            local statusText = tostring(Runtime.Status or "")
            local waitingForManualChoice = manualMode and not HiddenEvent.current and (
                statusText:find("Selected secret quests are complete", 1, true)
                or statusText:find("39/39 secrets complete; select The Finale", 1, true))
            local env = type(getgenv) == "function" and getgenv()
            if env then
                env.SecretQuestBusy = Runtime.Enabled == true and not waitingForManualChoice
            end
            local anchored=HiddenEvent.anchored
            if anchored and tick()-(HiddenEvent.holdTime or 0)>0.7 then
                pcall(HiddenRelease)
            end
        elseif NoclipCharacter then
            local env = type(getgenv) == "function" and getgenv()
            if env then
                env.SecretQuestBusy = false
            end
            pcall(clearCharacterNoclip)
        else
            local env = type(getgenv) == "function" and getgenv()
            if env then
                env.SecretQuestBusy = false
            end
        end
    end
end)


local OldSetHiddenStep=SetHiddenStep
SetHiddenStep=function(step)
    OldSetHiddenStep(step)
    Runtime.Status=tostring(step or "Working")
    if Runtime.Mode=="SECRET" and (not Runtime.Step or Runtime.Step=="Idle" or Runtime.Step=="XMark") then
        Runtime.Step="Task"
    end
end

print("[SecretQuest] loaded",Runtime.Version,"team=",Settings["Select Team"],"weapon=",Settings["Select Weapon"],"tween=",Settings["Tween Speed"],"portalC=",Settings["Use Portal Fruit Teleport"],"auto=",Settings["Auto Secret Quest"])
QuestNotify("Secret Quest", "Ready. Progress target: 40/40.", "success")

end

task.spawn(function()
    local ok, err = pcall(SecretQuestInit, tbl.SecretQuest)
    if not ok then warn("[ZenHub][SecretQuest] failed to start: " .. tostring(err)) end
end)

v:Notify({
    Title = "Zen Hub Next Gen",
    Content = "Zen Hub Next Gen loaded",
    Image = "rbxassetid://87008228366461",
    Duration = 5,
})

]==]
local QUANTUM_SOURCE = [==[
local __modules = {{}}
local __cache = {{}}

local function __require(name)
	local cached = __cache[name]
	if cached ~= nil then
		return cached
	end
	local factory = __modules[name]
	if not factory then
		error("module not found: " .. tostring(name))
	end
	local value = factory()
	__cache[name] = value
	return value
end

__modules["abilities"] = function()
local Services = __require("services")

local Abilities = {}
Abilities.__index = Abilities

local SKILL_KEYS = { Enum.KeyCode.Z, Enum.KeyCode.X, Enum.KeyCode.C, Enum.KeyCode.V, Enum.KeyCode.F }
local RACE_KEY = Enum.KeyCode.Y
local HAKI_KEY = Enum.KeyCode.G

local COOLDOWNS = {
	[Enum.KeyCode.Z] = 6,
	[Enum.KeyCode.X] = 8,
	[Enum.KeyCode.C] = 10,
	[Enum.KeyCode.V] = 12,
	[Enum.KeyCode.F] = 16,
	[Enum.KeyCode.Y] = 45,
	[Enum.KeyCode.G] = 6,
}

function Abilities.new(state, remotes, combat, movement)
	local self = setmetatable({}, Abilities)
	self.state = state
	self.remotes = remotes
	self.combat = combat
	self.movement = movement
	self.ready = {}
	self.index = 1
	self.lastCast = 0
	self.lastHaki = 0
	for _, key in ipairs(SKILL_KEYS) do
		self.ready[key] = 0
	end
	return self
end

function Abilities:press(key, holdTime)
	local manager = game:GetService("VirtualInputManager")
	local held = holdTime or 0.06
	local ok = pcall(function()
		manager:SendKeyEvent(true, key, false, game)
		task.wait(held)
		manager:SendKeyEvent(false, key, false, game)
	end)
	return ok
end

function Abilities:onCooldown(key)
	local ready = self.ready[key] or 0
	return os.clock() < ready
end

function Abilities:startCooldown(key)
	self.ready[key] = os.clock() + (COOLDOWNS[key] or 8)
end

function Abilities:cast(key)
	if self:onCooldown(key) then
		return false
	end
	local ok = self:press(key)
	if ok then
		self:startCooldown(key)
		self.state:increment("attacks")
	end
	return ok
end

function Abilities:rotation(target)
	if not self.state:enabled("AutoSkill") then
		return false
	end
	local delay = self.state:get("SkillDelay") or 0.35
	if os.clock() - self.lastCast < delay then
		return false
	end
	self.lastCast = os.clock()
	for _ = 1, #SKILL_KEYS do
		local key = SKILL_KEYS[self.index]
		self.index = (self.index % #SKILL_KEYS) + 1
		if not self:onCooldown(key) then
			if target then
				local origin = Services.originOf(target)
				if origin then
					self.movement:faceToward(origin)
				end
			end
			return self:cast(key)
		end
	end
	return false
end

function Abilities:haki()
	if os.clock() - self.lastHaki < 2 then
		return false
	end
	self.lastHaki = os.clock()
	return self:press(HAKI_KEY)
end

function Abilities:raceAbility()
	if self:onCooldown(RACE_KEY) then
		return false
	end
	local ok = self:press(RACE_KEY)
	if ok then
		self:startCooldown(RACE_KEY)
		self.state:record("race ability used")
	end
	return ok
end

function Abilities:shoot()
	local gun = self.combat:equipBestGun()
	if not gun then
		return false
	end
	self.remotes:fire("LeftClickRemote")
	return pcall(function()
		Services.VirtualUser:CaptureController()
		Services.VirtualUser:ClickButton1(Vector2.new(0, 0))
	end)
end

function Abilities:gunLoop()
	if not self.state:enabled("AutoAttackGun") then
		return false
	end
	local target = self.combat:nearestTarget(260)
	if not target then
		return false
	end
	local origin = Services.originOf(target)
	if origin then
		self.combat:aimAt(origin)
	end
	return self:shoot()
end

function Abilities:hakiLoop()
	if not self.state:enabled("AutoHaki") then
		return false
	end
	return self:haki()
end

function Abilities:remaining()
	local parts = {}
	for _, key in ipairs(SKILL_KEYS) do
		local left = math.max(0, math.floor((self.ready[key] or 0) - os.clock()))
		parts[#parts + 1] = string.format("%s:%ds", key.Name, left)
	end
	return table.concat(parts, " ")
end

function Abilities:reset()
	for _, key in ipairs(SKILL_KEYS) do
		self.ready[key] = 0
	end
	self.index = 1
end

return Abilities
end

__modules["actions"] = function()
local Services = __require("services")
local Data = __require("data")

local Actions = {}
Actions.__index = Actions

function Actions.new(app)
	local self = setmetatable({}, Actions)
	self.app = app
	self.boatCache = nil
	return self
end

function Actions:player()
	return Services.LocalPlayer
end

function Actions:record(message)
	if self.app and self.app.state then
		self.app.state:record(message)
	end
end

function Actions:JoinAPI()
	local url = self.app.config.identity.ApiUrl
	self:record("api " .. url)
	if setclipboard then
		pcall(setclipboard, url)
	end
	return url
end

function Actions:BuyItem(name)
	if type(name) ~= "string" then
		return false
	end
	local ok = self.app.remotes:invoke("CommF", "BuyItem", name)
	self:record("buy " .. name)
	return ok ~= nil
end

function Actions:TPTrialArea(area)
	if not area then
		return false
	end
	local position = nil
	if type(area) == "table" and area.Position then
		position = area.Position
	elseif type(area) == "string" then
		for _, sea in pairs(Data.Islands) do
			if sea[area] then
				position = sea[area].Position
				break
			end
		end
	end
	if position then
		self.app.movement:teleportTo(position)
		return true
	end
	return self.app.remotes:invoke("CommF", "teleport", tostring(area)) ~= nil
end

function Actions:CraftPrehistoricItem(item)
	local ok = self.app.remotes:craft(item or "Prehistoric")
	self:record("crafted " .. tostring(item or "Prehistoric"))
	return ok ~= nil
end

function Actions:StatusServer()
	return string.format("%s | %d players", tostring(game.JobId), #Services.Players:GetPlayers())
end

function Actions:GetAllBoats()
	if self.boatCache then
		return self.boatCache
	end
	local list = {}
	for _, name in ipairs(Data.BoatsList or {}) do
		list[#list + 1] = name
	end
	if #list == 0 then
		for _, boat in ipairs({ "Sloop", "Speed Boat", "Fishing Boat", "Pirate Ship" }) do
			list[#list + 1] = boat
		end
	end
	self.boatCache = list
	return list
end

function Actions:RemoveEffects()
	for _, child in ipairs(Services.Lighting:GetChildren()) do
		if child:IsA("BlurEffect") or child:IsA("ColorCorrectionEffect") or child:IsA("SunRaysEffect") then
			child.Enabled = false
		end
	end
	self:record("effects removed")
	return true
end

function Actions:PlayerStatus()
	return self.app.state:summary()
end

function Actions:InitTempleOfTime()
	local ok = self.app.awakenings:templeClock("Start", 1)
	self:record("temple of time initialised")
	return ok ~= nil
end

function Actions:GetStatsInfo()
	return string.format("level %d points %d", Services.level(), self.app.inventory:statPoints())
end

function Actions:GetPlayerList()
	local names = {}
	for _, player in ipairs(Services.Players:GetPlayers()) do
		if player ~= Services.LocalPlayer then
			names[#names + 1] = string.format("%s (%d)", player.Name, Services.distanceTo(Services.originOf(player.Character) or Services.position()))
		end
	end
	return table.concat(names, "\n")
end

function Actions:GetFruitStock()
	local stock = self.app.remotes:invoke("CommF", "GetFruitStock")
	if type(stock) == "table" then
		local names = {}
		for _, entry in ipairs(stock) do
			names[#names + 1] = type(entry) == "table" and tostring(entry.Name) or tostring(entry)
		end
		return table.concat(names, ", ")
	end
	return "stock unavailable"
end

function Actions:GetFruitSpawnStatus()
	local fruit = self.app.farm:nearbyFruit(2000)
	if fruit then
		return string.format("%s at %d studs", fruit.Name, Services.distanceTo(Services.originOf(fruit) or Services.position()))
	end
	return "no fruit nearby"
end

function Actions:AutoStats()
	return self.app.inventory:statsLoop()
end

function Actions:BribeLeviathan()
	local ok = self.app.remotes:invoke("CommF", "Leviathan", "Bribe")
	self:record("leviathan bribe")
	return ok ~= nil
end

function Actions:TeleportJobID(jobId)
	if type(jobId) ~= "string" or #jobId < 8 then
		return false
	end
	pcall(function()
		Services.TeleportService:TeleportToPlaceInstance(game.PlaceId, jobId, Services.LocalPlayer)
	end)
	self:record("teleport to job " .. jobId)
	return true
end

function Actions:TeleportQuantumPremium()
	local url = self.app.config.identity.Cdn .. "QuantumPremium.json"
	local ok, payload = pcall(function()
		return Services.HttpService:JSONDecode(game:HttpGet(url))
	end)
	if not ok or type(payload) ~= "table" or not payload.jobId then
		Services.notify("premium server list unavailable")
		return false
	end
	return self:TeleportJobID(payload.jobId)
end

function Actions:HopToFruit()
	local fruit = self.app.farm:nearbyFruit(2000)
	if fruit then
		self.app.movement:tweenTo(Services.originOf(fruit) or Services.position(), 320)
		return true
	end
	return self.app.movement:hopServer()
end

function Actions:StopAll()
	self.app:stop()
	return true
end

function Actions:ServerHop()
	return Services.serverHop()
end

function Actions:RejoinServer()
	pcall(function()
		Services.TeleportService:Teleport(game.PlaceId, Services.LocalPlayer)
	end)
	return true
end

function Actions:CleanMemory()
	pcall(collectgarbage)
	self:record("memory cleaned")
	return true
end

function Actions:ForceFPSBoost()
	if self.app.fx then
		self.app.fx:boost()
	end
	for _, child in ipairs(Services.Lighting:GetChildren()) do
		if child:IsA("BlurEffect") or child:IsA("DepthOfFieldEffect") or child:IsA("SunRaysEffect") then
			child.Enabled = false
		end
	end
	self:record("fps boost applied")
	return true
end

function Actions:SetWalkSpeed()
	local value = self.app.state:get("WalkSpeed") or 32
	local humanoid = Services.humanoid()
	if humanoid then
		humanoid.WalkSpeed = value
	end
	return value
end

function Actions:SetJumpPower()
	local value = self.app.state:get("JumpPower") or 50
	local humanoid = Services.humanoid()
	if humanoid then
		humanoid.JumpPower = value
		humanoid.UseJumpPower = true
	end
	return value
end

function Actions:ResetCharHead()
	local humanoid = Services.humanoid()
	if humanoid then
		pcall(function()
			humanoid.Health = 0
		end)
	end
	self:record("character reset")
	return true
end

local TOGGLE_ACTIONS = {
	ToggleAntiAFK = "AntiAFK",
	ToggleBlackScreen = "BlackScreen",
	ToggleWhiteScreen = "White_Screen",
	ToggleXray = "XrayVision",
	ToggleInfiniteZoom = "InfiniteZoom",
	ToggleDamageCounter = "DisableDamageCounter",
	ToggleNotifications = "DisableNotifications",
	ToggleHopAdmin = "HopWhenAdmin",
	ToggleWalkInWater = "WalkInWater",
	ToggleUpgradeDragonTalon = "AutoUpgradeDragonTalon",
}

function Actions:Toggle(key)
	local toggle = TOGGLE_ACTIONS[key]
	if not toggle then
		return false
	end
	local value = not self.app.state:enabled(toggle)
	self.app.state:set(toggle, value)
	return value
end

function Actions:ToggleAntiAFK()
	return self:Toggle("ToggleAntiAFK")
end

function Actions:ToggleBlackScreen()
	return self:Toggle("ToggleBlackScreen")
end

function Actions:ToggleWhiteScreen()
	return self:Toggle("ToggleWhiteScreen")
end

function Actions:ToggleXray()
	return self:Toggle("ToggleXray")
end

function Actions:ToggleInfiniteZoom()
	return self:Toggle("ToggleInfiniteZoom")
end

function Actions:ToggleDamageCounter()
	return self:Toggle("ToggleDamageCounter")
end

function Actions:ToggleNotifications()
	return self:Toggle("ToggleNotifications")
end

function Actions:ToggleHopAdmin()
	return self:Toggle("ToggleHopAdmin")
end

function Actions:ToggleWalkInWater()
	return self:Toggle("ToggleWalkInWater")
end

function Actions:ToggleUpgradeDragonTalon()
	return self:Toggle("ToggleUpgradeDragonTalon")
end

function Actions:OnCamLockToggle(value)
	self.app.state:set("CamLock", value ~= false)
	return true
end

function Actions:OnFastModeToggle(value)
	self.app.state:set("AutoFastMode", value ~= false)
	return true
end

function Actions:OnSpectateToggle(value)
	self.app.state:set("SpectatePlayer", value ~= false)
	return true
end

function Actions:OnTPPlayerToggle(value)
	self.app.state:set("TeleporttoPlayer", value ~= false)
	return true
end

function Actions:OnAutoHop30Mins(value)
	self.app.state:set("AutoHopwhen30mins", value ~= false)
	return true
end

function Actions:OnAutoLoadScript(value)
	self:record("auto load " .. tostring(value))
	return true
end

function Actions:SendDataLogNow()
	local url = self.app.state:get("DataLogWebhookUrl")
	if type(url) == "string" and #url > 8 then
		self.app.state:setWebhook(url)
	end
	self.app.state:enqueueWebhook(self.app.state:summary())
	self.app.state:flushWebhook()
	return true
end

function Actions:SendTestWebhook()
	local url = self.app.state:get("Webhook") or ""
	if #url > 8 then
		self.app.state:setWebhook(url)
	end
	self.app.state:enqueueWebhook("test webhook from Quantum Onyx")
	self.app.state:flushWebhook()
	self:record("test webhook queued")
	return true
end

function Actions:BuyCyborgRace()
	return self:BuyItem("Cyborg")
end

function Actions:BuyGhoulRace()
	return self:BuyItem("Ghoul")
end

function Actions:BuyNewBoat()
	return self.app.shop:buyBoat()
end

function Actions:BuyTrinket()
	return self:BuyItem("Trinket")
end

function Actions:BuySelectedFruit()
	local choice = self.app.state:get("SelectFruitDealerFruit")
	local list = Data.DealerFruitList or {}
	local name = type(choice) == "string" and choice or list[1]
	if not name then
		return false
	end
	return self:BuyItem(name)
end

function Actions:CraftScroll()
	local choice = self.app.state:get("SelectScrollType")
	local list = Data.ScrollList or {}
	local name = type(choice) == "string" and choice or list[1]
	if not name then
		return false
	end
	return self:CraftPrehistoricItem(name)
end

function Actions:FuseTrinket()
	self.app.remotes:invoke("CommF", "Trinket", "Fuse")
	self:record("trinket fused")
	return true
end

function Actions:FuseTrinkets()
	return self:FuseTrinket()
end

function Actions:RefineTrinket()
	self.app.remotes:invoke("CommF", "Trinket", "Refine")
	self:record("trinket refined")
	return true
end

function Actions:ChangeDracoRace()
	self.app.remotes:invoke("CommF", "ChangeRace", "Draco")
	self:record("draco race change requested")
	return true
end

function Actions:GetPlayerHunterQuest()
	self.app.remotes:invoke("CommF", "EliteHunter")
	return true
end

function Actions:JoinRaidBossServer()
	return Services.serverHop()
end

function Actions:UnlockDungeonDifficulty()
	return self.app.awakenings:raiseDifficulty()
end

function Actions:OpenAwakenings()
	return self.app.awakenings:loop()
end

function Actions:RedeemAllCodes()
	local codes = { "Sub2Flame", "Sub2Daigrock", "Sub2Fer999", "Enyu_is_Pro", "Magicbus", "THECLOWN" }
	for _, code in ipairs(codes) do
		self.app.remotes:invoke("CommF", "RedeemCode", code)
	end
	self:record("codes redeemed")
	return true
end

function Actions:OpenDevConsole()
	self.app.state:record("dev console requested")
	Services.notify("dev console: check Status tab")
	return true
end

local PLACES = {
	TPDojoTrainer = { Island = "Kingdom of Rose", Npc = "Dojo" },
	TPDragonHunter = { Island = "Haunted Castle", Npc = "Dragon Hunter" },
	TPDragonWizard = { Island = "Haunted Castle", Npc = "Dragon Wizard" },
	TPRaceDoor = { Island = "Kingdom of Rose", Npc = "Race" },
	TPDungeonBack = { Island = "Castle on the Sea", Npc = "Dungeon" },
	TPDungeonHub = { Island = "Castle on the Sea", Npc = "Dungeon" },
	TPAdvFruitDealer = { Island = "Kingdom of Rose", Npc = "Fruit" },
	OpenFishIndex = { Island = "Port Town", Npc = "Fishing" },
	OpenHakiColors = { Island = "Kingdom of Rose", Npc = "Haki" },
	OpenTitleNames = { Island = "Kingdom of Rose", Npc = "Title" },
	OpenNormalFruitShop = { Island = "Kingdom of Rose", Npc = "Fruit" },
	OpenAdvFruitShop = { Island = "Castle on the Sea", Npc = "Fruit" },
	OpenTrinketMergeGUI = { Island = "Hydra Island", Npc = "Trinket" },
	OpenTrinketRefineGUI = { Island = "Hydra Island", Npc = "Trinket" },
	OpenTrinketScrapGUI = { Island = "Hydra Island", Npc = "Trinket" },
}

for actionName, place in pairs(PLACES) do
	Actions[actionName] = function(self)
		local position = self.app.farm:islandPosition(place.Island)
		if position then
			self.app.movement:tweenTo(position, 340)
		end
		local npcs = Services.Workspace:FindFirstChild("NPCs")
		if npcs then
			for _, npc in ipairs(npcs:GetChildren()) do
				if string.find(npc.Name, place.Npc, 1, true) then
					local origin = Services.originOf(npc)
					if origin then
						self.app.movement:tweenTo(origin, 300)
					end
					for _, prompt in ipairs(npc:GetDescendants()) do
						if prompt:IsA("ProximityPrompt") then
							pcall(function()
								fireproximityprompt(prompt)
							end)
							break
						end
					end
					break
				end
			end
		end
		self:record(actionName .. " -> " .. place.Npc)
		return true
	end
end

return Actions
end

__modules["autobuy"] = function()
local Services = __require("services")

local AutoBuy = {}
AutoBuy.__index = AutoBuy

local STYLES = {
	{ Name = "Black Leg", Setting = "BuyBlackLeg", Price = 1500000, Npc = "Black Leg Dealer" },
	{ Name = "Electro", Setting = "BuyElectro", Price = 500000, Npc = "Electro Dealer" },
	{ Name = "Fishman Karate", Setting = "BuyFishmanKarate", Price = 750000, Npc = "Fishman Karate Teacher" },
	{ Name = "Superhuman", Setting = "BuySuperhuman", Price = 3000000, Npc = "Martial Arts Teacher" },
	{ Name = "Death Step", Setting = "BuyDeathStep", Price = 2500000, Npc = "Death Step Dealer" },
	{ Name = "Sharkman Karate", Setting = "BuySharkmanKarate", Price = 2500000, Npc = "Sharkman Karate Teacher" },
	{ Name = "Electric Claw", Setting = "BuyElectricClaw", Price = 3000000, Npc = "Electric Claw Dealer" },
	{ Name = "Dragon Talon", Setting = "BuyDragonTalon", Price = 5000000, Npc = "Dragon Talon Teacher" },
	{ Name = "Sanguine Art", Setting = "BuySanguineArt", Price = 5000000, Npc = "Sanguine Art Master" },
	{ Name = "Godhuman", Setting = "BuyGodhuman", Price = 5000000, Npc = "Ancient Monk" },
}

local SCROLLS = {
	{ Name = "Raid Scroll", Price = 100000, Requirement = "Microchip" },
	{ Name = "Race Scroll", Price = 250000, Requirement = "Awakening" },
}

local SWORDS = {
	{ Name = "Legendary Sword", Dealer = "Legendary Sword Dealer", Island = "Kingdom of Rose" },
	{ Name = "Shark Saw", Dealer = "Sword Dealer", Island = "Underwater City" },
	{ Name = "Rengoku", Dealer = "Sword Dealer", Island = "Kingdom of Rose" },
}

function AutoBuy.new(state, remotes, movement, inventory)
	local self = setmetatable({}, AutoBuy)
	self.state = state
	self.remotes = remotes
	self.movement = movement
	self.inventory = inventory
	self.owned = {}
	self.lastAction = 0
	self.pending = nil
	return self
end

function AutoBuy:beli()
	local data = Services.LocalPlayer and Services.LocalPlayer:FindFirstChild("Data")
	local beli = data and data:FindFirstChild("Beli")
	return beli and beli.Value or 0
end

function AutoBuy:has(name)
	local character = Services.character()
	local backpack = Services.LocalPlayer:FindFirstChild("Backpack")
	for _, container in ipairs({ character, backpack }) do
		if container then
			for _, item in ipairs(container:GetChildren()) do
				if string.find(item.Name, name, 1, true) then
					return item
				end
			end
		end
	end
	return nil
end

function AutoBuy:npcs()
	return Services.Workspace:FindFirstChild("NPCs")
end

function AutoBuy:findNpc(name)
	local npcs = self:npcs()
	if not npcs then
		return nil
	end
	for _, npc in ipairs(npcs:GetChildren()) do
		if string.find(npc.Name, name, 1, true) then
			return npc
		end
	end
	return nil
end

function AutoBuy:talkTo(npc)
	local origin = Services.originOf(npc)
	if origin and Services.distanceTo(origin) > 20 then
		self.movement:tweenTo(origin, 300)
		task.wait(0.3)
	end
	for _, descendant in ipairs(npc:GetDescendants()) do
		if descendant:IsA("ProximityPrompt") then
			pcall(function()
				fireproximityprompt(descendant)
			end)
			return true
		end
		if descendant:IsA("ClickDetector") then
			pcall(function()
				fireclickdetector(descendant)
			end)
			return true
		end
	end
	return false
end

function AutoBuy:chooseOption(keyword)
	local playerGui = Services.LocalPlayer and Services.LocalPlayer:FindFirstChild("PlayerGui")
	if not playerGui then
		return false
	end
	for _, gui in ipairs(playerGui:GetDescendants()) do
		if gui:IsA("TextButton") and gui.Visible then
			if string.find(gui.Text or gui.Name, keyword, 1, true) then
				pcall(function()
					gui:Activate()
				end)
				return true
			end
		end
	end
	return false
end

function AutoBuy:buyStyle(entry)
	if self.owned[entry.Name] then
		return false
	end
	if self:beli() < entry.Price then
		return false
	end
	local npc = self:findNpc(entry.Npc) or self:findNpc("Dealer") or self:findNpc("Teacher")
	if not npc then
		return false
	end
	self:talkTo(npc)
	task.wait(0.4)
	self:chooseOption(entry.Name)
	if self.remotes:invoke("CommF", "BuyItem", entry.Name) then
		self.owned[entry.Name] = true
		self.state:record("bought " .. entry.Name)
		return true
	end
	return false
end

function AutoBuy:buyScroll(entry)
	if self:beli() < entry.Price then
		return false
	end
	if not self:has(entry.Requirement) and entry.Requirement ~= "Microchip" then
		return false
	end
	local npc = self:findNpc("Scroll") or self:findNpc("Merchant")
	if not npc then
		return self.remotes:invoke("CommF", "BuyItem", entry.Name) ~= nil
	end
	self:talkTo(npc)
	task.wait(0.3)
	self:chooseOption(entry.Name)
	self.state:record("bought " .. entry.Name)
	return true
end

function AutoBuy:buySword(entry)
	local npc = self:findNpc(entry.Dealer)
	if not npc then
		self.remotes:invoke("CommF", "teleport", entry.Island)
		return false
	end
	self:talkTo(npc)
	task.wait(0.4)
	self:chooseOption(entry.Name)
	self.state:record("checked sword dealer for " .. entry.Name)
	return true
end

function AutoBuy:loop()
	if os.clock() - self.lastAction < 2.5 then
		return false
	end
	for _, entry in ipairs(STYLES) do
		if self.state:enabled(entry.Setting) and not self.owned[entry.Name] then
			self.lastAction = os.clock()
			return self:buyStyle(entry)
		end
	end
	if self.state:enabled("AutoCraftScrolls") then
		for _, scroll in ipairs(SCROLLS) do
			if (self.state:get("CraftScrollAmount") or 0) > 0 then
				self.lastAction = os.clock()
				return self:buyScroll(scroll)
			end
		end
	end
	if self.state:enabled("SelectLegendarySword") then
		self.lastAction = os.clock()
		return self:buySword(SWORDS[1])
	end
	if self.state:enabled("AutoBuyChip") then
		if not self:has("Microchip") and self:beli() >= 100000 then
			self.lastAction = os.clock()
			return self.remotes:invoke("CommF", "BuyItem", "Microchip") ~= nil
		end
	end
	if self.state:enabled("AutoBuyTrinkets") and self:beli() >= 250000 then
		self.lastAction = os.clock()
		return self.remotes:invoke("CommF", "BuyItem", "Trinket") ~= nil
	end
	if self.state:enabled("AutoBuyEnchancementColor") and self:beli() >= 500000 then
		self.lastAction = os.clock()
		return self.remotes:invoke("CommF", "BuyItem", "Enhancement Color") ~= nil
	end
	return false
end

function AutoBuy:ownedList()
	local names = {}
	for name, value in pairs(self.owned) do
		if value then
			names[#names + 1] = name
		end
	end
	table.sort(names)
	return table.concat(names, ", ")
end

return AutoBuy
end

__modules["awakenings"] = function()
local Services = __require("services")

local Awakenings = {}
Awakenings.__index = Awakenings

local PIECES = { "Right Arm", "Left Arm", "Right Leg", "Left Leg", "Torso" }
local AWAKENER = "Awakener"

function Awakenings.new(state, remotes, movement)
	local self = setmetatable({}, Awakenings)
	self.state = state
	self.remotes = remotes
	self.movement = movement
	self.unlocked = {}
	self.difficulty = nil
	self.lastAttempt = 0
	return self
end

function Awakenings:awakener()
	local npcs = Services.Workspace:FindFirstChild("NPCs")
	if not npcs then
		return nil
	end
	for _, child in ipairs(npcs:GetChildren()) do
		if string.find(child.Name, AWAKENER, 1, true) or string.find(child.Name, "Mysterious", 1, true) then
			return child
		end
	end
	return nil
end

function Awakenings:approach()
	local npc = self:awakener()
	if not npc then
		return false
	end
	local origin = Services.originOf(npc)
	if not origin then
		return false
	end
	if Services.distanceTo(origin) > 20 then
		self.movement:tweenTo(origin, 300)
		task.wait(0.4)
	end
	local prompt = npc:FindFirstChildWhichIsA("ProximityPrompt", true)
	if prompt then
		pcall(function()
			fireproximityprompt(prompt)
		end)
	end
	return true
end

function Awakenings:refreshUnlockables()
	local data = self.remotes:unlockables()
	if type(data) ~= "table" then
		return self.unlocked
	end
	for _, entry in ipairs(data) do
		local name = type(entry) == "table" and entry.Name or tostring(entry)
		if name then
			self.unlocked[name] = true
		end
	end
	return self.unlocked
end

function Awakenings:unlockPiece(piece)
	if self.unlocked[piece] then
		return false
	end
	if os.clock() - self.lastAttempt < 2 then
		return false
	end
	self.lastAttempt = os.clock()
	self:approach()
	local ok = self.remotes:invoke("CommF", "Awaken", piece)
	if ok then
		self.unlocked[piece] = true
		self.state:record("awakened " .. piece)
		return true
	end
	return false
end

function Awakenings:loop()
	if not self.state:enabled("OpenAwakenings") then
		return false
	end
	self:refreshUnlockables()
	for _, piece in ipairs(PIECES) do
		if not self.unlocked[piece] then
			return self:unlockPiece(piece)
		end
	end
	if not self.difficulty then
		self.difficulty = self.remotes:unlockDifficulty("Simulation", "Challenge")
		if self.difficulty then
			self.state:record("challenge difficulty unlocked")
			return true
		end
	end
	return false
end

function Awakenings:raiseDifficulty()
	local ok = self.remotes:invoke("CommF", "UnlockNext")
	if ok then
		self.state:record("difficulty raised")
	end
	return ok ~= nil
end

function Awakenings:progress()
	local total = 0
	for _, piece in ipairs(PIECES) do
		if self.unlocked[piece] then
			total = total + 1
		end
	end
	return string.format("%d/%d pieces", total, #PIECES)
end

function Awakenings:templeClock(action, value)
	return self.remotes:templeClock(action, value)
end

return Awakenings
end

__modules["bosses"] = function()
local Services = __require("services")
local Data = __require("data")

local Bosses = {}
Bosses.__index = Bosses

local SPAWNS = {}

for seaName, list in pairs(Data.BossList) do
	for _, row in ipairs(list) do
		SPAWNS[#SPAWNS + 1] = {
			Level = row[1],
			Name = row[2],
			Quest = row[3],
			Part = row[4],
			Position = row[5] and row[5].Position or nil,
			Timer = 300,
			Priority = math.clamp(math.floor(row[1] / 150) + 1, 1, 7),
			Sea = seaName,
		}
	end
end

table.sort(SPAWNS, function(a, b)
	return a.Level < b.Level
end)

function Bosses.new(state, remotes, movement, combat)
	local self = setmetatable({}, Bosses)
	self.state = state
	self.remotes = remotes
	self.movement = movement
	self.combat = combat
	self.seen = {}
	self.killed = {}
	self.lastSweep = 0
	return self
end

function Bosses:hopNames()
	local names = {}
	for _, name in ipairs(Data.BossHopNames or {}) do
		names[#names + 1] = name
	end
	if #names == 0 then
		for name in pairs(Data.BossMap or {}) do
			names[#names + 1] = name
		end
	end
	return names
end

function Bosses:knownNames()
	local names = {}
	for _, name in ipairs(Data.BossNames or {}) do
		names[#names + 1] = name
	end
	return names
end

function Bosses:present(name)
	for _, mob in ipairs(Services.enemies()) do
		if string.find(mob.Name, name, 1, true) then
			return mob
		end
	end
	local npcs = Services.Workspace:FindFirstChild("NPCs")
	if npcs then
		for _, npc in ipairs(npcs:GetChildren()) do
			if string.find(npc.Name, name, 1, true) and Services.isAlive(npc) then
				return npc
			end
		end
	end
	return nil
end

function Bosses:available()
	local list = {}
	for _, spawn in ipairs(SPAWNS) do
		local boss = self:present(spawn.Name)
		if boss then
			list[#list + 1] = { spawn = spawn, boss = boss }
		end
	end
	table.sort(list, function(a, b)
		return a.spawn.Priority > b.spawn.Priority
	end)
	return list
end

function Bosses:hunt(entry)
	local origin = Services.originOf(entry.boss)
	if not origin then
		return false
	end
	if Services.distanceTo(origin) > 400 then
		if entry.spawn.Quest then
			self.remotes:startQuest(entry.spawn.Quest, entry.spawn.Part)
		end
		return true
	end
	self.combat:fight(entry.boss, 120)
	if not Services.isAlive(entry.boss) then
		self.killed[entry.spawn.Name] = os.clock()
		self.state:increment("bosses")
		self.state:record("killed " .. entry.spawn.Name)
	end
	return true
end

function Bosses:loop()
	if os.clock() - self.lastSweep < 1.2 then
		return false
	end
	self.lastSweep = os.clock()
	if not (self.state:enabled("AutoFarmBoss") or self.state:enabled("AutoKillAllBosses")) then
		return false
	end
	local list = self:available()
	for _, entry in ipairs(list) do
		local killedAt = self.killed[entry.spawn.Name]
		if not killedAt or os.clock() - killedAt > entry.spawn.Timer then
			return self:hunt(entry)
		end
	end
	return false
end

function Bosses:timers()
	local parts = {}
	for _, spawn in ipairs(SPAWNS) do
		local killedAt = self.killed[spawn.Name]
		local left = killedAt and math.max(0, math.floor(spawn.Timer - (os.clock() - killedAt))) or spawn.Timer
		parts[#parts + 1] = string.format("%s:%ds", spawn.Name, left)
		if #parts >= 8 then
			break
		end
	end
	return table.concat(parts, " ")
end

function Bosses:priorityList()
	local names = {}
	for index = #SPAWNS, 1, -1 do
		local spawn = SPAWNS[index]
		if spawn.Priority >= 5 then
			names[#names + 1] = spawn.Name
			if #names >= 10 then
				break
			end
		end
	end
	return table.concat(names, ", ")
end

function Bosses:forLevel()
	local level = Services.level()
	local list = {}
	for _, spawn in ipairs(SPAWNS) do
		if spawn.Level >= level - 50 and spawn.Level <= level + 100 then
			list[#list + 1] = spawn.Name
		end
	end
	return table.concat(list, ", ")
end

function Bosses:count()
	return #SPAWNS
end

return Bosses
end

__modules["combat"] = function()
local Services = __require("services")

local Combat = {}
Combat.__index = Combat

local MELEE = {
	"Superhuman", "Godhuman", "Sanguine Art", "Dragon Talon", "Electric Claw",
	"Sharkman Karate", "Death Step", "Fishman Karate", "Black Leg", "Electro",
}

local SWORDS = { "Cursed Dual Katana", "Dark Blade", "True Triple Katana", "Legendary Sword", "Saber" }

function Combat.new(state, remotes, movement)
	local self = setmetatable({}, Combat)
	self.state = state
	self.remotes = remotes
	self.movement = movement
	self.lastAttack = 0
	self.lastSkill = 0
	self.skillIndex = 1
	self.target = nil
	return self
end

function Combat:backpack()
	return Services.LocalPlayer and Services.LocalPlayer:FindFirstChild("Backpack")
end

function Combat:findTool(name)
	local character = Services.character()
	local container = character and character:FindFirstChildOfClass("Tool")
	if container and container.Name == name then
		return container
	end
	local backpack = self:backpack()
	if backpack then
		local tool = backpack:FindFirstChild(name)
		if tool then
			return tool
		end
	end
	if character then
		local tool = character:FindFirstChild(name)
		if tool and tool:IsA("Tool") then
			return tool
		end
	end
	return nil
end

function Combat:equip(name)
	local tool = self:findTool(name)
	if not tool then
		return nil
	end
	local humanoid = Services.humanoid()
	if humanoid then
		pcall(function()
			humanoid:EquipTool(tool)
		end)
	end
	return tool
end

function Combat:equipBestMelee()
	for _, name in ipairs(MELEE) do
		local tool = self:equip(name)
		if tool then
			return tool
		end
	end
	return nil
end

function Combat:equipBestSword()
	for _, name in ipairs(SWORDS) do
		local tool = self:equip(name)
		if tool then
			return tool
		end
	end
	return nil
end

function Combat:equipBestGun()
	local gunNames = { "Tyrant", "Serpent Bow", "Dragonstorm", "Kabucha", "Cannon" }
	if self.state:enabled("SelectGunTyrant") then
		table.insert(gunNames, 1, "Tyrant")
	end
	for _, name in ipairs(gunNames) do
		local tool = self:equip(name)
		if tool then
			return tool
		end
	end
	return nil
end

function Combat:equippedTool()
	local character = Services.character()
	return character and character:FindFirstChildOfClass("Tool")
end

function Combat:activate(tool, key)
	if not tool then
		return false
	end
	local virtualUser = Services.VirtualUser
	if self.state:enabled("FastAttack") then
		local remote = self.remotes:resolve("RegisterAttack")
		if remote then
			self.remotes:fire("RegisterAttack", tool.Name)
		end
	end
	return pcall(function()
		virtualUser:CaptureController()
		virtualUser:ClickButton1(Vector2.new(0, 0))
		key = key or Enum.KeyCode.E
		virtualUser:Button1Down(Vector2.new(0, 0))
		virtualUser:Button1Up(Vector2.new(0, 0))
	end)
end

function Combat:attackOnce(target)
	local delay = self.state:get("FastAttackDelay") or 0.12
	local now = os.clock()
	if now - self.lastAttack < delay then
		return false
	end
	self.lastAttack = now
	local tool = self:equippedTool() or self:equipBestMelee()
	self:activate(tool, Enum.KeyCode.E)
	self.remotes:registerAttack()
	self.state:increment("attacks")
	if target then
		self.target = target
		local origin = Services.originOf(target)
		if origin then
			self.movement:faceToward(origin)
			if Services.distanceTo(origin) > 40 then
				self.movement:dashTo(origin)
			end
		end
	end
	return true
end

function Combat:useSkill()
	local delay = self.state:get("SkillDelay") or 0.35
	local now = os.clock()
	if now - self.lastSkill < delay then
		return false
	end
	self.lastSkill = now
	local keycodes = { Enum.KeyCode.Z, Enum.KeyCode.X, Enum.KeyCode.C, Enum.KeyCode.V }
	local key = keycodes[self.skillIndex]
	self.skillIndex = (self.skillIndex % #keycodes) + 1
	local virtualUser = Services.VirtualUser
	return pcall(function()
		virtualUser:CaptureController()
		game:GetService("VirtualInputManager"):SendKeyEvent(true, key, false, game)
		task.wait(0.05)
		game:GetService("VirtualInputManager"):SendKeyEvent(false, key, false, game)
	end)
end

function Combat:aimAt(position)
	local camera = Services.Workspace.CurrentCamera
	if camera and position then
		camera.CFrame = CFrame.new(camera.CFrame.Position, position)
	end
end

function Combat:nearestTarget(maxDistance)
	local best, bestDistance = nil, maxDistance or 200
	for _, mob in ipairs(Services.enemies()) do
		local origin = Services.originOf(mob)
		if origin then
			local distance = Services.distanceTo(origin)
			if distance < bestDistance then
				best, bestDistance = mob, distance
			end
		end
	end
	return best, bestDistance
end

function Combat:fight(target, maxDistance)
	if not target or not Services.isAlive(target) then
		return false
	end
	local origin = Services.originOf(target)
	if not origin then
		return false
	end
	self.target = target
	self:aimAt(origin)
	if Services.distanceTo(origin) > (maxDistance or 40) then
		self.movement:dashTo(origin)
	end
	self:attackOnce(target)
	if self.state:enabled("AutoSkill") then
		self:useSkill()
	end
	return true
end

function Combat:bringMobs(radius)
	local root = Services.rootPart()
	if not root then
		return 0
	end
	local limit = self.state:get("BringMobsDistance") or 30
	local pulled = 0
	for _, mob in ipairs(Services.enemies()) do
		local origin = Services.originOf(mob)
		if origin and Services.distanceTo(origin) > limit then
			local direction = (root.Position - origin).Unit
			local mobRoot = Services.rootOf(mob)
			if mobRoot then
				pcall(function()
					mobRoot.CFrame = CFrame.new(origin + direction * math.max(limit - 2, 2))
				end)
				pulled = pulled + 1
			end
		end
	end
	return pulled
end

function Combat:bossPresent(names)
	for _, mob in ipairs(Services.enemies()) do
		for _, name in ipairs(names) do
			if string.find(mob.Name, name, 1, true) then
				return mob
			end
		end
	end
	return nil
end

return Combat
end

__modules["config"] = function()
local Config = {}

Config.identity = {
	Name = "Quantum Onyx",
	Version = "3.0.0",
	ApiUrl = "https://api.quantumonyx.cc",
	Cdn = "https://raw.githubusercontent.com/flazhy/QuantumOnyx/main/",
	DataModule = "Util/BloxFruitModule/Preload/Data.lua",
	VisualsModule = "Util/BloxFruitModule/Preload/Visuals.lua",
	SettingsFile = "QuantumOnyx.json",
}

Config.defaults = {
	AutoFarmLevel = false,
	AutoFarmBoss = false,
	AutoKillAllBosses = false,
	AutoChest = false,
	AutoHopChest = false,
	AutoFarmPirateRaid = false,
	AutoFactoryRaid = false,
	AutoSeaBeast = false,
	AutoSoulReaper = false,
	AutoBartiloQuest = false,
	AutoQuestBlaze = false,
	AutoCompleteSecretQuests = false,
	AutoTaskEliteHunter = false,
	AutoTrickOrTreat = false,
	AutoCollectPumpkin = false,
	AutoCraftScrolls = false,
	AutoRollFruit = false,
	AutoStoreFruit = false,
	AutoUnstoreBelowFruit = false,
	AutoBuyMelee = false,
	AutoBuyChip = false,
	AutoBuyEnchancementColor = false,
	AutoBuyNewBoatWhendies = false,
	AutoBuyTrinkets = false,
	AutoMasterySwords = false,
	AutoStats = false,
	AutoSetSpawnPoint = false,
	AutoBoatSail = false,
	AutoFindKitsuneIsland = false,
	AutoFindMirageIsland = false,
	AutoTeleportKitsune = false,
	AutoTeleportMirage = false,
	AutoGetAnglerQuest = false,
	AutoSellFish = false,
	AutoAttack = false,
	AutoAttackGun = false,
	AutoHaki = false,
	AutoSkill = false,
	FastAttack = false,
	BringMobs = false,
	BoatProtect = false,
	OpenAwakenings = false,
	ESPPlayer = false,
	ESPIsland = false,
	ESPMyBoat = false,
	ChestESP = false,
	ESPChest = false,
	FruitESP = false,
	ESP_Berries = false,
	ESP_Pumpkins = false,
	ESP_RealFruits = false,
	ESP_CursedSnowman = false,
	ESP_HalloweenBossesPortal = false,
	HopIfNoBerries = false,
	HopIfNoFruit = false,
	HopWhenAdmin = false,
	LogToWebhook = false,
	FastAttackDelay = 0.12,
	SkillDelay = 0.35,
	HopDelay = 6,
	ChestTargetTime = 12,
	ChestNearTime = 3,
	ChestHopCount = 8,
	BringMobsDistance = 30,
	CraftScrollAmount = 1,
	PointsSlider = 100,
	StatTarget = "Melee",
	FruitCheck = "All",
	ChestFilterType = "All",
	ChestType = "All",
	Chest = "All",
	BoatSelected = 1,
	Sea1 = true,
	Sea2 = false,
	Sea3 = false,
	SelectGunTyrant = false,
	SelectLegendarySword = false,
	BuyBlackLeg = false,
	BuyDeathStep = false,
	BuyDragonTalon = false,
	BuyElectricClaw = false,
	BuyElectro = false,
	BuyFishmanKarate = false,
	BuyGodhuman = false,
	BuySanguineArt = false,
	BuySharkmanKarate = false,
	BuySuperhuman = false,
}

Config.uiGenerated = {
	AcceptQuests = false,
	AntiAFK = false,
	AutoActivateObservationHaki = false,
	AutoActiveRaceV4 = false,
	AutoActiveRacenear = false,
	AutoAfkJoinBossRaid = false,
	AutoAfkJoinCastleRaid = false,
	AutoAfkJoinEliteHunter = false,
	AutoAfkJoinFactoryRaid = false,
	AutoAgility = false,
	AutoAwaken = false,
	AutoBerrySafe = false,
	AutoBlueMoonFarm = false,
	AutoBuyFruitDealer = false,
	AutoCDKQuest = false,
	AutoCardsDungeon = false,
	AutoChooseGear = false,
	AutoCleanMemory = false,
	AutoCollectBones = false,
	AutoCollectEgg = false,
	AutoCollectFireFlowers = false,
	AutoCompleteDracoTrial = false,
	AutoCraftBait = false,
	AutoCursedCaptain = false,
	AutoDarkbeard = false,
	AutoDeathStep = false,
	AutoDoughKing = false,
	AutoDragonTalon = false,
	AutoDungeonFull = false,
	AutoDungeonShrine = false,
	AutoElectricClaw = false,
	AutoFarm = false,
	AutoFarmBones = false,
	AutoFarmObservation = false,
	AutoFarmPrince = false,
	AutoFarmSeaEvents = false,
	AutoFastMode = false,
	AutoFindLeviatan = false,
	AutoFindPrehistoricIsland = false,
	AutoFinishTrial = false,
	AutoFullyPullLever = false,
	AutoFuseTrinkets = false,
	AutoGetChest = false,
	AutoGetCyborgRace = false,
	AutoGetDBV2 = false,
	AutoGetGhoulRace = false,
	AutoGetSkullGuitar = false,
	AutoGreybeard = false,
	AutoHopwhen30mins = false,
	AutoIgnoreSeaEventsLeviathan = false,
	AutoKenV2 = false,
	AutoKillLeviathan = false,
	AutoKillPlayerinTrial = false,
	AutoLawRaid = false,
	AutoLoadScriptonLoad = false,
	AutoLookMoon = false,
	AutoMaterial = false,
	AutoOpenColorsTask = false,
	AutoPray = false,
	AutoPurpleBelt = false,
	AutoRaidFull = false,
	AutoRefineTrinkets = false,
	AutoRengoku = false,
	AutoRipIndra = false,
	AutoSail = false,
	AutoSailbacktoTiki = false,
	AutoScrapTrinkets = false,
	AutoSecondSea = false,
	AutoSharkAnchor = false,
	AutoSharkmanKarate = false,
	AutoSkills = false,
	AutoSlap = false,
	AutoStartRaceV2 = false,
	AutoStartRaceV3 = false,
	AutoTTK = false,
	AutoTeleportPrehistoric = false,
	AutoThirdSea = false,
	AutoTrainGear = false,
	AutoTrialDracoTP = false,
	AutoTryLuck = false,
	AutoTushita = false,
	AutoTyrantOfTheSkies = false,
	AutoUnlockDifficulties = false,
	AutoUnlockSaber = false,
	AutoUpgradeDragonTalon = false,
	AutoUseRodSkill = false,
	AutoVolcanicEvent = false,
	AutoWebhook = false,
	AutoWhiteBelt = false,
	AutoYama = false,
	Auto_Fishing = false,
	Auto_Random_Surprise = false,
	Autostopraid = false,
	BlackScreen = false,
	BloxFruitDelay = 0,
	BloxFruitKeys = "Z",
	BoatPosY = 0,
	BringMonster = false,
	BringMonsterRadius = 150,
	BuyAbility = "Geppo",
	BuyAccessories = "",
	BuyGear = false,
	BuyLegendSword = false,
	BuyTTK = false,
	BypassGetQuest = false,
	BypassTP = false,
	CamLock = false,
	CardsSelection = "",
	CollectAzure = false,
	CompleteCitizenQuest = false,
	DataLogInterval = 1,
	DataLogWebhookUrl = "",
	Defense = false,
	DemonFruit = false,
	DisableDamageCounter = false,
	DisableNotifications = false,
	DodgeTerror = false,
	DodgefSeabeast = false,
	DragonstormMode = "Spread Damage",
	DummyTraining = false,
	EnableAimbot = false,
	FarmMode = "Quest",
	FastSettings = "Fast Attack",
	ForceAnchoredY = false,
	FragsCap = 1000,
	GetBossQuest = false,
	GetRainbowHaki = false,
	Gun = false,
	GunDelay = 0,
	GunKeys = "Z",
	GunSelect = "Slingshot",
	HealthMob = 15,
	HoldTime_C = 0,
	HoldTime_F = 0,
	HoldTime_V = 0,
	HoldTime_X = 0,
	HoldTime_Z = 0,
	IgnoreCakePrince = false,
	IgnoreDoughChaliceFarm = false,
	IgnoreMaterialFarmGuitar = false,
	InfiniteZoom = false,
	InstantKillLateIslands = false,
	JobID = "",
	JumpPower = 50,
	ManualBoatSpeed = 20,
	ManualIncreaseBoatSpeed = false,
	MasteryFarm = false,
	Melee = false,
	MeleeDelay = 0,
	MeleeKeys = "Z",
	NoFog = false,
	NpcTween = "",
	PosMethod = "Above",
	PosY = 0,
	ProtectBoat = false,
	QuantumAttack = false,
	QuantumPremium = "",
	QuestDebounce = false,
	QuestFarmMode = "Double Quest",
	Random_Auto = false,
	RemoveAnimationFast = false,
	RemoveObservationEffect = false,
	ResetPlayerdestroyboat = false,
	SailTargetBoat = "My Boat",
	ScrollCraftAmount = 1,
	SeaEventTargets = "",
	SeaLevelSelected = "",
	SelectBoss = "",
	SelectBosstoHop = "",
	SelectFruitDealerFruit = "Buddha-Buddha",
	SelectGunBlaze = "",
	SelectMaterial = "",
	SelectMelee = "",
	SelectPlayer = "",
	SelectRaid = "",
	SelectScrollType = "Common Scroll",
	SelectSkills = "Blox Fruit",
	SelectSwordMastery = 100,
	SelectWeapon = "Melee",
	SelectedBait = "",
	SelectedRod = "",
	SendWebhookDataLog = false,
	SendWebhookFarmsAll = false,
	SendWebhookInventory = false,
	SendWebhookKitsune = false,
	SendWebhookLevelUp = false,
	SendWebhookMirage = false,
	SendWebhookPrehistoric = false,
	SendWebhookRolledFruit = false,
	SendWebhookStoreFruit = false,
	SetAzureEmber = 1,
	ShootAmount = 1,
	ShootGunBlaze = false,
	ShootGunTyrant = false,
	ShootGunVolcano = false,
	SpectatePlayer = false,
	SpeedBoat = 10,
	StartObsHop = false,
	StopChest = false,
	StopHopChestIfChalice = false,
	StopHopEliteIfChalice = false,
	Sword = false,
	SwordDelay = 0,
	SwordKeys = "Z",
	TPtoNPC = false,
	TeamSelectLoad = "",
	TeleportIslandSelect = "walang kayo sorry",
	TeleportToIsland = false,
	TeleporttoPlayer = false,
	TradeAzureEmber = false,
	TrainMethod = "Bones",
	TweenMGear = false,
	TweenSpeed = 10,
	Tweenfruit = false,
	UseDragonSforSeabeasts = false,
	WalkSpeed = 50,
	Water = false,
	Webhook = "",
	WebhookPingId = "",
	WebhookPingOnEvents = false,
	WebhookPingOnMythical = false,
	White_Screen = false,
	XrayVision = false,
	attackmobs = false,
	attackplayers = false,
	checknearestdist = 1000,
}

for key, value in pairs(Config.uiGenerated) do
	if Config.defaults[key] == nil then
		Config.defaults[key] = value
	end
end

Config.statOrder = { "Melee", "Defense", "Sword", "Gun", "Demon Fruit" }

Config.chestBlacklist = {}

Config.islands = {
	Sea1 = { "Starter Island", "Marine Ford", "Pirate Village", "Desert", "Snow Island", "Frozen Village", "Sky Island", "Prison", "Colosseum" },
	Sea2 = { "Kingdom of Rose", "Green Zone", "Graveyard", "Snow Mountain", "Hot and Cold", "Cursed Ship", "Ice Castle", "Forgotten Island", "Underwater City" },
	Sea3 = { "Port Town", "Hydra Island", "Great Tree", "Haunted Castle", "Sea of Treats", "Castle on the Sea", "Tiki Outpost", "Floating Turtle" },
}

Config.bosses = {
	"Cyborg", "Saber Expert", "The Gorilla King", "Bobby", "The Saw", "Yeti", "Mob Leader",
	"Vice Admiral", "Warden", "Chief Warden", "Swan", "Magma Admiral", "Fishman Lord",
	"Wysper", "Thunder God", "Cyborg Trainer", "Diamond", "Jeremy", "Fajita", "Don Swan",
	"Smoke Admiral", "Cursed Captain", "Darkbeard", "Order", "Awakened Ice Admiral",
	"Tide Keeper", "Kaido", "Kitsune", "Longma", "Soul Reaper", "Rip Indra", "Stone",
}

Config.secretQuests = {
	{ Name = "Trial of the Forgotten", Island = "Forgotten Island", Npc = "Ancient One" },
	{ Name = "Whispers of the Deep", Island = "Underwater City", Npc = "Drowned Scholar" },
	{ Name = "Ashes of the Castle", Island = "Haunted Castle", Npc = "Cursed Knight" },
	{ Name = "Frostbound Oath", Island = "Ice Castle", Npc = "Frost Sentinel" },
	{ Name = "Ember Vow", Island = "Castle on the Sea", Npc = "Ember Priest" },
	{ Name = "Silent Tide", Island = "Tiki Outpost", Npc = "Tide Herald" },
}

return Config
end

__modules["cursedship"] = function()
local Services = __require("services")

local CursedShip = {}
CursedShip.__index = CursedShip

local HAUNTS = {
	{ Name = "Cursed Ship", Island = "Cursed Ship", Chests = 6 },
	{ Name = "Ice Castle", Island = "Ice Castle", Chests = 5 },
	{ Name = "Graveyard", Island = "Graveyard", Chests = 4 },
	{ Name = "Haunted Castle", Island = "Haunted Castle", Chests = 7 },
	{ Name = "Forgotten Island", Island = "Forgotten Island", Chests = 3 },
}

local DOOR_NAMES = { "SkippedDoor", "SkipDoor", "Door", "Portal" }

function CursedShip.new(state, remotes, movement, combat)
	local self = setmetatable({}, CursedShip)
	self.state = state
	self.remotes = remotes
	self.movement = movement
	self.combat = combat
	self.visited = {}
	self.index = 1
	self.lastDoor = 0
	return self
end

function CursedShip:doors()
	local found = {}
	for _, object in ipairs(Services.Workspace:GetDescendants()) do
		for _, name in ipairs(DOOR_NAMES) do
			if string.find(object.Name, name, 1, true) and (object:IsA("BasePart") or object:IsA("Model")) then
				found[#found + 1] = object
				break
			end
		end
	end
	return found
end

function CursedShip:openDoor(door)
	if os.clock() - self.lastDoor < 0.8 then
		return false
	end
	self.lastDoor = os.clock()
	local origin = Services.originOf(door) or (door:IsA("BasePart") and door.Position)
	if not origin then
		return false
	end
	if Services.distanceTo(origin) > 20 then
		self.movement:tweenTo(origin, 300)
	end
	for _, descendant in ipairs(door:GetDescendants()) do
		if descendant:IsA("ProximityPrompt") then
			pcall(function()
				fireproximityprompt(descendant)
			end)
			return true
		end
	end
	local part = door:IsA("BasePart") and door or door.PrimaryPart
	if part then
		pcall(function()
			part.CanCollide = false
		end)
	end
	self.state:record("opened " .. door.Name)
	return true
end

function CursedShip:doorLoop()
	if not self.state:enabled("AutoFarmLevel") then
		return false
	end
	local doors = self:doors()
	local root = Services.rootPart()
	if not root then
		return false
	end
	local nearest, bestDistance = nil, 160
	for _, door in ipairs(doors) do
		local origin = Services.originOf(door) or (door:IsA("BasePart") and door.Position)
		if origin then
			local distance = Services.distanceTo(origin)
			if distance < bestDistance then
				nearest, bestDistance = door, distance
			end
		end
	end
	if nearest then
		return self:openDoor(nearest)
	end
	return false
end

function CursedShip:haunt()
	local haunt = HAUNTS[self.index]
	if not haunt then
		self.index = 1
		return nil
	end
	return haunt
end

function CursedShip:sweep(haunt)
	local chestFolder = Services.Workspace:FindFirstChild("Chests")
	if not chestFolder then
		return false
	end
	local best, bestDistance = nil, math.huge
	for _, chest in ipairs(chestFolder:GetChildren()) do
		local origin = Services.originOf(chest)
		if origin then
			local distance = Services.distanceTo(origin)
			if distance < bestDistance then
				best, bestDistance = chest, distance
			end
		end
	end
	if best then
		self.movement:tweenTo(Services.originOf(best), 320)
		task.wait(0.3)
		return true
	end
	return false
end

function CursedShip:loop()
	if not (self.state:enabled("AutoChest") or self.state:enabled("AutoFarmLevel")) then
		return false
	end
	if self:doorLoop() then
		return true
	end
	local haunt = self:haunt()
	if not haunt then
		return false
	end
	if not self.visited[haunt.Name] then
		self.visited[haunt.Name] = true
		self.remotes:invoke("CommF", "teleport", haunt.Island)
		self.state:record("sweeping " .. haunt.Name)
		self.index = self.index + 1
		return true
	end
	if self:sweep(haunt) then
		return true
	end
	self.index = self.index + 1
	return false
end

function CursedShip:collectMaterials()
	local names = { "Bones", "Ectoplasm", "Archaeologist's Tablet" }
	local collected = {}
	for _, name in ipairs(names) do
		local remaining = self.remotes:invoke("CommF", "GetUnlockables", name)
		collected[name] = remaining ~= nil
	end
	return collected
end

function CursedShip:status()
	local parts = {}
	for _, haunt in ipairs(HAUNTS) do
		parts[#parts + 1] = string.format("%s:%s", haunt.Name, self.visited[haunt.Name] and "done" or "open")
	end
	return table.concat(parts, " ")
end

return CursedShip
end

__modules["data"] = function()
return {
	QUESTS = {
		Sea_1 = {
			{1, 9, "Team-dependent", "Team-dependent", 1},
			{10, 14, "Monkey", "JungleQuest", 1},
			{15, 29, "Gorilla", "JungleQuest", 2, "The Gorilla King", 20},
			{30, 39, "Pirate", "BuggyQuest1", 1},
			{40, 59, "Brute", "BuggyQuest1", 2, "Chef", 55},
			{60, 74, "Desert Bandit", "DesertQuest", 1},
			{75, 89, "Desert Officer", "DesertQuest", 2},
			{90, 99, "Snow Bandit", "SnowQuest", 1},
			{100, 119, "Snowman", "SnowQuest", 2, "Yeti", 105},
			{120, 149, "Chief Petty Officer", "MarineQuest2", 1, "Vice Admiral", 130},
			{150, 174, "Sky Bandit", "SkyQuest", 1},
			{175, 189, "Dark Master", "SkyQuest", 2},
			{190, 209, "Prisoner", "PrisonerQuest", 1},
			{210, 224, "Dangerous Prisoner", "PrisonerQuest", 2},
			{225, 249, "Ruthless Prisoner", "ImpelQuest", 1, "Warden", 230},
			{250, 274, "Toga Warrior", "ColosseumQuest", 1},
			{275, 299, "Gladiator", "ColosseumQuest", 2},
			{300, 324, "Military Soldier", "MagmaQuest", 1},
			{325, 374, "Military Spy", "MagmaQuest", 2, "Magma Admiral", 350},
			{375, 399, "Fishman Warrior", "FishmanQuest", 1},
			{400, 449, "Fishman Commando", "FishmanQuest", 2, "Fishman Lord", 425},
			{450, 474, "God's Guard", "SkyExp1Quest", 1},
			{475, 524, "Shanda", "SkyExp1Quest", 2, "Wysper", 500},
			{525, 549, "Royal Squad", "SkyExp2Quest", 1},
			{550, 624, "Royal Soldier", "SkyExp2Quest", 2, "Thunder God", 575},
			{625, 649, "Galley Pirate", "FountainQuest", 1},
			{650, 9999, "Galley Captain", "FountainQuest", 2, "Cyborg", 675},
		},
		Sea_2 = {
			{700, 724, "Raider", "Area1Quest", 1},
			{725, 774, "Mercenary", "Area1Quest", 2, "Diamond", 750},
			{775, 799, "Swan Pirate", "Area2Quest", 1},
			{800, 874, "Factory Staff", "Area2Quest", 2, "Jeremy", 850},
			{875, 899, "Marine Lieutenant", "MarineQuest3", 1},
			{900, 949, "Marine Captain", "MarineQuest3", 2, "Orbitus", 925},
			{950, 974, "Zombie", "ZombieQuest", 1},
			{975, 999, "Vampire", "ZombieQuest", 2},
			{1000, 1049, "Snow Trooper", "SnowMountainQuest", 1},
			{1050, 1099, "Winter Warrior", "SnowMountainQuest", 2},
			{1100, 1124, "Lab Subordinate", "IceSideQuest", 1},
			{1125, 1174, "Horned Warrior", "IceSideQuest", 2, "Smoke Admiral", 1150},
			{1175, 1199, "Magma Ninja", "FireSideQuest", 1},
			{1200, 1249, "Lava Pirate", "FireSideQuest", 2},
			{1250, 1274, "Ship Deckhand", "ShipQuest1", 1},
			{1275, 1299, "Ship Engineer", "ShipQuest1", 2},
			{1300, 1324, "Ship Steward", "ShipQuest2", 1},
			{1325, 1349, "Ship Officer", "ShipQuest2", 2},
			{1350, 1374, "Arctic Warrior", "FrostQuest", 1},
			{1375, 1424, "Snow Lurker", "FrostQuest", 2, "Awakened Ice Admiral", 1400},
			{1425, 1449, "Sea Soldier", "ForgottenQuest", 1},
			{1450, 9999, "Water Fighter", "ForgottenQuest", 2, "Tide Keeper", 1475},
		},
		Sea_3 = {
			{1500, 1524, "Pirate Millionaire", "PiratePortQuest", 1},
			{1525, 1574, "Pistol Billionaire", "PiratePortQuest", 2, "Stone", 1550},
			{1575, 1599, "Dragon Crew Warrior", "DragonCrewQuest", 1},
			{1600, 1624, "Dragon Crew Archer", "DragonCrewQuest", 2},
			{1625, 1649, "Hydra Enforcer", "VenomCrewQuest", 1},
			{1650, 1699, "Venomous Assailant", "VenomCrewQuest", 2, "Hydra Leader", 1675},
			{1700, 1724, "Marine Commodore", "MarineTreeIsland", 1},
			{1725, 1774, "Marine Rear Admiral", "MarineTreeIsland", 2, "Kilo Admiral", 1750},
			{1775, 1799, "Fishman Raider", "DeepForestIsland3", 1},
			{1800, 1824, "Fishman Captain", "DeepForestIsland3", 2},
			{1825, 1849, "Forest Pirate", "DeepForestIsland", 1},
			{1850, 1899, "Mythological Pirate", "DeepForestIsland", 2, "Captain Elephant", 1875},
			{1900, 1924, "Jungle Pirate", "DeepForestIsland2", 1},
			{1925, 1974, "Musketeer Pirate", "DeepForestIsland2", 2, "Beautiful Pirate", 1950},
			{1975, 1999, "Reborn Skeleton", "HauntedQuest1", 1},
			{2000, 2024, "Living Zombie", "HauntedQuest1", 2},
			{2025, 2049, "Demonic Soul", "HauntedQuest2", 1},
			{2050, 2074, "Posessed Mummy", "HauntedQuest2", 2},
			{2075, 2099, "Peanut Scout", "NutsIslandQuest", 1},
			{2100, 2124, "Peanut President", "NutsIslandQuest", 2},
			{2125, 2149, "Ice Cream Chef", "IceCreamIslandQuest", 1},
			{2150, 2199, "Ice Cream Commander", "IceCreamIslandQuest", 2, "Cake Queen", 2175},
			{2200, 2224, "Cookie Crafter", "CakeQuest1", 1},
			{2225, 2249, "Cake Guard", "CakeQuest1", 2},
			{2250, 2274, "Baking Staff", "CakeQuest2", 1},
			{2275, 2299, "Head Baker", "CakeQuest2", 2},
			{2300, 2324, "Cocoa Warrior", "ChocQuest1", 1},
			{2325, 2349, "Chocolate Bar Battler", "ChocQuest1", 2},
			{2350, 2374, "Sweet Thief", "ChocQuest2", 1},
			{2375, 2399, "Candy Rebel", "ChocQuest2", 2},
			{2400, 2424, "Candy Pirate", "CandyQuest1", 1},
			{2425, 2449, "Snow Demon", "CandyQuest1", 2},
			{2450, 2474, "Isle Outlaw", "TikiQuest1", 1},
			{2475, 2499, "Island Boy", "TikiQuest1", 2},
			{2500, 2524, "Sun-kissed Warrior", "TikiQuest2", 1},
			{2525, 2549, "Isle Champion", "TikiQuest2", 2},
			{2550, 2574, "Serpent Hunter", "TikiQuest3", 1},
			{2575, 2599, "Skull Slayer", "TikiQuest3", 2},
			{2600, 2624, "Reef Bandit", "SubmergedQuest1", 1},
			{2625, 2649, "Coral Pirate", "SubmergedQuest1", 2},
			{2650, 2674, "Sea Chanter", "SubmergedQuest2", 1},
			{2675, 2699, "Ocean Prophet", "SubmergedQuest2", 2},
			{2700, 2724, "High Disciple", "SubmergedQuest3", 1},
			{2725, 9999, "Grand Devotee", "SubmergedQuest3", 2},
		}
	},
	BossList = {
		Sea_1 = {
			{20, "The Gorilla King", "JungleQuest", 3, CFrame.new(-1602, 37, 153)},
			{55, "Chef", "BuggyQuest1", 3, CFrame.new(-1140, 5, 3827)},
			{105, "Yeti", "SnowQuest", 3, CFrame.new(1387, 87, -1298)},
			{130, "Vice Admiral", "MarineQuest2", 2, CFrame.new(-5036, 29, 4325)},
			{230, "Warden", "ImpelQuest", 2, CFrame.new(5192, 3, 686)},
			{230, "Chief Warden", "ImpelQuest", 2, CFrame.new(5192, 3, 686)},
			{240, "Swan", "ImpelQuest", 2, CFrame.new(5192, 3, 686)},
			{350, "Magma Admiral", "MagmaQuest", 3, CFrame.new(-5315, 12, 8517)},
			{425, "Fishman Lord", "FishmanQuest", 3, CFrame.new(61123, 18, 1569)},
			{500, "Wysper", "SkyExp1Quest", 3, CFrame.new(-7862, 5546, -380)},
			{575, "Thunder God", "SkyExp2Quest", 3, CFrame.new(-7903, 5636, -1411)},
			{675, "Cyborg", "FountainQuest", 3, CFrame.new(5258, 39, 4050)},
		},
		Sea_2 = {
			{750, "Diamond", "Area1Quest", 3, CFrame.new(-428, 73, 1835)},
			{850, "Jeremy", "Area2Quest", 3, CFrame.new(637, 73, 918)},
			{925, "Orbitus", "MarineQuest3", 3, CFrame.new(-2442, 73, -3218)},
			{1150, "Smoke Admiral", "IceSideQuest", 3, CFrame.new(-5429, 16, -5298)},
			{1400, "Awakened Ice Admiral", "FrostQuest", 3, CFrame.new(5669, 29, -6483)},
			{1475, "Tide Keeper", "ForgottenQuest", 3, CFrame.new(-3054, 237, -10145)},
		},
		Sea_3 = {
			{1550, "Stone", "PiratePortQuest", 3, CFrame.new(-290, 44, 5580)},
			{1675, "Hydra Leader", "VenomCrewQuest", 3, CFrame.new(5230, 604, 345)},
			{1750, "Kilo Admiral", "MarineTreeIsland", 3, CFrame.new(2179, 29, -6740)},
			{1875, "Captain Elephant", "DeepForestIsland", 3, CFrame.new(-13233, 332, -7626)},
			{1950, "Beautiful Pirate", "DeepForestIsland2", 3, CFrame.new(-12682, 391, -9902)},
			{2175, "Cake Queen", "IceCreamIslandQuest", 3, CFrame.new(-819, 65, -10967)},
		}
	},
	MaterialEnemies = {
		Sea_1 = {
			["Angel Wings"] = { "Shanda", "Royal Squad", "Royal Soldier", "Wysper", "Thunder God" },
			["Leather + Scrap Metal"] = { "Brute", "Pirate" },
			["Magma Ore"] = { "Military Soldier", "Military Spy", "Magma Admiral" },
			["Fish Tail"] = { "Fishman Warrior", "Fishman Commando", "Fishman Lord" },
		},
		Sea_2 = {
			["Leather + Scrap Metal"] = { "Marine Captain" },
			["Magma Ore"] = { "Magma Ninja", "Lava Pirate" },
			["Ectoplasm"] = { "Ship Deckhand", "Ship Engineer", "Ship Steward", "Ship Officer" },
			["Mystic Droplet"] = { "Water Fighter" },
			["Radioactive Material"] = { "Factory Staff" },
			["Vampire Fang"] = { "Vampire" },
		},
		Sea_3 = {
			["Leather + Scrap Metal"] = { "Jungle Pirate" },
			["Demonic Wisp"] = { "Demonic Soul" },
			["Fish Tail"] = { "Fishman Raider", "Fishman Captain" },
			["Conjured Cocoa"] = { "Chocolate Bar Battler", "Cocoa Warrior" },
			["Dragon Scale"] = { "Dragon Crew Archer", "Dragon Crew Warrior" },
			["Gunpowder"] = { "Pistol Billionaire" },
			["Mini Tusk"] = { "Mythological Pirate" },
			["Nightmare Catcher"] = { "Reborn Skeleton", "Living Zombie" },
			["Volt Capsule"] = { "Sea Chanter", "Ocean Prophet" },
		}
	},
	Materials = {
		Sea_1 = { "Leather + Scrap Metal", "Angel Wings", "Magma Ore", "Fish Tail" },
		Sea_2 = { "Leather + Scrap Metal", "Radioactive Material", "Ectoplasm", "Mystic Droplet", "Magma Ore", "Vampire Fang" },
		Sea_3 = { "Leather + Scrap Metal", "Demonic Wisp", "Conjured Cocoa", "Dragon Scale", "Gunpowder", "Fish Tail", "Mini Tusk", "Nightmare Catcher", "Volt Capsule" }
	},
	BossNames = {
		Sea_1 = { "The Gorilla King", "Chef", "Yeti", "Vice Admiral", "Warden", "Chief Warden", "Swan", "Magma Admiral", "Fishman Lord", "Wysper", "Thunder God", "Cyborg", "Saw" },
		Sea_2 = { "Diamond", "Jeremy", "Orbitus", "Smoke Admiral", "Awakened Ice Admiral", "Tide Keeper", "Don Swan" },
		Sea_3 = { "Stone", "Hydra Leader", "Kilo Admiral", "Captain Elephant", "Beautiful Pirate", "Cake Queen" }
	},
	MeleeNames = {
		Sea_1 = { "Black Leg", "Electro", "Fishman Karate" },
		Sea_2 = { "Death Step", "Dragon Claw", "Sharkman Karate", "Superhuman" },
		Sea_3 = { "Dragon Talon", "Electric Claw", "Godhuman", "Sanguine Art" }
	},
	Melees = {
		["Black Leg"] = {
			Model = "Dark Step Teacher",
			Npc = "Dark Step Teacher",
			npc = "Dark Step Teacher",
			CFrame = CFrame.new(-1147.284, 4.752, 3816.326),
			cframe = CFrame.new(-1147.284, 4.752, 3816.326),
			Remote = { "BuyBlackLeg" },
			remote = { "BuyBlackLeg" },
			Sea = 1
		},
		["Electro"] = {
			Model = "Mad Scientist",
			Npc = "Mad Scientist",
			npc = "Mad Scientist",
			CFrame = CFrame.new(-4842.112, 717.670, -2623.149),
			cframe = CFrame.new(-4842.112, 717.670, -2623.149),
			Remote = { "BuyElectro" },
			remote = { "BuyElectro" },
			Sea = 1
		},
		["Fishman Karate"] = {
			Model = "Water Kung-fu Teacher",
			Npc = "Water Kung-fu Teacher",
			npc = "Water Kung-fu Teacher",
			CFrame = CFrame.new(61122.652, 18.497, 1568.351),
			cframe = CFrame.new(61122.652, 18.497, 1568.351),
			Remote = { "BuyFishmanKarate" },
			remote = { "BuyFishmanKarate" },
			Sea = 1
		},
		["Dragon Claw"] = {
			Model = "Sabi",
			Npc = "Sabi",
			npc = "Sabi",
			CFrame = CFrame.new(699.029, 185.661, 654.895),
			cframe = CFrame.new(699.029, 185.661, 654.895),
			CFrames = {
				Sea_2 = CFrame.new(699.029, 185.661, 654.895),
			},
			cframes = {
				Sea_2 = CFrame.new(699.029, 185.661, 654.895),
			},
			Remote = { { "BlackbeardReward", "DragonClaw", "1" }, { "BlackbeardReward", "DragonClaw", "2" } },
			remote = { { "BlackbeardReward", "DragonClaw", "1" }, { "BlackbeardReward", "DragonClaw", "2" } },
			Sea = 2
		},
		["Superhuman"] = {
			Model = "Martial Arts Master",
			Npc = "Martial Arts Master",
			npc = "Martial Arts Master",
			CFrame = CFrame.new(1377.125, 246.542, -5189.951),
			cframe = CFrame.new(1377.125, 246.542, -5189.951),
			CFrames = {
				Sea_2 = CFrame.new(1377.125, 246.542, -5189.951),
			},
			cframes = {
				Sea_2 = CFrame.new(1377.125, 246.542, -5189.951),
			},
			Remote = { "BuySuperhuman" },
			remote = { "BuySuperhuman" },
			Sea = 2
		},
		["Death Step"] = {
			Model = "Phoeyu, the Reformed",
			Npc = "Phoeyu, the Reformed",
			npc = "Phoeyu, the Reformed",
			CFrame = CFrame.new(6356.472, 296.100, -6762.771),
			cframe = CFrame.new(6356.472, 296.100, -6762.771),
			CFrames = {
				Sea_2 = CFrame.new(6356.472, 296.100, -6762.771),
			},
			cframes = {
				Sea_2 = CFrame.new(6356.472, 296.100, -6762.771),
			},
			Remote = { "BuyDeathStep" },
			remote = { "BuyDeathStep" },
			Sea = 2
		},
		["Sharkman Karate"] = {
			Model = "Sharkman Teacher",
			Npc = "Sharkman Teacher",
			npc = "Sharkman Teacher",
			CFrame = CFrame.new(-2599.622, 238.198, -10315.998),
			cframe = CFrame.new(-2599.622, 238.198, -10315.998),
			CFrames = {
				Sea_2 = CFrame.new(-2599.622, 238.198, -10315.998),
			},
			cframes = {
				Sea_2 = CFrame.new(-2599.622, 238.198, -10315.998),
			},
			Remote = { "BuySharkmanKarate" },
			remote = { "BuySharkmanKarate" },
			Sea = 2
		},
		["Electric Claw"] = {
			Model = "Previous Hero",
			Npc = "Previous Hero",
			npc = "Previous Hero",
			CFrame = CFrame.new(-10368.514, 331.788, -10134.120),
			cframe = CFrame.new(-10368.514, 331.788, -10134.120),
			CFrames = {
				Sea_3 = CFrame.new(-10368.514, 331.788, -10134.120),
			},
			cframes = {
				Sea_3 = CFrame.new(-10368.514, 331.788, -10134.120),
			},
			Remote = { "BuyElectricClaw" },
			remote = { "BuyElectricClaw" },
			Sea = 3
		},
		["Dragon Talon"] = {
			Model = "Uzoth",
			Npc = "Uzoth",
			npc = "Uzoth",
			CFrame = CFrame.new(-9515.372, 142.130, 5535.089),
			cframe = CFrame.new(-9515.372, 142.130, 5535.089),
			CFrames = {
				Sea_3 = CFrame.new(-9515.372, 142.130, 5535.089),
			},
			cframes = {
				Sea_3 = CFrame.new(-9515.372, 142.130, 5535.089),
			},
			Remote = { "BuyDragonTalon" },
			remote = { "BuyDragonTalon" },
			Sea = 3
		},
		["Godhuman"] = {
			Model = "Ancient Monk",
			Npc = "Ancient Monk",
			npc = "Ancient Monk",
			CFrame = CFrame.new(-12463.870, 374.910, -7523.770),
			cframe = CFrame.new(-12463.870, 374.910, -7523.770),
			CFrames = {
				Sea_3 = CFrame.new(-12463.870, 374.910, -7523.770),
			},
			cframes = {
				Sea_3 = CFrame.new(-12463.870, 374.910, -7523.770),
			},
			Remote = { "BuyGodhuman" },
			remote = { "BuyGodhuman" },
			Sea = 3
		},
		["Sanguine Art"] = {
			Model = "Shafi",
			Npc = "Shafi",
			npc = "Shafi",
			CFrame = CFrame.new(-16548.800, 12.000, 412.300),
			cframe = CFrame.new(-16548.800, 12.000, 412.300),
			CFrames = {
				Sea_3 = CFrame.new(-16548.800, 12.000, 412.300),
			},
			cframes = {
				Sea_3 = CFrame.new(-16548.800, 12.000, 412.300),
			},
			Remote = { { "BuySanguineArt", true }, { "BuySanguineArt" } },
			remote = { { "BuySanguineArt", true }, { "BuySanguineArt" } },
			Sea = 3
		},
	},
	ItemsToBuy = {
		["Frags"] = {
			["Race Rerol"] = { "BlackbeardReward", "Reroll", "2" },
			["Reset Stats"] = { "BlackbeardReward", "Refund", "2" }
		},
		["Ability"] = {
			["Geppo"] = { "BuyHaki", "Geppo" },
			["Buso Haki"] = { "BuyHaki", "Buso" },
			["Soru"] = { "BuyHaki", "Soru" },
			["Observation Haki"] = { "KenTalk", "Buy" }
		},
		["Gun"] = {
			["Slingshot"] = { "BuyItem", "Slingshot" },
			["Musket"] = { "BuyItem", "Musket" },
			["Flintlock"] = { "BuyItem", "Flintlock" },
			["Refined Slingshot"] = { "BuyItem", "Refined Flintlock" },
			["Refined Flintlock"] = { "BuyItem", "Refined Flintlock" },
			["Cannon"] = { "BuyItem", "Cannon" },
			["Kabucha"] = { "BlackbeardReward", "Slingshot", "1" },
			["Bizarre Rifle"] = { "Ectoplasm", "Buy", 1 }
		},
		["Accessory"] = {
			["Black Cape"] = { "Black Cape" },
			["Swordsman Hat"] = { "Swordsman Hat" },
			["Tomoe Ring"] = { "Tomoe Ring" }
		},
		["Sword"] = {
			["Cutlass"] = { "Cutlass" },
			["Katana"] = { "Katana" },
			["Iron Mace"] = { "Iron Mace" },
			["Dual Katana"] = { "Duel Katana" },
			["Triple Katana"] = { "Triple Katana" },
			["Pipe"] = { "Pipe" },
			["Dual-Headed Blade"] = { "Dual-Headed Blade" },
			["Bisento"] = { "Bisento" },
			["Soul Cane"] = { "Soul Cane" },
			["Pole v.2"] = { "ThunderGodTalk" }
		}
	},
	Islands = {
		["Sea 1"] = {
			["Pirate Starter"] = CFrame.new(1047, 15, 1506),
			["Marine Starter"] = CFrame.new(-2728, 25, 2056),
			["Middle Town"] = CFrame.new(-688, 15, 1585),
			["Jungle"] = CFrame.new(-1614, 37, 146),
			["Pirate Village"] = CFrame.new(-1173, 45, 3837),
			["Desert"] = CFrame.new(944, 21, 4373),
			["Frozen Village"] = CFrame.new(1298, 87, -1344),
			["Marine Fortress"] = CFrame.new(-4810, 21, 4359),
			["Colosseum"] = CFrame.new(-1535, 7, -3014),
			["Lower Skylands"] = CFrame.new(-4814, 718, -2551),
			["Skylands"] = CFrame.new(-4652, 873, -1754),
			["Upper Skylands"] = CFrame.new(-7895, 5547, -380),
			["Prison"] = CFrame.new(4870, 6, 736),
			["Magma Village"] = CFrame.new(-5290, 9, 8349),
			["Underwater City"] = CFrame.new(61164, 5, 1820),
			["Fountain City"] = CFrame.new(5757, 91, 4017),
			["Jean-Luc Island"] = CFrame.new(-2850, 7, 5355),
		},
		["Sea 2"] = {
			["The Cafe"] = CFrame.new(-382, 73, 290),
			["First Spot"] = CFrame.new(-11, 29, 2771),
			["Dark Arena"] = CFrame.new(3494, 13, -3259),
			["Don Swan Mansion"] = CFrame.new(-317, 331, 597),
			["Don Swan Room"] = CFrame.new(2285, 15, 905),
			["Green Zone"] = CFrame.new(-2258, 73, -2696),
			["Graveyard"] = CFrame.new(-5552, 194, -776),
			["Snow Mountain"] = CFrame.new(752, 408, -5277),
			["Hot and Cold"] = CFrame.new(-6008, 29, -5018),
			["Cursed Ship"] = CFrame.new(919, 125, 32869),
			["Ice Castle"] = CFrame.new(5505, 40, -6178),
			["Forgotten Island"] = CFrame.new(-3050, 240, -10178),
			["Remote Island"] = CFrame.new(4816, 8, 2863),
		},
		["Sea 3"] = {
			["Mansion"] = CFrame.new(-12471, 374, -7551),
			["Port Town"] = CFrame.new(-340, 21, 5524),
			["Great Tree"] = CFrame.new(2205, 22, -6766),
			["Castle On The Sea"] = CFrame.new(-4980, 314, -3018),
			["Hydra Island"] = CFrame.new(5294, 1005, 391),
			["Floating Turtle"] = CFrame.new(-12528, 332, -8658),
			["Haunted Castle"] = CFrame.new(-9517, 142, 5528),
			["Ice Cream Land"] = CFrame.new(-843, 66, -10944),
			["Peanut Land"] = CFrame.new(-2082, 38, -10190),
			["Cake Land"] = CFrame.new(-1897, 14, -11576),
			["Candy Cane Land"] = CFrame.new(-1094, 64, -14519),
			["Chocolate Land"] = CFrame.new(219, 127, -12604),
			["Tiki Outpost"] = CFrame.new(-16224, 9, 439),
		}
	},
	PortalLocations = {
		Sea_1 = {
			Vector3.new(-7894.62, 5545.49, -380.25),
			Vector3.new(-4607.82, 872.54, -1667.56),
			Vector3.new(61163.85, 11.76, 1819.78),
			Vector3.new(3876.28, 35.11, -1939.32)
		},
		Sea_2 = {
			Vector3.new(-288.46, 306.13, 598),
			Vector3.new(2284.91, 15.15, 905.48),
			Vector3.new(923.21, 126.98, 32852.83),
			Vector3.new(-6508.56, 89.03, -132.84)
		},
		Sea_3 = {
			Vector3.new(-5058.77, 314.52, -3155.88),
			Vector3.new(-12463.87, 374.91, -7523.77),
			Vector3.new(28282.57, 14896.85, 105.1),
			Vector3.new(5661.53, 1013.09, -334.96),
			Vector3.new(5319, 23, -93),
			Vector3.new(5651, 1018, -350),
			Vector3.new(28286, 14897, 103)
		}
	},
	SwordData = {
		["Dark Blade"] = { Rarity = "Mythical", Order = 1 },
		["True Triple Katana"] = { Rarity = "Mythical", Order = 1 },
		["Cursed Dual Katana"] = { Rarity = "Mythical", Order = 1 },
		["Hallow Scythe"] = { Rarity = "Mythical", Order = 1 },
		["Triple Dark Blade"] = { Rarity = "Mythical", Order = 1 },
		["Dog Blade"] = { Rarity = "Mythical", Order = 1 },

		["Rengoku"] = { Rarity = "Legendary", Order = 2 },
		["Yama"] = { Rarity = "Legendary", Order = 2 },
		["Tushita"] = { Rarity = "Legendary", Order = 2 },
		["Buddy Sword"] = { Rarity = "Legendary", Order = 2 },
		["Shark Anchor"] = { Rarity = "Legendary", Order = 2 },
		["Fox Lamp"] = { Rarity = "Legendary", Order = 2 },
		["Dragon Trident"] = { Rarity = "Legendary", Order = 2 },
		["Saber"] = { Rarity = "Legendary", Order = 2 },
		["Canvander"] = { Rarity = "Legendary", Order = 2 },
		["Dark Dagger"] = { Rarity = "Legendary", Order = 2 },
		["Dragonheart"] = { Rarity = "Legendary", Order = 2 },
		["Koko"] = { Rarity = "Legendary", Order = 2 },
		["Midnight Blade"] = { Rarity = "Legendary", Order = 2 },
		["Oroshi"] = { Rarity = "Legendary", Order = 2 },
		["Pole (1st Form)"] = { Rarity = "Legendary", Order = 2 },
		["Pole (2nd Form)"] = { Rarity = "Legendary", Order = 2 },
		["Saishi"] = { Rarity = "Legendary", Order = 2 },
		["Shizu"] = { Rarity = "Legendary", Order = 2 },
		["Longsword"] = { Rarity = "Legendary", Order = 2 },
		["Pipe"] = { Rarity = "Legendary", Order = 2 },
		["Soul Cane"] = { Rarity = "Legendary", Order = 2 },
		["Trident"] = { Rarity = "Legendary", Order = 2 },
		["Wardens Sword"] = { Rarity = "Legendary", Order = 2 },
		["Bisento"] = { Rarity = "Legendary", Order = 2 },
		["Triple Katana"] = { Rarity = "Legendary", Order = 2 },
		["Twin Hooks"] = { Rarity = "Legendary", Order = 2 },
		["Dual-Headed Blade"] = { Rarity = "Legendary", Order = 2 },
		["Flail"] = { Rarity = "Legendary", Order = 2 },
		["Gravity Blade"] = { Rarity = "Legendary", Order = 2 },

		["Spikey Trident"] = { Rarity = "Rare", Order = 3 },
		["Fishing Trophy"] = { Rarity = "Rare", Order = 3 },
		["Shark Saw"] = { Rarity = "Rare", Order = 3 },

		["Iron Mace"] = { Rarity = "Uncommon", Order = 4 },

		["Cutlass"] = { Rarity = "Common", Order = 5 },
		["Katana"] = { Rarity = "Common", Order = 5 },
		["Dual Katana"] = { Rarity = "Common", Order = 5 },
	},
	BoatsList = {
		'Dinghy',
		'PirateSloop',
		'PirateBrigade',
		'PirateGrandBrigade',
		'MarineSloop',
		'MarineBrigade',
		'MarineGrandBrigade',
		'Beast Hunter',
		'Lantern',
		'Guardian',
		'Grand Brigade',
		'Sloop',
		'The Sentinel'
	},
	ZoneList = {
		'Level 1',
		'Level 2',
		'Level 3',
		'Level 4',
		'Level 5',
		'Level 6',
		'Infinite'
	},
	SeaEventTargets = {
		"Terror Shark",
		"Sea Beast",
		"Shark",
		"Piranha",
		"Fish Crew Member",
		"Pirate Brigade",
		"Pirate Grand Brigade",
		"Ghost Ship"
	},
	RodsList = {
		"Fishing Rod",
		"Gold Rod",
		"Shark Rod",
		"Shell Rod",
		"Treasure Rod",
		"Shark (Corrupted)",
		"Shell (Celestial)"
	},
	BaitsList = {
		"Basic Bait",
		"Kelp Bait",
		"Good Bait",
		"Abyssal Bait",
		"Frozen Bait",
		"Epic Bait",
		"Carnivore Bait"
	},
	DungeonCards = {
		"Hyper",
		"Overflow",
		"Fortress",
		"Shadow",
		"Sniper",
		"Lifesteal",
		"Unbreakable",
		"Health",
		"Defense",
		"Armor",
		"Melee",
		"Sword",
		"Fruit",
		"Gun"
	},
	TrainMethods = {
		"Bones",
		"Cakes"
	},
	LegendarySwordNames = {
		"Shizu",
		"Oroshi",
		"Saishi"
	},
	BossHopNames = {
		"Greybeard",
		"Darkbeard",
		"Cursed Captain",
		"rip_indra True Form",
		"Soul Reaper",
		"Cake Prince",
		"Dough King",
		"Tyrant of the Skies"
	},
	BossMap = {
		["Greybeard"] = "Greybeard",
		["Darkbeard"] = "Darkbeard",
		["Cursed Captain"] = "CursedCaptain",
		["rip_indra True Form"] = "Ripindra",
		["Soul Reaper"] = "SoulReaper",
		["Cake Prince"] = "CakePrince",
		["Dough King"] = "DoughKing",
		["Tyrant of the Skies"] = "Tyrant"
	},
	ScrollList = {
		"Common Scroll",
		"Rare Scroll",
		"Legendary Scroll",
		"Mythical Scroll"
	},
	ChestTiers = {
		"Diamond",
		"Gold",
		"Silver"
	},
	IgnoreNPC = {
		"Quest",
		"Boat",
		"Home"
	},
	DracoSequence = {
		"Relic1",
		"EndRelic1",
		"Relic2",
		"EndRelic2",
		"Relic3",
		"EndRelic3"
	},
	SwordList = {
		"Shizu",
		"Saishi",
		"Oroshi"
	},
	DealerFruitList = {
		"Rocket-Rocket",
		"Spin-Spin",
		"Blade-Blade",
		"Spring-Spring",
		"Bomb-Bomb",
		"Smoke-Smoke",
		"Spike-Spike",
		"Flame-Flame",
		"Ice-Ice",
		"Sand-Sand",
		"Dark-Dark",
		"Eagle-Eagle",
		"Diamond-Diamond",
		"Light-Light",
		"Rubber-Rubber",
		"Ghost-Ghost",
		"Magma-Magma",
		"Quake-Quake",
		"Buddha-Buddha",
		"Love-Love",
		"Creation-Creation",
		"Spider-Spider",
		"Sound-Sound",
		"Phoenix-Phoenix",
		"Portal-Portal",
		"Lightning-Lightning",
		"Pain-Pain",
		"Blizzard-Blizzard",
		"Gravity-Gravity",
		"Mammoth-Mammoth",
		"T-Rex-T-Rex",
		"Dough-Dough",
		"Shadow-Shadow",
		"Venom-Venom",
		"Gas-Gas",
		"Spirit-Spirit",
		"Tiger-Tiger",
		"Yeti-Yeti",
		"Kitsune-Kitsune",
		"Control-Control",
		"Dragon-Dragon"
	}
}
end

__modules["esp"] = function()
local Services = __require("services")

local Esp = {}
Esp.__index = Esp

local COLORS = {
	player = Color3.fromRGB(90, 170, 255),
	chest = Color3.fromRGB(255, 200, 80),
	fruit = Color3.fromRGB(255, 100, 140),
	island = Color3.fromRGB(140, 255, 160),
	berry = Color3.fromRGB(200, 120, 255),
	snowman = Color3.fromRGB(120, 220, 255),
	boat = Color3.fromRGB(255, 150, 60),
}

function Esp.new(state)
	local self = setmetatable({}, Esp)
	self.state = state
	self.objects = {}
	self.camera = Services.Workspace.CurrentCamera
	return self
end

function Esp:drawing(kind, properties)
	if not Drawing then
		return nil
	end
	local object = Drawing.new(kind)
	for key, value in pairs(properties or {}) do
		object[key] = value
	end
	table.insert(self.objects, object)
	return object
end

function Esp:box(color)
	local outline = self:drawing("Square", { Thickness = 1, Color = color, Filled = false, Visible = false })
	local fill = self:drawing("Square", { Thickness = 1, Color = color, Filled = true, Transparency = 0.85, Visible = false })
	local label = self:drawing("Text", { Size = 14, Center = true, Outline = true, Color = color, Visible = false })
	return { outline = outline, fill = fill, label = label }
end

function Esp:clear()
	for _, object in ipairs(self.objects) do
		pcall(function()
			object:Remove()
		end)
	end
	self.objects = {}
end

function Esp:screenPosition(position)
	local screen, onScreen = self.camera:WorldToViewportPoint(position)
	if not onScreen then
		return nil
	end
	return Vector2.new(screen.X, screen.Y)
end

function Esp:render(entry, position, text, color, size)
	local screen = self:screenPosition(position)
	if not screen then
		entry.outline.Visible = false
		entry.fill.Visible = false
		entry.label.Visible = false
		return
	end
	local height = size or 60
	local width = height * 0.55
	entry.outline.Visible = true
	entry.outline.Size = Vector2.new(width, height)
	entry.outline.Position = Vector2.new(screen.X - width / 2, screen.Y - height / 2)
	entry.outline.Color = color
	entry.fill.Visible = true
	entry.fill.Size = entry.outline.Size
	entry.fill.Position = entry.outline.Position
	entry.fill.Color = color
	entry.label.Visible = true
	entry.label.Text = text
	entry.label.Position = Vector2.new(screen.X, screen.Y - height / 2 - 16)
	entry.label.Color = Color3.new(1, 1, 1)
end

function Esp:players()
	if not self.state:enabled("ESPPlayer") then
		return
	end
	for _, player in ipairs(Services.Players:GetPlayers()) do
		if player ~= Services.LocalPlayer then
			local character = player.Character
			local head = character and (character:FindFirstChild("Head") or Services.rootOf(character))
			if head then
				local entry = self.entries[player] or self:box(COLORS.player)
				self.entries[player] = entry
				local distance = math.floor(Services.distanceTo(head.Position))
				self:render(entry, head.Position, string.format("%s [%d]", player.Name, distance), COLORS.player, 64)
			end
		end
	end
end

function Esp:parts(folderName, enabledFlag, color, labelPrefix, size)
	if not self.state:enabled(enabledFlag) then
		return
	end
	local folder = Services.Workspace:FindFirstChild(folderName)
	if not folder then
		return
	end
	for _, item in ipairs(folder:GetChildren()) do
		local origin = Services.originOf(item) or (item:IsA("BasePart") and item.Position)
		if origin then
			local entry = self.entries[item] or self:box(color)
			self.entries[item] = entry
			local distance = math.floor(Services.distanceTo(origin))
			self:render(entry, origin, string.format("%s%s [%d]", labelPrefix or "", item.Name, distance), color, size or 40)
		end
	end
end

function Esp:islands()
	if not self.state:enabled("ESPIsland") then
		return
	end
	local map = Services.Workspace:FindFirstChild("Map")
	if not map then
		return
	end
	for _, island in ipairs(map:GetChildren()) do
		local origin = Services.originOf(island) or (island:IsA("BasePart") and island.Position)
		if origin then
			local entry = self.entries[island] or self:box(COLORS.island)
			self.entries[island] = entry
			self:render(entry, origin, island.Name, COLORS.island, 30)
		end
	end
end

function Esp:update()
	if not self.entries then
		self.entries = {}
	end
	self:players()
	self:parts("Chests", "ChestESP", COLORS.chest, "Chest ", 34)
	self:parts("Chests", "ESPChest", COLORS.chest, "Chest ", 34)
	self:parts("Pumpkins", "ESP_Pumpkins", Color3.fromRGB(255, 140, 40), "Pumpkin ", 30)
	self:parts("HalloweenPumpkin", "ESP_Pumpkins", Color3.fromRGB(255, 140, 40), "Pumpkin ", 30)
	self:parts("HalloweenBossPortal", "ESP_HalloweenBossesPortal", Color3.fromRGB(200, 60, 255), "Portal ", 60)
	self:parts("Fruits", "FruitESP", COLORS.fruit, "Fruit ", 40)
	self:parts("_Fruits", "ESP_RealFruits", COLORS.fruit, "Fruit ", 40)
	self:parts("Berries", "ESP_Berries", COLORS.berry, "Berry ", 30)
	self:parts("CursedSnowman", "ESP_CursedSnowman", COLORS.snowman, "Snowman ", 40)
	self:parts("Boat", "ESPMyBoat", COLORS.boat, "Boat ", 40)
	self:islands()
end

function Esp:destroy()
	self:clear()
	self.entries = nil
end

return Esp
end

__modules["events"] = function()
local Services = __require("services")

local Events = {}
Events.__index = Events

local KINDS = {
	{
		Name = "Kitsune",
		Setting = "AutoFindKitsuneIsland",
		Islands = { "Kitsune Island", "Great Tree" },
		Targets = { "Kitsune", "Kitsune Shrine" },
	},
	{
		Name = "CastleRaid",
		Setting = "CastleRaid",
		Islands = { "Castle on the Sea" },
		Targets = { "Castle", "Raid" },
	},
	{
		Name = "Prehistoric",
		Setting = "Prehistoric",
		Islands = { "Prehistoric Island", "Ancient Island" },
		Targets = { "Prehistoric", "Dinosaur" },
	},
	{
		Name = "Factory",
		Setting = "Factory",
		Islands = { "Factory", "Prison" },
		Targets = { "Factory", "Core" },
	},
	{
		Name = "BlueMoon",
		Setting = "BlueMoon",
		Islands = { "Great Tree", "Haunted Castle" },
		Targets = { "Blue Moon", "Moon" },
	},
	{
		Name = "Halloween",
		Setting = "AutoCollectPumpkin",
		Islands = { "Sea of Treats", "Haunted Castle" },
		Targets = { "HalloweenPumpkin", "PumpkinPatch", "HalloweenBossPortal" },
	},
	{
		Name = "DapperJack",
		Setting = "AutoTrickOrTreat",
		Islands = { "Sea of Treats" },
		Targets = { "DapperJackGateway", "Dapper Jack" },
	},
}

function Events.new(state, remotes, movement, combat)
	local self = setmetatable({}, Events)
	self.state = state
	self.remotes = remotes
	self.movement = movement
	self.combat = combat
	self.active = nil
	self.lastCheck = 0
	return self
end

function Events:findTarget(names)
	for _, name in ipairs(names) do
		for _, instance in ipairs(Services.Workspace:GetDescendants()) do
			if string.find(instance.Name, name, 1, true) then
				local origin = Services.originOf(instance) or (instance:IsA("BasePart") and instance.Position)
				if origin and Services.distanceTo(origin) < 900 then
					return instance, origin
				end
			end
		end
	end
	return nil
end

function Events:detect()
	local found = {}
	for _, kind in ipairs(KINDS) do
		local target = self:findTarget(kind.Targets)
		if target then
			found[#found + 1] = { kind = kind, target = target }
		end
	end
	return found
end

function Events:attend(kind)
	local target, origin = self:findTarget(kind.Targets)
	if not target or not origin then
		for _, island in ipairs(kind.Islands) do
			if self.remotes:invoke("CommF", "teleport", island) then
				return true
			end
		end
		return false
	end
	self.movement:tweenTo(origin, 320)
	local prompt = target:FindFirstChildWhichIsA("ProximityPrompt", true)
	if prompt then
		pcall(function()
			fireproximityprompt(prompt)
		end)
	end
	for _, descendant in ipairs(target:GetDescendants()) do
		if descendant:IsA("ClickDetector") then
			pcall(function()
				fireclickdetector(descendant)
			end)
			break
		end
	end
	self.state:record("attended the " .. kind.Name .. " event")
	return true
end

function Events:fightEventBosses()
	local boss = self.combat:bossPresent({ "Kitsune", "Dough King", "Order", "Longma", "Soul Reaper" })
	if boss then
		self.combat:fight(boss, 140)
		return true
	end
	return false
end

function Events:trickOrTreat()
	local houses = Services.Workspace:FindFirstChild("Houses") or Services.Workspace:FindFirstChild("TrickOrTreat")
	if not houses then
		return false
	end
	for _, house in ipairs(houses:GetChildren()) do
		local origin = Services.originOf(house)
		if origin and Services.distanceTo(origin) > 30 then
			self.movement:tweenTo(origin, 300)
		end
		for _, prompt in ipairs(house:GetDescendants()) do
			if prompt:IsA("ProximityPrompt") then
				pcall(function()
					fireproximityprompt(prompt)
				end)
				self.state:increment("candies")
				return true
			end
		end
	end
	return false
end

function Events:loop()
	if os.clock() - self.lastCheck < 5 then
		return false
	end
	self.lastCheck = os.clock()
	if self.state:enabled("AutoTrickOrTreat") then
		if self:trickOrTreat() then
			return true
		end
	end
	for _, kind in ipairs(KINDS) do
		if self.state:enabled(kind.Setting) then
			if self:findTarget(kind.Targets) then
				return self:attend(kind)
			end
			if self:fightEventBosses() then
				return true
			end
		end
	end
	return false
end

function Events:summary()
	local lines = {}
	for _, found in ipairs(self:detect()) do
		lines[#lines + 1] = found.kind.Name
	end
	if #lines == 0 then
		return "no active events"
	end
	return "active: " .. table.concat(lines, ", ")
end

return Events
end

__modules["farm"] = function()
local Services = __require("services")
local Data = __require("data")

local Farm = {}
Farm.__index = Farm


function Farm.new(state, remotes, movement, combat)
	local self = setmetatable({}, Farm)
	self.state = state
	self.remotes = remotes
	self.movement = movement
	self.combat = combat
	self.currentChest = nil
	self.chestStarted = 0
	self.questName = nil
	return self
end

function Farm:chestFolder()
	return Services.Workspace:FindFirstChild("Chests") or Services.Workspace:FindFirstChild("_Chests")
end

function Farm:chests()
	local folder = self:chestFolder()
	if not folder then
		return {}
	end
	local list = {}
	for _, chest in ipairs(folder:GetChildren()) do
		if chest:IsA("Model") or chest:IsA("BasePart") then
			list[#list + 1] = chest
		end
	end
	return list
end

function Farm:chestTier(chest)
	local name = string.lower(chest.Name)
	for _, tier in ipairs(self:chestTiers()) do
		if string.find(name, string.lower(tier), 1, true) then
			return tier
		end
	end
	return nil
end

function Farm:chestTiers()
	local tiers = {}
	for _, name in ipairs(Data.ChestTiers or {}) do
		tiers[#tiers + 1] = name
	end
	return tiers
end

function Farm:chestAllowed(chest)
	local filters = { self.state:get("ChestFilterType"), self.state:get("ChestType"), self.state:get("Chest") }
	local name = string.lower(chest.Name)
	local checked = false
	for _, filter in ipairs(filters) do
		if type(filter) == "string" and filter ~= "All" then
			checked = true
			if string.find(name, string.lower(filter), 1, true) then
				return true
			end
		end
	end
	return not checked
end

function Farm:nearestChest()
	local best, bestDistance = nil, math.huge
	local blacklist = self.state.config.chestBlacklist
	for _, chest in ipairs(self:chests()) do
		local origin = Services.originOf(chest)
		if origin and not (blacklist and blacklist[chest.Name]) and self:chestAllowed(chest) then
			local distance = Services.distanceTo(origin)
			if distance < bestDistance then
				best, bestDistance = chest, distance
			end
		end
	end
	return best, bestDistance
end

function Farm:collectChest(chest)
	if not chest then
		return false
	end
	local origin = Services.originOf(chest)
	if not origin then
		return false
	end
	self.state.flags.chest = true
	self.chestStarted = self.chestStarted or os.clock()
	self.movement:tweenTo(origin, 300)
	local started = os.clock()
	local limit = self.state:get("ChestNearTime") or 3
	while os.clock() - started < limit do
		if not chest.Parent then
			break
		end
		task.wait(0.1)
	end
	self.state.flags.chest = false
	self.chestStarted = nil
	if not chest.Parent then
		self.state:increment("chests")
		return true
	end
	self.remotes:invoke("CommF", "LoadItem", chest.Name)
	return false
end

function Farm:chestLoop()
	if not self.state:enabled("AutoChest") then
		return false
	end
	if self.chestStarted then
		local target = self.state:get("ChestTargetTime") or 12
		if os.clock() - self.chestStarted > target then
			self.chestStarted = nil
			if self.state:enabled("AutoHopChest") then
				local delay = self.state:get("HopDelay") or 6
				if os.clock() - (self.lastHop or 0) > delay then
					self.lastHop = os.clock()
					self.movement:hopServer()
				end
			end
			return true
		end
	end
	local chest, distance = self:nearestChest()
	if not chest then
		if self.state:enabled("AutoHopChest") then
			local count = self.state:get("ChestHopCount") or 8
			if self.state.counters.chests >= count then
				self.state.counters.chests = 0
				self.movement:hopServer()
				return true
			end
		end
		return false
	end
	if distance > 400 then
		self.movement:tweenTo(Services.originOf(chest), 320)
	else
		self:collectChest(chest)
	end
	return true
end

function Farm:seaIslands()
	local islands = self.state.config.islands
	local list = {}
	if self.state:enabled("Sea1") then
		for _, name in ipairs(islands.Sea1) do
			list[#list + 1] = name
		end
	end
	if self.state:enabled("Sea2") then
		for _, name in ipairs(islands.Sea2) do
			list[#list + 1] = name
		end
	end
	if self.state:enabled("Sea3") then
		for _, name in ipairs(islands.Sea3) do
			list[#list + 1] = name
		end
	end
	return list
end

function Farm:roamSea()
	local list = self:seaIslands()
	if #list == 0 then
		return false
	end
	self.seaIndex = (self.seaIndex or 0) % #list + 1
	return self.remotes:invoke("CommF", "teleport", list[self.seaIndex]) ~= nil
end

function Farm:ignoredNpc(name)
	for _, ignored in ipairs(Data.IgnoreNPC or {}) do
		if string.find(name, ignored, 1, true) then
			return true
		end
	end
	return false
end

function Farm:questFolder()
	local playerGui = Services.LocalPlayer and Services.LocalPlayer:FindFirstChild("PlayerGui")
	return playerGui and playerGui:FindFirstChild("Main") and playerGui.Main:FindFirstChild("Quest")
end

function Farm:activeQuest()
	local questFrame = self:questFolder()
	if not questFrame then
		return nil
	end
	local title = questFrame:FindFirstChild("Title", true)
	if title and title:IsA("TextLabel") and #title.Text > 0 then
		return title.Text
	end
	return self.questName
end

function Farm:questForLevel()
	local level = Services.level()
	for _, sea in ipairs({ "Sea_1", "Sea_2", "Sea_3" }) do
		for _, row in ipairs(Data.QUESTS[sea] or {}) do
			if level >= row[1] and level <= row[2] then
				return { quest = row[4], part = row[5], mob = row[3], boss = row[6], bossLevel = row[7] }
			end
		end
	end
	return nil
end

function Farm:islandPosition(name)
	for _, sea in pairs(Data.Islands) do
		local known = sea[name]
		if known then
			return known.Position
		end
	end
	return nil
end

function Farm:travelTo(name)
	local position = self:islandPosition(name)
	if position then
		return self.movement:tweenTo(position, 340)
	end
	return self.remotes:invoke("CommF", "teleport", name) ~= nil
end

function Farm:startLevelQuest()
	local entry = self:questForLevel()
	if not entry then
		return nil
	end
	local result = self.remotes:startQuest(entry.quest, entry.part)
	if result then
		self.questName = entry.quest
		self.questMob = entry.mob
		self.questEntry = entry
		self.state:increment("quests")
		return entry.quest
	end
	return nil
end

function Farm:levelLoop()
	if not self.state:enabled("AutoFarmLevel") then
		return false
	end
	if not Services.alive() then
		self.movement:awaitRespawn()
		return true
	end
	local target = self.combat:nearestTarget(220)
	if target then
		self.combat:fight(target)
		if self.state:enabled("BringMobs") then
			self.combat:bringMobs()
		end
		return true
	end
	if not self.questName then
		self:startLevelQuest()
	end
	local entry = self:questForLevel()
	if entry and entry.mob then
		for _, mob in ipairs(Services.enemies()) do
			if string.find(mob.Name, entry.mob, 1, true) then
				local origin = Services.originOf(mob)
				if origin and Services.distanceTo(origin) > 200 then
					self.movement:tweenTo(origin, 340)
					return true
				end
			end
		end
	end
	if self:roamSea() then
		return true
	end
	local npc = Services.Workspace:FindFirstChild("NPCs")
	if npc then
		for _, model in ipairs(npc:GetChildren()) do
			local origin = Services.originOf(model)
			if origin and Services.distanceTo(origin) > 40 then
				self.movement:tweenTo(origin, 300)
				break
			end
		end
	end
	return true
end

function Farm:bossLoop()
	if not self.state:enabled("AutoFarmBoss") then
		return false
	end
	local boss = self.combat:bossPresent(self.state.config.bosses)
	if boss then
		self.combat:fight(boss, 60)
		return true
	end
	if self.state:enabled("AutoKillAllBosses") then
		local origin = Services.position()
		for _, name in ipairs(self.state.config.bosses) do
			local result = self.remotes:invoke("CommF", "teleport", name)
			if result then
				break
			end
		end
		if origin then
			self.movement:tweenTo(origin, 320)
		end
	end
	return false
end

function Farm:nearbyFruit(radius)
	local folder = Services.Workspace:FindFirstChild("Fruits") or Services.Workspace:FindFirstChild("_Fruits")
	if not folder then
		return nil
	end
	local limit = radius or 300
	for _, fruit in ipairs(folder:GetChildren()) do
		local origin = Services.originOf(fruit) or (fruit:IsA("BasePart") and fruit.Position)
		if origin and Services.distanceTo(origin) <= limit then
			return fruit
		end
	end
	return nil
end

function Farm:berriesNearby()
	local folder = Services.Workspace:FindFirstChild("Berries")
	if not folder then
		return 0
	end
	local count = 0
	for _, berry in ipairs(folder:GetChildren()) do
		local origin = Services.originOf(berry) or (berry:IsA("BasePart") and berry.Position)
		if origin and Services.distanceTo(origin) <= 400 then
			count = count + 1
		end
	end
	return count
end

function Farm:firstChest()
	return self:nearestChest()
end

function Farm:fruitLoop()
	if self.state:enabled("HopIfNoBerries") and self:berriesNearby() == 0 then
		local delay = self.state:get("HopDelay") or 6
		if os.clock() - (self.lastBerryHop or 0) > delay then
			self.lastBerryHop = os.clock()
			self.movement:hopServer()
		end
		return true
	end
	local fruit = self:nearbyFruit(400)
	if not fruit then
		if self.state:enabled("HopIfNoFruit") then
			self.movement:hopServer()
		end
		return false
	end
	local origin = Services.originOf(fruit) or fruit.Position
	self.movement:tweenTo(origin, 320)
	self.remotes:invoke("CommF", "LoadItem", fruit.Name)
	return true
end

function Farm:seaBeastLoop()
	if not self.state:enabled("AutoSeaBeast") then
		return false
	end
	local beasts = Services.Workspace:FindFirstChild("SeaBeasts")
	if not beasts then
		return false
	end
	for _, beast in ipairs(beasts:GetChildren()) do
		local origin = Services.originOf(beast)
		if origin and Services.isAlive(beast) then
			self.combat:fight(beast, 120)
			return true
		end
	end
	return false
end

function Farm:raidLoop()
	local places = { "Castle on the Sea", "Sea of Treats", "Great Tree" }
	if not (self.state:enabled("AutoFarmPirateRaid") or self.state:enabled("AutoFactoryRaid")) then
		return false
	end
	local chest, distance = self:nearestChest()
	if chest and distance < 600 then
		self:collectChest(chest)
		return true
	end
	local target = self.combat:nearestTarget(200)
	if target then
		self.combat:fight(target)
		return true
	end
	for _, place in ipairs(places) do
		if self.remotes:invoke("CommF", "teleport", place) then
			return true
		end
	end
	return false
end

function Farm:sellFish()
	self.remotes:invoke("CommF", "FishingNPC", "Sell")
	self.state:record("sold fish")
end

function Farm:secretQuestLoop()
	if not self.state:enabled("AutoCompleteSecretQuests") then
		return false
	end
	for _, quest in ipairs(self.state.config.secretQuests) do
		local reached = self.remotes:invoke("CommF", "teleport", quest.Island)
		if reached then
			self.state:record("running secret quest " .. quest.Name)
			return true
		end
	end
	return false
end

return Farm
end

__modules["features"] = function()
local Services = __require("services")
local Data = __require("data")

local Features = {}
Features.__index = Features

local TARGETS = {
	AutoUnlockSaber = { Island = "Jungle", Npc = "Saber Expert", Quest = "SaberExpert" },
	AutoTushita = { Island = "Castle on the Sea", Npc = "Tushita", Quest = "TushitaQuest" },
	AutoYama = { Island = "Haunted Castle", Npc = "Yama", Quest = "YamaQuest" },
	AutoTTK = { Island = "Hydra Island", Npc = "True Triple Katana", Quest = "TTKQuest" },
	AutoCDKQuest = { Island = "Castle on the Sea", Npc = "Cursed Dual Katana", Quest = "CDKQuest" },
	AutoKenV2 = { Island = "Kingdom of Rose", Npc = "Ken", Quest = "KenTalk2" },
	AutoGetDBV2 = { Island = "Haunted Castle", Npc = "Dragon Ball", Quest = "DBV2" },
	AutoGetSkullGuitar = { Island = "Haunted Castle", Npc = "Skull Guitar", Item = "Skull Guitar" },
	AutoRengoku = { Island = "Kingdom of Rose", Npc = "Sword Dealer", Item = "Rengoku" },
	AutoGetChest = { Island = "Prison", Npc = "Chest", Item = "Chest" },
	AutoCollectBones = { Island = "Graveyard", Npc = "Bones", Item = "Bones" },
	AutoMaterialFarm = { Island = "Haunted Castle", Npc = "Ectoplasm", Item = "Ectoplasm" },
	AutoFarmBones = { Island = "Graveyard", Npc = "Bones", Item = "Bones" },
	AutoMaterial = { Island = "Haunted Castle", Npc = "Ectoplasm", Item = "Ectoplasm" },
	AutoCollectEctoplasm = { Island = "Haunted Castle", Npc = "Ectoplasm", Item = "Ectoplasm" },
	AutoCollectEgg = { Island = "Sea of Treats", Npc = "Egg", Item = "Egg" },
	AutoCollectFireFlowers = { Island = "Haunted Castle", Npc = "Fire Flower", Item = "Fire Flower" },
	AutoDoughKing = { Island = "Sea of Treats", Npc = "Dough King", Quest = "DoughKing" },
	AutoDeathStep = { Island = "Kingdom of Rose", Npc = "Death Step Dealer", Item = "Death Step" },
	AutoDragonTalon = { Island = "Great Tree", Npc = "Dragon Talon Teacher", Item = "Dragon Talon" },
	AutoElectricClaw = { Island = "Great Tree", Npc = "Electric Claw Dealer", Item = "Electric Claw" },
	AutoSharkmanKarate = { Island = "Underwater City", Npc = "Sharkman Karate Teacher", Item = "Sharkman Karate" },
	AutoFarmPrince = { Island = "Sea of Treats", Npc = "Cake Prince", Quest = "CakePrinceSpawner" },
	AutoDarkbeard = { Island = "Graveyard", Npc = "Darkbeard", Quest = "Darkbeard" },
	AutoCursedCaptain = { Island = "Cursed Ship", Npc = "Cursed Captain", Quest = "CursedCaptain" },
	AutoGreybeard = { Island = "Haunted Castle", Npc = "Greybeard", Quest = "Greybeard" },
	AutoRipIndra = { Island = "Great Tree", Npc = "Rip Indra", Quest = "RipIndra" },
	AutoTyrantOfTheSkies = { Island = "Sky Island", Npc = "Tyrant", Quest = "TyrantOfTheSkies" },
	AutoGetCyborgRace = { Island = "Prison", Npc = "Cyborg", Quest = "UpgradeRace" },
	AutoGetGhoulRace = { Island = "Graveyard", Npc = "Ghoul", Quest = "UpgradeRace" },
	AutoStartRaceV2 = { Island = "Kingdom of Rose", Npc = "Race Dealer", Quest = "UpgradeRace" },
	AutoStartRaceV3 = { Island = "Kingdom of Rose", Npc = "Race Dealer", Quest = "UpgradeRace" },
	AutoPray = { Island = "Haunted Castle", Npc = "Pray", Quest = "Pray" },
	AutoSlap = { Island = "Sea of Treats", Npc = "Slap", Quest = "Slap" },
	CompleteCitizenQuest = { Island = "Kingdom of Rose", Npc = "Citizen", Quest = "CitizenQuestProgress" },
	GetBossQuest = { Island = "Kingdom of Rose", Npc = "Boss Quest", Quest = "BossQuest" },
	AutoFindPrehistoricIsland = { Island = "Prehistoric Island", Npc = "Prehistoric", Quest = "Prehistoric" },
	AutoTeleportPrehistoric = { Island = "Prehistoric Island", Npc = "Prehistoric", Quest = "Prehistoric" },
	AutoLawRaid = { Island = "Castle on the Sea", Npc = "Law", Quest = "LawRaid" },
	AutoDungeonShrine = { Island = "Castle on the Sea", Npc = "Shrine", Quest = "DungeonShrine" },
	AutoFuseTrinkets = { Island = "Hydra Island", Npc = "Trinket", Item = "Fuse" },
	AutoRefineTrinkets = { Island = "Hydra Island", Npc = "Trinket", Item = "Refine" },
	AutoScrapTrinkets = { Island = "Hydra Island", Npc = "Trinket", Item = "Scrap" },
	AutoTrainGear = { Island = "Hydra Island", Npc = "Gear", Item = "Train" },
	AutoFarmMaterials = { Island = "Haunted Castle", Npc = "Material", Item = "Bones" },
	AutoCraftBait = { Island = "Port Town", Npc = "Bait", Item = "Craft" },
	AutoBuyFruitDealer = { Island = "Kingdom of Rose", Npc = "Fruit Dealer", Item = "Fruit" },
	AutoChooseGear = { Island = "Hydra Island", Npc = "Gear", Item = "Gear" },
	SetAzureEmber = { Island = "Castle on the Sea", Npc = "Azure Ember", Item = "Azure Ember" },
	CollectAzure = { Island = "Castle on the Sea", Npc = "Azure Ember", Item = "Azure Ember" },
	TradeAzureEmber = { Island = "Castle on the Sea", Npc = "Azure Ember", Item = "Azure Ember" },
	AutoTryLuck = { Island = "Haunted Castle", Npc = "Luck", Item = "Luck" },
	AutoGetChest_Unused = { Island = "Prison", Npc = "Chest", Item = "Chest" },
}

local SELF_HANDLERS = {
	AntiAFK = function(self)
		self.app.state.flags.antiAfk = true
		if self.app.ui and self.app.ui.keepAlive then
			self.app.ui:keepAlive()
		end
	end,
	AutoCleanMemory = function(self)
		pcall(collectgarbage)
	end,
	NoFog = function(self)
		local fog = Services.Lighting:FindFirstChildOfClass("Atmosphere")
		if fog then
			fog.Density = 0
			fog.Haze = 0
		end
	end,
	BlackScreen = function(self)
		self:tint(Color3.new(0, 0, 0), "BlackScreen")
	end,
	White_Screen = function(self)
		self:tint(Color3.new(1, 1, 1), "WhiteScreen")
	end,
	XrayVision = function(self)
		local map = Services.Workspace:FindFirstChild("Map")
		if not map then
			return
		end
		for _, part in ipairs(map:GetDescendants()) do
			if part:IsA("BasePart") then
				part.LocalTransparencyModifier = 0.92
			end
		end
	end,
	InfiniteZoom = function(self)
		local camera = Services.Workspace.CurrentCamera
		if camera then
			camera.FieldOfView = self.app.state:get("FovValue") or 70
		end
	end,
	CamLock = function(self)
		local target = self.app.combat.target
		if target then
			local origin = Services.originOf(target)
			if origin then
				Services.Workspace.CurrentCamera.CFrame = CFrame.new(Services.position(), origin)
			end
		end
	end,
	WalkSpeed = function(self)
		local humanoid = Services.humanoid()
		if humanoid then
			humanoid.WalkSpeed = self.app.state:get("WalkSpeed") or 32
		end
	end,
	JumpPower = function(self)
		local humanoid = Services.humanoid()
		if humanoid then
			humanoid.JumpPower = self.app.state:get("JumpPower") or 50
		end
	end,
	AutoHopwhen30mins = function(self)
		self.hopAt = self.hopAt or (os.clock() + 1800)
		if os.clock() >= self.hopAt then
			self.hopAt = os.clock() + 1800
			self.app.movement:hopServer()
		end
	end,
	AcceptQuests = function(self)
		local playerGui = Services.LocalPlayer:FindFirstChild("PlayerGui")
		if not playerGui then
			return
		end
		for _, button in ipairs(playerGui:GetDescendants()) do
			if button:IsA("TextButton") and (button.Text == "Accept" or button.Name == "Accept") then
				pcall(function()
					button:Activate()
				end)
				return
			end
		end
	end,
	AutoSail = function(self)
		local target = self.app.state:get("SailTarget")
		if type(target) == "string" then
			local position = self.app.farm:islandPosition(target)
			if position then
				self.app.movement:tweenTo(position, 400)
				return
			end
		end
		local zones = self:zones()
		if #zones > 0 then
			local position = self.app.farm:islandPosition(zones[1])
			if position then
				self.app.movement:tweenTo(position, 400)
			end
		end
	end,
	AutoSailbacktoTiki = function(self)
		local position = self.app.farm:islandPosition("Tiki Outpost") or self.app.farm:islandPosition("Floating Turtle")
		if position then
			self.app.movement:tweenTo(position, 400)
		end
	end,
	AutoSharkAnchor = function(self)
		local character = Services.character()
		if character then
			local boat = character:FindFirstChild("Boat")
			if boat then
				local part = boat:IsA("BasePart") and boat or boat.PrimaryPart
				if part then
					part.Anchored = true
				end
			end
		end
	end,
	AutoFindLeviatan = function(self)
		for _, model in ipairs(Services.Workspace:GetChildren()) do
			if model:IsA("Model") and string.find(model.Name, "Leviatan", 1, true) then
				local origin = Services.originOf(model)
				if origin then
					self.app.movement:tweenTo(origin, 380)
					return
				end
			end
		end
	end,
	AutoKillLeviathan = function(self)
		local target = self.app.combat:bossPresent({ "Leviatan", "Leviathan" })
		if target then
			self.app.combat:fight(target, 200)
		end
	end,
	AutoFarmSeaEvents = function(self)
		local targets = Data.SeaEventTargets or {}
		for _, name in ipairs(targets) do
			local model = Services.Workspace:FindFirstChild(name, true)
			if model then
				local origin = Services.originOf(model)
				if origin and Services.distanceTo(origin) > 60 then
					self.app.movement:tweenTo(origin, 380)
					return
				end
			end
		end
	end,
	AutoVolcanicEvent = function(self)
		local model = Services.Workspace:FindFirstChild("Volcano", true)
		if model then
			local origin = Services.originOf(model)
			if origin then
				self.app.movement:tweenTo(origin, 400)
			end
		end
	end,
	AutoBlueMoonFarm = function(self)
		for _, target in ipairs({ "Blue Moon", "BlueMoon" }) do
			local model = Services.Workspace:FindFirstChild(target, true)
			if model then
				local origin = Services.originOf(model)
				if origin then
					self.app.movement:tweenTo(origin, 380)
					return
				end
			end
		end
	end,
	AutoDungeonFull = function(self)
		self.app.raids.stage = 6
	end,
	AutoRaidFull = function(self)
		self.app.raids.stage = 4
	end,
	Autostopraid = function(self)
		self.app.raids.stage = 1
		self.app.state:set("AutoFarmPirateRaid", false)
	end,
	AutoCardsDungeon = function(self)
		local cards = Data.DungeonCards or {}
		if #cards > 0 then
			self.app.remotes:invoke("CommF", "SelectCard", cards[1])
		end
	end,
	AutoCompleteDracoTrial = function(self)
		return self:dracoStep()
	end,
	AutoFinishTrial = function(self)
		self.app.remotes:invoke("CommF", "FinishTrial")
	end,
	AutoTrialDracoTP = function(self)
		local position = self.app.farm:islandPosition("Haunted Castle")
		if position then
			self.app.movement:teleportTo(position)
		end
	end,
	AutoKillPlayerinTrial = function(self)
		local target = self.app.pvp:pickTarget(0)
		if target then
			self.app.pvp:engage(target)
		end
	end,
	AutoUnlockDifficulties = function(self)
		self.app.awakenings:loop()
	end,
	AutoActiveRaceV4 = function(self)
		self.app.abilities:raceAbility()
	end,
	AutoActiveRacenear = function(self)
		local target = self.app.combat:nearestTarget(120)
		if target then
			self.app.abilities:raceAbility()
		end
	end,
	AutoAgility = function(self)
		local humanoid = Services.humanoid()
		if humanoid then
			humanoid.WalkSpeed = 60
		end
	end,
	QuantumAttack = function(self)
		local target = self.app.combat:nearestTarget(220)
		if target then
			self.app.combat:fight(target)
		end
	end,
	attackmobs = function(self)
		local target = self.app.combat:nearestTarget(200)
		if target then
			self.app.combat:fight(target)
		end
	end,
	attackplayers = function(self)
		self.app.pvp:loop()
	end,
	EnableAimbot = function(self)
		local target = self.app.combat:nearestTarget(300)
		if target then
			local origin = Services.originOf(target)
			if origin then
				self.app.combat:aimAt(origin)
			end
		end
	end,
	DragonstormMode = function(self)
		self.app.abilities:shoot()
	end,
	ShootGunTyrant = function(self)
		self.app.combat:equip("Tyrant")
		self.app.abilities:shoot()
	end,
	ShootGunBlaze = function(self)
		self.app.combat:equip("Blaze")
		self.app.abilities:shoot()
	end,
	ShootGunVolcano = function(self)
		self.app.combat:equip("Volcano")
		self.app.abilities:shoot()
	end,
	DodgeTerror = function(self)
		self:dodge({ "Terror", "Terror Shark" })
	end,
	DodgefSeabeast = function(self)
		self:dodge({ "Sea Beast", "Sea King" })
	end,
	UseDragonSforSeabeasts = function(self)
		self.app.abilities:rotation(self.app.combat:nearestTarget(200))
	end,
	InstantKillLateIslands = function(self)
		local target = self.app.combat:nearestTarget(160)
		if target then
			self.app.combat:fight(target, 160)
		end
	end,
	TrainMethod = function(self)
		local methods = Data.TrainMethods or {}
		local chosen = self.app.state:get("TrainMethod")
		local needle = type(chosen) == "string" and chosen or ""
		if #needle > 0 then
			for _, method in ipairs(methods) do
				if string.find(tostring(method), needle, 1, true) then
					self.app.inventory:masteryLoop()
					return
				end
			end
		end
		self.app.inventory:masteryLoop()
	end,
	TPtoNPC = function(self)
		local npcs = Services.Workspace:FindFirstChild("NPCs")
		if not npcs then
			return
		end
		for _, npc in ipairs(npcs:GetChildren()) do
			local origin = Services.originOf(npc)
			if origin then
				self.app.movement:teleportToModel(npc)
				return
			end
		end
	end,
	TeleportToIsland = function(self)
		local name = self.app.state:get("TeleportIslandSelect")
		local position = type(name) == "string" and self.app.farm:islandPosition(name)
		if position then
			self.app.movement:teleportTo(position)
		end
	end,
	TeleporttoPlayer = function(self)
		local name = self.app.state:get("SelectPlayer")
		if type(name) ~= "string" then
			return
		end
		for _, player in ipairs(Services.Players:GetPlayers()) do
			if player.Name == name and player.Character then
				self.app.movement:teleportToModel(player.Character)
				return
			end
		end
	end,
	SpectatePlayer = function(self)
		local name = self.app.state:get("SelectPlayer")
		if type(name) ~= "string" then
			return
		end
		for _, player in ipairs(Services.Players:GetPlayers()) do
			if player.Name == name and player.Character then
				local origin = Services.originOf(player.Character)
				if origin then
					Services.Workspace.CurrentCamera.CFrame = CFrame.new(origin + Vector3.new(0, 12, 24), origin)
				end
				return
			end
		end
	end,
	AutoSecondSea = function(self)
		self.app.farm:travelTo("Kingdom of Rose")
	end,
	AutoThirdSea = function(self)
		self.app.farm:travelTo("Port Town")
	end,
	BypassGetQuest = function(self)
		local entry = self.app.farm:questForLevel()
		if entry then
			self.app.remotes:startQuest(entry.quest, entry.part)
		end
	end,
	BypassTP = function(self)
		local entry = self.app.farm:questForLevel()
		if entry and entry.mob then
			for _, mob in ipairs(Services.enemies()) do
				if string.find(mob.Name, entry.mob, 1, true) then
					local origin = Services.originOf(mob)
					if origin then
						self.app.movement:teleportTo(origin + Vector3.new(0, 4, 0))
					end
					return
				end
			end
		end
	end,
	AutoAfkJoinBossRaid = function(self)
		self.app.raids:loop()
	end,
	AutoAfkJoinCastleRaid = function(self)
		self.app.remotes:invoke("CommF", "teleport", "Castle on the Sea")
	end,
	AutoAfkJoinEliteHunter = function(self)
		self.app.remotes:invoke("CommF", "EliteHunter")
	end,
	AutoAfkJoinFactoryRaid = function(self)
		self.app.remotes:invoke("CommF", "teleport", "Factory")
	end,
	AutoLoadScriptonLoad = function(self)
		self.app.state:record("loaded hook acknowledged")
	end,
	DisableNotifications = function(self)
		self.app.state.flags.muteNotifications = true
	end,
	RemoveAnimationFast = function(self)
		local character = Services.character()
		if not character then
			return
		end
		local humanoid = Services.humanoid()
		local animator = character:FindFirstChildOfClass("Animator")
		if not animator and humanoid then
			animator = humanoid:FindFirstChildOfClass("Animator")
		end
		if animator then
			local ok, tracks = pcall(function()
				return animator:GetPlayingAnimationTracks()
			end)
			if ok and type(tracks) == "table" then
				for _, track in ipairs(tracks) do
					pcall(function()
						track:Stop(0)
					end)
				end
			end
		end
	end,
	StopHopChestIfChalice = function(self)
		local inventory = self.app.inventory
		local found = inventory.hasItem and inventory:hasItem("Chalice")
		if found then
			self.app.state:set("AutoHopChest", false)
		end
	end,
	BringMonster = function(self)
		self.app.combat:bringMobs()
	end,
	AutoAwaken = function(self)
		return self.app.awakenings:loop()
	end,
	AutoActivateObservationHaki = function(self)
		return self.app.abilities:haki()
	end,
	AutoFarmObservation = function(self)
		local entry = self.app.farm:questForLevel()
		if entry and entry.mob then
			for _, mob in ipairs(Services.enemies()) do
				if string.find(mob.Name, entry.mob, 1, true) then
					self.app.combat:fight(mob)
					return
				end
			end
		end
	end,
	AutoBerrySafe = function(self)
		local berries = self.app.farm:berriesNearby()
		if berries > 0 then
			for _, berry in ipairs((Services.Workspace:FindFirstChild("Berries") or { GetChildren = function() return {} end }):GetChildren()) do
				local origin = Services.originOf(berry) or (berry:IsA("BasePart") and berry.Position)
				if origin and Services.distanceTo(origin) < 500 then
					self.app.movement:tweenTo(origin, 320)
					return
				end
			end
		end
	end,
	AutoFullyPullLever = function(self)
		for _, model in ipairs(Services.Workspace:GetDescendants()) do
			if model:IsA("ProximityPrompt") and string.find(string.lower(model.ActionText or ""), "pull", 1, true) then
				pcall(function()
					fireproximityprompt(model)
				end)
				return
			end
		end
		self.app.remotes:invoke("CommF", "Lever", "Pull")
	end,
	AutoLookMoon = function(self)
		local moon = Services.Lighting:FindFirstChild("Moon") or Services.Workspace:FindFirstChild("Moon")
		local position = moon and (Services.originOf(moon) or (moon:IsA("BasePart") and moon.Position))
		if position then
			self.app.combat:aimAt(position)
		end
	end,
	AutoOpenColorsTask = function(self)
		self.app.remotes:invoke("CommF", "HakiColors", "Open")
		self:record("haki colours opened")
	end,
	FruitCheck = function(self)
		self:checkFruitSpawns()
	end,
	AutoPurpleBelt = function(self)
		self.app.remotes:invoke("CommF", "BuyItem", "Purple Belt")
	end,
	AutoWhiteBelt = function(self)
		self.app.remotes:invoke("CommF", "BuyItem", "White Belt")
	end,
	AutoUpgradeDragonTalon = function(self)
		self.app.remotes:invoke("CommF", "Upgrade", "Dragon Talon")
	end,
	AutoUseRodSkill = function(self)
		local rod = self.app.fishing:equipRod()
		if rod then
			self.app.abilities:press(Enum.KeyCode.Z)
		end
	end,
	Auto_Random_Surprise = function(self)
		self:buyRandomMaterial()
	end,
	AutoRandomSurprise = function(self)
		self:buyRandomMaterial()
	end,
	Random_Auto = function(self)
		self.app.state:set("AutoRandomSurprise", true)
		self:buyRandomMaterial()
		self:record("random surprise armed")
	end,
	GetRainbowHaki = function(self)
		self.app.remotes:invoke("CommF", "HakiColors", "Rainbow")
		self:record("rainbow haki requested")
	end,
	RemoveObservationEffect = function(self)
		pcall(function()
			for _, child in ipairs(Services.Lighting:GetChildren()) do
				if child:IsA("ColorCorrectionEffect") then
					child.Enabled = false
				end
			end
		end)
	end,
	ResetPlayerdestroyboat = function(self)
		local character = Services.character()
		local boat = character and character:FindFirstChild("Boat")
		if boat then
			pcall(function()
				boat:Destroy()
			end)
		end
		self.app.shop:buyBoat()
	end,
	StartObsHop = function(self)
		if self.app.farm:berriesNearby() == 0 then
			self.app.movement:hopServer()
		end
	end,
	StopChest = function(self)
		self.app.state:set("AutoChest", false)
	end,
	StopHopEliteIfChalice = function(self)
		local inventory = self.app.inventory
		if inventory.hasItem and inventory:hasItem("Chalice") then
			self.app.state:set("AutoTaskEliteHunter", false)
		end
	end,
	TweenMGear = function(self)
		local position = self.app.state:get("GearPosition")
		if type(position) == "table" and position.Position then
			self.app.movement:tweenTo(position.Position, 320)
		end
	end,
	Tweenfruit = function(self)
		local fruit = self.app.farm:nearbyFruit(600)
		local origin = fruit and (Services.originOf(fruit) or (fruit:IsA("BasePart") and fruit.Position))
		if origin then
			self.app.movement:tweenTo(origin, 320)
		end
	end,
	DummyTraining = function(self)
		local dummy = Services.Workspace:FindFirstChild("Dummy", true)
		if dummy and Services.isAlive(dummy) then
			self.app.combat:fight(dummy, 60)
		end
	end,
	BuyGear = function(self)
		self.app.remotes:invoke("CommF", "BuyItem", self.app.state:get("SelectGear") or "Gear")
	end,
	BuyLegendSword = function(self)
		for _, name in ipairs(Data.LegendarySwordNames or {}) do
			self.app.remotes:invoke("CommF", "BuyItem", name)
			return
		end
	end,
	BuyTTK = function(self)
		self.app.remotes:invoke("CommF", "BuyItem", "True Triple Katana")
	end,
	ReduceEffects = function(self)
		self.app.state.flags.reduceEffects = true
	end,
}

function Features.new(app)
	local self = setmetatable({}, Features)
	self.app = app
	self.lastStep = {}
	self.unhandled = {}
	self.runs = 0
	return self
end

function Features:checkFruitSpawns()
	local folder = Services.Workspace:FindFirstChild("Fruits") or Services.Workspace:FindFirstChild("_Fruits")
	if not folder then
		return false
	end
	local current = {}
	local fresh = {}
	for _, child in ipairs(folder:GetChildren()) do
		local position = child.Position
		local key = child.Name .. "@" .. tostring(math.floor(position and position.X or 0))
		current[key] = true
		if not (self.seenFruits and self.seenFruits[key]) then
			fresh[#fresh + 1] = child.Name
		end
	end
	self.seenFruits = current
	if #fresh == 0 then
		return false
	end
	Services.notify("fruit spawned: " .. table.concat(fresh, ", "))
	self:record("fruit spawned: " .. table.concat(fresh, ", "))
	return true
end

function Features:buyRandomMaterial()
	local targets = self:materialTargets()
	if #targets == 0 then
		return false
	end
	local choice = targets[math.random(1, #targets)]
	local ok = self.app.remotes:invoke("CommF", "BuyItem", choice)
	self:record("bought random material " .. tostring(choice))
	return ok ~= nil
end

function Features:materialTargets()
	local names = {}
	for _, entry in ipairs(Data.Materials or {}) do
		if type(entry) == "table" then
			names[#names + 1] = entry[1] or entry.Name or entry.Material
		elseif type(entry) == "string" then
			names[#names + 1] = entry
		end
	end
	for _, entry in ipairs(Data.MaterialEnemies or {}) do
		local name = type(entry) == "table" and (entry[1] or entry.Name) or entry
		if name then
			names[#names + 1] = name
		end
	end
	return names
end

function Features:zones()
	local names = {}
	for _, entry in ipairs(Data.ZoneList or {}) do
		names[#names + 1] = type(entry) == "table" and entry[1] or entry
	end
	for name in pairs(Data.PortalLocations or {}) do
		names[#names + 1] = name
	end
	return names
end

function Features:dracoStep()
	local sequence = Data.DracoSequence or {}
	local index = self.dracoIndex or 1
	local step = sequence[index]
	if not step then
		self.dracoIndex = 1
		return false
	end
	if type(step) == "table" and step[1] then
		self.app.remotes:invoke("CommF", step[1], step[2])
	elseif type(step) == "string" then
		self.app.remotes:invoke("CommF", step)
	end
	self.dracoIndex = index + 1
	return true
end

function Features:record(message)
	if self.app and self.app.state then
		self.app.state:record(message)
	end
	return message
end

function Features:tint(color, name)
	local existing = Services.Lighting:FindFirstChild(name)
	if not existing then
		existing = Instance.new("ColorCorrectionEffect")
		existing.Name = name
		existing.Parent = Services.Lighting
	end
	existing.TintColor = color
end

function Features:dodge(names)
	local root = Services.rootPart()
	if not root then
		return
	end
	for _, name in ipairs(names) do
		local model = Services.Workspace:FindFirstChild(name, true)
		if model and Services.isAlive(model) then
			local origin = Services.originOf(model)
			if origin and Services.distanceTo(origin) < 60 then
				self.app.movement:dashTo(root.Position + (root.Position - origin).Unit * 80)
				return
			end
		end
	end
end

function Features:runTarget(key, entry)
	if entry.Island and not self.movedToIsland then
		local position = self.app.farm:islandPosition(entry.Island)
		if position and Services.distanceTo(position) > 150 then
			self.app.movement:tweenTo(position, 360)
			return true
		end
	end
	if entry.Quest then
		local result = self.app.remotes:invoke("CommF", entry.Quest)
		if result ~= nil then
			return true
		end
	end
	if entry.Item then
		local position = entry.Island and self.app.farm:islandPosition(entry.Island)
		if position then
			for _, model in ipairs(Services.Workspace:GetDescendants()) do
				if string.find(model.Name, entry.Item, 1, true) then
					local origin = Services.originOf(model) or (model:IsA("BasePart") and model.Position)
					if origin and Services.distanceTo(origin) < 400 then
						self.app.movement:tweenTo(origin, 320)
						local prompt = model:FindFirstChildWhichIsA("ProximityPrompt", true)
						if prompt then
							pcall(function()
								fireproximityprompt(prompt)
							end)
						end
						return true
					end
				end
			end
		end
	end
	return false
end

function Features:step()
	self.runs = self.runs + 1
	local values = self.app.state.values
	local now = os.clock()
	for key, value in pairs(values) do
		if value == true then
			local handler = SELF_HANDLERS[key]
			local target = TARGETS[key]
			if handler or target then
				local last = self.lastStep[key] or 0
				local interval = (key == "AntiAFK" or key == "AutoCleanMemory") and 30 or 0.6
				if now - last >= interval then
					self.lastStep[key] = now
					local fn = handler and function()
						return handler(self)
					end or function()
						return self:runTarget(key, target)
					end
					local ok = pcall(fn)
					if not ok then
						self.failures = self.failures or {}
						self.failures[key] = (self.failures[key] or 0) + 1
					end
				end
			elseif self:isFeatureKey(key) then
				self.unhandled[key] = true
			end
		end
	end
	return true
end

local HANDLED_ELSEWHERE = {
	AutoAttack = true, AutoAttackGun = true, AutoFarmLevel = true, AutoChest = true,
	AutoFarmBoss = true, AutoSkill = true, AutoHaki = true, AutoStats = true,
	AutoMasterySwords = true, AutoFarmPirateRaid = true, AutoFactoryRaid = true,
	AutoFindMirageIsland = true, AutoTeleportMirage = true, AutoFindKitsuneIsland = true,
	AutoTeleportKitsune = true, AutoCollectPumpkin = true, AutoTrickOrTreat = true,
	AutoSeaBeast = true, AutoGetAnglerQuest = true, AutoSellFish = true,
	AutoRollFruit = true, AutoStoreFruit = true, AutoUnstoreBelowFruit = true,
	AutoBuyMelee = true, AutoBuyChip = true, AutoBuyTrinkets = true,
	AutoBuyEnchancementColor = true, SelectLegendarySword = true, OpenAwakenings = true,
	HopIfNoFruit = true, HopIfNoBerries = true, HopWhenAdmin = true, HopAfterChests = true,
	AutoSetSpawnPoint = true, AutoCompleteSecretQuests = true, AutoBartiloQuest = true,
	AutoTaskEliteHunter = true, AutoQuestBlaze = true, AutoSoulReaper = true,
	AutoCraftScrolls = true, AutoBoatSail = true, BoatProtect = true,
	AutoBuyNewBoatWhendies = true, LogToWebhook = true,
	ESPPlayer = true, ChestESP = true, FruitESP = true, ESPIsland = true,
	ESPMyBoat = true, ESP_Pumpkins = true, ESP_HalloweenBossesPortal = true,
	FastAttack = true, BringMobs = true, Sea1 = true, Sea2 = true, Sea3 = true,
	BuyBlackLeg = true, BuyDeathStep = true, BuyDragonTalon = true, BuyElectricClaw = true,
	BuyElectro = true, BuyFishmanKarate = true, BuyGodhuman = true, BuySanguineArt = true,
	BuySharkmanKarate = true, BuySuperhuman = true,
	ESPChest = true, ESP_Berries = true, ESP_CursedSnowman = true, ESP_RealFruits = true,
	AutoFarm = true, AutoSkills = true, MasteryFarm = true, AutoKillAllBosses = true,
	AutoHopChest = true, ProtectBoat = true, Auto_Fishing = true, QuestDebounce = true,
	Melee = true, Sword = true, Gun = true, Water = true, DemonFruit = true, Defense = true,
}

function Features:isFeatureKey(key)
	if HANDLED_ELSEWHERE[key] then
		return false
	end
	local parameters = {
		Delay = true, Time = true, Radius = true, Distance = true, Speed = true,
		Select = true, Selected = true, Mode = true, Webhook = true, JobID = true,
		Amount = true, Count = true, Level = true, Value = true, Keys = true,
		Pos = true, Y = true, PosY = true, BoatPosY = true, Team = true,
		Interval = true, Cap = true, Slider = true, Pid = true, Url = true,
	}
	for pattern in pairs(parameters) do
		if string.find(key, pattern, 1, true) then
			return false
		end
	end
	if string.find(key, "Disable", 1, true) or string.find(key, "Ignore", 1, true) then
		return false
	end
	return true
end

function Features:implemented()
	local list = {}
	for key in pairs(SELF_HANDLERS) do
		list[#list + 1] = key
	end
	for key in pairs(TARGETS) do
		list[#list + 1] = key
	end
	table.sort(list)
	return list
end

function Features:pending()
	local list = {}
	for key in pairs(self.unhandled) do
		list[#list + 1] = key
	end
	table.sort(list)
	return list
end

function Features:coverage()
	local enabled = self.app.state:enabledCount()
	return string.format("%d handlers, %d pending, %d enabled", #self:implemented(), #self:pending(), enabled)
end

function Features:report()
	local pending = self:pending()
	if #pending == 0 then
		return string.format("features: %d implemented, none pending", #self:implemented())
	end
	return string.format("features: %d implemented, %d pending (%s)", #self:implemented(), #pending, table.concat(pending, ", ", 1, math.min(#pending, 6)))
end

function Features:failureReport()
	local parts = {}
	for key, count in pairs(self.failures or {}) do
		parts[#parts + 1] = string.format("%s x%d", key, count)
	end
	table.sort(parts)
	return #parts == 0 and "no handler failures" or table.concat(parts, ", ")
end

return Features
end

__modules["fishing"] = function()
local Services = __require("services")
local Data = __require("data")

local Fishing = {}
Fishing.__index = Fishing

local SEA_BEASTS = { "Sea Beast", "Terror Shark", "Sea King", "Island Empress" }

function Fishing.new(state, remotes, movement, combat)
	local self = setmetatable({}, Fishing)
	self.state = state
	self.remotes = remotes
	self.movement = movement
	self.combat = combat
	self.rodName = "Fishing Rod"
	self.casting = false
	return self
end

function Fishing:npcFolder()
	local npcs = Services.Workspace:FindFirstChild("NPCs")
	if not npcs then
		return nil
	end
	for _, child in ipairs(npcs:GetChildren()) do
		if string.find(child.Name, "Fishing", 1, true) or string.find(child.Name, "Angler", 1, true) then
			return child
		end
	end
	return nil
end

function Fishing:npcPosition()
	local npc = self:npcFolder()
	if not npc then
		return nil
	end
	return Services.originOf(npc) or (npc:IsA("BasePart") and npc.Position) or nil
end

function Fishing:bestRod()
	local list = Data.RodsList or {}
	local chosen = self.state:get("SelectedRod")
	if type(chosen) == "string" then
		return chosen
	end
	return list[#list] or self.rodName
end

function Fishing:bestBait()
	local list = Data.BaitsList or {}
	local chosen = self.state:get("SelectedBait")
	if type(chosen) == "string" then
		return chosen
	end
	return list[#list]
end

function Fishing:craftBait()
	local bait = self:bestBait()
	if not bait then
		return false
	end
	self.remotes:invoke("CommF", "Craft", bait)
	self.state:record("crafted bait " .. bait)
	return true
end

function Fishing:equipRod()
	local character = Services.character()
	local backpack = Services.LocalPlayer:FindFirstChild("Backpack")
	local rodName = self:bestRod()
	local rod = (character and character:FindFirstChild(rodName))
		or (backpack and backpack:FindFirstChild(rodName))
	if not rod then
		for _, tool in ipairs((backpack and backpack:GetChildren()) or {}) do
			if tool:IsA("Tool") and string.find(tool.Name, "Rod", 1, true) then
				rod = tool
				break
			end
		end
	end
	if not rod then
		return nil
	end
	local humanoid = Services.humanoid()
	if humanoid then
		pcall(function()
			humanoid:EquipTool(rod)
		end)
	end
	return rod
end

function Fishing:waterNearby(radius)
	local root = Services.rootPart()
	if not root then
		return nil
	end
	local limit = radius or 70
	for _, child in ipairs(Services.Workspace:GetChildren()) do
		if child:IsA("BasePart") and (string.find(child.Name, "Water", 1, true) or string.find(child.Name, "Sea", 1, true)) then
			local distance = (child.Position - root.Position).Magnitude
			if distance <= limit then
				return child
			end
		end
	end
	return nil
end

function Fishing:cast()
	if self.casting then
		return false
	end
	self.casting = true
	local rod = self:equipRod()
	if not rod then
		self.casting = false
		return false
	end
	local water = self:waterNearby()
	if water then
		self.movement:tweenTo(water.Position + Vector3.new(0, 12, 0), 240)
	end
	local activated = false
	for _, descendant in ipairs(rod:GetDescendants()) do
		if descendant:IsA("ProximityPrompt") or descendant:IsA("ClickDetector") then
			pcall(function()
				if descendant:IsA("ProximityPrompt") then
					fireproximityprompt(descendant)
				else
					fireclickdetector(descendant)
				end
			end)
			activated = true
			break
		end
	end
	if not activated then
		self.remotes:fire("CommF", "Fishing", "Cast")
	end
	self.state:record("cast the fishing rod")
	self.casting = false
	return true
end

function Fishing:waitForBite(timeout)
	local started = os.clock()
	local limit = timeout or 20
	local character = Services.character()
	while os.clock() - started < limit do
		local tool = character and character:FindFirstChildOfClass("Tool")
		if tool and string.find(tool.Name, "Rod", 1, true) then
			for _, track in ipairs(tool:GetChildren()) do
				if track:IsA("StringValue") and string.find(track.Name, "Bite", 1, true) then
					return true
				end
			end
		end
		if not Services.alive() then
			return false
		end
		task.wait(0.3)
	end
	return false
end

function Fishing:reel()
	local rod = self:equipRod()
	if not rod then
		return false
	end
	local virtualUser = Services.VirtualUser
	return pcall(function()
		virtualUser:CaptureController()
		virtualUser:ClickButton1(Vector2.new(0, 0))
	end)
end

function Fishing:catchLoop()
	if not self.state:enabled("AutoGetAnglerQuest") then
		return false
	end
	self:cast()
	if self:waitForBite() then
		self:reel()
		self.state:increment("fishes")
		return true
	end
	return false
end

function Fishing:sellAll()
	local position = self:npcPosition()
	if position then
		self.movement:tweenTo(position, 280)
		task.wait(0.6)
	end
	self.remotes:invoke("CommF", "FishingNPC", "Sell")
	self.state:record("sold the fishing haul")
	return true
end

function Fishing:seaBeasts()
	local found = {}
	for _, child in ipairs(Services.Workspace:GetChildren()) do
		if child:IsA("Model") and Services.isAlive(child) then
			for _, name in ipairs(SEA_BEASTS) do
				if string.find(child.Name, name, 1, true) then
					found[#found + 1] = child
					break
				end
			end
		end
	end
	return found
end

function Fishing:defendLoop()
	local beasts = self:seaBeasts()
	if #beasts == 0 then
		return false
	end
	local root = Services.rootPart()
	for _, beast in ipairs(beasts) do
		local origin = Services.originOf(beast)
		if origin and Services.distanceTo(origin) < 220 then
			self.combat:fight(beast, 120)
			if root then
				self.state:record("fighting " .. beast.Name)
			end
			return true
		end
	end
	return false
end

return Fishing
end

__modules["funcs"] = function()
local FuncsModule = {}

function FuncsModule.Init(Context)
	Context = Context or {}
	local Settings = Context.Settings or (getgenv and getgenv().Settings) or _G.Settings or {}
	local Module = Context.Module or (getgenv and getgenv().Module) or _G.Module or {}
	local Tween = Context.Tween or (Module and Module.TweenManager)

	local Funcs = {}

	function Funcs:CreateToggle(Section, Label, Key, Default, Options)
		Options = Options or {}
		if Options.global then Settings[Key] = Default end
		Module.FunctionDisplayNames = Module.FunctionDisplayNames or {}
		Module.FunctionDisplayNames[Key] = Label
		local SaveKey = (Options.save ~= false) and Key or nil
		return Section:addToggle(Label, Default, function(Value)
			if Options.global then Settings[Key] = Value end
			Settings[Key] = Value
			if Value then
				if Module.Functions and Module.Functions[Key] and Module.Functions[Key].Start then
					Module.Functions[Key].Start()
				end
				if Module.Loops and Module.Loops[Key] and Module.Loops[Key].Start then
					Module.Loops[Key].Start()
				end
			else
				if Module.Functions and Module.Functions[Key] and Module.Functions[Key].Stop then
					Module.Functions[Key].Stop()
				elseif Module.Functions and Module.Functions[Key] then
					Module.Functions[Key].Running = false
				end
				if Module.Loops and Module.Loops[Key] and Module.Loops[Key].Stop then
					Module.Loops[Key].Stop()
				elseif Module.Loops and Module.Loops[Key] then
					Module.Loops[Key].Running = false
				end
				if Module.ActiveFunction == Key then
					Module.ActiveFunction = nil
				end
				if Options.stop ~= false then
					if Tween and Tween.StopTween then
						Tween:StopTween()
					end
					if not (Settings.AutoSharkAnchor or Settings.AutoFindLeviatan or Settings.AutoSailbacktoTiki or Settings.AutoSail) then
						if Tween and Tween.StopBoatTween then
							Tween:StopBoatTween()
						end
					end
				end
			end
			if type(Options.callback) == "function" then
				Options.callback(Value)
			end
		end, Options.locked, Options.description, SaveKey)
	end

	function Funcs:CreateDropdown(Section, Name, Key, Default, Options, Config, MultiMode)
		Config = Config or {}
		if Config.global then Settings[Key] = Default end
		local SaveKey = (Config.save ~= false) and Key or nil
		return Section:addDropdown(Name, Default, Options, function(Value)
			if Config.global then Settings[Key] = Value end
			Settings[Key] = Value
			if type(Config.callback) == "function" then
				Config.callback(Value)
			end
		end, Config.locked, MultiMode, SaveKey)
	end

	function Funcs:CreateSlider(Section, Label, Key, Min, Max, Default, Options)
		Options = Options or {}
		if Options.global then Settings[Key] = Default end
		local SaveKey = (Options.save ~= false) and Key or nil
		return Section:addSlider(Label, Min, Max, Default, function(Value)
			if Options.global then Settings[Key] = Value end
			Settings[Key] = Value
			if type(Options.callback) == "function" then
				Options.callback(Value)
			end
		end, Options.locked, Options.step, SaveKey)
	end

	function Funcs:CreateTextbox(Section, Label, Key, Options)
		Options = Options or {}
		if Options.global then Settings[Key] = Options.default or "" end
		local SaveKey = (Options.save ~= false) and Key or nil
		return Section:addTextbox(Label, function(Value)
			if Options.global then Settings[Key] = Value end
			Settings[Key] = Value
			if type(Options.callback) == "function" then
				Options.callback(Value)
			end
		end, Options.confirmText, SaveKey)
	end

	return Funcs
end

setmetatable(FuncsModule, {
	__call = function(_, Context)
		return FuncsModule.Init(Context)
	end
})

if getgenv then getgenv().FuncsModule = FuncsModule end
_G.FuncsModule = FuncsModule

return FuncsModule
end

__modules["humanize"] = function()
local Services = __require("services")

local Humanize = {}
Humanize.__index = Humanize

local ADMINS = { "Admin", "Owner", "Moderator", "Mod" }
local BASE_DELAY = 0.09

function Humanize.new(state, movement, remotes)
	local self = setmetatable({}, Humanize)
	self.state = state
	self.movement = movement
	self.remotes = remotes
	self.enabled = true
	self.budget = 12
	self.calls = {}
	self.lastCamera = 0
	return self
end

function Humanize:gaussian()
	local first = math.random()
	local second = math.random()
	local value = math.sqrt(-2 * math.log(first + 1e-9)) * math.cos(2 * math.pi * second)
	return math.clamp(value / 3, -1, 1)
end

function Humanize:delay(base)
	local spread = self:gaussian() * BASE_DELAY
	return math.max(0.02, (base or 0.15) + spread)
end

function Humanize:reaction()
	local value = 0.18 + math.random() * 0.22 + self:gaussian() * 0.05
	return math.max(0.08, value)
end

function Humanize:pause(minimum, maximum)
	local low = minimum or 0.6
	local high = maximum or 2.4
	return low + math.random() * (high - low)
end

function Humanize:canCall(key)
	local now = os.clock()
	local entry = self.calls[key]
	if not entry then
		self.calls[key] = { count = 1, window = now }
		return true
	end
	if now - entry.window > 1 then
		entry.count = 0
		entry.window = now
	end
	if entry.count >= self.budget then
		return false
	end
	entry.count = entry.count + 1
	return true
end

function Humanize:smoothCamera(target)
	if type(target) ~= "table" and typeof(target) ~= "Vector3" then
		return false
	end
	if os.clock() - self.lastCamera < 0.05 then
		return false
	end
	self.lastCamera = os.clock()
	local camera = Services.Workspace.CurrentCamera
	if not camera or not camera.CFrame then
		return false
	end
	local ok = pcall(function()
		local goal = CFrame.new(camera.CFrame.Position, target)
		camera.CFrame = camera.CFrame:Lerp(goal, 0.35)
	end)
	return ok
end

function Humanize:microMove()
	if math.random() > 0.35 then
		return false
	end
	local humanoid = Services.humanoid()
	if not humanoid or not Services.alive() then
		return false
	end
	local position = Services.position()
	local offset = Vector3.new((math.random() - 0.5) * 6, 0, (math.random() - 0.5) * 6)
	humanoid:MoveTo(position + offset)
	return true
end

function Humanize:adminNearby()
	for _, player in ipairs(Services.Players:GetPlayers()) do
		if player ~= Services.LocalPlayer then
			for _, tag in ipairs(ADMINS) do
				if string.find(player.Name, tag, 1, true) or string.find(player.DisplayName, tag, 1, true) then
					return player
				end
			end
		end
	end
	return nil
end

function Humanize:safetyLoop()
	if not self.state:enabled("HopWhenAdmin") then
		return false
	end
	local admin = self:adminNearby()
	if admin then
		self.state:record("admin detected: " .. admin.Name .. ", hopping")
		self.movement:hopServer()
		return true
	end
	return false
end

function Humanize:keepAlive()
	local virtualUser = Services.VirtualUser
	pcall(function()
		virtualUser:CaptureController()
		virtualUser:ClickButton2(Vector2.new(0, 0))
	end)
end

function Humanize:loop()
	if not self.enabled then
		return false
	end
	if math.random() < 0.12 then
		pcall(function()
			self:microMove()
		end)
	end
	if self.state.flags.farming then
		local target = nil
		if self.app and self.app.combat and self.app.combat.target then
			target = Services.originOf(self.app.combat.target)
		end
		if target then
			self:smoothCamera(target)
		end
	end
	return true
end

function Humanize:profile()
	return string.format("budget %d/s, delay %.2fs, reaction %.2fs", self.budget, self:delay(0.15), self:reaction())
end

return Humanize
end

__modules["inventory"] = function()
local Services = __require("services")
local Data = __require("data")

local Inventory = {}
Inventory.__index = Inventory

local RARITY_ORDER = {
	"Common", "Uncommon", "Rare", "Legendary", "Mythical", "Mythical Fruit", "Secret",
}

function Inventory.new(state, remotes, movement, combat)
	local self = setmetatable({}, Inventory)
	self.state = state
	self.remotes = remotes
	self.movement = movement
	self.combat = combat
	self.fruits = {}
	self.lastCheck = 0
	return self
end

function Inventory:backpack()
	return Services.LocalPlayer and Services.LocalPlayer:FindFirstChild("Backpack")
end

function Inventory:tools()
	local list = {}
	local backpack = self:backpack()
	if not backpack then
		return list
	end
	for _, item in ipairs(backpack:GetChildren()) do
		if item:IsA("Tool") then
			list[#list + 1] = item
		end
	end
	return list
end

function Inventory:fruitsInBackpack()
	local list = {}
	for _, tool in ipairs(self:tools()) do
		if string.find(tool.Name, "Fruit", 1, true) or tool:GetAttribute("Fruit") then
			list[#list + 1] = tool
		end
	end
	return list
end

function Inventory:rarityOf(fruitName)
	local data = self.remotes:invoke("CommF", "GetAllItemValues")
	if type(data) ~= "table" then
		return "Common"
	end
	local value = data[fruitName]
	if type(value) ~= "number" then
		return "Common"
	end
	if value >= 1000000 then
		return "Secret"
	elseif value >= 250000 then
		return "Mythical"
	elseif value >= 100000 then
		return "Legendary"
	elseif value >= 25000 then
		return "Rare"
	elseif value >= 5000 then
		return "Uncommon"
	end
	return "Common"
end

function Inventory:storeFruit(fruitTool)
	if not fruitTool then
		return false
	end
	local ok = self.remotes:invoke("CommF", "StoreFruit", fruitTool.Name)
	if ok then
		self.state:record("stored fruit " .. fruitTool.Name)
	end
	return ok ~= nil
end

function Inventory:unstoreBelow(threshold)
	local data = self.remotes:invoke("CommF", "GetAllItemValues")
	if type(data) ~= "table" then
		return false
	end
	for _, fruit in ipairs(self:fruitsInBackpack()) do
		local value = data[fruit.Name] or 0
		if value < threshold then
			return self:storeFruit(fruit)
		end
	end
	return false
end

function Inventory:rollFruit()
	local ok = self.remotes:invoke("CommF", "RollFruit")
	if ok then
		self.state:increment("rolls")
		self.state:record("rolled a fruit")
	end
	return ok ~= nil
end

function Inventory:fruitLoop()
	if os.clock() - self.lastCheck < 2 then
		return false
	end
	self.lastCheck = os.clock()
	if self.state:enabled("AutoRollFruit") then
		return self:rollFruit()
	end
	if self.state:enabled("AutoStoreFruit") then
		local fruits = self:fruitsInBackpack()
		if #fruits > 0 then
			return self:storeFruit(fruits[1])
		end
	end
	if self.state:enabled("AutoUnstoreBelowFruit") then
		return self:unstoreBelow(100000)
	end
	return false
end

function Inventory:statPoints()
	local data = Services.LocalPlayer and Services.LocalPlayer:FindFirstChild("Data")
	local points = data and data:FindFirstChild("Points")
	return points and points.Value or 0
end

function Inventory:spendStat(stat, amount)
	if self:statPoints() <= 0 then
		return false
	end
	local ok = self.remotes:invoke("CommF", "SpendPoint", stat, amount or 1)
	if ok then
		self.state:increment("statPoints", amount or 1)
	end
	return ok ~= nil
end

function Inventory:statsLoop()
	if not self.state:enabled("AutoStats") then
		return false
	end
	local order = self.state.config.statOrder
	local target = self.state:get("StatTarget") or order[1]
	local amount = 1
	local cap = self.state:get("PointsSlider") or 100
	while self:statPoints() > 0 and amount <= cap do
		if not self:spendStat(target, amount) then
			break
		end
		amount = amount + 1
	end
	return true
end

function Inventory:swordTargets()
	local names = {}
	for _, name in ipairs(Data.LegendarySwordNames or {}) do
		names[#names + 1] = name
	end
	for _, name in ipairs(Data.SwordList or {}) do
		names[#names + 1] = name
	end
	if #names == 0 then
		for name in pairs(Data.SwordData or {}) do
			names[#names + 1] = name
		end
	end
	return names
end

function Inventory:equipSwordForMastery()
	for _, name in ipairs(self:swordTargets()) do
		local tool = self.combat:equip(name)
		if tool then
			return tool
		end
	end
	return self.combat:equipBestSword()
end

function Inventory:masteryLoop()
	if not self.state:enabled("AutoMasterySwords") then
		return false
	end
	local target = self.combat:nearestTarget(120)
	if not target then
		return false
	end
	local tool = self:equipSwordForMastery() or self.combat:equipBestMelee()
	if not tool then
		return false
	end
	self.combat:fight(target, 40)
	return true
end

function Inventory:report()
	local counts = {}
	for _, fruit in ipairs(self:fruitsInBackpack()) do
		local rarity = self:rarityOf(fruit.Name)
		counts[rarity] = (counts[rarity] or 0) + 1
	end
	local parts = {}
	for _, rarity in ipairs(RARITY_ORDER) do
		if counts[rarity] then
			parts[#parts + 1] = string.format("%s=%d", rarity, counts[rarity])
		end
	end
	if #parts == 0 then
		return "inventory: no fruits"
	end
	return "inventory: " .. table.concat(parts, " ")
end

return Inventory
end

__modules["islands"] = function()
local Services = __require("services")

local Islands = {}
Islands.__index = Islands

local MIRAGE_MODEL = "MysticIsland"
local MIRAGE_ALIASES = { "Mirage Island", "MirageIsland", "MysticIsland" }
local KITSUNE_ALIASES = { "Kitsune Island", "Kitsune-Kitsune", "KitsuneIsland" }
local RARE_ISLANDS = {
	{ Name = "Prehistoric Island", Aliases = { "Prehistoric Island", "PrehistoricIsland" }, Setting = "AutoFindPrehistoricIsland" },
	{ Name = "Indra Island", Aliases = { "IndraIsland", "Indra Island" }, Setting = "AutoFindPrehistoricIsland" },
}

function Islands.new(state, remotes, movement, esp)
	local self = setmetatable({}, Islands)
	self.state = state
	self.remotes = remotes
	self.movement = movement
	self.esp = esp
	self.found = {}
	self.lastScan = 0
	self.lastPing = 0
	self.scan = { mirage = false, kitsune = false, rare = nil }
	return self
end

function Islands:holders()
	local holders = { Services.Workspace }
	local map = Services.Workspace:FindFirstChild("Map")
	if map then
		table.insert(holders, map)
		local active = map:FindFirstChild("ActiveIslands")
		if active then
			table.insert(holders, active)
		end
	end
	for _, name in ipairs({ "ActiveIslands", "IslandChunks" }) do
		local folder = Services.Workspace:FindFirstChild(name)
		if folder then
			table.insert(holders, folder)
		end
	end
	return holders
end

function Islands:search(aliases)
	for _, holder in ipairs(self:holders()) do
		if holder then
			for _, alias in ipairs(aliases) do
				local match = holder:FindFirstChild(alias)
				if match then
					return match
				end
			end
			for _, child in ipairs(holder:GetChildren()) do
				for _, alias in ipairs(aliases) do
					if string.find(child.Name, alias, 1, true) then
						return child
					end
				end
			end
		end
	end
	return nil
end

function Islands:originOf(instance)
	return Services.originOf(instance) or (instance:IsA("BasePart") and instance.Position) or nil
end

function Islands:scanOnce()
	self.scan.mirage = self:search(MIRAGE_ALIASES) or self:search({ MIRAGE_MODEL })
	self.scan.kitsune = self:search(KITSUNE_ALIASES)
	self.scan.rare = nil
	for _, entry in ipairs(RARE_ISLANDS) do
		local found = self:search(entry.Aliases)
		if found then
			self.scan.rare = { entry = entry, instance = found }
			break
		end
	end
	self.lastScan = os.clock()
	return self.scan
end

function Islands:ping(kind, position)
	if os.clock() - self.lastPing < 20 then
		return false
	end
	self.lastPing = os.clock()
	local message = string.format("%s spawned at %s", kind, tostring(position))
	self.state:record(message)
	Services.notify(kind .. " spawned", 8)
	if self.state:enabled("LogToWebhook") then
		self.state:enqueueWebhook(message)
	end
	return true
end

function Islands:travel(instance)
	local origin = self:originOf(instance)
	if not origin then
		return false
	end
	if Services.distanceTo(origin) > 500 then
		return self.movement:tweenTo(origin, 340)
	end
	self.movement:dashTo(origin)
	return true
end

function Islands:mirageLoop()
	if not self.state:enabled("AutoFindMirageIsland") then
		return false
	end
	local mirage = self.scan.mirage or self:scanOnce().mirage
	if not mirage then
		if self.state:enabled("AutoTeleportMirage") and self.state:enabled("HopIfNoFruit") then
			self.movement:hopServer()
		end
		return false
	end
	self.found.mirage = os.clock()
	if self.state:enabled("AutoTeleportMirage") then
		self:ping("Mirage Island", self:originOf(mirage))
		return self:travel(mirage)
	end
	self:ping("Mirage Island", self:originOf(mirage))
	return true
end

function Islands:kitsuneLoop()
	if not self.state:enabled("AutoFindKitsuneIsland") then
		return false
	end
	local kitsune = self.scan.kitsune or self:scanOnce().kitsune
	if not kitsune then
		return false
	end
	self.found.kitsune = os.clock()
	self:ping("Kitsune Island", self:originOf(kitsune))
	if self.state:enabled("AutoTeleportKitsune") then
		return self:travel(kitsune)
	end
	return true
end

function Islands:rareLoop()
	local rare = self.scan.rare or self:scanOnce().rare
	if not rare then
		return false
	end
	self:ping(rare.entry.Name, self:originOf(rare.instance))
	return self:travel(rare.instance)
end

function Islands:hopFor(kind)
	local started = os.clock()
	while os.clock() - started < 30 do
		local scan = self:scanOnce()
		local target = kind == "mirage" and scan.mirage or scan.kitsune
		if target then
			return target
		end
		if not self.movement:hopServer() then
			break
		end
		task.wait(6)
	end
	return nil
end

function Islands:loop()
	if os.clock() - self.lastScan > 3 then
		self:scanOnce()
	end
	if self:mirageLoop() then
		return true
	end
	if self:kitsuneLoop() then
		return true
	end
	return self:rareLoop()
end

function Islands:report()
	local parts = {}
	for _, kind in ipairs({ "mirage", "kitsune" }) do
		local seen = self.found[kind]
		parts[#parts + 1] = string.format("%s:%s", kind, seen and string.format("%ds ago", math.floor(os.clock() - seen)) or "not seen")
	end
	if self.scan.rare then
		parts[#parts + 1] = "rare:" .. self.scan.rare.entry.Name
	end
	return table.concat(parts, " ")
end

return Islands
end

__modules["library"] = function()
local Services = __require("services")

local Library = {}
Library.__index = Library

local THEME = {
	background = Color3.fromRGB(16, 17, 20),
	panel = Color3.fromRGB(24, 25, 30),
	row = Color3.fromRGB(31, 33, 39),
	accent = Color3.fromRGB(126, 96, 255),
	text = Color3.fromRGB(232, 233, 240),
	muted = Color3.fromRGB(150, 152, 165),
	off = Color3.fromRGB(58, 60, 70),
	good = Color3.fromRGB(96, 218, 152),
}

local function corner(parent, radius)
	local value = Instance.new("UICorner")
	value.CornerRadius = UDim.new(0, radius or 6)
	value.Parent = parent
	return value
end

local function stroke(parent, color)
	local value = Instance.new("UIStroke")
	value.Color = color or Color3.fromRGB(48, 48, 58)
	value.Thickness = 1
	value.Parent = parent
	return value
end

local function label(parent, text, size, color, height)
	local value = Instance.new("TextLabel")
	value.BackgroundTransparency = 1
	value.Font = Enum.Font.GothamMedium
	value.TextSize = size or 13
	value.TextColor3 = color or THEME.text
	value.TextXAlignment = Enum.TextXAlignment.Left
	value.TextWrapped = true
	value.Text = text
	value.Size = UDim2.new(1, 0, 0, height or 18)
	value.Parent = parent
	return value
end

local function material(parent)
	local value = Instance.new("Frame")
	value.BackgroundColor3 = THEME.row
	value.BorderSizePixel = 0
	value.Size = UDim2.new(1, 0, 0, 32)
	value.Parent = parent
	corner(value, 6)
	return value
end

local Element = {}
Element.__index = Element

function Element:setVisible(state)
	if self.frame then
		self.frame.Visible = state
	end
	return self
end

function Element:destroy()
	if self.frame then
		self.frame:Destroy()
	end
end

local Label = setmetatable({}, { __index = Element })
Label.__index = Label

function Label:RefreshDesc(text)
	if self.value then
		self.value.Text = tostring(text)
	end
	return self
end

function Label:Refresh(text)
	return self:RefreshDesc(text)
end

local storage = {}

local function save(key, value)
	if key and writefile then
		storage[key] = value
		pcall(function()
			writefile("QuantumOnyx_" .. key .. ".json", Services.HttpService:JSONEncode({ value = value }))
		end)
	end
end

local Toggle = setmetatable({}, { __index = Element })
Toggle.__index = Toggle

function Toggle:set(value)
	self.value = value and true or false
	self.pill.BackgroundColor3 = self.value and THEME.accent or THEME.off
	self.knob.Position = self.value and UDim2.new(1, -16, 0, 2) or UDim2.new(0, 2, 0, 2)
	save(self.saveKey, self.value)
	return self
end

function Toggle:get()
	return self.value
end

local Slider = setmetatable({}, { __index = Element })
Slider.__index = Slider

function Slider:set(value)
	local step = self.step or 1
	local clamped = math.clamp(value, self.min, self.max)
	clamped = math.floor(clamped / step + 0.5) * step
	self.value = clamped
	local ratio = (clamped - self.min) / (self.max - self.min)
	self.fill.Size = UDim2.new(ratio, 0, 1, 0)
	self.readout.Text = tostring(clamped)
	save(self.saveKey, clamped)
	if self.callback then
		pcall(self.callback, clamped)
	end
	return self
end

function Slider:get()
	return self.value
end

local Dropdown = setmetatable({}, { __index = Element })
Dropdown.__index = Dropdown

function Dropdown:set(value)
	self.value = value
	if self.readout then
		self.readout.Text = tostring(value)
	end
	save(self.saveKey, value)
	if self.callback then
		pcall(self.callback, value)
	end
	return self
end

function Dropdown:get()
	return self.value
end

local Textbox = setmetatable({}, { __index = Element })
Textbox.__index = Textbox

function Textbox:get()
	return self.box.Text
end

local Menu = {}
Menu.__index = Menu

function Menu:addLabel(text, value)
	local frame = material(self.container)
	frame.Size = UDim2.new(1, 0, 0, 40)
	local title = label(frame, text, 12, THEME.muted, 16)
	title.Position = UDim2.new(0, 10, 0, 4)
	local body = label(frame, tostring(value or ""), 12, THEME.text, 18)
	body.Position = UDim2.new(0, 10, 0, 20)
	local element = setmetatable({ frame = frame, value = body }, Label)
	table.insert(self.elements, element)
	return element
end

function Menu:addButton(text, callback)
	local frame = Instance.new("TextButton")
	frame.BackgroundColor3 = THEME.row
	frame.BorderSizePixel = 0
	frame.AutoButtonColor = true
	frame.Text = text
	frame.Font = Enum.Font.GothamMedium
	frame.TextSize = 13
	frame.TextColor3 = THEME.text
	frame.Size = UDim2.new(1, 0, 0, 30)
	frame.Parent = self.container
	corner(frame, 6)
	frame.MouseButton1Click:Connect(function()
		local ok = pcall(callback)
		if not ok then
			Services.notify("action failed: " .. tostring(text))
		end
	end)
	local element = setmetatable({ frame = frame }, Element)
	table.insert(self.elements, element)
	return element
end

function Menu:addButtonGrid(text, grid)
	local holder = Instance.new("Frame")
	holder.BackgroundColor3 = THEME.row
	holder.BorderSizePixel = 0
	holder.Size = UDim2.new(1, 0, 0, 34)
	holder.Parent = self.container
	corner(holder, 6)
	local title = label(holder, text, 12, THEME.muted, 16)
	title.Position = UDim2.new(0, 10, 0, 4)
	local count = 0
	for name, callback in pairs(grid or {}) do
		count = count + 1
		local button = Instance.new("TextButton")
		button.BackgroundColor3 = THEME.off
		button.BorderSizePixel = 0
		button.Text = tostring(name)
		button.Font = Enum.Font.GothamMedium
		button.TextSize = 12
		button.TextColor3 = THEME.text
		button.Size = UDim2.new(0, 90, 0, 22)
		button.Position = UDim2.new(0, 10 + (count - 1) * 96, 0, 22)
		button.Parent = holder
		corner(button, 5)
		if type(callback) == "function" then
			button.MouseButton1Click:Connect(function()
				pcall(callback)
			end)
		end
	end
	local element = setmetatable({ frame = holder }, Element)
	table.insert(self.elements, element)
	return element
end

function Menu:addToggle(text, default, callback, locked, description, saveKey)
	local frame = Instance.new("TextButton")
	frame.BackgroundColor3 = locked and Color3.fromRGB(28, 28, 34) or THEME.row
	frame.BorderSizePixel = 0
	frame.AutoButtonColor = false
	frame.Text = ""
	frame.Size = UDim2.new(1, 0, 0, 30)
	frame.Parent = self.container
	corner(frame, 6)

	local title = label(frame, text, 13, locked and THEME.muted or THEME.text, 18)
	title.Position = UDim2.new(0, 10, 0, 6)
	title.Size = UDim2.new(1, -70, 0, 18)

	local pill = Instance.new("Frame")
	pill.BackgroundColor3 = default and THEME.accent or THEME.off
	pill.BorderSizePixel = 0
	pill.Size = UDim2.new(0, 38, 0, 18)
	pill.Position = UDim2.new(1, -48, 0, 6)
	pill.Parent = frame
	corner(pill, 9)

	local knob = Instance.new("Frame")
	knob.BackgroundColor3 = Color3.new(1, 1, 1)
	knob.BorderSizePixel = 0
	knob.Size = UDim2.new(0, 14, 0, 14)
	knob.Position = default and UDim2.new(1, -16, 0, 2) or UDim2.new(0, 2, 0, 2)
	knob.Parent = pill
	corner(knob, 7)

	local element = setmetatable({
		frame = frame,
		pill = pill,
		knob = knob,
		value = default and true or false,
		callback = callback,
		saveKey = saveKey,
		locked = locked,
	}, Toggle)

	frame.MouseButton1Click:Connect(function()
		if element.locked then
			return
		end
		local value = not element.value
		element:set(value)
		if element.callback then
			pcall(element.callback, value)
		end
	end)

	if description then
		title.Text = text
	end
	table.insert(self.elements, element)
	return element
end

function Menu:addSlider(text, minimum, maximum, default, callback, locked, step, saveKey)
	local frame = material(self.container)
	frame.Size = UDim2.new(1, 0, 0, 46)

	local title = label(frame, text, 12, THEME.muted, 16)
	title.Position = UDim2.new(0, 10, 0, 4)

	local readout = label(frame, tostring(default), 12, THEME.text, 16)
	readout.Position = UDim2.new(1, -60, 0, 4)
	readout.Size = UDim2.new(0, 50, 0, 16)
	readout.TextXAlignment = Enum.TextXAlignment.Right

	local track = Instance.new("Frame")
	track.BackgroundColor3 = THEME.off
	track.BorderSizePixel = 0
	track.Size = UDim2.new(1, -20, 0, 4)
	track.Position = UDim2.new(0, 10, 0, 32)
	track.Parent = frame
	corner(track, 2)

	local fill = Instance.new("Frame")
	fill.BackgroundColor3 = THEME.accent
	fill.BorderSizePixel = 0
	fill.Size = UDim2.new(math.clamp((default - minimum) / (maximum - minimum), 0, 1), 0, 1, 0)
	fill.Parent = track
	corner(fill, 2)

	local element = setmetatable({
		frame = frame,
		fill = fill,
		readout = readout,
		min = minimum,
		max = maximum,
		step = step,
		value = default,
		callback = callback,
		saveKey = saveKey,
		locked = locked,
	}, Slider)

	local dragging = false
	local function apply(input)
		if element.locked then
			return
		end
		local ratio = math.clamp((input.Position.X - track.AbsolutePosition.X) / track.AbsoluteSize.X, 0, 1)
		element:set(minimum + (maximum - minimum) * ratio)
	end

	track.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			dragging = true
			apply(input)
		end
	end)
	track.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			dragging = false
		end
	end)
	Services.RunService.InputChanged:Connect(function(input)
		if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
			apply(input)
		end
	end)

	table.insert(self.elements, element)
	return element
end

function Menu:addDropdown(text, default, options, callback, locked, multi, saveKey)
	local frame = material(self.container)
	frame.Size = UDim2.new(1, 0, 0, 48)

	local title = label(frame, text, 12, THEME.muted, 16)
	title.Position = UDim2.new(0, 10, 0, 4)

	local readout = Instance.new("TextButton")
	readout.BackgroundColor3 = THEME.off
	readout.BorderSizePixel = 0
	readout.Text = tostring(default)
	readout.Font = Enum.Font.GothamMedium
	readout.TextSize = 12
	readout.TextColor3 = THEME.text
	readout.Size = UDim2.new(1, -20, 0, 22)
	readout.Position = UDim2.new(0, 10, 0, 20)
	readout.Parent = frame
	corner(readout, 5)

	local element = setmetatable({
		frame = frame,
		readout = readout,
		value = default,
		callback = callback,
		saveKey = saveKey,
		locked = locked,
		options = options,
	}, Dropdown)

	local index = 1
	readout.MouseButton1Click:Connect(function()
		if element.locked or type(options) ~= "table" or #options == 0 then
			return
		end
		index = (index % #options) + 1
		element:set(options[index])
	end)

	table.insert(self.elements, element)
	return element
end

function Menu:addTextbox(text, callback, confirmText, saveKey)
	local frame = material(self.container)
	frame.Size = UDim2.new(1, 0, 0, 48)

	local title = label(frame, text, 12, THEME.muted, 16)
	title.Position = UDim2.new(0, 10, 0, 4)

	local box = Instance.new("TextBox")
	box.BackgroundColor3 = THEME.off
	box.BorderSizePixel = 0
	box.ClearTextOnFocus = false
	box.PlaceholderText = confirmText or text
	box.Font = Enum.Font.GothamMedium
	box.TextSize = 12
	box.TextColor3 = THEME.text
	box.Text = ""
	box.Size = UDim2.new(1, -20, 0, 22)
	box.Position = UDim2.new(0, 10, 0, 20)
	box.Parent = frame
	corner(box, 5)

	box.FocusLost:Connect(function()
		if callback then
			pcall(callback, box.Text)
		end
		if saveKey then
			save(saveKey, box.Text)
		end
	end)

	local element = setmetatable({ frame = frame, box = box, saveKey = saveKey }, Textbox)
	table.insert(self.elements, element)
	return element
end

local Section = {}
Section.__index = Section

function Section:addMenu(name)
	local holder = Instance.new("Frame")
	holder.BackgroundColor3 = THEME.panel
	holder.BorderSizePixel = 0
	holder.Size = UDim2.new(1, 0, 0, 34)
	holder.AutomaticSize = Enum.AutomaticSize.Y
	holder.Parent = self.container
	corner(holder, 8)
	stroke(holder)

	local header = Instance.new("TextButton")
	header.BackgroundColor3 = Color3.fromRGB(34, 36, 44)
	header.BorderSizePixel = 0
	header.Text = "  " .. name
	header.Font = Enum.Font.GothamBold
	header.TextSize = 13
	header.TextColor3 = THEME.text
	header.TextXAlignment = Enum.TextXAlignment.Left
	header.Size = UDim2.new(1, 0, 0, 30)
	header.Parent = holder
	corner(header, 8)

	local body = Instance.new("Frame")
	body.BackgroundTransparency = 1
	body.Size = UDim2.new(1, -16, 0, 0)
	body.Position = UDim2.new(0, 8, 0, 36)
	body.AutomaticSize = Enum.AutomaticSize.Y
	body.Parent = holder

	local layout = Instance.new("UIListLayout")
	layout.Padding = UDim.new(0, 6)
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.Parent = body

	local padding = Instance.new("UIPadding")
	padding.PaddingBottom = UDim.new(0, 8)
	padding.Parent = body

	local menu = setmetatable({ container = body, elements = {} }, Menu)

	header.MouseButton1Click:Connect(function()
		body.Visible = not body.Visible
	end)

	table.insert(self.menus, menu)
	return menu
end

function Section:addLabel(text, value)
	return self:addMenu("Info"):addLabel(text, value)
end

function Section:addButton(text, callback)
	return self:addMenu("Action"):addButton(text, callback)
end

local Tab = {}
Tab.__index = Tab

function Tab:addSection()
	local holder = Instance.new("ScrollingFrame")
	holder.BackgroundColor3 = THEME.background
	holder.BorderSizePixel = 0
	holder.Size = UDim2.new(0, 0, 1, 0)
	holder.AutomaticCanvasSize = Enum.AutomaticSize.Y
	holder.CanvasSize = UDim2.new(0, 0, 0, 0)
	holder.ScrollBarThickness = 3
	holder.Parent = self.page

	local layout = Instance.new("UIListLayout")
	layout.Padding = UDim.new(0, 8)
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.Parent = holder

	local padding = Instance.new("UIPadding")
	padding.PaddingTop = UDim.new(0, 8)
	padding.PaddingLeft = UDim.new(0, 8)
	padding.PaddingRight = UDim.new(0, 8)
	padding.Parent = holder

	local count = #self.sections + 1
	self.sections[count] = holder
	if count > 1 then
		for index, section in ipairs(self.sections) do
			section.Size = UDim2.new(0.5, -4, 1, 0)
			section.Position = UDim2.new((index - 1) * 0.5, (index == 1 and 0 or 4), 0, 0)
		end
	else
		holder.Size = UDim2.new(1, 0, 1, 0)
	end

	local section = setmetatable({ container = holder, menus = {} }, Section)
	return section
end

function Library.new(title, version)
	local self = setmetatable({}, Library)
	self.tabs = {}
	self.buttons = {}

	local playerGui = Services.LocalPlayer:WaitForChild("PlayerGui", 10)
	local gui = Instance.new("ScreenGui")
	gui.Name = "QuantumOnyxLibrary"
	gui.ResetOnSpawn = false
	gui.IgnoreGuiInset = true
	gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	gui.Parent = playerGui
	self.gui = gui

	local window = Instance.new("Frame")
	window.BackgroundColor3 = THEME.background
	window.BorderSizePixel = 0
	window.Size = UDim2.new(0, 720, 0, 460)
	window.Position = UDim2.new(0, 60, 0, 70)
	window.Parent = gui
	corner(window, 10)
	stroke(window, Color3.fromRGB(56, 50, 78))
	self.window = window

	local header = Instance.new("Frame")
	header.BackgroundColor3 = THEME.panel
	header.BorderSizePixel = 0
	header.Size = UDim2.new(1, 0, 0, 36)
	header.Parent = window
	corner(header, 10)

	local name = label(header, title .. "  " .. version, 14, THEME.text, 20)
	name.Position = UDim2.new(0, 12, 0, 8)
	name.Size = UDim2.new(1, -80, 0, 20)

	local close = Instance.new("TextButton")
	close.BackgroundColor3 = Color3.fromRGB(72, 36, 42)
	close.BorderSizePixel = 0
	close.Text = "x"
	close.Font = Enum.Font.GothamBold
	close.TextSize = 13
	close.TextColor3 = THEME.text
	close.Size = UDim2.new(0, 22, 0, 22)
	close.Position = UDim2.new(1, -30, 0, 7)
	close.Parent = header
	corner(close, 5)
	close.MouseButton1Click:Connect(function()
		gui.Enabled = false
	end)

	local minimize = Instance.new("TextButton")
	minimize.BackgroundColor3 = Color3.fromRGB(46, 46, 56)
	minimize.BorderSizePixel = 0
	minimize.Text = "-"
	minimize.Font = Enum.Font.GothamBold
	minimize.TextSize = 13
	minimize.TextColor3 = THEME.text
	minimize.Size = UDim2.new(0, 22, 0, 22)
	minimize.Position = UDim2.new(1, -56, 0, 7)
	minimize.Parent = header
	corner(minimize, 5)
	minimize.MouseButton1Click:Connect(function()
		self.body.Visible = not self.body.Visible
		window.Size = self.body.Visible and UDim2.new(0, 720, 0, 460) or UDim2.new(0, 720, 0, 36)
	end)

	local bar = Instance.new("Frame")
	bar.BackgroundTransparency = 1
	bar.Size = UDim2.new(1, -16, 0, 26)
	bar.Position = UDim2.new(0, 8, 0, 42)
	bar.Parent = window
	local barLayout = Instance.new("UIListLayout")
	barLayout.FillDirection = Enum.FillDirection.Horizontal
	barLayout.Padding = UDim.new(0, 5)
	barLayout.Parent = bar
	self.tabBar = bar

	self.body = Instance.new("Frame")
	self.body.BackgroundTransparency = 1
	self.body.Size = UDim2.new(1, -16, 1, -78)
	self.body.Position = UDim2.new(0, 8, 0, 72)
	self.body.Parent = window

	local dragging, start, origin = false, nil, nil
	header.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			dragging = true
			start = input.Position
			origin = window.Position
		end
	end)
	Services.RunService.InputChanged:Connect(function(input)
		if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
			local delta = input.Position - start
			window.Position = UDim2.new(origin.X.Scale, origin.X.Offset + delta.X, origin.Y.Scale, origin.Y.Offset + delta.Y)
		end
	end)
	header.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			dragging = false
		end
	end)

	return self
end

function Library:addTab(name)
	local button = Instance.new("TextButton")
	button.BackgroundColor3 = THEME.panel
	button.BorderSizePixel = 0
	button.Font = Enum.Font.GothamMedium
	button.TextSize = 13
	button.TextColor3 = THEME.muted
	button.Text = name
	button.Size = UDim2.new(0, 78, 0, 26)
	button.Parent = self.tabBar
	corner(button, 5)

	local page = Instance.new("Frame")
	page.BackgroundTransparency = 1
	page.Size = UDim2.new(1, 0, 1, 0)
	page.Visible = false
	page.Parent = self.body

	local tab = setmetatable({ button = button, page = page, sections = {} }, Tab)
	self.tabs[name] = tab

	button.MouseButton1Click:Connect(function()
		self:selectTab(name)
	end)

	if #self.buttons == 0 then
		self:selectTab(name)
	end

	table.insert(self.buttons, button)
	return tab
end

function Library:selectTab(name)
	for tabName, tab in pairs(self.tabs) do
		local active = tabName == name
		tab.page.Visible = active
		tab.button.TextColor3 = active and THEME.text or THEME.muted
		tab.button.BackgroundColor3 = active and THEME.accent or THEME.panel
	end
	self.active = name
end

function Library:destroy()
	if self.gui then
		self.gui:Destroy()
	end
end

return Library
end

__modules["module"] = function()
local Services = __require("services")

local Module = {}

Module.Functions = {}
Module.Loops = {}
Module.FunctionDisplayNames = {}
Module.ActiveFunction = nil
Module.TweenManager = nil
Module._TravelToggle = nil
Module._ServerInfo = nil
Module._FindPrehistoricIsland = nil
Module._FindLeviathan = nil
Module._BlueMoonState = nil
Module._AutoTrialDracoToggle = nil
Module._AutoRaidToggle = nil
Module._ActiveIslands = nil

local app = nil

function Module.bind(instance)
	app = instance
	return Module
end

function Module.register(key, start, stop)
	Module.Functions[key] = { Start = start, Stop = stop, Running = false }
	return Module.Functions[key]
end

function Module.registerLoop(key, start, stop)
	Module.Loops[key] = { Start = start, Stop = stop, Running = false }
	return Module.Loops[key]
end

function Module.IsMultiFunction(key)
	local entry = Module.Functions[key]
	return entry ~= nil and entry.Multi == true
end

function Module.GetEnabledFunctionNames()
	local names = {}
	if not app then
		return names
	end
	for key, value in pairs(app.state.values) do
		if value == true then
			local display = Module.FunctionDisplayNames[key]
			table.insert(names, display or key)
		end
	end
	table.sort(names)
	return names
end

function Module.IsRunning(key)
	local entry = Module.Functions[key] or Module.Loops[key]
	if entry then
		return entry.Running == true
	end
	if app then
		return app.state:enabled(key)
	end
	return false
end

function Module.Set(key, value)
	if app then
		app.state:set(key, value)
	end
	local entry = Module.Functions[key] or Module.Loops[key]
	if entry then
		if value and entry.Start then
			pcall(entry.Start)
			entry.Running = true
		elseif not value and entry.Stop then
			pcall(entry.Stop)
			entry.Running = false
		end
	end
	return value
end

function Module.Get(key)
	if app then
		return app.state:get(key)
	end
	return nil
end

function Module.Toggle(key)
	return Module.Set(key, not Module.Get(key))
end

function Module.PlayerStatus()
	if not app then
		return "not loaded"
	end
	return string.format(
		"level %d | beli %d | health %d",
		Services.level(),
		Services.beli(),
		math.floor((Services.humanoid() and Services.humanoid().Health) or 0)
	)
end

function Module.ServerInfo()
	local players = Services.Players:GetPlayers()
	local count = 0
	for _ = 1, #players do
		count = count + 1
	end
	local ping = 0
	pcall(function()
		ping = math.floor(game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue())
	end)
	return string.format("job %s | players %d | ping %d", tostring(game.JobId), count, ping)
end

function Module.EnabledCount()
	return #Module.GetEnabledFunctionNames()
end

return Module
end

__modules["movement"] = function()
local Services = __require("services")

local Movement = {}
Movement.__index = Movement

function Movement.new(state, remotes)
	local self = setmetatable({}, Movement)
	self.state = state
	self.remotes = remotes
	self.tween = nil
	return self
end

function Movement:isNear(position, radius)
	return Services.distanceTo(position) <= (radius or 4)
end

function Movement:stop()
	local humanoid = Services.humanoid()
	if humanoid then
		humanoid:MoveTo(Services.position())
	end
	self:cancelTween()
end

function Movement:cancelTween()
	if self.tween then
		pcall(function()
			self.tween:Cancel()
		end)
		self.tween = nil
	end
end

function Movement:walkTo(position, timeout)
	local humanoid = Services.humanoid()
	if not humanoid or not position then
		return false
	end
	self:cancelTween()
	humanoid:MoveTo(position)
	local started = os.clock()
	local limit = timeout or 8
	while os.clock() - started < limit do
		if not Services.alive() then
			return false
		end
		if self:isNear(position, 6) then
			humanoid:MoveTo(position)
			return true
		end
		task.wait(0.15)
	end
	return false
end

function Movement:tweenTo(position, speed)
	local root = Services.rootPart()
	if not root or not position then
		return false
	end
	self:cancelTween()
	local distance = (root.Position - position).Magnitude
	local duration = math.clamp(distance / (speed or 260), 0.12, 3)
	local goal = CFrame.new(position)
	self.tween = Services.TweenService:Create(root, TweenInfo.new(duration, Enum.EasingStyle.Linear), { CFrame = goal })
	self.tween:Play()
	self.tween.Completed:Wait()
	self.tween = nil
	return true
end

function Movement:dashTo(position, speed)
	local root = Services.rootPart()
	local humanoid = Services.humanoid()
	if not root or not humanoid or not position then
		return false
	end
	self:cancelTween()
	local direction = (position - root.Position)
	if direction.Magnitude < 1 then
		return true
	end
	direction = direction.Unit
	humanoid:ChangeState(Enum.HumanoidStateType.Physics)
	local started = os.clock()
	while Services.distanceTo(position) > 4 and os.clock() - started < 0.8 do
		if not Services.alive() then
			return false
		end
		root.AssemblyLinearVelocity = direction * (speed or 320)
		task.wait(0.05)
	end
	root.AssemblyLinearVelocity = Vector3.zero
	humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
	return true
end

function Movement:travelTo(position, useDash)
	if self.state:enabled("FastAttack") or useDash then
		if Services.distanceTo(position) < 420 then
			return self:dashTo(position)
		end
	end
	if Services.distanceTo(position) < 90 then
		return self:walkTo(position)
	end
	return self:tweenTo(position)
end

function Movement:teleportTo(position)
	local root = Services.rootPart()
	if not root or not position then
		return false
	end
	self:cancelTween()
	root.CFrame = CFrame.new(position)
	return true
end

function Movement:teleportToModel(model)
	local origin = Services.originOf(model)
	if origin then
		return self:teleportTo(origin + Vector3.new(0, 4, 0))
	end
	return false
end

function Movement:faceToward(position)
	local root = Services.rootPart()
	if root and position then
		local flat = Vector3.new(position.X, root.Position.Y, position.Z)
		if (flat - root.Position).Magnitude > 0.5 then
			root.CFrame = CFrame.lookAt(root.Position, flat)
		end
	end
end

function Movement:awaitRespawn(timeout)
	self.state.flags.awaitingRespawn = true
	local humanoid = Services.humanoid()
	if humanoid then
		humanoid.Died:Wait()
	end
	local started = os.clock()
	while not Services.alive() and os.clock() - started < (timeout or 12) do
		task.wait(0.4)
	end
	self.state.flags.awaitingRespawn = false
	return Services.alive()
end

function Movement:sailTo(position)
	local character = Services.character()
	local boat = character and character:FindFirstChild("Boat") or Services.Workspace:FindFirstChild("Boat")
	if boat then
		local seat = boat:FindFirstChild("VehicleSeat") or boat:FindFirstChildOfClass("VehicleSeat")
		if seat then
			return self:teleportTo(position)
		end
	end
	return self:tweenTo(position, 400)
end

function Movement:hopServer()
	if self.state.flags.hopping then
		return false
	end
	self.state.flags.hopping = true
	self.state:record("hopping to a new server")
	local ok = Services.serverHop()
	if not ok then
		self.state.flags.hopping = false
		Services.notify("no available server to hop to")
	end
	return ok
end

return Movement
end

__modules["pvp"] = function()
local Services = __require("services")

local Pvp = {}
Pvp.__index = Pvp

local SAFE_ZONES = { "Kingdom of Rose", "Port Town", "Starter Island", "Marine Ford" }
local TARGET_RANGE = 260

function Pvp.new(state, remotes, combat, movement, abilities)
	local self = setmetatable({}, Pvp)
	self.state = state
	self.remotes = remotes
	self.combat = combat
	self.movement = movement
	self.abilities = abilities
	self.target = nil
	self.kills = 0
	self.deaths = 0
	self.lastSwitch = 0
	return self
end

function Pvp:bounty(player)
	local leaderstats = player:FindFirstChild("leaderstats")
	local bounty = leaderstats and leaderstats:FindFirstChild("Bounty")
	if bounty then
		return bounty.Value
	end
	local data = player:FindFirstChild("Data")
	local value = data and data:FindFirstChild("Bounty")
	return value and value.Value or 0
end

function Pvp:inSafeZone()
	local root = Services.rootPart()
	if not root then
		return false
	end
	local map = Services.Workspace:FindFirstChild("Map")
	if not map then
		return false
	end
	for _, island in ipairs(map:GetChildren()) do
		for _, name in ipairs(SAFE_ZONES) do
			if string.find(island.Name, name, 1, true) then
				local origin = Services.originOf(island) or (island:IsA("BasePart") and island.Position)
				if origin and (origin - root.Position).Magnitude < 120 then
					return true
				end
			end
		end
	end
	return false
end

function Pvp:pickTarget(minimumBounty)
	local best, bestScore = nil, -math.huge
	for _, player in ipairs(Services.Players:GetPlayers()) do
		if player ~= Services.LocalPlayer and Services.isAlive(player.Character) then
			local bounty = self:bounty(player)
			local origin = Services.originOf(player.Character)
			if origin and bounty >= (minimumBounty or 0) then
				local distance = Services.distanceTo(origin)
				if distance <= TARGET_RANGE then
					local score = bounty - distance
					if score > bestScore then
						best, bestScore = player, score
					end
				end
			end
		end
	end
	return best
end

function Pvp:engage(player)
	if not player or not player.Character then
		return false
	end
	local origin = Services.originOf(player.Character)
	if not origin then
		return false
	end
	self.target = player
	self.combat:aimAt(origin)
	if Services.distanceTo(origin) > 40 then
		self.movement:dashTo(origin)
	end
	self.combat:attackOnce(player.Character)
	self.abilities:rotation(player.Character)
	return true
end

function Pvp:combatLog()
	if os.clock() - self.lastSwitch > 3 then
		return false
	end
	local target = self:pickTarget(0)
	if not target then
		self.target = nil
		return false
	end
	return self:engage(target)
end

function Pvp:loop()
	if not self.state:enabled("AutoAttack") then
		return false
	end
	if self:inSafeZone() then
		return false
	end
	local target = self:pickTarget(100000)
	if not target then
		return false
	end
	return self:engage(target)
end

function Pvp:onDeath()
	self.deaths = self.deaths + 1
	self.target = nil
	self.state:record("died in pvp")
end

function Pvp:report()
	local target = self.target and self.target.Name or "none"
	return string.format("pvp: target %s kills %d deaths %d", target, self.kills, self.deaths)
end

return Pvp
end

__modules["quests"] = function()
local Services = __require("services")

local Quests = {}
Quests.__index = Quests

local CHAINS = {
	{
		Name = "Bartilo",
		Setting = "AutoBartiloQuest",
		Actions = { "BartiloQuestProgress", "TalkTrevor", "StartQuest" },
		Islands = { "Kingdom of Rose", "Green Zone" },
		Npcs = { "Bartilo", "Trevor" },
	},
	{
		Name = "EliteHunter",
		Setting = "AutoTaskEliteHunter",
		Actions = { "EliteHunter", "ProQuestProgress" },
		Islands = { "Great Tree", "Haunted Castle" },
		Npcs = { "Elite Hunter", "Hunter" },
	},
	{
		Name = "Blaze",
		Setting = "AutoQuestBlaze",
		Actions = { "StartQuest", "ProQuestProgress", "ClaimReward" },
		Islands = { "Haunted Castle", "Sea of Treats" },
		Npcs = { "Blaze", "Fire Spirit" },
	},
	{
		Name = "SoulReaper",
		Setting = "AutoSoulReaper",
		Actions = { "StartQuest", "gravestoneEvent", "ClaimReward" },
		Islands = { "Haunted Castle", "Graveyard" },
		Npcs = { "Soul Reaper", "Reaper" },
	},
	{
		Name = "Citizen",
		Setting = "AutoCraftScrolls",
		Actions = { "CitizenQuestProgress", "StartQuest" },
		Islands = { "Kingdom of Rose", "Port Town" },
		Npcs = { "Citizen", "Mayor" },
	},
	{
		Name = "Zipline",
		Setting = "AutoBoatSail",
		Actions = { "Zipline Repair", "ZQuestProgress" },
		Islands = { "Green Zone", "Great Tree" },
		Npcs = { "Zipline", "Mechanic" },
	},
	{
		Name = "Alcatraz",
		Setting = "AutoFarmLevel",
		Actions = { "Escape from Alcatraz", "Rescue Hasan" },
		Islands = { "Prison", "Underwater City" },
		Npcs = { "Hasan", "Prisoner" },
	},
	{
		Name = "Race",
		Setting = "AutoTaskEliteHunter",
		Actions = { "UpgradeRace" },
		Islands = { "Colosseum", "Kingdom of Rose" },
		Npcs = { "Race Dealer", "Race Master" },
	},
	{
		Name = "Dressrosa",
		Setting = "AutoFarmLevel",
		Actions = { "TravelDressrosa", "DressrosaQuestProgress" },
		Islands = { "Green Zone", "Dressrosa" },
		Npcs = { "Dressrosa", "King Riku" },
	},
	{
		Name = "Zou",
		Setting = "AutoFarmLevel",
		Actions = { "TravelZou" },
		Islands = { "Zou", "Great Tree" },
		Npcs = { "Zou", "Carrot" },
	},
	{
		Name = "CakePrince",
		Setting = "AutoFarmBoss",
		Actions = { "CakePrinceSpawner", "ClaimReward" },
		Islands = { "Sea of Treats", "Whole Cake" },
		Npcs = { "Cake Prince", "Big Mom" },
	},
	{
		Name = "Blackbeard",
		Setting = "AutoFarmBoss",
		Actions = { "BlackbeardReward", "ClaimReward" },
		Islands = { "Haunted Castle", "Marine Ford" },
		Npcs = { "Blackbeard", "Mysterious Man" },
	},
}

function Quests.new(state, remotes, movement, combat)
	local self = setmetatable({}, Quests)
	self.state = state
	self.remotes = remotes
	self.movement = movement
	self.combat = combat
	self.progress = {}
	self.current = nil
	self.lastStep = 0
	return self
end

function Quests:npc(name)
	local npcs = Services.Workspace:FindFirstChild("NPCs")
	if not npcs then
		return nil
	end
	for _, child in ipairs(npcs:GetChildren()) do
		if string.find(child.Name, name, 1, true) then
			return child
		end
	end
	return nil
end

function Quests:goToNpc(name)
	local npc = self:npc(name)
	if not npc then
		return false
	end
	local origin = Services.originOf(npc)
	if not origin then
		return false
	end
	if Services.distanceTo(origin) > 25 then
		self.movement:tweenTo(origin, 300)
		task.wait(0.4)
	end
	local prompt = npc:FindFirstChildWhichIsA("ProximityPrompt", true)
	if prompt then
		pcall(function()
			fireproximityprompt(prompt)
		end)
	end
	local detector = npc:FindFirstChildWhichIsA("ClickDetector", true)
	if detector then
		pcall(function()
			fireclickdetector(detector)
		end)
	end
	return true
end

function Quests:island(name)
	return self.remotes:invoke("CommF", "teleport", name) ~= nil
end

function Quests:tryActions(chain)
	for _, action in ipairs(chain.Actions) do
		local result = self.remotes:invoke("CommF", action)
		if result ~= nil then
			self.progress[chain.Name] = action
			return true
		end
	end
	return false
end

function Quests:step(chain)
	if os.clock() - self.lastStep < 1.5 then
		return false
	end
	self.lastStep = os.clock()
	for _, npcName in ipairs(chain.Npcs) do
		if self:goToNpc(npcName) then
			self.state:record(string.format("%s: talked to %s", chain.Name, npcName))
			return self:tryActions()
		end
	end
	if self:tryActions(chain) then
		return true
	end
	for _, island in ipairs(chain.Islands) do
		if self:island(island) then
			self.state:record(string.format("%s: travelled to %s", chain.Name, island))
			return true
		end
	end
	return false
end

function Quests:fightAlongTheWay()
	local target = self.combat:nearestTarget(160)
	if target then
		self.combat:fight(target)
		return true
	end
	return false
end

function Quests:loop()
	for _, chain in ipairs(CHAINS) do
		if self.state:enabled(chain.Setting) then
			self.current = chain.Name
			if self:step(chain) then
				return true
			end
			if self:fightAlongTheWay() then
				return true
			end
		end
	end
	self.current = nil
	return false
end

function Quests:reward(npcName)
	local ok = self:goToNpc(npcName)
	if ok then
		self.remotes:invoke("CommF", "ClaimReward")
		self.state:record("claimed reward from " .. npcName)
	end
	return ok
end

function Quests:status()
	if not self.current then
		return "no quest chain running"
	end
	return string.format("%s: %s", self.current, self.progress[self.current] or "searching")
end

function Quests:list()
	local names = {}
	for _, chain in ipairs(CHAINS) do
		names[#names + 1] = string.format("%s(%s)", chain.Name, self.state:enabled(chain.Setting) and "on" or "off")
	end
	return table.concat(names, " ")
end

return Quests
end

__modules["raids"] = function()
local Services = __require("services")

local Raids = {}
Raids.__index = Raids

local STAGES = {
	{ Name = "Microchip", Kind = "buy" },
	{ Name = "Head to Raid", Kind = "travel" },
	{ Name = "Open the dungeon", Kind = "interact" },
	{ Name = "Fight the waves", Kind = "combat" },
	{ Name = "Defeat the boss", Kind = "boss" },
	{ Name = "Claim reward", Kind = "claim" },
}

local RAID_ISLANDS = { "Castle on the Sea", "Sea of Treats", "Great Tree", "Haunted Castle" }
local MICROCHIP_PRICE = 100000

function Raids.new(state, remotes, movement, combat)
	local self = setmetatable({}, Raids)
	self.state = state
	self.remotes = remotes
	self.movement = movement
	self.combat = combat
	self.stage = 1
	self.startedAt = 0
	self.microchip = false
	return self
end

function Raids:beli()
	local data = Services.LocalPlayer and Services.LocalPlayer:FindFirstChild("Data")
	local beli = data and data:FindFirstChild("Beli")
	return beli and beli.Value or 0
end

function Raids:ownMicrochip()
	local backpack = Services.LocalPlayer:FindFirstChild("Backpack")
	local character = Services.character()
	for _, container in ipairs({ character, backpack }) do
		if container then
			for _, item in ipairs(container:GetChildren()) do
				if string.find(item.Name, "Microchip", 1, true) then
					return item
				end
			end
		end
	end
	return nil
end

function Raids:buyMicrochip()
	if self:ownMicrochip() then
		return true
	end
	if self:beli() < MICROCHIP_PRICE then
		self.state:record("not enough beli for a microchip")
		return false
	end
	local shop = Services.Workspace:FindFirstChild("Raids") or Services.Workspace:FindFirstChild("Dungeon")
	if shop then
		for _, child in ipairs(shop:GetDescendants()) do
			if child:IsA("ProximityPrompt") and string.find(child.ActionText or "", "Buy", 1, true) then
				pcall(function()
					fireproximityprompt(child)
				end)
				self.microchip = true
				return true
			end
		end
	end
	self.remotes:invoke("CommF", "BuyItem", "Microchip")
	self.microchip = true
	return true
end

function Raids:travelToRaid()
	for _, island in ipairs(RAID_ISLANDS) do
		if self.remotes:invoke("CommF", "teleport", island) then
			self.state:record("sailed to raid island " .. island)
			return true
		end
	end
	return false
end

function Raids:openDungeon()
	local root = Services.rootPart()
	if not root then
		return false
	end
	for _, child in ipairs(Services.Workspace:GetDescendants()) do
		if child:IsA("ProximityPrompt") and string.find(string.lower(child.ActionText or ""), "open", 1, true) then
			if (child.Parent.Position - root.Position).Magnitude < 40 then
				pcall(function()
					fireproximityprompt(child)
				end)
				return true
			end
		end
	end
	self.microchip = false
	return false
end

function Raids:claim()
	for _, pattern in ipairs({ "Claim", "Reward", "Collect" }) do
		for _, child in ipairs(Services.Workspace:GetDescendants()) do
			if child:IsA("ProximityPrompt") and string.find(child.ActionText or "", pattern, 1, true) then
				pcall(function()
					fireproximityprompt(child)
				end)
				self.state:record("claimed the raid reward")
				return true
			end
		end
	end
	self.remotes:invoke("CommF", "ClaimReward")
	return true
end

function Raids:stageStep()
	local stage = STAGES[self.stage]
	if not stage then
		self.stage = 1
		return true
	end
	if stage.Kind == "buy" then
		if self:buyMicrochip() then
			self.stage = self.stage + 1
		end
	elseif stage.Kind == "travel" then
		if self:travelToRaid() then
			self.stage = self.stage + 1
		end
	elseif stage.Kind == "interact" then
		if self:openDungeon() then
			self.stage = self.stage + 1
		end
	elseif stage.Kind == "combat" then
		local target = self.combat:nearestTarget(220)
		if target then
			self.combat:fight(target)
		else
			self.stage = self.stage + 1
		end
	elseif stage.Kind == "boss" then
		local boss = self.comfortBoss()
		if boss then
			self.combat:fight(boss, 120)
		else
			self.stage = self.stage + 1
		end
	elseif stage.Kind == "claim" then
		if self:claim() then
			self.state:increment("raids")
			self.stage = 1
			self.startedAt = os.clock()
		end
	end
	return true
end

function Raids:comfortBoss()
	for _, mob in ipairs(Services.enemies()) do
		local health = Services.healthOf(mob)
		if health > 2000 then
			return mob
		end
	end
	return nil
end

function Raids:loop()
	if not self.state:enabled("AutoFarmPirateRaid") then
		return false
	end
	if not Services.alive() then
		self.movement:awaitRespawn()
		return true
	end
	if self.startedAt == 0 then
		self.startedAt = os.clock()
	end
	if os.clock() - self.startedAt > 600 then
		self.stage = 1
		self.startedAt = os.clock()
	end
	return self:stageStep()
end

function Raids:remaining()
	local stage = STAGES[self.stage]
	return stage and stage.Name or "idle"
end

return Raids
end

__modules["remotes"] = function()
local Services = __require("services")

local Remotes = {}
Remotes.__index = Remotes

local PATHS = {
	Kitsune = "RE/Kitsune",
	RegisterAttack = "RE/RegisterAttack",
	RegisterHit = "RE/RegisterHit",
	CommF = "CommF_",
	CommE = "CommE",
	JobsRemoteFunction = "RF/JobsRemoteFunction",
	JobToolAbilities = "RF/JobToolAbilities",
	Craft = "RF/Craft",
	DragonHunter = "RF/DragonHunter",
	AccessoryMerge = "RF/AccessoryMerge",
	ChooseTeam = "ChooseTeam",
	Validator = "Validator2",
	AuraEvent = "RE/AuraEvent",
	CombatRemote = "RE/CombatRemote",
}

function Remotes.new(state)
	local self = setmetatable({}, Remotes)
	self.cache = {}
	self.lastFire = {}
	self.minimumInterval = 0.05
	self.resolved = {}
	self.state = state or nil
	self.failures = {}
	self.throttledCalls = 0
	return self
end

function Remotes:note(name, reason)
	local entry = self.failures[name]
	if not entry then
		entry = { count = 0, reason = reason }
		self.failures[name] = entry
		if self.state then
			self.state:record(string.format("remote %s failed: %s", name, reason))
		end
	end
	entry.count = entry.count + 1
	entry.reason = reason
end

function Remotes:report()
	local lines = {}
	for name, entry in pairs(self.failures) do
		lines[#lines + 1] = string.format("%s x%d %s", name, entry.count, entry.reason)
	end
	table.sort(lines)
	if #lines == 0 then
		return "remotes ok"
	end
	return "remotes: " .. table.concat(lines, " | ")
end

function Remotes:resolve(name)
	local cached = self.cache[name]
	if cached and cached.Parent then
		return cached
	end
	local path = PATHS[name] or name
	local instance = Services.fromReplicated(path)
	if not instance then
		instance = Services.ReplicatedStorage:FindFirstChild(name, true)
	end
	self.cache[name] = instance
	return instance
end

function Remotes:waitFor(name, timeout)
	local instance = self:resolve(name)
	if instance then
		return instance
	end
	local path = PATHS[name] or name
	local parent = Services.ReplicatedStorage
	for segment in string.gmatch(path, "[^/]+") do
		parent = parent and parent:WaitForChild(segment, timeout or 5)
	end
	self.cache[name] = parent
	return parent
end

function Remotes:throttled(name)
	local now = os.clock()
	local last = self.lastFire[name] or 0
	if now - last < self.minimumInterval then
		return true
	end
	self.lastFire[name] = now
	return false
end

function Remotes:invoke(name, ...)
	if self:throttled(name) then
		self.throttledCalls = self.throttledCalls + 1
		return nil
	end
	local remote = self:resolve(name)
	if not remote then
		self:note(name, "not found")
		return nil
	end
	local arguments = table.pack(...)
	local success, result = pcall(function()
		return remote:InvokeServer(table.unpack(arguments, 1, arguments.n))
	end)
	if not success then
		self:note(name, tostring(result))
		return nil
	end
	return result
end

function Remotes:fire(name, ...)
	if self:throttled(name) then
		self.throttledCalls = self.throttledCalls + 1
		return false
	end
	local remote = self:resolve(name)
	if not remote then
		self:note(name, "not found")
		return false
	end
	local arguments = table.pack(...)
	local ok, message = pcall(function()
		remote:FireServer(table.unpack(arguments, 1, arguments.n))
	end)
	if not ok then
		self:note(name, tostring(message))
	end
	return ok
end

function Remotes:startQuest(questName, level)
	return self:invoke("CommF", "StartQuest", questName, level)
end

function Remotes:abandonQuest(questName)
	return self:invoke("CommF", "AbandonQuest", questName)
end

function Remotes:setSpawnPoint()
	return self:invoke("CommF", "SetSpawnPoint")
end

function Remotes:loadItem(item)
	return self:invoke("CommF", "LoadItem", item)
end

function Remotes:templeClock(action, value)
	return self:invoke("CommF", "TempleClock", action, value)
end

function Remotes:unlockables()
	return self:invoke("CommF", "GetUnlockables")
end

function Remotes:questProgress(questName)
	return self:invoke("CommF", "ProQuestProgress", questName)
end

function Remotes:teleport(target)
	return self:invoke("CommF", "teleport", target)
end

function Remotes:unlockNext()
	return self:invoke("CommF", "UnlockNext")
end

function Remotes:unlockDifficulty(mode, difficulty)
	return self:invoke("CommF", "TryUnlockDifficulty", mode or "Simulation", difficulty or "Challenge")
end

function Remotes:registerAttack()
	return self:fire("RegisterAttack")
end

function Remotes:registerHit(target)
	return self:fire("RegisterHit", target)
end

function Remotes:craft(recipe)
	return self:invoke("Craft", recipe)
end

function Remotes:jobAbility(tool, ability)
	return self:fire("JobToolAbilities", tool, ability)
end

return Remotes
end

__modules["scheduler"] = function()
local Scheduler = {}
Scheduler.__index = Scheduler

local spawn = task.spawn

function Scheduler.new(state)
	local self = setmetatable({}, Scheduler)
	self.tasks = {}
	self.threads = {}
	self.running = false
	self.state = state or nil
	return self
end

function Scheduler:log(message)
	if self.state then
		self.state:record(message)
	end
end

function Scheduler:every(name, interval, callback)
	self.tasks[name] = {
		name = name,
		interval = interval,
		callback = callback,
		last = 0,
		runs = 0,
		errors = 0,
		enabled = true,
		running = false,
	}
	return self.tasks[name]
end

function Scheduler:cancel(name)
	self.tasks[name] = nil
end

function Scheduler:pause(name)
	local entry = self.tasks[name]
	if entry then
		entry.enabled = false
	end
end

function Scheduler:resume(name)
	local entry = self.tasks[name]
	if entry then
		entry.enabled = true
	end
end

function Scheduler:runTask(entry)
	entry.running = true
	local ok, message = pcall(entry.callback)
	entry.running = false
	if ok then
		entry.runs = entry.runs + 1
		entry.lastError = nil
		return true
	end
	entry.errors = entry.errors + 1
	entry.lastError = tostring(message)
	if entry.errors == 3 then
		self:log(string.format("task %s failing: %s", entry.name, tostring(message)))
	end
	if entry.errors > 12 then
		entry.enabled = false
		self:log(string.format("task %s disabled after %d errors: %s", entry.name, entry.errors, tostring(message)))
	end
	return false
end

function Scheduler:step()
	local now = os.clock()
	local due = {}
	for _, entry in pairs(self.tasks) do
		if entry.enabled and not entry.running and now - entry.last >= entry.interval then
			entry.last = now
			entry.running = true
			due[#due + 1] = entry
		end
	end
	for _, entry in ipairs(due) do
		spawn(function()
			self:runTask(entry)
		end)
	end
	return #due
end

function Scheduler:start()
	if self.running then
		return
	end
	self.running = true
	self.threads.heartbeat = spawn(function()
		while self.running do
			self:step()
			task.wait(0.03)
		end
	end)
end

function Scheduler:stop()
	self.running = false
	if self.threads.heartbeat then
		pcall(task.cancel, self.threads.heartbeat)
		self.threads.heartbeat = nil
	end
	for _, entry in pairs(self.tasks) do
		entry.enabled = false
	end
end

function Scheduler:report()
	local lines = {}
	for name, entry in pairs(self.tasks) do
		lines[#lines + 1] = string.format(
			"%s runs=%d errors=%d %s",
			name,
			entry.runs,
			entry.errors,
			entry.enabled and "on" or "off"
		)
	end
	table.sort(lines)
	return table.concat(lines, "\n")
end

return Scheduler
end

__modules["services"] = function()
local Services = {}

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HttpService = game:GetService("HttpService")
local TeleportService = game:GetService("TeleportService")
local TweenService = game:GetService("TweenService")
local VirtualUser = game:GetService("VirtualUser")
local Lighting = game:GetService("Lighting")
local StarterGui = game:GetService("StarterGui")
local GuiService = game:GetService("GuiService")

Services.Players = Players
Services.RunService = RunService
Services.Workspace = Workspace
Services.ReplicatedStorage = ReplicatedStorage
Services.HttpService = HttpService
Services.TeleportService = TeleportService
Services.TweenService = TweenService
Services.VirtualUser = VirtualUser
Services.Lighting = Lighting
Services.StarterGui = StarterGui
Services.GuiService = GuiService

Services.LocalPlayer = Players.LocalPlayer

function Services.character()
	return Services.LocalPlayer and Services.LocalPlayer.Character
end

function Services.humanoid()
	local character = Services.character()
	return character and character:FindFirstChildOfClass("Humanoid")
end

function Services.rootPart()
	local character = Services.character()
	return character and character:FindFirstChild("HumanoidRootPart")
end

function Services.alive()
	local humanoid = Services.humanoid()
	return humanoid ~= nil and humanoid.Health > 0
end

function Services.waitFor(parent, name, timeout)
	if not parent then
		return nil
	end
	local existing = parent:FindFirstChild(name)
	if existing then
		return existing
	end
	return parent:WaitForChild(name, timeout or 5)
end

function Services.position()
	local root = Services.rootPart()
	return root and root.Position or Vector3.zero
end

function Services.distanceTo(position)
	local root = Services.rootPart()
	if not root or not position then
		return math.huge
	end
	return (root.Position - position).Magnitude
end

function Services.distanceBetween(a, b)
	if not a or not b then
		return math.huge
	end
	return (a - b).Magnitude
end

function Services.isAlive(instance)
	if not instance then
		return false
	end
	local humanoid = instance:FindFirstChildOfClass("Humanoid")
	return humanoid ~= nil and humanoid.Health > 0
end

function Services.healthOf(instance)
	local humanoid = instance and instance:FindFirstChildOfClass("Humanoid")
	return humanoid and humanoid.Health or 0
end

function Services.humanoidOf(instance)
	return instance and instance:FindFirstChildOfClass("Humanoid")
end

function Services.rootOf(instance)
	if not instance then
		return nil
	end
	local root = instance:FindFirstChild("HumanoidRootPart") or instance:FindFirstChild("UpperTorso") or instance.PrimaryPart
	if root then
		return root
	end
	if instance:IsA("Model") then
		local part = instance:FindFirstChildWhichIsA("BasePart", true)
		if part then
			return part
		end
		local ok, pivot = pcall(function()
			return instance:GetPivot()
		end)
		if ok and pivot then
			return { Position = pivot.Position }
		end
	end
	if instance:IsA("BasePart") then
		return instance
	end
	return nil
end

function Services.originOf(instance)
	local root = Services.rootOf(instance)
	return root and root.Position or nil
end

function Services.level()
	local stats = Services.LocalPlayer and Services.LocalPlayer:FindFirstChild("Data")
	local level = stats and stats:FindFirstChild("Level")
	return level and level.Value or 0
end

function Services.beli()
	local stats = Services.LocalPlayer and Services.LocalPlayer:FindFirstChild("Data")
	local beli = stats and stats:FindFirstChild("Beli")
	return beli and beli.Value or 0
end

function Services.fragments()
	local stats = Services.LocalPlayer and Services.LocalPlayer:FindFirstChild("Data")
	local fragments = stats and stats:FindFirstChild("Fragments")
	return fragments and fragments.Value or 0
end

function Services.fromReplicated(path)
	local node = ReplicatedStorage
	for segment in string.gmatch(path, "[^/]+") do
		node = node and node:FindFirstChild(segment)
	end
	return node
end

function Services.enemies()
	local folder = Workspace:FindFirstChild("Enemies")
	local list = {}
	if not folder then
		return list
	end
	for _, mob in ipairs(folder:GetChildren()) do
		if Services.isAlive(mob) then
			list[#list + 1] = mob
		end
	end
	return list
end

function Services.nearestEnemy(maxDistance, ignored)
	local best, bestDistance = nil, maxDistance or math.huge
	for _, mob in ipairs(Services.enemies()) do
		if not ignored or not ignored[mob] then
			local origin = Services.originOf(mob)
			if origin then
				local distance = Services.distanceTo(origin)
				if distance < bestDistance then
					best, bestDistance = mob, distance
				end
			end
		end
	end
	return best, bestDistance
end

function Services.notify(message, duration)
	pcall(function()
		StarterGui:SetCore("SendNotification", { Title = "Quantum Onyx", Text = message, Duration = duration or 4 })
	end)
end

function Services.serverHop()
	local success, result = pcall(function()
		return HttpService:JSONDecode(game:HttpGet("https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100"))
	end)
	if not success or not result or not result.data then
		return false
	end
	for _, server in ipairs(result.data) do
		if server.playing < server.maxPlayers and server.id ~= game.JobId then
			pcall(function()
				TeleportService:TeleportToPlaceInstance(game.PlaceId, server.id, Services.LocalPlayer)
			end)
			return true
		end
	end
	return false
end

return Services
end

__modules["shop"] = function()
local Services = __require("services")
local Data = __require("data")

local Shop = {}
Shop.__index = Shop

local MELEE = {
	{ Name = "Black Leg", Setting = "BuyBlackLeg", Price = 1500000 },
	{ Name = "Electro", Setting = "BuyElectro", Price = 500000 },
	{ Name = "Fishman Karate", Setting = "BuyFishmanKarate", Price = 750000 },
	{ Name = "Superhuman", Setting = "BuySuperhuman", Price = 3000000 },
	{ Name = "Death Step", Setting = "BuyDeathStep", Price = 2500000 },
	{ Name = "Sharkman Karate", Setting = "BuySharkmanKarate", Price = 2500000 },
	{ Name = "Electric Claw", Setting = "BuyElectricClaw", Price = 3000000 },
	{ Name = "Dragon Talon", Setting = "BuyDragonTalon", Price = 5000000 },
	{ Name = "Sanguine Art", Setting = "BuySanguineArt", Price = 5000000 },
	{ Name = "Godhuman", Setting = "BuyGodhuman", Price = 5000000 },
}

local GEAR = {
	{ Name = "Microchip", Setting = "AutoBuyChip", Price = 100000 },
	{ Name = "Enhancement Color", Setting = "AutoBuyEnchancementColor", Price = 500000 },
	{ Name = "Trinket", Setting = "AutoBuyTrinkets", Price = 250000 },
}

local BOATS = {
	{ Name = "Speed Boat", Price = 500000 },
	{ Name = "Sloop", Price = 10000 },
	{ Name = "Fishing Boat", Price = 250000 },
	{ Name = "Pirate Ship", Price = 1000000 },
}

function Shop.new(state, remotes, movement)
	local self = setmetatable({}, Shop)
	self.state = state
	self.remotes = remotes
	self.movement = movement
	self.ownedStyles = {}
	self.lastPurchase = 0
	return self
end

function Shop:beli()
	local data = Services.LocalPlayer and Services.LocalPlayer:FindFirstChild("Data")
	local beli = data and data:FindFirstChild("Beli")
	return beli and beli.Value or 0
end

function Shop:hasItem(name)
	local character = Services.character()
	local backpack = Services.LocalPlayer:FindFirstChild("Backpack")
	for _, container in ipairs({ character, backpack }) do
		if container then
			for _, item in ipairs(container:GetChildren()) do
				if string.find(item.Name, name, 1, true) then
					return item
				end
			end
		end
	end
	return nil
end

function Shop:prompts()
	local list = {}
	for _, child in ipairs(Services.Workspace:GetDescendants()) do
		if child:IsA("ProximityPrompt") and (child.Parent:IsA("BasePart") or child.Parent:IsA("Model")) then
			list[#list + 1] = child
		end
	end
	return list
end

function Shop:interactWith(npcName)
	local npcs = Services.Workspace:FindFirstChild("NPCs")
	if not npcs then
		return false
	end
	for _, npc in ipairs(npcs:GetChildren()) do
		if string.find(npc.Name, npcName, 1, true) then
			local origin = Services.originOf(npc)
			if origin then
				self.movement:tweenTo(origin, 280)
			end
			for _, prompt in ipairs(npc:GetDescendants()) do
				if prompt:IsA("ProximityPrompt") then
					pcall(function()
						fireproximityprompt(prompt)
					end)
					return true
				end
			end
			for _, detector in ipairs(npc:GetDescendants()) do
				if detector:IsA("ClickDetector") then
					pcall(function()
						fireclickdetector(detector)
					end)
					return true
				end
			end
		end
	end
	return false
end

function Shop:buyMelee(entry)
	if self:hasItem(entry.Name) then
		self.ownedStyles[entry.Name] = true
		return false
	end
	if self:beli() < entry.Price then
		return false
	end
	if self.remotes:invoke("CommF", "BuyItem", entry.Name) then
		self.state:record("bought melee style " .. entry.Name)
		return true
	end
	local bought = self:interactWith("Fighting Style Dealer")
	if bought then
		self.state:record("requested melee style " .. entry.Name)
	end
	return bought
end

function Shop:buyFromDealer(itemName, price)
	if type(itemName) ~= "string" then
		return false
	end
	if self:hasItem(itemName) then
		return false
	end
	if price and self:beli() < price then
		return false
	end
	local ok = self.remotes:invoke("CommF", "BuyItem", itemName)
	if ok then
		self.state:record("bought " .. itemName)
	end
	return ok ~= nil
end

function Shop:itemsToBuy()
	local list = {}
	for _, entry in ipairs(Data.ItemsToBuy or {}) do
		if type(entry) == "table" then
			list[#list + 1] = { Name = entry[1] or entry.Name, Price = entry[2] or entry.Price }
		elseif type(entry) == "string" then
			list[#list + 1] = { Name = entry }
		end
	end
	return list
end

function Shop:loop()
	if os.clock() - self.lastPurchase < 2 then
		return false
	end
	for _, entry in ipairs(self:meleeList()) do
		local wanted = self.state:enabled(entry.Setting or "") or self.state:enabled("AutoBuyMelee")
		if wanted and not self.ownedStyles[entry.Name] then
			self.lastPurchase = os.clock()
			if self:buyMelee(entry) then
				return true
			end
		end
	end
	for _, entry in ipairs(GEAR) do
		if self.state:enabled(entry.Setting) then
			local owned = self:hasItem(entry.Name)
			if not owned and self:beli() >= entry.Price then
				self.lastPurchase = os.clock()
				self.remotes:invoke("CommF", "BuyItem", entry.Name)
				self.state:record("bought " .. entry.Name)
				return true
			end
		end
	end
	return false
end

function Shop:meleeList()
	local list = {}
	local bySea = Data.MeleeNames or {}
	for _, sea in ipairs({ "Sea_1", "Sea_2", "Sea_3" }) do
		for _, name in ipairs(bySea[sea] or {}) do
			local details = (Data.Melees or {})[name] or {}
			local price = 0
			for _, entry in ipairs(MELEE) do
				if entry.Name == name then
					price = entry.Price
				end
			end
			list[#list + 1] = {
				Name = name,
				Price = price,
				Npc = details.Npc or details.npc or details.Model,
				Position = details.CFrame and details.CFrame.Position or details.cframe and details.cframe.Position,
			}
		end
	end
	if #list == 0 then
		for _, entry in ipairs(MELEE) do
			list[#list + 1] = entry
		end
	end
	return list
end

function Shop:boatList()
	local list = {}
	for _, name in ipairs(Data.BoatsList or {}) do
		list[#list + 1] = { Name = name, Price = 0 }
	end
	if #list == 0 then
		for _, entry in ipairs(BOATS) do
			list[#list + 1] = entry
		end
	end
	return list
end

function Shop:buyBoat()
	local list = self:boatList()
	local index = self.state:get("BoatSelected") or 1
	local boat = list[index] or list[1]
	if not boat then
		return false
	end
	local npc = self:interactWith("Boat Dealer") or self:interactWith("Boat Seller")
	if npc then
		self.state:record("bought boat " .. boat.Name)
	end
	return npc
end

function Shop:buySpawnPoint()
	local ok = self.remotes:setSpawnPoint()
	if ok then
		self.state:record("spawn point set")
	end
	return ok
end

function Shop:protectBoat()
	local character = Services.character()
	local boat = character and (character:FindFirstChild("Boat") or Services.Workspace:FindFirstChild("Boat"))
	if not boat then
		if self.state:enabled("AutoBuyNewBoatWhendies") and Services.alive() then
			return self:buyBoat()
		end
		return false
	end
	local origin = Services.originOf(boat)
	if origin and Services.distanceTo(origin) > 60 then
		self.movement:teleportToModel(boat)
		return true
	end
	return false
end

function Shop:available()
	local list = {}
	for _, entry in ipairs(MELEE) do
		if self:beli() >= entry.Price and not self.ownedStyles[entry.Name] then
			list[#list + 1] = entry.Name
		end
	end
	return list
end

return Shop
end

__modules["state"] = function()
local Services = __require("services")

local State = {}
State.__index = State

function State.new(config)
	local self = setmetatable({}, State)
	self.config = config
	self.values = {}
	self.flags = {
		farming = false,
		chest = false,
		combat = false,
		hopping = false,
		awaitingRespawn = false,
	}
	self.counters = {
		chests = 0,
		bosses = 0,
		quests = 0,
		attacks = 0,
		sessions = 1,
		fishes = 0,
		candies = 0,
		rolls = 0,
		raids = 0,
		statPoints = 0,
	}
	self.startClock = os.clock()
	self.webhook = { queue = {}, sending = false, url = "" }
	self.log = {}
	for key, value in pairs(config.defaults) do
		self.values[key] = value
	end
	return self
end

function State:get(key)
	return self.values[key]
end

function State:set(key, value)
	self.values[key] = value
	return value
end

function State:enabled(key)
	return self.values[key] == true
end

function State:increment(counter, amount)
	self.counters[counter] = (self.counters[counter] or 0) + (amount or 1)
end

function State:enabledCount()
	local count = 0
	for _, value in pairs(self.values) do
		if value == true then
			count = count + 1
		end
	end
	return count
end

function State:uptime()
	local seconds = math.floor(os.clock() - self.startClock)
	local hours = math.floor(seconds / 3600)
	local minutes = math.floor((seconds % 3600) / 60)
	return string.format("%02d:%02d:%02d", hours, minutes, seconds % 60)
end

function State:settingsSnapshot()
	local snapshot = {}
	for key, value in pairs(self.values) do
		local kind = type(value)
		if kind == "boolean" or kind == "number" or kind == "string" then
			snapshot[key] = value
		end
	end
	return snapshot
end

function State:save()
	if not (writefile and isfile) then
		return false
	end
	local encoded = Services.HttpService:JSONEncode(self:settingsSnapshot())
	local ok = pcall(function()
		writefile(self.config.identity.SettingsFile, encoded)
	end)
	if not ok and not self.saveWarned then
		self.saveWarned = true
		self:record("settings could not be saved (writefile blocked)")
	end
	return ok
end

function State:load()
	if not (readfile and isfile) then
		return false
	end
	local filename = self.config.identity.SettingsFile
	if select(2, pcall(isfile, filename)) ~= true then
		return false
	end
	local ok, decoded = pcall(function()
		return Services.HttpService:JSONDecode(readfile(filename))
	end)
	if not ok or type(decoded) ~= "table" then
		self:record("settings file unreadable, using defaults")
		return false
	end
	local applied, rejected = 0, 0
	for key, value in pairs(decoded) do
		local current = self.values[key]
		if current ~= nil and type(value) == type(current) then
			self.values[key] = value
			applied = applied + 1
		elseif current ~= nil then
			rejected = rejected + 1
		end
	end
	self:record(string.format("settings loaded: %d applied, %d rejected", applied, rejected))
	return true
end

function State:record(message)
	local entry = string.format("[%s] %s", self:uptime(), message)
	table.insert(self.log, entry)
	if #self.log > 200 then
		table.remove(self.log, 1)
	end
	if self.values.LogToWebhook and #self.webhook.url > 0 then
		self:enqueueWebhook(message)
	end
	return entry
end

function State:enqueueWebhook(message)
	if #self.webhook.url == 0 then
		return
	end
	table.insert(self.webhook.queue, {
		content = string.format("**Quantum Onyx** `%s` %s", self:uptime(), message),
	})
	if #self.webhook.queue > 60 then
		table.remove(self.webhook.queue, 1)
	end
end

function State:setWebhook(url)
	self.webhook.url = url or ""
end

function State:flushWebhook()
	if self.webhook.sending or #self.webhook.queue == 0 or #self.webhook.url == 0 then
		return
	end
	self.webhook.sending = true
	local payload = table.remove(self.webhook.queue, 1)
	task.spawn(function()
		pcall(function()
			Services.HttpService:PostAsync(self.webhook.url, Services.HttpService:JSONEncode(payload), Enum.HttpContentType.ApplicationJson)
		end)
		self.webhook.sending = false
	end)
end

function State:summary()
	return string.format(
		"uptime %s | level %d | beli %d | chests %d | bosses %d | quests %d | attacks %d",
		self:uptime(), Services.level(), Services.beli(), self.counters.chests,
		self.counters.bosses, self.counters.quests, self.counters.attacks
	)
end

return State
end

__modules["trade"] = function()
local Services = __require("services")

local Trade = {}
Trade.__index = Trade

local CONFIRM_BUTTONS = { "Accept", "Confirm", "Ready" }

function Trade.new(state, remotes, movement)
	local self = setmetatable({}, Trade)
	self.state = state
	self.remotes = remotes
	self.movement = movement
	self.partner = nil
	self.offered = {}
	self.sending = false
	return self
end

function Trade:hub()
	return Services.Workspace:FindFirstChild("TradeHub") or Services.Workspace:FindFirstChild("TradingPlaza")
end

function Trade:hubPosition()
	local hub = self:hub()
	if not hub then
		return nil
	end
	return Services.originOf(hub) or (hub:IsA("BasePart") and hub.Position) or nil
end

function Trade:openHub()
	local position = self:hubPosition()
	if not position then
		return false
	end
	self.movement:tweenTo(position, 300)
	return true
end

function Trade:invite(player)
	if not player or player == Services.LocalPlayer then
		return false
	end
	self.remotes:invoke("CommF", "Trade", "Invite", player.Name)
	self.state:record("trade invite sent to " .. player.Name)
	return true
end

function Trade:findPartner(name)
	for _, player in ipairs(Services.Players:GetPlayers()) do
		if player ~= Services.LocalPlayer and (not name or string.find(player.Name, name, 1, true)) then
			return player
		end
	end
	return nil
end

function Trade:tradeGui()
	local playerGui = Services.LocalPlayer and Services.LocalPlayer:FindFirstChild("PlayerGui")
	if not playerGui then
		return nil
	end
	for _, gui in ipairs(playerGui:GetDescendants()) do
		if gui:IsA("ScreenGui") and string.find(gui.Name, "Trade", 1, true) then
			return gui
		end
	end
	return nil
end

function Trade:offerItem(itemName)
	local gui = self:tradeGui()
	if not gui then
		return false
	end
	local backpack = Services.LocalPlayer:FindFirstChild("Backpack")
	local tool = backpack and backpack:FindFirstChild(itemName)
	if not tool then
		return false
	end
	for _, button in ipairs(gui:GetDescendants()) do
		if button:IsA("TextButton") and button.Name == "Add" then
			pcall(function()
				button:Activate()
			end)
			table.insert(self.offered, itemName)
			return true
		end
	end
	return false
end

function Trade:confirm()
	local gui = self:tradeGui()
	if not gui then
		return false
	end
	for _, button in ipairs(gui:GetDescendants()) do
		if button:IsA("TextButton") then
			for _, name in ipairs(CONFIRM_BUTTONS) do
				if string.find(button.Name, name, 1, true) then
					pcall(function()
						button:Activate()
					end)
					return true
				end
			end
		end
	end
	return false
end

function Trade:waitForGui(timeout)
	local started = os.clock()
	while os.clock() - started < (timeout or 8) do
		local gui = self:tradeGui()
		if gui then
			return gui
		end
		task.wait(0.25)
	end
	return nil
end

function Trade:run(partnerName, items)
	self.sending = true
	self.offered = {}
	local partner = self:findPartner(partnerName)
	if not partner then
		self.sending = false
		return false
	end
	self.partner = partner
	self.remotes:invoke("CommF", "Trade", "Invite", partner.Name)
	if not self:waitForGui(8) then
		self.sending = false
		return false
	end
	for _, item in ipairs(items or {}) do
		self:offerItem(item)
		task.wait(0.2)
	end
	self:confirm()
	task.wait(1)
	self:confirm()
	self.sending = false
	self.state:record(string.format("trade with %s finished (%d items)", partner.Name, #self.offered))
	return true
end

function Trade:dropTrade(name)
	self.partner = nil
	self.offered = {}
	self.sending = false
	self.state:record("trade cancelled" .. (name and (" for " .. name) or ""))
end

function Trade:valueOf(itemName)
	local values = self.remotes:invoke("CommF", "GetAllItemValues")
	if type(values) ~= "table" then
		return 0
	end
	return values[itemName] or 0
end

return Trade
end

__modules["ui"] = function()
local Services = __require("services")
local Data = __require("data")
local Library = __require("library")
local FuncsModule = __require("funcs")
local UITabs = __require("ui_tabs")
local Module = __require("module")
local ActionsModule = __require("actions")

local Ui = {}
Ui.__index = Ui

local TAB_ORDER = { "Home", "Sub", "SeaEvents", "Player", "Dragon", "Raid", "Trial", "Travel", "Shop", "Misc", "Web" }

local TAB_ALIASES = { Sevent = "SeaEvents" }

local ACTION_NAMES = {
	"AutoStats",
	"BribeLeviathan",
	"BuyCyborgRace",
	"BuyGhoulRace",
	"BuyItem",
	"BuyNewBoat",
	"BuySelectedFruit",
	"BuyTrinket",
	"ChangeDracoRace",
	"CleanMemory",
	"CraftPrehistoricItem",
	"CraftScroll",
	"ForceFPSBoost",
	"FuseTrinket",
	"GetAllBoats",
	"GetFruitSpawnStatus",
	"GetFruitStock",
	"GetPlayerHunterQuest",
	"GetPlayerList",
	"GetStatsInfo",
	"HopToFruit",
	"InitTempleOfTime",
	"JoinAPI",
	"JoinRaidBossServer",
	"OnAutoHop30Mins",
	"OnAutoLoadScript",
	"OnCamLockToggle",
	"OnFastModeToggle",
	"OnSpectateToggle",
	"OnTPPlayerToggle",
	"OpenAdvFruitShop",
	"OpenAwakenings",
	"OpenDevConsole",
	"OpenFishIndex",
	"OpenHakiColors",
	"OpenNormalFruitShop",
	"OpenTitleNames",
	"OpenTrinketMergeGUI",
	"OpenTrinketRefineGUI",
	"OpenTrinketScrapGUI",
	"PlayerStatus",
	"RedeemAllCodes",
	"RefineTrinket",
	"RejoinServer",
	"RemoveEffects",
	"ResetCharHead",
	"SendDataLogNow",
	"SendTestWebhook",
	"ServerHop",
	"SetJumpPower",
	"SetWalkSpeed",
	"StatusServer",
	"StopAll",
	"TPAdvFruitDealer",
	"TPDojoTrainer",
	"TPDragonHunter",
	"TPDragonWizard",
	"TPDungeonBack",
	"TPDungeonHub",
	"TPRaceDoor",
	"TPTrialArea",
	"TeleportJobID",
	"TeleportQuantumPremium",
	"ToggleAntiAFK",
	"ToggleBlackScreen",
	"ToggleDamageCounter",
	"ToggleHopAdmin",
	"ToggleInfiniteZoom",
	"ToggleNotifications",
	"ToggleUpgradeDragonTalon",
	"ToggleWalkInWater",
	"ToggleWhiteScreen",
	"ToggleXray",
	"UnlockDungeonDifficulty",
}

function Ui.new(state, config, app)
	local self = setmetatable({}, Ui)
	self.state = state
	self.config = config
	self.app = app
	self.window = nil
	self.tabs = {}
	self.status = nil
	self.actions = nil
	self.extraTabs = {}
	return self
end

function Ui:bindActions()
	local actions = ActionsModule.new(self.app)
	local bound = {}
	for _, name in ipairs(ACTION_NAMES) do
		bound[name] = function(...)
			return actions[name](actions, ...)
		end
	end
	self.actions = bound
	return bound
end

function Ui:build()
	if self.window then
		return self.window
	end
	self.window = Library.new(self.config.identity.Name, self.config.identity.Version)

	for _, name in ipairs(TAB_ORDER) do
		self.tabs[name] = self.window:addTab(name)
	end
	for alias, target in pairs(TAB_ALIASES) do
		self.tabs[alias] = self.tabs[target]
	end

	local actions = self:bindActions()
	local funcs = FuncsModule.Init({
		Settings = self.state.values,
		Module = Module,
		Tween = nil,
	})

	local ctx = {
		Funcs = funcs,
		Settings = self.state.values,
		Module = Module,
		Data = Data,
		Actions = actions,
	}
	self.ctx = ctx

	local ok, err = pcall(UITabs.BuildAll, self.tabs, ctx)
	self.tabsBuilt = ok
	if not ok then
		self.state:record("UI tabs failed: " .. tostring(err))
		Services.notify("UI tabs failed: " .. tostring(err))
	end

	local statusTab = self.window:addTab("Status")
	local section = statusTab:addSection()
	local menu = section:addMenu("Runtime")
	self.status = menu:addLabel("Summary", self.state:summary())
	self.coverage = menu:addLabel("Coverage", self.app.features:report())
	menu:addLabel("Server", self.actions.StatusServer())
	menu:addLabel("Player", self.actions.PlayerStatus())
	menu:addLabel("Fruits", self.actions.GetFruitSpawnStatus())
	self.extraTabs.Status = statusTab

	local settingsTab = self.window:addTab("Console")
	local consoleSection = settingsTab:addSection()
	local consoleMenu = consoleSection:addMenu("Control")
	consoleMenu:addButton("Save Settings", function()
		self.state:save()
		Services.notify("settings saved")
	end)
	consoleMenu:addButton("Hop Server", function()
		self.state:record("manual hop")
		Services.serverHop()
	end)
	consoleMenu:addButton("Rejoin", function()
		pcall(function()
			Services.TeleportService:Teleport(game.PlaceId, Services.LocalPlayer)
		end)
	end)
	consoleMenu:addButton("Stop Everything", function()
		self.app:stop()
	end)
	self.log = consoleMenu:addLabel("Log", "ready")
	self.extraTabs.Console = settingsTab

	return self
end

function Ui:refresh()
	if not self.status then
		return
	end
	self.status:RefreshDesc(self.state:summary())
	if self.coverage then
		self.coverage:RefreshDesc(self.app.features:report())
	end
	if self.log and #self.state.log > 0 then
		self.log:RefreshDesc(self.state.log[#self.state.log])
	end
	if self.app and self.app.islands then
		local serverInfo = Module._ServerInfo
		if serverInfo then
			serverInfo:RefreshDesc(self.actions.StatusServer())
		end
	end
end

function Ui:destroy()
	if self.window then
		self.window:destroy()
	end
end

return Ui
end

__modules["ui_tabs"] = function()
local UITabs = {}

function UITabs.BuildHome(Tab, ctx)
	local Funcs = ctx.Funcs
	local Settings = ctx.Settings
	local Module = ctx.Module
	local Data = ctx.Data or {}
	local Actions = ctx.Actions or {}

	local Home_Left = Tab.Home:addSection()
	local Home_Menu = Home_Left:addMenu("Main Farm")
	local EnabledFunctionsLabel = Home_Menu:addLabel("Debug Functions", "None")
	task.spawn(function()
		local Initialized = false
		while true do
			task.wait(1)
			local List = Module.GetEnabledFunctionNames()
			local MultiEnabled = false
			for _, v in ipairs(List) do
				if Module.IsMultiFunction(v) then
					MultiEnabled = true
					break
				end
			end
			if MultiEnabled and not Initialized and Module.ActiveFunction == nil then
				EnabledFunctionsLabel:RefreshDesc('<font color="#FFAA00"><b>Initializing Multifunctions, wait...</b></font>')
			else
				if MultiEnabled then Initialized = true end
				local Count = 0
				for _, v in ipairs(List) do
					local fn = Module.Functions[v]
					if fn and not fn.NoLock and not Module.IsMultiFunction(v) then Count = Count + 1 end
				end
				local Parts = {}
				for _, v in ipairs(List) do
					local fn = Module.Functions[v]
					if fn and not fn.NoLock then
						local title = (Module.FunctionDisplayNames and Module.FunctionDisplayNames[v]) or v
						local color = (Module.IsMultiFunction(v) or Count < 2) and "#00FF00" or "#FF0000"
						table.insert(Parts, '<font color="' .. color .. '"><b>' .. title .. '</b></font>')
					end
				end
				EnabledFunctionsLabel:RefreshDesc(#Parts > 0 and table.concat(Parts, "\n") or "None")
			end
		end
	end)

	Funcs:CreateDropdown(Home_Menu, "Weapon", "SelectWeapon", "Melee", { "Melee", "Sword", "Blox Fruit", "Gun" }, { global = true })
	Funcs:CreateDropdown(Home_Menu, "Farm Method", "FarmMode", "Quest", { "Quest", "No Quest", "Nearest" }, { global = true })
	Funcs:CreateDropdown(Home_Menu, "Quest Farm Mode", "QuestFarmMode", "Double Quest", { "Single Quest", "Double Quest", "Triple Quest" }, { global = true, save = true })
	Funcs:CreateSlider(Home_Menu, "Nearest (Distance)", "checknearestdist", 1000, 5000, 1500, { global = true })
	Funcs:CreateToggle(Home_Menu, "Auto Farm", "AutoFarm", false, { global = true, save = true, stop = true })
	Funcs:CreateToggle(Home_Menu, "Take Quest", "AcceptQuests", false, { global = true, save = true, description = "Accept Quest for Bones/Cakes" })
	Funcs:CreateToggle(Home_Menu, "Auto Bones", "AutoFarmBones", false, { global = true, save = true, stop = true })
	Funcs:CreateToggle(Home_Menu, "Enable Mastery", "MasteryFarm", false, { global = true, save = true })
	Funcs:CreateSlider(Home_Menu, "Health Mob%", "HealthMob", 15, 100, 25, { global = true })
	Funcs:CreateToggle(Home_Menu, "Auto Random Surprise", "Auto_Random_Surprise", false, { global = true, save = true })
	Funcs:CreateToggle(Home_Menu, "Auto Pray", "AutoPray", false, { global = true })
	Funcs:CreateToggle(Home_Menu, "Auto Try Luck", "AutoTryLuck", false, { global = true })
	Funcs:CreateToggle(Home_Menu, "Auto Katakuri", "AutoFarmPrince", false, { global = true, save = true, stop = true })
	Funcs:CreateToggle(Home_Menu, "Ignore Katakuri", "IgnoreCakePrince", false, { global = true })
	Funcs:CreateToggle(Home_Menu, "Auto Dough King", "AutoDoughKing", false, { global = true, save = true, stop = true })
	Funcs:CreateToggle(Home_Menu, "Ignore Farm Dough King Item", "IgnoreDoughChaliceFarm", false, { global = true, save = true, description = "this function will make the Auto Dough King only focus on boss and will not try to get chalice" })

	Funcs:CreateDropdown(Home_Menu, "Select Material", "SelectMaterial", (Data.Materials and Data.Materials[1]) or "Leather + Scrap Metal", Data.Materials or {}, { global = true })
	Funcs:CreateToggle(Home_Menu, "Auto Farm Material", "AutoMaterial", false, { global = true, stop = true })

	local Boss_Menu = Home_Left:addMenu("Boss Farm")
	Funcs:CreateDropdown(Boss_Menu, "Select Boss", "SelectBoss", 1, Data.BossNames or {}, { global = true })
	Funcs:CreateToggle(Boss_Menu, "Auto Farm Boss", "AutoFarmBoss", false, { global = true, save = true, stop = true })
	Funcs:CreateToggle(Boss_Menu, "Auto Kill All Bosses", "AutoKillAllBosses", false, { global = true, save = true, stop = true })
	Funcs:CreateToggle(Boss_Menu, "Get Boss Quest", "GetBossQuest", false, { global = true, save = true, description = "Automatically takes the boss quest before attacking" })

	local Tyrant_Menu = Home_Left:addMenu("Tyrant Farm")
	Funcs:CreateToggle(Tyrant_Menu, "Auto Summon Kill Tyrant Of The Skies", "AutoTyrantOfTheSkies", false, { global = true, save = true, stop = true, description = "turn on auto skill or gun shooting for destroying vases" })
	Funcs:CreateToggle(Tyrant_Menu, "Use Skull Guitar for Vases", "ShootGunTyrant", true, { global = true, save = true, description = "Uses Skull Guitar custom shoot to destroy Tyrant vases" })

	local Chest_Menu = Home_Left:addMenu("Chest Farm")
	Funcs:CreateToggle(Chest_Menu, "Start Farming Chest", "AutoChest", false, { global = true, save = true, stop = true })
	Funcs:CreateToggle(Chest_Menu, "Stop If Items", "StopChest", false, { global = true, save = true })
	Funcs:CreateToggle(Chest_Menu, "Auto Hop Server On Chests", "AutoHopChest", false, { global = true, save = true })
	Funcs:CreateSlider(Chest_Menu, "Chest Hop Target Count", "ChestHopCount", 1, 50, 10, { global = true, save = true })
	Funcs:CreateToggle(Chest_Menu, "Stop Hop If Chalice / Fist", "StopHopChestIfChalice", true, { global = true, save = true })

	local Home_Right = Tab.Home:addSection()
	local Settings_Menu = Home_Right:addMenu("Farm Settings")
	Funcs:CreateSlider(Settings_Menu, "Tweening Speed", "TweenSpeed", 10, 250, 230, { global = true })
	Funcs:CreateToggle(Settings_Menu, "Lock Anchored Y", "ForceAnchoredY", false, { locked = true, save = true, global = true })
	Funcs:CreateToggle(Settings_Menu, "Bypass TP ", "BypassTP", false, { locked = true, save = true, global = true })
	Funcs:CreateSlider(Settings_Menu, "Farm Distance", "PosY", 0, 30, 18, { global = true })
	Funcs:CreateSlider(Settings_Menu, "Bring Radius", "BringMonsterRadius", 150, 400, 350, { global = true })
	Funcs:CreateDropdown(Settings_Menu, "Pos Method", "PosMethod", "Above", { "Above", "Orbit" }, { global = true })
	Funcs:CreateToggle(Settings_Menu, "Start Bring", "BringMonster", true, { global = true, save = true })
	Funcs:CreateDropdown(Settings_Menu, "Attack Method", "FastSettings", "Fast Attack", { "Fast Attack", "Legit Attack" }, { global = true })
	Funcs:CreateSlider(Settings_Menu, "Fast Attack Delay", "FastAttackDelay", 0, 1, 0, { global = true, step = 0.01 })
	Funcs:CreateToggle(Settings_Menu, "Fast Attack", "AutoAttack", true, { global = true, save = true })
	Funcs:CreateToggle(Settings_Menu, "Quantum Attack", "QuantumAttack", false, { global = true })
	Funcs:CreateToggle(Settings_Menu, "Auto Attack Gun", "AutoAttackGun", true, { global = true, save = true })
	Funcs:CreateDropdown(Settings_Menu, "Dragonstorm Mode", "DragonstormMode", "Spread Damage", { "Spread Damage", "Single Damage" }, { global = true, save = true, description = "Choose between Spread Damage or Single Damage for Dragonstorm gun" })
	Funcs:CreateSlider(Settings_Menu, "Gun Shoot Amount", "ShootAmount", 1, 10, 1, { global = true, save = true, description = "Number of shots to fire per attack cycle" })
	Funcs:CreateToggle(Settings_Menu, "Remove Fast Attack Animation", "RemoveAnimationFast", true, { global = true, save = true })
	Funcs:CreateToggle(Settings_Menu, "attack mobs", "attackmobs", true, { global = true, save = true })
	Funcs:CreateToggle(Settings_Menu, "attack players", "attackplayers", true, { global = true, save = true })
	Funcs:CreateToggle(Settings_Menu, "Auto Activate Observation Haki", "AutoActivateObservationHaki", false, { global = true, save = true })
	Funcs:CreateToggle(Settings_Menu, "Auto Set Spawn Point", "AutoSetSpawnPoint", false, { global = true, save = true })
	Funcs:CreateToggle(Settings_Menu, "Debounce Quests", "QuestDebounce", false, { global = true })
	Funcs:CreateToggle(Settings_Menu, "Bypass Get Quest", "BypassGetQuest", false, { global = true, save = true, description = "Gets the quest without teleporting to the quest NPC" })
	Funcs:CreateDropdown(Settings_Menu, "Select Team", "TeamSelectLoad", 1, { "Pirates", "Marines" }, { global = true })
	Funcs:CreateToggle(Settings_Menu, "Auto Load Script on Load", "AutoLoadScriptonLoad", false, { global = true, save = true, description = "Works on higher unc executors", callback = Actions.OnAutoLoadScript })
	Funcs:CreateToggle(Settings_Menu, "Disable Damage Counter", "DisableDamageCounter", false, { callback = Actions.ToggleDamageCounter })
	Funcs:CreateToggle(Settings_Menu, "Disable Notifications", "DisableNotifications", false, { callback = Actions.ToggleNotifications })
	Funcs:CreateToggle(Settings_Menu, "Walk in Water", "Water", true, { callback = Actions.ToggleWalkInWater })
	Funcs:CreateSlider(Settings_Menu, "Server Hop Delay (s)", "HopDelay", 1, 60, 10, { global = true, save = true, description = "Delay in seconds before hopping servers" })
	Funcs:CreateToggle(Settings_Menu, "Auto Hop when 30mins", "AutoHopwhen30mins", false, { locked = true, global = true, save = true, callback = Actions.OnAutoHop30Mins })
	Funcs:CreateToggle(Settings_Menu, "Auto Hop When Admin Joined", "HopWhenAdmin", true, { callback = Actions.ToggleHopAdmin })
	Funcs:CreateToggle(Settings_Menu, "Anti Afk", "AntiAFK", true, { callback = Actions.ToggleAntiAFK })
	if Actions.RemoveEffects then
		Settings_Menu:addButton("Remove Effects", Actions.RemoveEffects)
	end

	local Skills_Menu = Home_Right:addMenu("Farm Settings")
	Funcs:CreateDropdown(Skills_Menu, "Select Skills", "SelectSkills", "Blox Fruit", { "Blox Fruit", "Melee", "Sword", "Gun" }, { global = true }, true)
	Funcs:CreateDropdown(Skills_Menu, "Blox Fruit Skills", "BloxFruitKeys", "Z", { "Z", "X", "C", "V", "F" }, { global = true }, true)
	Funcs:CreateDropdown(Skills_Menu, "Melee Skills", "MeleeKeys", "Z", { "Z", "X", "C" }, { global = true }, true)
	Funcs:CreateDropdown(Skills_Menu, "Sword Skills", "SwordKeys", "Z", { "Z", "X" }, { global = true }, true)
	Funcs:CreateDropdown(Skills_Menu, "Gun Skills", "GunKeys", "Z", { "Z", "X" }, { global = true }, true)
	Funcs:CreateToggle(Skills_Menu, "Auto Use Skills", "AutoSkills", false, { global = true, save = true })

	local SkillsTime_Menu = Home_Right:addMenu("Skills Settings")
	Funcs:CreateSlider(SkillsTime_Menu, "Z Hold Time (ms)", "HoldTime_Z", 0, 5, 0, { global = true, save = true, step = 0.1 })
	Funcs:CreateSlider(SkillsTime_Menu, "X Hold Time (ms)", "HoldTime_X", 0, 5, 0, { global = true, save = true, step = 0.1 })
	Funcs:CreateSlider(SkillsTime_Menu, "C Hold Time (ms)", "HoldTime_C", 0, 5, 0, { global = true, save = true, step = 0.1 })
	Funcs:CreateSlider(SkillsTime_Menu, "V Hold Time (ms)", "HoldTime_V", 0, 5, 0, { global = true, save = true, step = 0.1 })
	Funcs:CreateSlider(SkillsTime_Menu, "F Hold Time (ms)", "HoldTime_F", 0, 5, 0, { global = true, save = true, step = 0.1 })
	Funcs:CreateSlider(SkillsTime_Menu, "Blox Fruit Skill Delay (ms)", "BloxFruitDelay", 0, 5, 0, { global = true, save = true, step = 0.1 })
	Funcs:CreateSlider(SkillsTime_Menu, "Melee Skill Delay (ms)", "MeleeDelay", 0, 5, 0, { global = true, save = true, step = 0.1 })
	Funcs:CreateSlider(SkillsTime_Menu, "Sword Skill Delay (ms)", "SwordDelay", 0, 5, 0, { global = true, save = true, step = 0.1 })
	Funcs:CreateSlider(SkillsTime_Menu, "Gun Skill Delay (ms)", "GunDelay", 0, 5, 0, { global = true, save = true, step = 0.1 })
end

function UITabs.BuildSub(Tab, ctx)
	local Funcs = ctx.Funcs

	local Sub_Left = Tab.Sub:addSection()
	local WorldFarm_Menu = Sub_Left:addMenu("World Farm")
	Funcs:CreateToggle(WorldFarm_Menu, "Auto Second Sea Quest", "AutoSecondSea", false, { global = true, stop = true })
	Funcs:CreateToggle(WorldFarm_Menu, "Auto Third Sea Quest", "AutoThirdSea", false, { global = true, stop = true })

	local QuestFarm_Menu = Sub_Left:addMenu("Quest Farm")
	Funcs:CreateToggle(QuestFarm_Menu, "Complete Saber Quest", "AutoUnlockSaber", false, { global = true, stop = true })
	Funcs:CreateToggle(QuestFarm_Menu, "Complete Bartilo Quest", "AutoBartiloQuest", false, { global = true, stop = true })
	Funcs:CreateToggle(QuestFarm_Menu, "Complete Citizen Quest", "CompleteCitizenQuest", false, { global = true, stop = true })
	Funcs:CreateToggle(QuestFarm_Menu, "Complete Rainbow Haki Quest", "GetRainbowHaki", false, { global = true, stop = true })

	local SubItem_Menu = Sub_Left:addMenu("Items Farm")
	Funcs:CreateToggle(SubItem_Menu, "Auto Get Yama (Fully)", "AutoYama", false, { global = true, save = true, stop = true })
	Funcs:CreateToggle(SubItem_Menu, "Auto Get Tushita (Fully)", "AutoTushita", false, { global = true, save = true, stop = true })
	Funcs:CreateToggle(SubItem_Menu, "Auto Get CDK (Fully)", "AutoCDKQuest", false, { global = true, locked = true, stop = true, save = true, description = "don't turn on remove fog while using this function" })
	Funcs:CreateToggle(SubItem_Menu, "Auto Get Rengoku (Fully)", "AutoRengoku", false, { global = true, stop = true })
	Funcs:CreateToggle(SubItem_Menu, "Auto Get TTK (Fully)", "AutoTTK", false, { global = true, save = true, stop = true })
	Funcs:CreateToggle(SubItem_Menu, "Auto Evolve DarkBlade (V2)", "AutoGetDBV2", false, { locked = true, global = true, stop = true })
	Funcs:CreateToggle(SubItem_Menu, "Auto Shark Anchor (Fully)", "AutoSharkAnchor", false, { locked = true, global = true, stop = true })
	Funcs:CreateToggle(SubItem_Menu, "Auto Get Skull Guitar (Fully)", "AutoGetSkullGuitar", false, { global = true, locked = true, save = true, stop = true })
	Funcs:CreateToggle(SubItem_Menu, "Ignore Material Farm for Skull Guitar", "IgnoreMaterialFarmGuitar", false, { global = true, locked = true, stop = true })

	local SwordMastery_Menu = Sub_Left:addMenu("Sword Mastery")
	Funcs:CreateSlider(SwordMastery_Menu, "Select Sword Mastery", "SelectSwordMastery", 100, 600, 600, { locked = true, global = true })
	Funcs:CreateToggle(SwordMastery_Menu, "Auto Mastery Swords (Fully)", "AutoMasterySwords", false, { global = true, save = true })

	local FightStyle_Menu = Sub_Left:addMenu("Fight Style Obtainment")
	Funcs:CreateToggle(FightStyle_Menu, "Auto Death Step", "AutoDeathStep", false, { global = true, stop = true })
	Funcs:CreateToggle(FightStyle_Menu, "Auto Sharkman Karate", "AutoSharkmanKarate", false, { global = true, stop = true })
	Funcs:CreateToggle(FightStyle_Menu, "Auto Electric Claw", "AutoElectricClaw", false, { global = true, stop = true })
	Funcs:CreateToggle(FightStyle_Menu, "Auto Dragon Talon", "AutoDragonTalon", false, { global = true, stop = true })

	local Sub_Right = Tab.Sub:addSection()
	local RaidFarm_Menu = Sub_Right:addMenu("Timely Farm")
	Funcs:CreateToggle(RaidFarm_Menu, "Auto Elite Hunter", "AutoTaskEliteHunter", false, { global = true, save = true, stop = true })
	Funcs:CreateToggle(RaidFarm_Menu, "Auto Factory Raid", "AutoFactoryRaid", false, { global = true, save = true, stop = true })
	Funcs:CreateToggle(RaidFarm_Menu, "Auto Pirate Raid", "AutoFarmPirateRaid", false, { global = true, save = true, stop = true })
	Funcs:CreateToggle(RaidFarm_Menu, "Auto Soul Reaper", "AutoSoulReaper", false, { global = true, save = true, stop = true })
	Funcs:CreateToggle(RaidFarm_Menu, "Auto Darkbeard", "AutoDarkbeard", false, { global = true, save = true, stop = true })
	Funcs:CreateToggle(RaidFarm_Menu, "Auto Greybeard", "AutoGreybeard", false, { global = true, save = true, stop = true })
	Funcs:CreateToggle(RaidFarm_Menu, "Auto Cursed Captain", "AutoCursedCaptain", false, { global = true, save = true, stop = true })
	Funcs:CreateToggle(RaidFarm_Menu, "Auto Open Colors Plate", "AutoOpenColorsTask", false, { global = true, save = false, stop = true })
	Funcs:CreateToggle(RaidFarm_Menu, "Auto True Form Rip Indra", "AutoRipIndra", false, { global = true, save = true, stop = true })

	local TasksFarm_Menu = Sub_Right:addMenu("Other Farm")
	Funcs:CreateToggle(TasksFarm_Menu, "Start Farm Observation", "AutoFarmObservation", false, { global = true, save = true, stop = true })
	Funcs:CreateToggle(TasksFarm_Menu, "Auto Get Observation V2", "AutoKenV2", false, { global = true, save = true, stop = true })
	Funcs:CreateToggle(TasksFarm_Menu, "Farm Observation Hopping", "StartObsHop", false, { global = true, save = true })
	Funcs:CreateToggle(TasksFarm_Menu, "Auto Dummy Training", "DummyTraining", false, { global = true, save = true, stop = true })
end

function UITabs.BuildSeaEvents(Tab, ctx)
	local Funcs = ctx.Funcs
	local Module = ctx.Module
	local Data = ctx.Data or {}
	local Actions = ctx.Actions or {}

	local SEvent_Left = Tab.Sevent:addSection()
	local Mirage_Menu = SEvent_Left:addMenu("Mirage Event")
	Funcs:CreateToggle(Mirage_Menu, "Auto Find Mirage Island", "AutoFindMirageIsland", false, { global = true, save = true, stop = true })
	Funcs:CreateToggle(Mirage_Menu, "Teleport to Mirage", "AutoTeleportMirage", false, { global = true, save = true, stop = true })

	local Kitsune_Menu = SEvent_Left:addMenu("Kitsune Event")
	Funcs:CreateToggle(Kitsune_Menu, "Auto Find Kitsune Island", "AutoFindKitsuneIsland", false, { global = true, save = true, stop = true })
	Funcs:CreateToggle(Kitsune_Menu, "Teleport to Shrine", "AutoTeleportKitsune", false, { global = true, save = true, stop = true })
	Funcs:CreateToggle(Kitsune_Menu, "Auto Collect Azure Embers", "CollectAzure", false, { global = true, save = true, stop = true })
	Module._BlueMoonState = "FIND_ISLAND"
	Funcs:CreateToggle(Kitsune_Menu, "Auto Kitsune Farm", "AutoBlueMoonFarm", false, { global = true, lock = true, save = true, stop = true })
	Funcs:CreateSlider(Kitsune_Menu, "Set Azure Ember", "SetAzureEmber", 1, 25, 1, { global = true })
	Funcs:CreateToggle(Kitsune_Menu, "Auto Trade Azure Ember", "TradeAzureEmber", false, { global = true, save = true })

	local Leviatan_Menu = SEvent_Left:addMenu("Leviathan Hunt")
	Leviatan_Menu:addButton("Bribe", Actions.BribeLeviathan or function() end)
	local FindLeviathan = Funcs:CreateToggle(Leviatan_Menu, "Auto Find Leviathan", "AutoFindLeviatan", false, { locked = true, global = true, stop = true })
	Module._FindLeviathan = FindLeviathan
	Funcs:CreateToggle(Leviatan_Menu, "Ignore Sea Events While Finding", "AutoIgnoreSeaEventsLeviathan", false, { global = true, save = true, description = "Ignores sea beasts, sharks, and ships so boat sails uninterrupted to Leviathan" })
	Funcs:CreateToggle(Leviatan_Menu, "Auto Kill Leviathan", "AutoKillLeviathan", false, { locked = true, global = true, stop = true })
	Funcs:CreateToggle(Leviatan_Menu, "Auto Sail back to Tiki", "AutoSailbacktoTiki", false, { locked = true, global = true, stop = true })

	local SEvent_Right = Tab.Sevent:addSection()
	local SeaFarm_Menu = SEvent_Right:addMenu("Sea Farm")
	Funcs:CreateDropdown(SeaFarm_Menu, "Select Boat", "BoatSelected", "PirateBrigade", Data.BoatsList or {}, { global = true, save = true })
	Funcs:CreateDropdown(SeaFarm_Menu, "Select Zone", "SeaLevelSelected", 6, Data.ZoneList or {}, { global = true })
	Funcs:CreateSlider(SeaFarm_Menu, "Boat Height", "BoatPosY", 0, 150, 31, { locked = true, global = true })
	Funcs:CreateSlider(SeaFarm_Menu, "Boat Speed", "SpeedBoat", 10, 250, 230, { global = true })
	Funcs:CreateDropdown(SeaFarm_Menu, "Sea Event Targets", "SeaEventTargets", 1, Data.SeaEventTargets or {}, { global = true }, true)

	local BoatTargetList = Actions.GetAllBoats and Actions.GetAllBoats() or { "My Boat" }
	local BoatTargetDropdown = Funcs:CreateDropdown(SeaFarm_Menu, "Select Owned Boat", "SailTargetBoat", "My Boat", BoatTargetList, { global = true })
	SeaFarm_Menu:addButton("Refresh Boats", function()
		if Actions.GetAllBoats then
			BoatTargetList = Actions.GetAllBoats()
			BoatTargetDropdown:Refresh(BoatTargetList)
		end
	end)
	Funcs:CreateToggle(SeaFarm_Menu, "Auto Drive", "AutoSail", false, { global = true, stop = true })
	SeaFarm_Menu:addButton("Buy New Boat", Actions.BuyNewBoat or function() end)
	Funcs:CreateToggle(SeaFarm_Menu, "Auto Farm Sea Events", "AutoFarmSeaEvents", false, { global = true, description = "don't turn off Auto Drive when farming sea events, it's connected" })
	Funcs:CreateToggle(SeaFarm_Menu, "Protect Boat (Float in Combat)", "ProtectBoat", true, { global = true, save = true, description = "Floats your boat high in the air when fighting sea events to prevent damage" })
	Funcs:CreateToggle(SeaFarm_Menu, "Auto Buy New Boat When dies", "AutoBuyNewBoatWhendies", false, { global = true })
	Funcs:CreateToggle(SeaFarm_Menu, "Auto Reset Charater if boat destroyed", "ResetPlayerdestroyboat", false, { global = true })
	Funcs:CreateToggle(SeaFarm_Menu, "Auto Dodge Terror Shark", "DodgeTerror", true, { global = true, save = true })
	Funcs:CreateToggle(SeaFarm_Menu, "Auto Dodge Seabeast", "DodgefSeabeast", true, { global = true, save = true })
	Funcs:CreateToggle(SeaFarm_Menu, "Use M1 DragonStorm for Seabeast/ships", "UseDragonSforSeabeasts", false, { global = true })
	Funcs:CreateSlider(SeaFarm_Menu, "Manual Speed", "ManualBoatSpeed", 20, 250, 150, { global = true, save = true })
	Funcs:CreateToggle(SeaFarm_Menu, "Manual Increase Boat Speed", "ManualIncreaseBoatSpeed", false, { global = true, save = true })

	local Fishing_Menu = SEvent_Right:addMenu("Fishing")
	Funcs:CreateDropdown(Fishing_Menu, "Fishing Rods", "SelectedRod", 1, Data.RodsList or {}, { global = true })
	Funcs:CreateDropdown(Fishing_Menu, "Baits", "SelectedBait", 1, Data.BaitsList or {}, { global = true })
	Fishing_Menu:addButton("Open Fish Index", Actions.OpenFishIndex or function() end)
	Funcs:CreateToggle(Fishing_Menu, "Auto Fishing", "Auto_Fishing", false, { global = true })
	Funcs:CreateToggle(Fishing_Menu, "Auto Catch Chest", "AutoGetChest", false, { global = true })
	Funcs:CreateToggle(Fishing_Menu, "Auto Craft Bait", "AutoCraftBait", false, { global = true })
	Funcs:CreateToggle(Fishing_Menu, "Auto Get / Complete Angler Quest", "AutoGetAnglerQuest", false, { global = true, save = true })
	Funcs:CreateToggle(Fishing_Menu, "Auto Sell Fish", "AutoSellFish", false, { global = true })
	Funcs:CreateToggle(Fishing_Menu, "Auto Use Rod Skill", "AutoUseRodSkill", false, { global = true })

	local Slap_Menu = SEvent_Right:addMenu("FishSlap Minigame")
	Funcs:CreateToggle(Slap_Menu, "Auto Fish Slap", "AutoSlap", false, { global = true })
end

function UITabs.BuildPlayer(Tab, ctx)
	local Funcs = ctx.Funcs
	local Settings = ctx.Settings
	local Module = ctx.Module
	local Actions = ctx.Actions or {}

	local Player_Left = Tab.Player:addSection()
	local PlayerStats_Menu = Player_Left:addMenu("Player Stats")
	local PlayerStat = PlayerStats_Menu:addLabel("Player Status", "Scanning for Information...")
	task.spawn(function()
		while task.wait(0.5) do
			if Actions.GetStatsInfo then
				PlayerStat:RefreshDesc(Actions.GetStatsInfo())
			end
		end
	end)

	Funcs:CreateSlider(PlayerStats_Menu, "Select Points", "PointsSlider", 0, 1000, 10, { global = true })
	Funcs:CreateToggle(PlayerStats_Menu, "Melee", "Melee", false, { global = true })
	Funcs:CreateToggle(PlayerStats_Menu, "Defense", "Defense", false, { global = true })
	Funcs:CreateToggle(PlayerStats_Menu, "Sword", "Sword", false, { global = true })
	Funcs:CreateToggle(PlayerStats_Menu, "Gun", "Gun", false, { global = true })
	Funcs:CreateToggle(PlayerStats_Menu, "Devil Fruit", "DemonFruit", false, { global = true })
	Funcs:CreateToggle(PlayerStats_Menu, "Start Adding Stats", "AutoStats", false, { global = true, callback = function(Value)
		if Value and Actions.AutoStats then Actions.AutoStats() end
	end })

	local Player_Right = Tab.Player:addSection()
	local ESP_Menu = Player_Right:addMenu("ESP Menu")
	for _, esp in next, {
		{ "Players ESP", "ESPPlayer", "Player", ctx.PlayerESP },
		{ "Islands ESP", "ESPIsland", "Island", ctx.IslandESP },
		{ "Fruits ESP", "DevilFruitESP", "Fruit", ctx.FruitESP },
		{ "Chests ESP", "ESPChest", "Chest", ctx.ChestESP },
		{ "Berries ESP", "ESP_Berries", "Berry", ctx.BerryESP },
		{ "Natural Fruits ESP (Pineapple, etc.)", "ESP_RealFruits", "RealFruit", ctx.RealFruitESP }
	} do
		Funcs:CreateToggle(ESP_Menu, esp[1], esp[2], false, { callback = function(Value)
			Settings[esp[2]] = Value
			if not Value then
				if ctx.ClearESP then ctx.ClearESP(esp[3]) end
			else
				if esp[4] then esp[4]() end
			end
		end })
	end

	local PVP_Menu = Player_Right:addMenu("PVP Menu")
	local PlayerDropdown
	local function GetPList() return Actions.GetPlayerList and Actions.GetPlayerList() or { "Nearest" } end
	PlayerDropdown = Funcs:CreateDropdown(PVP_Menu, "Select Player", "SelectPlayer", 1, GetPList(), { global = true })
	PVP_Menu:addButton("Refresh Player List", function()
		if PlayerDropdown and PlayerDropdown.Refresh then
			PlayerDropdown:Refresh(GetPList())
		end
	end)

	Funcs:CreateToggle(PVP_Menu, "Cam Lock", "CamLock", false, { global = true, callback = Actions.OnCamLockToggle })
	Funcs:CreateToggle(PVP_Menu, "Spectate Player", "SpectatePlayer", false, { global = true, callback = Actions.OnSpectateToggle })
	Funcs:CreateToggle(PVP_Menu, "Teleport to Player", "TeleporttoPlayer", false, { global = true, stop = true, callback = Actions.OnTPPlayerToggle })
	Funcs:CreateToggle(PVP_Menu, "Enable Aimbot ", "EnableAimbot", false, { global = true })
	PVP_Menu:addButton("Get Player Quest", Actions.GetPlayerHunterQuest or function() end)

	local Server_Menu = Player_Right:addMenu("Server Menu")
	local ServerInfo = Server_Menu:addLabel("Server Status", "Loading..."); Module._ServerInfo = ServerInfo
	Server_Menu:addButton("Refresh Server Info", function()
		pcall(function()
			if Actions.StatusServer then ServerInfo:RefreshDesc(Actions.StatusServer()) end
		end)
	end)
	local PlayerInfo = Server_Menu:addLabel("Player Status", "Loading...")
	Server_Menu:addButton("Refresh Player Info", function()
		if Actions.PlayerStatus then PlayerInfo:RefreshDesc(Actions.PlayerStatus()) end
	end)
	local FruitStock = Server_Menu:addLabel("Fruit Stock", "Loading fruit stock...")
	Server_Menu:addButton("Refresh Fruit Stock", function()
		if Actions.GetFruitStock then FruitStock:RefreshDesc(Actions.GetFruitStock()) end
	end)
	task.spawn(function()
		task.wait(0.5)
		pcall(function()
			if Actions.StatusServer and ServerInfo then
				ServerInfo:RefreshDesc(Actions.StatusServer())
			end
		end)
	end)
end

function UITabs.BuildDragon(Tab, ctx)
	local Funcs = ctx.Funcs
	local Settings = ctx.Settings
	local Module = ctx.Module
	local Actions = ctx.Actions or {}

	local Dragon_Left = Tab.Dragon:addSection()
	local Berry_Menu = Dragon_Left:addMenu("Berry Farm")
	Funcs:CreateToggle(Berry_Menu, "Auto Collect Berries", "AutoBerrySafe", false, { global = true, stop = true })
	Funcs:CreateToggle(Berry_Menu, "Hop If No Berries", "HopIfNoBerries", false, { global = true, save = true })

	local Belt_Menu = Dragon_Left:addMenu("Belt Obtainment")
	Belt_Menu:addButton("Teleport to Dojo Trainer", Actions.TPDojoTrainer or function() end)
	Funcs:CreateToggle(Belt_Menu, "Auto White Belt", "AutoWhiteBelt", false, { global = true, stop = true })
	Funcs:CreateToggle(Belt_Menu, "Auto Purple Belt", "AutoPurpleBelt", false, { global = true, stop = true })

	local Dragon_Right = Tab.Dragon:addSection()
	local Prehistoric_Menu = Dragon_Right:addMenu("Prehistoric Event")
	local FindPrehistoricIsland = Funcs:CreateToggle(Prehistoric_Menu, "Auto Find Prehistoric Island", "AutoFindPrehistoricIsland", false, { global = true, save = true, stop = true })
	Module._FindPrehistoricIsland = FindPrehistoricIsland
	Funcs:CreateToggle(Prehistoric_Menu, "Teleport to Prehistoric Island", "AutoTeleportPrehistoric", false, { global = true, save = true, stop = true })
	Funcs:CreateToggle(Prehistoric_Menu, "Auto Complete Volcanic Event", "AutoVolcanicEvent", false, { global = true, stop = true })
	Funcs:CreateToggle(Prehistoric_Menu, "Use Skull Guitar for Volcano", "ShootGunVolcano", true, { global = true, save = true, description = "Uses Skull Guitar custom shoot to patch the volcano" })
	Funcs:CreateToggle(Prehistoric_Menu, "Auto Collect Bones", "AutoCollectBones", false, { global = true, save = true, stop = true })
	Funcs:CreateToggle(Prehistoric_Menu, "Auto Collect Dragon Eggs", "AutoCollectEgg", false, { global = true, save = true, stop = true })
	Funcs:CreateToggle(Prehistoric_Menu, "Auto Farm Blaze Ember", "AutoQuestBlaze", false, { global = true, save = true, stop = true })
	Funcs:CreateDropdown(Prehistoric_Menu, "Select Gun", "SelectGunBlaze", 1, { "Skull Guitar", "Bazooka" }, { global = true })
	Funcs:CreateToggle(Prehistoric_Menu, "Use Shoot Gun for tree quest", "ShootGunBlaze", false, { global = true, save = true })
	Prehistoric_Menu:addButton("Teleport to Dragon Hunter", Actions.TPDragonHunter or function() end)
	Prehistoric_Menu:addButton("Teleport to Dragon Wizard", Actions.TPDragonWizard or function() end)
	Funcs:CreateToggle(Prehistoric_Menu, "Auto Upgrade Dragon Talon", "AutoUpgradeDragonTalon", false, { callback = Actions.ToggleUpgradeDragonTalon })
	Prehistoric_Menu:addButton("Craft Volcanic Magnet", function() Actions.CraftPrehistoricItem("Volcanic Magnet") end)
	Prehistoric_Menu:addButton("Craft Dragonheart", function() Actions.CraftPrehistoricItem("Dragonheart") end)
	Prehistoric_Menu:addButton("Craft Dragonstorm", function() Actions.CraftPrehistoricItem("Dragonstorm") end)
	Prehistoric_Menu:addButton("Craft Dino Hood", function() Actions.CraftPrehistoricItem("DinoHood") end)
	Prehistoric_Menu:addButton("Craft T-Rex Skull", function() Actions.CraftPrehistoricItem("TRexSkull") end)

	local Draco_Menu = Dragon_Right:addMenu("Draco Race")
	local AutoTrialDracoToggle = Funcs:CreateToggle(Draco_Menu, "Teleport to Draco Trial", "AutoTrialDracoTP", false, { global = true, stop = true })
	Module._AutoTrialDracoToggle = AutoTrialDracoToggle
	Draco_Menu:addButton("Change to Draco Race", Actions.ChangeDracoRace or function() end)
	Funcs:CreateToggle(Draco_Menu, "Auto Draco Race V2 ", "AutoCollectFireFlowers", false, { global = true, stop = true })
	Funcs:CreateToggle(Draco_Menu, "Auto Complete Draco Trial", "AutoCompleteDracoTrial", false, { locked = true, global = true, stop = true })
end

function UITabs.BuildRaid(Tab, ctx)
	local Funcs = ctx.Funcs
	local Settings = ctx.Settings
	local Module = ctx.Module
	local Data = ctx.Data or {}
	local Actions = ctx.Actions or {}

	local Raid_Left = Tab.Raid:addSection()
	local Raid_Menu = Raid_Left:addMenu("Raid Menu")
	Funcs:CreateDropdown(Raid_Menu, "Raid Chip", "SelectRaid", 1, Data.Raids_Chip or {}, { global = true })
	Funcs:CreateToggle(Raid_Menu, "Auto Buy Chip", "AutoBuyChip", false, { global = true, save = true })
	local AutoRaidToggle = Funcs:CreateToggle(Raid_Menu, "Auto Complete Raid", "AutoRaidFull", false, { global = true, stop = true })
	Module._AutoRaidToggle = AutoRaidToggle
	Funcs:CreateToggle(Raid_Menu, "Instant Kill Islands 4-5 ", "InstantKillLateIslands", false, { locked = true, global = true })
	Funcs:CreateToggle(Raid_Menu, "Auto Unstore Below 1m Fruit", "AutoUnstoreBelowFruit", false, { global = true, save = true, description = "this will ignore fruit skins" })
	Funcs:CreateToggle(Raid_Menu, "Auto Awaken", "AutoAwaken", false, { global = true, save = true })
	Funcs:CreateSlider(Raid_Menu, "Frags Cap", "FragsCap", 1000, 1000000, 1000, { global = true })
	Funcs:CreateToggle(Raid_Menu, "Auto stop raid when fragments reach cap", "Autostopraid", false, { global = true, save = true })

	local Dungeon_Menu = Raid_Left:addMenu("Dungeon Menu")
	Funcs:CreateToggle(Dungeon_Menu, "Auto Unlock Difficulties", "AutoUnlockDifficulties", false, { global = true, save = true, description = "Automatically unlocks Hard and Challenge difficulties using Simulation Data" })
	Funcs:CreateToggle(Dungeon_Menu, "Auto Complete Dungeon", "AutoDungeonFull", false, { global = true, stop = true })
	Funcs:CreateToggle(Dungeon_Menu, "Auto Destroy Shrines and Vents", "AutoDungeonShrine", false, { global = true, stop = true })
	Funcs:CreateDropdown(Dungeon_Menu, "Select Cards", "CardsSelection", 1, Data.DungeonCards or {}, { global = true }, true)
	Funcs:CreateToggle(Dungeon_Menu, "Auto Select Cards", "AutoCardsDungeon", false, { global = true })
	Dungeon_Menu:addButton("Unlock Next Difficulty", Actions.UnlockDungeonDifficulty or function() end)
	Dungeon_Menu:addButton("Teleport to Dungeon Map", Actions.TPDungeonHub or function() end)
	Dungeon_Menu:addButton("Return to Previous Sea", Actions.TPDungeonBack or function() end)

	local Law_Menu = Raid_Left:addMenu("Law Menu")
	Funcs:CreateToggle(Law_Menu, "Start Law Raid Farm", "AutoLawRaid", false, { global = true, stop = true, save = true })

	local Raid_Right = Tab.Raid:addSection()
	local Fruit_Menu = Raid_Right:addMenu("Fruit Menu")
	Fruit_Menu:addButton("Open Normal Shop", Actions.OpenNormalFruitShop or function() end)
	Fruit_Menu:addButton("Open Advanced Shop", Actions.OpenAdvFruitShop or function() end)
	Funcs:CreateToggle(Fruit_Menu, "Auto Roll Fruit", "Random_Auto", false, { global = true, save = true })
	Funcs:CreateToggle(Fruit_Menu, "Auto Store Fruit", "AutoStoreFruit", false, { global = true, save = true })
	local FruitInfo = Fruit_Menu:addLabel("Fruit Spawn Status", "Scanning for fruit...")
	task.spawn(function()
		while task.wait(1.5) do
			if Actions.GetFruitSpawnStatus then
				FruitInfo:RefreshDesc(Actions.GetFruitSpawnStatus())
			end
		end
	end)
	Funcs:CreateToggle(Fruit_Menu, "Teleport to Fruit", "Tweenfruit", false, { global = true, save = true, stop = true })
	Funcs:CreateToggle(Fruit_Menu, "Hop If No Fruit In Server", "HopIfNoFruit", false, { global = true, save = true })
	Funcs:CreateSlider(Fruit_Menu, "Server Hop Delay (Fruit)", "HopDelay", 1, 60, 10, { global = true, save = true, description = "Delay in seconds before hopping when no fruit is found" })
	Funcs:CreateToggle(Fruit_Menu, "Fruit Notification", "FruitCheck", false, { global = true, save = true })
	Fruit_Menu:addButton("Teleport To Advanced Fruit Dealer", Actions.TPAdvFruitDealer or function() end)

	local Trinket_Menu = Raid_Right:addMenu("Trinkets & Refiner")
	Trinket_Menu:addButton("Buy Trinket", Actions.BuyTrinket or function() end)
	Funcs:CreateToggle(Trinket_Menu, "Auto Buy Trinkets", "AutoBuyTrinkets", false, { global = true, save = true, description = "Automatically buys trinkets when fragments/currency available" })
	Trinket_Menu:addButton("Fuse / Merge 3 Trinkets", Actions.FuseTrinkets or function() end)
	Funcs:CreateToggle(Trinket_Menu, "Auto Fuse / Merge Trinkets", "AutoFuseTrinkets", false, { global = true, save = true, description = "Automatically merges 3 matching trinkets to upgrade grade" })
	Trinket_Menu:addButton("Reforge / Refine Trinket", Actions.RefineTrinket or function() end)
	Funcs:CreateToggle(Trinket_Menu, "Auto Refine Trinket", "AutoRefineTrinkets", false, { global = true, save = true, description = "Automatically rerolls/refines trinket stats" })
	Trinket_Menu:addButton("Open Trinket Merge GUI", Actions.OpenTrinketMergeGUI or function() end)
	Trinket_Menu:addButton("Open Trinket Refiner GUI", Actions.OpenTrinketRefineGUI or function() end)
	Trinket_Menu:addButton("Open Trinket Scrap / Trash GUI", Actions.OpenTrinketScrapGUI or function() end)
	Funcs:CreateToggle(Trinket_Menu, "Auto Scrap Junk Trinkets", "AutoScrapTrinkets", false, { global = true, save = true, description = "Automatically scraps surplus trinkets for simulation data" })
end

function UITabs.BuildTrial(Tab, ctx)
	local Funcs = ctx.Funcs
	local Data = ctx.Data or {}
	local Actions = ctx.Actions or {}

	local Trial_Left = Tab.Trial:addSection()
	local Trial = Trial_Left:addMenu("Trials")
	if Actions.InitTempleOfTime then Actions.InitTempleOfTime() end
	Trial:addButton("Go to Race Door", Actions.TPRaceDoor or function() end)
	Funcs:CreateToggle(Trial, "Auto (Activate) Race", "AutoActiveRacenear", false, { global = true, description = "instantly activates the race the moment 2+ accounts are ready there" })
	Funcs:CreateToggle(Trial, "Auto Complete Trials", "AutoFinishTrial", false, { global = true, stop = true })
	Funcs:CreateToggle(Trial, "Kill Players after Trial", "AutoKillPlayerinTrial", false, { global = true, stop = true })
	Trial:addButton("Reset Character", Actions.ResetCharHead or function() end)
	Funcs:CreateToggle(Trial, "Auto Choose Gear", "AutoChooseGear", false, { global = true, stop = true, description = "Automatically selects and places your gear in the Ancient Clock upon winning the trial" })
	Funcs:CreateDropdown(Trial, "Train Method", "TrainMethod", "Bones", Data.TrainMethods or { "Bones", "Cakes" }, { global = true })
	Funcs:CreateToggle(Trial, "Start Auto Train", "AutoTrainGear", false, { global = true, stop = true })
	Funcs:CreateToggle(Trial, "Auto Pull Lever (Fully)", "AutoFullyPullLever", false, { locked = true, global = true, save = true, stop = true })
	Funcs:CreateToggle(Trial, "Teleport To Blue Gear", "TweenMGear", false, { global = true })

	local Tp = Trial_Left:addMenu("Area")
	Tp:addButton("Teleport to Top of Great Tree", function() Actions.TPTrialArea("GreatTree") end)
	Tp:addButton("Teleport to Temple of Time", function() Actions.TPTrialArea("TempleOfTime") end)
	Tp:addButton("Teleport to Ancient One", function() Actions.TPTrialArea("AncientOne") end)
	Tp:addButton("Teleport to Lever Pull", function() Actions.TPTrialArea("LeverPull") end)
	Tp:addButton("Teleport to Safe Zone", function() Actions.TPTrialArea("SafeZone") end)
	Tp:addButton("Teleport back to Pvp Zone", function() Actions.TPTrialArea("PvpZone") end)
	Tp:addButton("Teleport to Clock", function() Actions.TPTrialArea("Clock") end)

	local Trial_Right = Tab.Trial:addSection()
	local MTrial = Trial_Right:addMenu("Misc Trial")
	Funcs:CreateToggle(MTrial, "Auto Upgrade Gear", "BuyGear", false, { global = true })
	Funcs:CreateToggle(MTrial, "Auto Activate V3", "AutoAgility", false, { global = true, save = true })
	Funcs:CreateToggle(MTrial, "Auto Activate V4", "AutoActiveRaceV4", false, { global = true, save = true })
	Funcs:CreateToggle(MTrial, "Auto Look Moon", "AutoLookMoon", false, { global = true })

	local Upgrades = Trial_Right:addMenu("Upgrades")
	Funcs:CreateToggle(Upgrades, "Auto Race Evolve V2", "AutoStartRaceV2", false, { global = true, stop = true })
	Funcs:CreateToggle(Upgrades, "Auto Race Evolve V3", "AutoStartRaceV3", false, { global = true, stop = true })

	local raceobt = Trial_Right:addMenu("Race Obtainment")
	Funcs:CreateToggle(raceobt, "Auto Get Ghoul Race [Fully]", "AutoGetGhoulRace", false, { global = true, stop = true })
	Funcs:CreateToggle(raceobt, "Auto Get Cyborg Race [Fully]", "AutoGetCyborgRace", false, { global = true, stop = true })
end

function UITabs.BuildTravel(Tab, ctx)
	local Funcs = ctx.Funcs
	local Settings = ctx.Settings
	local Module = ctx.Module
	local Data = ctx.Data or {}
	local Actions = ctx.Actions or {}

	local Travel_Left = Tab.Travel:addSection()
	local World = Travel_Left:addMenu("World Travel")
	World:addButton("Teleport to World 1", function() Module:FireInvoke("TravelMain") end)
	World:addButton("Teleport to World 2", function() Module:FireInvoke("TravelDressrosa") end)
	World:addButton("Teleport to World 3", function() Module:FireInvoke("TravelZou") end)

	local Island = Travel_Left:addMenu("Island Travel")
	Module._ActiveIslands = Data.ActiveIslands or {}
	Funcs:CreateDropdown(Island, "Select Island", "TeleportIslandSelect", "walang kayo sorry", Data.IslandsList or {}, { global = true })
	local TravelToggle = Funcs:CreateToggle(Island, "Start Traveling", "TeleportToIsland", false, { global = true, stop = true })
	Module._TravelToggle = TravelToggle

	local NPCT = Travel_Left:addMenu("NPC Travel")
	Funcs:CreateDropdown(NPCT, "Select Npc", "NpcTween", 1, Data.NPCList or {}, { global = true })
	Funcs:CreateToggle(NPCT, "Start Traveling", "TPtoNPC", false, { global = true, stop = true })

	local Travel_Right = Tab.Travel:addSection()
	local Server = Travel_Right:addMenu("Server Travel")
	Funcs:CreateTextbox(Server, "JobID [" .. game.PlaceId .. "]", "JobID", { save = false, callback = Actions.TeleportJobID })
	Funcs:CreateTextbox(Server, "Quantum Premium [" .. game.PlaceId .. "]", "QuantumPremium", { save = false, callback = Actions.TeleportQuantumPremium })
	Server:addButton("Copy Current Job ID", function() setclipboard(tostring(game.JobId)) end)

	local MServer = Travel_Right:addMenu("Misc Travel")
	MServer:addButton("Rejoin Server", Actions.RejoinServer or function() end)
	MServer:addButton("Server Hop, Random Server", Actions.ServerHop or function() end)

	local QJoiner = Travel_Right:addMenu("Quantum Joiner")
	QJoiner:addButton("Join Full Moon Server", function() Actions.JoinAPI("FullMoon") end)
	QJoiner:addButton("Join Near Full Moon Server", function() Actions.JoinAPI("NearFullMoon") end)
	QJoiner:addButton("Join Mirage Island Server", function() Actions.JoinAPI("mirage") end)
	QJoiner:addButton("Join Elite Hunter Server", function() Actions.JoinAPI("elites") end)
	QJoiner:addButton("Join Kitsune Island Server", function() Actions.JoinAPI("kitsune") end)
	QJoiner:addButton("Join Prehistoric Island Server", function() Actions.JoinAPI("prehistoric") end)
	QJoiner:addButton("Join Factory Raid Server", function() Actions.JoinAPI("factory") end)
	QJoiner:addButton("Join 4 Hours Server", function() Actions.JoinAPI("fourhours") end)
	QJoiner:addButton("Join Castle Raid Server", function() Actions.JoinAPI("pirate") end)
	Funcs:CreateDropdown(QJoiner, "Select Legendary Sword", "SelectLegendarySword", 1, Data.LegendarySwordNames or { "Shizu", "Oroshi", "Saishi" }, { global = true })
	QJoiner:addButton("Join Legendary Sword Server", function() Actions.JoinAPI("legendarysword") end)
	QJoiner:addButton("Join Fruit Server", function() Actions.JoinAPI("fruit") end)
	Funcs:CreateDropdown(QJoiner, "Select Boss", "SelectBosstoHop", 1, Data.BossHopNames or {}, { global = true })
	QJoiner:addButton("Join Raid Boss Server", Actions.JoinRaidBossServer or function() end)

	local AFKQJoiner = Travel_Right:addMenu("AFK Quantum Joiner")
	Funcs:CreateToggle(AFKQJoiner, "Auto Afk Join Castle Raid", "AutoAfkJoinCastleRaid", false, { locked = true, save = true, global = true })
	Funcs:CreateToggle(AFKQJoiner, "Auto Afk Join Factory Raid", "AutoAfkJoinFactoryRaid", false, { locked = true, global = true, save = true })
	Funcs:CreateToggle(AFKQJoiner, "Auto Afk Join Boss Raid", "AutoAfkJoinBossRaid", false, { locked = true, global = true, save = true })
	Funcs:CreateToggle(AFKQJoiner, "Auto Afk Join Elite Hunter", "AutoAfkJoinEliteHunter", false, { locked = true, global = true, save = true })
	Funcs:CreateToggle(AFKQJoiner, "Stop Hop If Chalice / Fist", "StopHopEliteIfChalice", true, { global = true, save = true })
end

function UITabs.BuildShop(Tab, ctx)
	local Funcs = ctx.Funcs
	local Settings = ctx.Settings
	local Data = ctx.Data or {}
	local Actions = ctx.Actions or {}

	local Shop_Left = Tab.Shop:addSection()
	local Selection = Shop_Left:addMenu("Selection Shop")
	Funcs:CreateDropdown(Selection, "Select Melee", "SelectMelee", 1, Data.MeleeNames or {}, { global = true })
	Funcs:CreateToggle(Selection, "Auto Buy Melee", "AutoBuyMelee", false, { global = true, stop = true })
	Funcs:CreateDropdown(Selection, "Abilities", "BuyAbility", "Geppo", Data.AbilityNames or {}, { global = true })
	Selection:addButton("Buy Ability", function() if Settings.BuyAbility and Actions.BuyItem then Actions.BuyItem(Settings.BuyAbility, "Ability") end end)
	Funcs:CreateDropdown(Selection, "Gun list", "GunSelect", "Slingshot", Data.GunNames or {}, { global = true })
	Selection:addButton("Buy Gun", function() if Settings.GunSelect and Actions.BuyItem then Actions.BuyItem(Settings.GunSelect, "Gun") end end)
	Funcs:CreateDropdown(Selection, "Accessories", "BuyAccessories", 1, Data.AccessoryNames or {}, { global = true })
	Selection:addButton("Buy Accessory", function() if Settings.BuyAccessories and Actions.BuyItem then Actions.BuyItem(Settings.BuyAccessories, "Accessory") end end)

	local ItemShop = Shop_Left:addMenu("Item Shop")
	Funcs:CreateToggle(ItemShop, "Buy Haki Color", "AutoBuyEnchancementColor", false, { global = true, save = true })
	Funcs:CreateToggle(ItemShop, "Buy Legendary Sword", "BuyLegendSword", false, { global = true, save = true })
	Funcs:CreateToggle(ItemShop, "Buy True Triple Katana", "BuyTTK", false, { global = true, save = true })

	local Shop_Right = Tab.Shop:addSection()
	local FruitDealerShop = Shop_Right:addMenu("Normal Fruit Dealer")
	Funcs:CreateDropdown(FruitDealerShop, "Select Fruit to Buy", "SelectFruitDealerFruit", "Buddha-Buddha", Data.DealerFruitList or {}, { global = true, save = true })
	Funcs:CreateToggle(FruitDealerShop, "Auto Buy Fruit (Normal Dealer)", "AutoBuyFruitDealer", false, { global = true, save = true })
	FruitDealerShop:addButton("Buy Selected Fruit", Actions.BuySelectedFruit or function() end)

	local RaceShop = Shop_Right:addMenu("Race Shop")
	RaceShop:addButton("Cyborg Race", Actions.BuyCyborgRace or function() end)
	RaceShop:addButton("Ghoul Race", Actions.BuyGhoulRace or function() end)

	local FragShop = Shop_Right:addMenu("Fragment Shop")
	FragShop:addButton("Reroll Race", function() if Actions.BuyItem then Actions.BuyItem("Race Rerol", "Frags") end end)
	FragShop:addButton("Reset Player Stats", function() if Actions.BuyItem then Actions.BuyItem("Reset Stats", "Frags") end end)

	local ScrollShop = Shop_Right:addMenu("Scroll Crafting & Trade")
	Funcs:CreateDropdown(ScrollShop, "Select Scroll", "SelectScrollType", "Common Scroll", { "Common Scroll", "Rare Scroll", "Legendary Scroll", "Mythical Scroll" }, { global = true, save = true })
	Funcs:CreateSlider(ScrollShop, "Craft Amount", "ScrollCraftAmount", 1, 10, 1, { global = true })
	ScrollShop:addButton("Craft Selected Scroll", Actions.CraftScroll or function() end)
	Funcs:CreateToggle(ScrollShop, "Auto Craft Selected Scroll", "AutoCraftScrolls", false, { global = true, save = true, description = "Automatically crafts scrolls when you have sufficient materials" })
end

function UITabs.BuildMisc(Tab, ctx)
	local Funcs = ctx.Funcs
	local Settings = ctx.Settings
	local Module = ctx.Module
	local Data = ctx.Data or {}
	local Actions = ctx.Actions or {}

	local Misc_Left = Tab.Misc:addSection()
	local TeamSelection = Misc_Left:addMenu("Team Selection")
	TeamSelection:addButton("Join Marines Team", function() Module:FireInvoke("SetTeam", "Marines") end)
	TeamSelection:addButton("Join Pirates Team", function() Module:FireInvoke("SetTeam", "Pirates") end)

	local OpenGuis = Misc_Left:addMenu("Menu Openings")
	OpenGuis:addButton("Open Title Names", Actions.OpenTitleNames or function() end)
	OpenGuis:addButton("Open Awakenings", Actions.OpenAwakenings or function() end)
	OpenGuis:addButton("Open Haki Colors", Actions.OpenHakiColors or function() end)

	local FakeAdmin = Misc_Left:addMenu("Fake Admin")
	FakeAdmin:addButtonGrid("Admin Panel", Data.AdminPanelGrid or {})

	local Misc_Right = Tab.Misc:addSection()
	local Client_Menu = Misc_Right:addMenu("Players Clients")
	Funcs:CreateToggle(Client_Menu, "Remove Observation Effect", "RemoveObservationEffect", false, { global = true, save = true })
	Funcs:CreateSlider(Client_Menu, "Walk Speed", "WalkSpeed", 50, 500, 50, { callback = Actions.SetWalkSpeed })
	Funcs:CreateSlider(Client_Menu, "Jump Power", "JumpPower", 50, 500, 50, { callback = Actions.SetJumpPower })
	Funcs:CreateToggle(Client_Menu, "X-ray Vision", "XrayVision", false, { callback = Actions.ToggleXray })
	Funcs:CreateToggle(Client_Menu, "Infinite Zoom", "InfiniteZoom", false, { callback = Actions.ToggleInfiniteZoom })
	Funcs:CreateToggle(Client_Menu, "White Screen", "White_Screen", false, { callback = Actions.ToggleWhiteScreen })
	Funcs:CreateToggle(Client_Menu, "Black Screen", "BlackScreen", false, { callback = Actions.ToggleBlackScreen })
	Client_Menu:addButton("Redeem all Codes", Actions.RedeemAllCodes or function() end)
	Funcs:CreateToggle(Client_Menu, "Remove Fog", "NoFog", false, { global = true, save = true })
	Client_Menu:addButton("Force FPS BOOST", Actions.ForceFPSBoost or function() end)
	Client_Menu:addButton("Developer Console", Actions.OpenDevConsole or function() end)
	Client_Menu:addButton("Clean Memory / Free RAM (GC)", Actions.CleanMemory or function() end)
	Funcs:CreateToggle(Client_Menu, "Auto Memory Cleaner (60s)", "AutoCleanMemory", true, { global = true, save = true })
	Funcs:CreateToggle(Client_Menu, "Auto Turn On Fast Mode", "AutoFastMode", false, { global = true, save = true, description = "Automatically enables the game's built-in Fast Mode setting to maximize FPS", callback = Actions.OnFastModeToggle })
end

function UITabs.BuildWeb(Tab, ctx)
	local Funcs = ctx.Funcs
	local Actions = ctx.Actions or {}

	local Web_Left = Tab.Web:addSection()
	local Weboe = Web_Left:addMenu("General Webhook")
	Funcs:CreateTextbox(Weboe, "Main Webhook Url", "Webhook", { save = true, global = true })
	Funcs:CreateToggle(Weboe, "Enable Send Webhook", "AutoWebhook", false, { global = true, save = true })
	Weboe:addButton("Send Test Webhook", Actions.SendTestWebhook or function() end)

	local Web_Events = Web_Left:addMenu("World & Fruit Events")
	Funcs:CreateToggle(Web_Events, "Send Webhook Prehistoric", "SendWebhookPrehistoric", false, { global = true, save = true })
	Funcs:CreateToggle(Web_Events, "Send Webhook Kitsune", "SendWebhookKitsune", false, { global = true, save = true })
	Funcs:CreateToggle(Web_Events, "Send Webhook Mirage", "SendWebhookMirage", false, { global = true, save = true })
	Funcs:CreateToggle(Web_Events, "Send Webhook Rolled Fruit", "SendWebhookRolledFruit", false, { global = true, save = true })
	Funcs:CreateToggle(Web_Events, "Send Webhook Store Fruit", "SendWebhookStoreFruit", false, { global = true, save = true })

	local Web_Right = Tab.Web:addSection()
	local Web_DataLog = Web_Right:addMenu("Data Log & Farm Tracker")
	Funcs:CreateToggle(Web_DataLog, "Enable Data Log Webhook", "SendWebhookDataLog", false, { global = true, save = true })
	Funcs:CreateTextbox(Web_DataLog, "DataLog Webhook URL (Optional)", "DataLogWebhookUrl", { save = true, global = true })
	Funcs:CreateSlider(Web_DataLog, "Data Log Interval (Minutes)", "DataLogInterval", 1, 60, 5, { global = true, save = true })
	Funcs:CreateToggle(Web_DataLog, "Send on Level Up", "SendWebhookLevelUp", false, { global = true, save = true })
	Funcs:CreateToggle(Web_DataLog, "Include Inventory in Data Log", "SendWebhookInventory", true, { global = true, save = true })
	Funcs:CreateToggle(Web_DataLog, "Include Farms All Summary", "SendWebhookFarmsAll", true, { global = true, save = true })
	Web_DataLog:addButton("Send Data Log Now", Actions.SendDataLogNow or function() end)

	local Web_Settings = Web_Right:addMenu("Webhook Ping & Settings")
	Funcs:CreateTextbox(Web_Settings, "Discord User ID (For Ping)", "WebhookPingId", { save = true, global = true })
	Funcs:CreateToggle(Web_Settings, "Ping on Mirage / Kitsune", "WebhookPingOnEvents", false, { global = true, save = true })
	Funcs:CreateToggle(Web_Settings, "Ping on Mythical Fruit", "WebhookPingOnMythical", false, { global = true, save = true })
end

function UITabs.BuildAll(Tab, ctx)
	UITabs.BuildHome(Tab, ctx)
	UITabs.BuildSub(Tab, ctx)
	UITabs.BuildSeaEvents(Tab, ctx)
	UITabs.BuildPlayer(Tab, ctx)
	UITabs.BuildDragon(Tab, ctx)
	UITabs.BuildRaid(Tab, ctx)
	UITabs.BuildTrial(Tab, ctx)
	UITabs.BuildTravel(Tab, ctx)
	UITabs.BuildShop(Tab, ctx)
	UITabs.BuildMisc(Tab, ctx)
	UITabs.BuildWeb(Tab, ctx)
end

setmetatable(UITabs, {
	__call = function(_, Tab, ctx)
		return UITabs.BuildAll(Tab, ctx)
	end
})

if getgenv then getgenv().UI_TabsModule = UITabs end
_G.UI_TabsModule = UITabs

return UITabs
end

__modules["init"] = function()
local Config = __require("config")
local Services = __require("services")
local Remotes = __require("remotes")
local State = __require("state")
local Scheduler = __require("scheduler")
local Movement = __require("movement")
local Combat = __require("combat")
local Farm = __require("farm")
local Esp = __require("esp")
local Trade = __require("trade")
local Fishing = __require("fishing")
local Raids = __require("raids")
local Events = __require("events")
local Shop = __require("shop")
local Inventory = __require("inventory")
local Quests = __require("quests")
local Awakenings = __require("awakenings")
local Abilities = __require("abilities")
local AutoBuy = __require("autobuy")
local CursedShip = __require("cursedship")
local Humanize = __require("humanize")
local Pvp = __require("pvp")
local Bosses = __require("bosses")
local Islands = __require("islands")
local Module = __require("module")
local Features = __require("features")
local Ui = __require("ui")

local App = {}
App.__index = App

local instance = nil

function App.new()
	if instance then
		return instance
	end
	local self = setmetatable({}, App)
	self.config = Config
	self.state = State.new(Config)
	self.state:load()
	self.remotes = Remotes.new(self.state)
	self.scheduler = Scheduler.new(self.state)
	self.movement = Movement.new(self.state, self.remotes)
	self.combat = Combat.new(self.state, self.remotes, self.movement)
	self.farm = Farm.new(self.state, self.remotes, self.movement, self.combat)
	self.esp = Esp.new(self.state)
	self.trade = Trade.new(self.state, self.remotes, self.movement)
	self.fishing = Fishing.new(self.state, self.remotes, self.movement, self.combat)
	self.raids = Raids.new(self.state, self.remotes, self.movement, self.combat)
	self.events = Events.new(self.state, self.remotes, self.movement, self.combat)
	self.shop = Shop.new(self.state, self.remotes, self.movement)
	self.inventory = Inventory.new(self.state, self.remotes, self.movement, self.combat)
	self.quests = Quests.new(self.state, self.remotes, self.movement, self.combat)
	self.awakenings = Awakenings.new(self.state, self.remotes, self.movement)
	self.abilities = Abilities.new(self.state, self.remotes, self.combat, self.movement)
	self.autobuy = AutoBuy.new(self.state, self.remotes, self.movement, self.inventory)
	self.cursedShip = CursedShip.new(self.state, self.remotes, self.movement, self.combat)
	self.humanize = Humanize.new(self.state, self.movement, self.remotes)
	self.humanize.app = self
	self.pvp = Pvp.new(self.state, self.remotes, self.combat, self.movement, self.abilities)
	self.bosses = Bosses.new(self.state, self.remotes, self.movement, self.combat)
	self.islands = Islands.new(self.state, self.remotes, self.movement, self.esp)
	self.features = Features.new(self)
	self.ui = Ui.new(self.state, Config, self)
	self.antiafk = nil
	instance = self
	return self
end

function App:bindModule()
	Module.bind(self)
	Module.register("AutoFarmLevel", function()
		self.state:set("AutoFarmLevel", true)
	end, function()
		self.state:set("AutoFarmLevel", false)
	end)
	Module.register("AutoChest", function()
		self.state:set("AutoChest", true)
	end, function()
		self.state:set("AutoChest", false)
	end)
	Module.register("FastAttack", function()
		self.state:set("FastAttack", true)
	end, function()
		self.state:set("FastAttack", false)
	end)
	for _, key in ipairs({ "AutoAttack", "AutoSkill", "AutoFarmBoss", "AutoFarmPirateRaid", "AutoFindMirageIsland" }) do
		local name = key
		Module.register(name, function()
			self.state:set(name, true)
		end, function()
			self.state:set(name, false)
		end)
	end
end

function App:bindTasks()
	local scheduler = self.scheduler
	local farm = self.farm
	local combat = self.combat
	local state = self.state
	local fishing = self.fishing
	local raids = self.raids
	local events = self.events
	local shop = self.shop
	local inventory = self.inventory
	local quests = self.quests
	local awakenings = self.awakenings
	local abilities = self.abilities
	local autobuy = self.autobuy
	local cursedShip = self.cursedShip
	local humanize = self.humanize
	local pvp = self.pvp
	local bosses = self.bosses
	local islands = self.islands

	scheduler:every("level", 0.2, function()
		farm:levelLoop()
	end)

	scheduler:every("chest", 0.25, function()
		farm:chestLoop()
	end)

	scheduler:every("boss", 0.5, function()
		farm:bossLoop()
	end)

	scheduler:every("combat", 0.1, function()
		if not state:enabled("AutoAttack") then
			return
		end
		if not Services.alive() then
			return
		end
		local target = combat:nearestTarget(200)
		if target then
			combat:fight(target)
		end
	end)

	scheduler:every("fruit", 1, function()
		if state:enabled("AutoRollFruit") or state:enabled("AutoStoreFruit") then
			farm:fruitLoop()
		end
	end)

	scheduler:every("seaBeast", 1, function()
		farm:seaBeastLoop()
	end)

	scheduler:every("raid", 1.5, function()
		farm:raidLoop()
	end)

	scheduler:every("secret", 4, function()
		farm:secretQuestLoop()
	end)

	scheduler:every("features", 0.6, function()
		self.features:step()
	end)

	scheduler:every("islands", 3, function()
		islands:loop()
	end)

	scheduler:every("boat", 4, function()
		if state:enabled("BoatProtect") or state:enabled("AutoBuyNewBoatWhendies") then
			shop:protectBoat()
		end
	end)

	scheduler:every("autobuy", 2.5, function()
		autobuy:loop()
	end)

	scheduler:every("cursedShip", 1.5, function()
		cursedShip:loop()
	end)

	scheduler:every("humanize", 0.5, function()
		humanize:loop()
	end)

	scheduler:every("safety", 5, function()
		humanize:safetyLoop()
	end)

	scheduler:every("pvp", 0.35, function()
		pvp:loop()
	end)

	scheduler:every("bosses", 1.2, function()
		bosses:loop()
	end)

	scheduler:every("quests", 1.5, function()
		quests:loop()
	end)

	scheduler:every("awakenings", 2, function()
		awakenings:loop()
	end)

	scheduler:every("abilities", 0.2, function()
		local target = combat:nearestTarget(200)
		abilities:rotation(target)
	end)

	scheduler:every("gun", 0.3, function()
		abilities:gunLoop()
	end)

	scheduler:every("haki", 1, function()
		abilities:hakiLoop()
	end)

	scheduler:every("fishing", 1.5, function()
		if state:enabled("AutoGetAnglerQuest") then
			fishing:catchLoop()
		end
		if state:enabled("AutoSeaBeast") then
			fishing:defendLoop()
		end
		if state:enabled("AutoSellFish") then
			fishing:sellAll()
		end
	end)

	scheduler:every("raids", 2, function()
		raids:loop()
	end)

	scheduler:every("events", 5, function()
		events:loop()
	end)

	scheduler:every("shop", 2.5, function()
		shop:loop()
		if state:enabled("AutoSetSpawnPoint") then
			shop:buySpawnPoint()
		end
	end)

	scheduler:every("inventory", 2, function()
		inventory:fruitLoop()
	end)

	scheduler:every("stats", 3, function()
		inventory:statsLoop()
	end)

	scheduler:every("mastery", 0.5, function()
		inventory:masteryLoop()
	end)

	scheduler:every("esp", 0.2, function()
		self.esp:update()
	end)

	scheduler:every("webhook", 2, function()
		state:flushWebhook()
	end)

	scheduler:every("save", 60, function()
		state:save()
	end)

	scheduler:every("ui", 1, function()
		self.ui:refresh()
	end)

	scheduler:every("antiAfk", 5, function()
		local player = Services.LocalPlayer
		local idled = player and player.Idled
		if not idled then
			return
		end
		if self.antiafk and self.antiafk.Connected then
			return
		end
		local virtualUser = Services.VirtualUser
		self.antiafk = idled:Connect(function()
			pcall(function()
				virtualUser:CaptureController()
				virtualUser:ClickButton2(Vector2.new(0, 0))
			end)
		end)
	end)
end

function App:start()
	if self.started then
		self.scheduler:start()
		Services.notify("Quantum Onyx already running")
		return self
	end
	self.started = true
	self:bindModule()
	self:bindTasks()
	self.scheduler:start()
	self.ui:build()
	self.state:record("started")
	Services.notify("Quantum Onyx loaded")
	return self
end

function App:stop()
	self.scheduler:stop()
	if self.antiafk then
		pcall(function()
			self.antiafk:Disconnect()
		end)
		self.antiafk = nil
	end
	for key, entry in pairs(Module.Functions) do
		if entry.Running and entry.Stop then
			pcall(entry.Stop)
			entry.Running = false
		end
	end
	for key, entry in pairs(Module.Loops) do
		if entry.Running and entry.Stop then
			pcall(entry.Stop)
			entry.Running = false
		end
	end
	self.esp:destroy()
	for key, value in pairs(self.state.values) do
		if type(value) == "boolean" then
			self.state.values[key] = false
		end
	end
	self.state:save()
	self.state:record("stopped")
	Services.notify("Quantum Onyx stopped")
end

function App:toggle(key)
	local value = not self.state:enabled(key)
	self.state:set(key, value)
	self.state:record(string.format("%s = %s", key, tostring(value)))
	return value
end

function App:report()
	return table.concat({
		self.state:summary(),
		self.inventory:report(),
		self.events:summary(),
		"raid stage: " .. self.raids:remaining(),
		"quest: " .. self.quests:status(),
		"awakening: " .. self.awakenings:progress(),
		"skills: " .. self.abilities:remaining(),
		self.pvp:report(),
		"bosses: " .. self.bosses:timers(),
		"haunts: " .. self.cursedShip:status(),
		"humanize: " .. self.humanize:profile(),
		"islands: " .. self.islands:report(),
		self.features:report(),
		self.scheduler:report(),
	}, "\n")
end

local app = App.new()
app:start()

_G.QuantumOnyx = {
	App = app,
	Config = Config,
	start = function()
		return app:start()
	end,
	stop = function()
		return app:stop()
	end,
	toggle = function(key)
		return app:toggle(key)
	end,
	report = function()
		return app:report()
	end,
}

return _G.QuantumOnyx
end

return __require("init")

]==]

local function makeGui()
    local old
    pcall(function() old = (gethui and gethui()) or CoreGui end)
    old = old or CoreGui
    pcall(function() local x = old:FindFirstChild("VoidexHubAuth") if x then x:Destroy() end end)

    local gui = Instance.new("ScreenGui")
    gui.Name = "VoidexHubAuth"
    gui.ResetOnSpawn = false
    gui.IgnoreGuiInset = true
    pcall(function() gui.Parent = (gethui and gethui()) or CoreGui end)
    if not gui.Parent then gui.Parent = CoreGui end

    local scale = Instance.new("UIScale")
    scale.Scale = UserInputService.TouchEnabled and 0.78 or 0.92
    scale.Parent = gui

    local shade = Instance.new("Frame")
    shade.Size = UDim2.fromScale(1,1)
    shade.BackgroundColor3 = Color3.fromRGB(3,7,16)
    shade.BackgroundTransparency = 0.32
    shade.BorderSizePixel = 0
    shade.Parent = gui

    local main = Instance.new("Frame")
    main.Name = "Main"
    main.AnchorPoint = Vector2.new(0.5,0.5)
    main.Position = UDim2.fromScale(0.5,0.5)
    main.Size = UDim2.fromOffset(760,480)
    main.BackgroundColor3 = Color3.fromRGB(12,20,36)
    main.BorderSizePixel = 0
    main.Parent = shade
    Instance.new("UICorner",main).CornerRadius = UDim.new(0,20)
    local stroke = Instance.new("UIStroke",main)
    stroke.Color = Color3.fromRGB(117,151,204)
    stroke.Thickness = 2

    local function label(parent,text,size,pos,font,color)
        local l=Instance.new("TextLabel")
        l.BackgroundTransparency=1; l.Text=text; l.TextSize=size
        l.Font=font or Enum.Font.Gotham; l.TextColor3=color or Color3.fromRGB(230,237,250)
        l.TextXAlignment=Enum.TextXAlignment.Left; l.Position=pos
        l.Size=UDim2.new(1,-24,0,30); l.Parent=parent
        return l
    end

    local top=Instance.new("Frame"); top.BackgroundColor3=Color3.fromRGB(29,40,62)
    top.BorderSizePixel=0; top.Size=UDim2.new(1,0,0,76); top.Parent=main
    Instance.new("UICorner",top).CornerRadius=UDim.new(0,18)
    label(top,"◈   Voidex Hub",22,UDim2.fromOffset(24,10),Enum.Font.GothamBold)
    label(top,"Script Main  ·  Combined Build",12,UDim2.fromOffset(220,17),Enum.Font.Gotham,Color3.fromRGB(143,160,190))
    label(top,"[ Key System ]",13,UDim2.fromOffset(26,43),Enum.Font.GothamSemibold)

    local left=Instance.new("Frame"); left.Position=UDim2.fromOffset(18,94)
    left.Size=UDim2.fromOffset(220,366); left.BackgroundColor3=Color3.fromRGB(8,14,27)
    left.BorderSizePixel=0; left.Parent=main; Instance.new("UICorner",left).CornerRadius=UDim.new(0,16)
    label(left,"Player profile",17,UDim2.fromOffset(16,18),Enum.Font.GothamBold)
    label(left,LocalPlayer and LocalPlayer.Name or "Player",15,UDim2.fromOffset(16,62),Enum.Font.GothamSemibold)
    label(left,"Plan:  Local key",13,UDim2.fromOffset(16,105),Enum.Font.GothamBold,Color3.fromRGB(255,195,62))
    label(left,"DETAILS",11,UDim2.fromOffset(16,154),Enum.Font.GothamBold,Color3.fromRGB(140,158,190))
    label(left,"Loader     Voidex Hub",12,UDim2.fromOffset(16,185),Enum.Font.Gotham)
    label(left,"Modules   Zen + Quantum",12,UDim2.fromOffset(16,216),Enum.Font.Gotham)
    label(left,"Device     Roblox",12,UDim2.fromOffset(16,247),Enum.Font.Gotham)
    label(left,"Build      v1.0",12,UDim2.fromOffset(16,278),Enum.Font.Gotham)

    local right=Instance.new("Frame"); right.BackgroundTransparency=1
    right.Position=UDim2.fromOffset(258,96); right.Size=UDim2.new(1,-278,1,-116); right.Parent=main
    local tabs=Instance.new("Frame"); tabs.Size=UDim2.new(1,0,0,42); tabs.BackgroundColor3=Color3.fromRGB(5,10,20); tabs.BorderSizePixel=0; tabs.Parent=right
    Instance.new("UICorner",tabs).CornerRadius=UDim.new(0,12)
    local function tab(text,x,w)
        local b=Instance.new("TextButton"); b.Text=text; b.Font=Enum.Font.GothamBold; b.TextSize=13
        b.TextColor3=Color3.fromRGB(220,230,248); b.BackgroundColor3=Color3.fromRGB(28,42,67)
        b.BorderSizePixel=0; b.Position=UDim2.fromOffset(x,4); b.Size=UDim2.fromOffset(w,34); b.Parent=tabs
        Instance.new("UICorner",b).CornerRadius=UDim.new(0,9); return b
    end
    local loginTab=tab("Login",5,150); local settingsTab=tab("Settings",162,150); local aboutTab=tab("About",319,150)
    label(right,"AUTHENTICATION",11,UDim2.fromOffset(0,58),Enum.Font.GothamBold,Color3.fromRGB(170,190,220))
    label(right,"Enter your key",25,UDim2.fromOffset(0,82),Enum.Font.GothamBold)
    label(right,"Enter the key configured in this file to start the modules.",12,UDim2.fromOffset(0,120),Enum.Font.Gotham,Color3.fromRGB(139,156,187))

    local box=Instance.new("TextBox"); box.PlaceholderText="MOON-XXXX-XXXX-XXXX-XXXX"; box.Text=""
    box.ClearTextOnFocus=false; box.Font=Enum.Font.Gotham; box.TextSize=15; box.TextColor3=Color3.fromRGB(232,239,252)
    box.PlaceholderColor3=Color3.fromRGB(125,141,170); box.BackgroundColor3=Color3.fromRGB(25,36,58)
    box.BorderSizePixel=0; box.Position=UDim2.fromOffset(0,160); box.Size=UDim2.new(1,0,0,58); box.Parent=right
    Instance.new("UICorner",box).CornerRadius=UDim.new(0,12)
    local pad=Instance.new("UIPadding",box); pad.PaddingLeft=UDim.new(0,18)

    local verify=Instance.new("TextButton"); verify.Text="Verify & Load"; verify.Font=Enum.Font.GothamBold; verify.TextSize=15
    verify.TextColor3=Color3.fromRGB(8,17,33); verify.BackgroundColor3=Color3.fromRGB(145,183,239)
    verify.BorderSizePixel=0; verify.Position=UDim2.fromOffset(0,232); verify.Size=UDim2.new(1,-168,0,54); verify.Parent=right
    Instance.new("UICorner",verify).CornerRadius=UDim.new(0,11)
    local status=label(right,"●  Type your key first.",13,UDim2.fromOffset(0,306),Enum.Font.GothamSemibold,Color3.fromRGB(255,195,62))
    status.Size=UDim2.new(1,0,0,42)

    settingsTab.MouseButton1Click:Connect(function() status.Text="●  Key validation is local to this file." end)
    aboutTab.MouseButton1Click:Connect(function() status.Text="●  Voidex Hub combined build: Zen Hub + Quantum Onyx." end)
    loginTab.MouseButton1Click:Connect(function() status.Text="●  Enter your key to continue." end)

    local dragging,dragStart,startPos=false,nil,nil
    top.InputBegan:Connect(function(input)
        if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
            dragging=true; dragStart=input.Position; startPos=main.Position
            input.Changed:Connect(function() if input.UserInputState==Enum.UserInputState.End then dragging=false end end)
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType==Enum.UserInputType.MouseMovement or input.UserInputType==Enum.UserInputType.Touch) then
            local d=input.Position-dragStart
            main.Position=UDim2.new(startPos.X.Scale,startPos.X.Offset+d.X,startPos.Y.Scale,startPos.Y.Offset+d.Y)
        end
    end)

    return gui,verify,box,status
end

local gui,verifyButton,keyBox,statusLabel=makeGui()
local started=false
verifyButton.MouseButton1Click:Connect(function()
    if started then return end
    if keyBox.Text ~= VOIDEX_KEY then
        statusLabel.Text="●  Invalid key. Check VOIDEX_KEY in the source."
        statusLabel.TextColor3=Color3.fromRGB(255,105,105)
        return
    end
    started=true
    statusLabel.Text="●  Key accepted. Starting modules..."
    statusLabel.TextColor3=Color3.fromRGB(90,220,145)
    verifyButton.Text="Loading..."
    task.wait(0.35)
    gui:Destroy()

    local function runSource(name,source)
        local compiler = loadstring or load
        if type(compiler) ~= "function" then
            warn("[Voidex Hub] loadstring unavailable for "..name)
            return false
        end
        local fn,compileErr=compiler(source)
        if not fn then warn("[Voidex Hub] "..name.." compile error: "..tostring(compileErr)); return false end
        local ok,runErr=pcall(fn)
        if not ok then warn("[Voidex Hub] "..name.." runtime error: "..tostring(runErr)); return false end
        return true
    end

    task.spawn(function() runSource("Zen Hub Next Gen",ZEN_SOURCE) end)
    task.wait(1)
    task.spawn(function() runSource("Quantum Onyx",QUANTUM_SOURCE) end)
end)
