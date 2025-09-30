--// =========================
--// PANEL 1 : Jump + Walk + Teleport (สลับพิกัดทุก 10 นาที)
--// =========================
do
    local Players = game:GetService("Players")
    local LocalPlayer = Players.LocalPlayer

    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "AutoJumpWalkUI"
    screenGui.ResetOnSpawn = false
    screenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

    local mainFrame = Instance.new("Frame")
    mainFrame.Size = UDim2.new(0, 200, 0, 80)
    mainFrame.Position = UDim2.new(0.75, 0, 0.7, 0)
    mainFrame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    mainFrame.Active = true
    mainFrame.Draggable = true
    mainFrame.Parent = screenGui

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, -25, 0, 25)
    title.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    title.Text = "ผัวโดดบนวานลิต"
    title.Font = Enum.Font.SourceSansBold
    title.TextSize = 18
    title.TextColor3 = Color3.fromRGB(0, 255, 255)
    title.Parent = mainFrame

    local toggleBtn = Instance.new("TextButton")
    toggleBtn.Size = UDim2.new(0, 25, 0, 25)
    toggleBtn.Position = UDim2.new(1, -25, 0, 0)
    toggleBtn.Text = "-"
    toggleBtn.Font = Enum.Font.SourceSansBold
    toggleBtn.TextSize = 18
    toggleBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    toggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    toggleBtn.Parent = mainFrame

    local contentVisible = true
    toggleBtn.MouseButton1Click:Connect(function()
        contentVisible = not contentVisible
        for _, child in ipairs(mainFrame:GetChildren()) do
            if child:IsA("TextButton") and child ~= toggleBtn then
                child.Visible = contentVisible
            end
        end
        mainFrame.Size = contentVisible and UDim2.new(0, 200, 0, 80) or UDim2.new(0, 200, 0, 25)
        toggleBtn.Text = contentVisible and "-" or "+"
    end)

    local autoActive = false
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -10, 0, 40)
    btn.Position = UDim2.new(0, 5, 0, 30)
    btn.Text = "👉👌 : วานลิตปิด"
    btn.Font = Enum.Font.SourceSansBold
    btn.TextSize = 16
    btn.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Parent = mainFrame

    btn.MouseButton1Click:Connect(function()
        autoActive = not autoActive
        if autoActive then
            btn.Text = "👉👌 : วานลิตเปิด"
            btn.TextColor3 = Color3.fromRGB(0, 255, 0)
        else
            btn.Text = "👉👌 : วานลิตปิด"
            btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        end
    end)

    -- จุดวาป 2 จุด
    local teleportPoints = {
        Vector3.new(-232, 3, 752),
        Vector3.new(-130, 9, 738)
    }
    local tpIndex = 1
    local minutes = 0

    task.spawn(function()
        while true do
            if autoActive and LocalPlayer.Character then
                local Humanoid = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
                local root = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                if Humanoid and root then
                    for i = 1, 3 do
                        Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
                        task.wait(0.3)
                    end
                    root.CFrame = root.CFrame * CFrame.new(0, 0, -2)
                end
                minutes = minutes + 1
                if minutes >= 10 then
                    minutes = 0
                    tpIndex = (tpIndex % #teleportPoints) + 1
                    if root then
                        root.CFrame = CFrame.new(teleportPoints[tpIndex])
                    end
                end
            end
            task.wait(60)
        end
    end)
end


--// =========================
--// PANEL 2 + 3 : Auto Buy Gear + Seeds
--// =========================
do
    local Players = game:GetService("Players")
    local LocalPlayer = Players.LocalPlayer
    local ReplicatedStorage = game:GetService("ReplicatedStorage")

    local gearNames = {"Water Bucket","Frost Grenade","Banana Gun","Frost Blower","Carrot Launcher"}
    local seedNames = {"Eggplant Seed","Watermelon Seed","Grape Seed","Cocotank Seed",
                       "Carnivorous Plant Seed","Mr Carrot Seed","Tomatrio Seed","Shroombino Seed"}

    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "AutoBuyCombinedUI"
    screenGui.ResetOnSpawn = false
    screenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

    local function createPanel(titleText, itemList, remoteName, posX, posY)
        local mainFrame = Instance.new("Frame")
        mainFrame.Size = UDim2.new(0, 240, 0, (#itemList * 35) + 30)
        mainFrame.Position = UDim2.new(posX, 0, posY, 0)
        mainFrame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
        mainFrame.Active = true
        mainFrame.Draggable = true
        mainFrame.Parent = screenGui

        local title = Instance.new("TextLabel")
        title.Size = UDim2.new(1, -25, 0, 25)
        title.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
        title.Text = titleText
        title.Font = Enum.Font.SourceSansBold
        title.TextSize = 18
        title.TextColor3 = Color3.fromRGB(0, 255, 255)
        title.Parent = mainFrame

        local toggleBtn = Instance.new("TextButton")
        toggleBtn.Size = UDim2.new(0, 25, 0, 25)
        toggleBtn.Position = UDim2.new(1, -25, 0, 0)
        toggleBtn.Text = "-"
        toggleBtn.Font = Enum.Font.SourceSansBold
        toggleBtn.TextSize = 18
        toggleBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
        toggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        toggleBtn.Parent = mainFrame

        local contentVisible = true
        toggleBtn.MouseButton1Click:Connect(function()
            contentVisible = not contentVisible
            for _, child in ipairs(mainFrame:GetChildren()) do
                if child:IsA("TextButton") and child ~= toggleBtn then
                    child.Visible = contentVisible
                end
            end
            mainFrame.Size = contentVisible and UDim2.new(0, 240, 0, (#itemList * 35) + 30) or UDim2.new(0, 240, 0, 25)
            toggleBtn.Text = contentVisible and "-" or "+"
        end)

        local activeItems = {}
        local function createAutoBuyButton(realName, order)
            local btn = Instance.new("TextButton")
            btn.Size = UDim2.new(1, -10, 0, 30)
            btn.Position = UDim2.new(0, 5, 0, (order * 35))
            btn.Text = "👉👌 : วานลิตปิด"
            btn.Font = Enum.Font.SourceSansBold
            btn.TextSize = 16
            btn.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
            btn.TextColor3 = Color3.fromRGB(255, 255, 255)
            btn.Parent = mainFrame

            activeItems[realName] = false
            btn.MouseButton1Click:Connect(function()
                activeItems[realName] = not activeItems[realName]
                if activeItems[realName] then
                    btn.Text = "👉👌 : วานลิตเปิด"
                    btn.TextColor3 = Color3.fromRGB(0, 255, 0)
                else
                    btn.Text = "👉👌 : วานลิตปิด"
                    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
                end
            end)
        end

        for i, item in ipairs(itemList) do
            createAutoBuyButton(item, i)
        end

        task.spawn(function()
            while true do
                for _, item in ipairs(itemList) do
                    if activeItems[item] then
                        for i = 1, 10 do
                            local success, err = pcall(function()
                                local args = {item}
                                ReplicatedStorage:WaitForChild("Remotes"):WaitForChild(remoteName):FireServer(unpack(args))
                            end)
                            if success then
                                print("✅ ยิงซื้อ:", item, "ครั้งที่", i)
                            else
                                warn("❌ Fail:", item, err)
                            end
                            task.wait(1)
                        end
                    end
                end
                task.wait(2)
            end
        end)
    end

    createPanel("ซื้อนํ้าวานลิต", gearNames, "BuyGear", 0.2, 0.3)
    createPanel("ซื้อผัวลิต", seedNames, "BuyItem", 0.5, 0.3)
end
