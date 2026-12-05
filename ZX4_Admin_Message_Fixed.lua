local players = game:GetService("Players")
local tweenService = game:GetService("TweenService")
local replicatedStorage = game:GetService("ReplicatedStorage")
local runService = game:GetService("RunService")
local teleportService = game:GetService("TeleportService")
local virtualUser = game:GetService("VirtualUser")
local v1 = game:GetService("Workspace")

-- Recovered source: removed unused encoded data table and its decoder.

local localPlayer = players.LocalPlayer
local name = localPlayer.Name

local loadingScreen = Instance.new("ScreenGui")
loadingScreen.Name = "LoadingScreen"
loadingScreen.ResetOnSpawn = false
loadingScreen.ZIndexBehavior = Enum.ZIndexBehavior.Global
loadingScreen.Parent = localPlayer:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 450, 0, 300)
frame.Position = UDim2.new(0.5, -225, 0.5, -150)
frame.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
frame.BackgroundTransparency = 0
frame.BorderSizePixel = 0
frame.Parent = loadingScreen

local uiCorner = Instance.new("UICorner")
uiCorner.CornerRadius = UDim.new(0, 20)
uiCorner.Parent = frame

local uiStroke = Instance.new("UIStroke")
uiStroke.Color = Color3.fromRGB(80, 80, 255)
uiStroke.Thickness = 2
uiStroke.Transparency = 0.5
uiStroke.Parent = frame

local textLabel = Instance.new("TextLabel")
textLabel.Size = UDim2.new(1, 0, 0, 40)
textLabel.Position = UDim2.new(0, 0, 0, 20)
textLabel.BackgroundTransparency = 1
textLabel.Font = Enum.Font.GothamBold
textLabel.Text = "ZX4"
textLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
textLabel.TextSize = 26
textLabel.TextScaled = true
textLabel.Parent = frame

local textLabel2 = Instance.new("TextLabel")
textLabel2.Size = UDim2.new(1, 0, 0, 20)
textLabel2.Position = UDim2.new(0, 0, 0, 60)
textLabel2.BackgroundTransparency = 1
textLabel2.Font = Enum.Font.Gotham
textLabel2.Text = "مرحباً، " .. name .. "!"
textLabel2.TextColor3 = Color3.fromRGB(150, 150, 255)
textLabel2.TextSize = 14
textLabel2.TextScaled = true
textLabel2.Parent = frame

local frame2 = Instance.new("Frame")
frame2.Size = UDim2.new(0.8, 0, 0, 1)
frame2.Position = UDim2.new(0.1, 0, 0, 90)
frame2.BackgroundColor3 = Color3.fromRGB(80, 80, 255)
frame2.BackgroundTransparency = 0.5
frame2.Parent = frame

local textLabel3 = Instance.new("TextLabel")
textLabel3.Size = UDim2.new(1, 0, 0, 20)
textLabel3.Position = UDim2.new(0, 0, 0, 115)
textLabel3.BackgroundTransparency = 1
textLabel3.Font = Enum.Font.Gotham
textLabel3.Text = "جاري التهيئة..."
textLabel3.TextColor3 = Color3.fromRGB(200, 200, 255)
textLabel3.TextSize = 12
textLabel3.TextXAlignment = Enum.TextXAlignment.Center
textLabel3.Parent = frame

local frame3 = Instance.new("Frame")
frame3.Size = UDim2.new(0.8, 0, 0, 6)
frame3.Position = UDim2.new(0.1, 0, 0, 145)
frame3.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
frame3.BackgroundTransparency = 0.5
frame3.BorderSizePixel = 0
frame3.Parent = frame

local uiCorner2 = Instance.new("UICorner")
uiCorner2.CornerRadius = UDim.new(0, 3)
uiCorner2.Parent = frame3

local frame4 = Instance.new("Frame")
frame4.Size = UDim2.new(0, 0, 1, 0)
frame4.BackgroundColor3 = Color3.fromRGB(80, 80, 255)
frame4.BorderSizePixel = 0
frame4.Parent = frame3

local uiCorner3 = Instance.new("UICorner")
uiCorner3.CornerRadius = UDim.new(0, 3)
uiCorner3.Parent = frame4

local textLabel4 = Instance.new("TextLabel")
textLabel4.Size = UDim2.new(1, 0, 0, 20)
textLabel4.Position = UDim2.new(0, 0, 0, 160)
textLabel4.BackgroundTransparency = 1
textLabel4.Font = Enum.Font.Gotham
textLabel4.Text = "0%"
textLabel4.TextColor3 = Color3.fromRGB(150, 150, 255)
textLabel4.TextSize = 12
textLabel4.TextXAlignment = Enum.TextXAlignment.Center
textLabel4.Parent = frame

local textLabel5 = Instance.new("TextLabel")
textLabel5.Size = UDim2.new(1, 0, 0, 25)
textLabel5.Position = UDim2.new(0, 0, 1, -10)
textLabel5.BackgroundTransparency = 1
textLabel5.Font = Enum.Font.Gotham
textLabel5.Text = "ZX4"
textLabel5.TextColor3 = Color3.fromRGB(80, 80, 200)
textLabel5.TextSize = 11
textLabel5.TextXAlignment = Enum.TextXAlignment.Center
textLabel5.Parent = frame

local function f1(p1, p2, p3)
  local create = tweenService:Create(p1, TweenInfo.new(p3, Enum.EasingStyle.Linear), p2)
  create:Play()
  return create
end

local v27 = {
  "جاري التهيئة...", "فحص البيئة...",
  "التحقق من الإكسكيوتر...", "تحميل الأصول...",
  "تحميل الواجهة...", "تحميل الموديولات...",
  "تطبيق الإعدادات...", "جلب بيانات اللعبة...",
  "تحسين الأداء...", "تحضير الدوال...", "الإنهاء...",
  "جاري تشغيل Nextrar3us...",
}

task.spawn(function()
  local v28 = #v27

  for k = 1, v28 do
    textLabel3.Text = v27[k]
    local v29 = k / v28 * 100
    f1(frame4, { Size = UDim2.new(v29 / 100, 0, 1, 0) }, 0.8)
    textLabel4.Text = math.floor(v29) .. "%"

    if k == v28 then
      textLabel3.Text = "جاري تشغيل ZX4 ..."
      textLabel4.Text = "100%"
      f1(frame4, { Size = UDim2.new(1, 0, 1, 0) }, 0.8)
    end

    task.wait(0.8)
  end

  task.wait(1)
  f1(frame, { BackgroundTransparency = 1 }, 0.5)
  task.wait(0.6)
  loadingScreen:Destroy()
  print("اكتمل التحميل!")
end)

replicatedStorage.RE["1RPNam1eTex1t"]:FireServer(table.unpack({ "RolePlayBio", "ZX4" }))

replicatedStorage.RE["1RPNam1eTex1t"]:FireServer(table.unpack({
  "RolePlayName", "مرحباً بك في ZX4",
}))

replicatedStorage.RE["1RPNam1eColo1r"]:FireServer(table.unpack({
  [1] = "PickingRPBioColor",
  [2] = Color3.new(0, 0, 0),
}))

replicatedStorage.RE["1RPNam1eColo1r"]:FireServer(table.unpack({
  [1] = "PickingRPNameColor",
  [2] = Color3.new(0, 0, 255),
}))

local ah1tWxcl = loadstring(game:HttpGet("https://pastefy.app/AH1tWxcl/raw"))()

local window = ah1tWxcl:MakeWindow({
  Title = "ZX4 | Brookhaven RP",
  SubTitle = "  المطور: ZX4",
  SaveFolder = "",
})

window:AddMinimizeButton({
  Button = {
    Image = "rbxassetid://84661089560315",
    Size = UDim2.fromOffset(40, 40),
    BackgroundTransparency = 1,
    AutoButtonColor = false,
  },
  Corner = { CornerRadius = UDim.new(0, 8) },
})

task.delay(1, function()
  window:Dialog({
    Title = "ZX4",
    Text = "مرحباً بك في أفضل هاب لبروكهافن!",
    Options = {
      {
        "الديسكورد - قيد التحديث",
        function()
          ah1tWxcl:Notify({
            Title = "ZX4",
            Text = "رابط الديسكورد قيد التحديث حالياً",
            Duration = 5,
          })
        end,
      },
      {
        "فتح الها ب",
        function()
          ah1tWxcl:Notify({ Title = "ZX4", Text = "مرحباً!", Duration = 5 })
        end,
      },
    },
  })
end)

local localPlayer2 = players.LocalPlayer

function getPlayersList()
  local v30 = { "لا يوجد لاعبين متاحين" }

  for index2, value2 in ipairs(players:GetPlayers()) do
    table.insert(v30, value2.Name)
  end

  return v30
end

function getRainbowColor(p4)
  local v31 = math.sin(p4)
  local v32 = math.sin(p4 + 2.094)
  local v33 = math.sin(p4 + 4.188)
  return Color3.new(v31 * 0.5 + 0.5, v32 * 0.5 + 0.5, v33 * 0.5 + 0.5)
end

function ExecuteRemoteEvent(p5, p6)
  local re = replicatedStorage:FindFirstChild("RE")
  local findFirstChild

  if re then
    findFirstChild = re:FindFirstChild(p5)

    if findFirstChild then
      pcall(function()
        if type(p6) == "table" then
          findFirstChild:FireServer(unpack(p6))
        else
          findFirstChild:FireServer(p6)
        end
      end)
    end
  end
end

function SendChat(p7)
  if p7 and p7 ~= "" then
    replicatedStorage.DefaultChatSystemChatEvents.SayMessageRequest:FireServer(p7, "All")
  end
end

function disableAFK()
  localPlayer2.Idled:Connect(function()
    virtualUser:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
    task.wait(1)
    virtualUser:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
  end)
end

local tab = window:MakeTab({ "إحصائيات اللاعب", "rbxassetid://15309138473" })

tab:AddParagraph({ "الديسكورد", "قيد التحديث" })

tab:AddSection({ "الإحصائيات" })
tab:AddParagraph({ "المطور", "<font color='#186E92'>ZX4</font>" })
tab:AddSection({ "معلومات السكربت" })
tab:AddParagraph({ "السكربت", "<font color='#330A69'>ZX4</font>" })
tab:AddParagraph({ "التاريخ", os.date("%d/%m/%Y") })
tab:AddParagraph({ "اسم اللاعب", localPlayer2.Name })
tab:AddParagraph({ "ايدي اللاعب", tostring(localPlayer2.UserId) })

tab:AddParagraph({
  "عدد اللاعبين في السيرفر", tostring(#players:GetPlayers()),
})

tab:AddParagraph({
  "التحديثات",
  "+ نظام ESP كامل\n+ نظام تروول كامل (كنبة، باص، قارب، كرة)\n+ نظام فلينج (كنبة، كرة، قارب، كانو، أبواب)\n+ نظام المركبات\n+ نظام المنازل\n+ نظام الجيمباس\n+ نظام أسماء RGB\n+ نظام موسيقى عالمي\n+ نظام حماية من الفلنج\n+ نوك وفلاشبانج\n+ نسخ الأفاتار\n+ واجهة محسنة\n+ أداء أفضل",
})

tab:AddButton({
  Name = "إعادة الدخول لنفس السيرفر",
  Callback = function()
    if #players:GetPlayers() <= 1 then
      teleportService:Teleport(game.PlaceId, localPlayer2)
    else
      teleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, localPlayer2)
    end
  end,
})

local tab2 = window:MakeTab({ "مرح", "star" })
local v34 = ""

tab2:AddDropdown({
  Name = "اختر لاعب",
  Options = getPlayersList(),
  Default = "",
  Callback = function(value3) v34 = value3 end,
})

tab2:AddSection({ "دعوة العائلة" })

tab2:AddButton({
  Name = "سبام دعوة للاعب المحدد",
  Callback = function()
    if v34 == "" or v34 == "لا يوجد لاعبين متاحين" then
      return
    end

    task.spawn(function()
      local findFirstChild2 = players:FindFirstChild(v34)
      local count = 0

      while true do
        count = 1 + count

        if not (20 >= count) then
          break
        end

        pcall(function() replicatedStorage.Remotes.Family:FireServer(findFirstChild2) end)
        task.wait(0.1)
      end
    end)
  end,
})

tab2:AddButton({
  Name = "سبام دعوة للجميع",
  Callback = function()
    task.spawn(function()
      for index3, value4 in ipairs(players:GetPlayers()) do
        local v35 = value4

        if v35 ~= localPlayer2 then
          pcall(function() replicatedStorage.Remotes.Family:FireServer(v35) end)
          task.wait(0.1)
        end
      end
    end)
  end,
})

tab2:AddSection({ "الجلوس على الرأس" })

local v36 = false

tab2:AddToggle({
  Name = "الجلوس على الرأس",
  Default = false,
  Callback = function(value5)
    v36 = value5

    if value5 then
      if v34 == "" or v34 == "لا يوجد لاعبين متاحين" then
        return
      end

      task.spawn(function()
        local findFirstChild3 = players:FindFirstChild(v34)

        while v36 and findFirstChild3 and findFirstChild3.Character
          and findFirstChild3.Character:FindFirstChild("Head") do
          pcall(function()
            localPlayer2.Character.HumanoidRootPart.CFrame = findFirstChild3.Character.Head.CFrame
              * CFrame.new(0, 2, 0)
          end)

          task.wait(0.1)
        end
      end)

      return
    end
  end,
})

tab2:AddSection({ "نظام الأبواب" })

tab2:AddButton({
  Name = "تفعيل الأبواب",
  Callback = function()
    local v37 = 1
    local v38 = false

    local function f2()
      local humanoidRootPart = (localPlayer2.Character or localPlayer2.CharacterAdded:Wait()):WaitForChild("HumanoidRootPart")
      local instance = Instance.new("Folder", v1)
      local instance2 = Instance.new("Part", instance)
      local instance3 = Instance.new("Attachment", instance2)

      instance2.Anchored = true
      instance2.CanCollide = false
      instance2.Transparency = 1

      return humanoidRootPart, instance3
    end

    local v39, v40 = f2()

    local function f3()
      v38 = not v38

      if v38 then
        task.spawn(function()
          while v38 and runService.RenderStepped:Wait() do
            v37 = v37 + math.rad(2)
            local v41 = math.cos(v37)
            local v42 = math.sin(v37)
            v40.WorldCFrame = v39.CFrame * CFrame.new(v41 * 10, 0, v42 * 10)
          end
        end)
      end
    end

    f3()

    ah1tWxcl:Notify({
      Title = "نظام الأبواب",
      Text = "تم التفعيل!",
      Duration = 3,
    })
  end,
})

tab2:AddSection({ "اللافتة / اللوحة" })

local v43 = ""

tab2:AddTextBox({
  PlaceholderText = "نص اللافتة",
  Name = "النص",
  Callback = function(value6) v43 = value6 end,
})

tab2:AddButton({
  Name = "تغيير اللافتة (اللاعب المحدد)",
  Callback = function()
    local v44 = v34 == ""
    local findFirstChild4

    if v44 or v34 == "لا يوجد لاعبين متاحين" then
      return
    elseif v43 == "" then
      return
    else
      findFirstChild4 = players:FindFirstChild(v34)

      if findFirstChild4 then
        pcall(function()
          local plaque = findFirstChild4.Character:FindFirstChild("Plaque")

          if plaque then
            plaque.Text = v43
          end
        end)
      end

      return
    end
  end,
})

tab2:AddButton({
  Name = "تغيير اللافتة (الجميع)",
  Callback = function()
    if v43 == "" then
      return
    end

    for index4, value7 in ipairs(players:GetPlayers()) do
      local v45 = value7

      pcall(function()
        local plaque2 = v45.Character:FindFirstChild("Plaque")

        if plaque2 then
          plaque2.Text = v43
        end
      end)
    end
  end,
})

tab2:AddButton({
  Name = "نظام الانتحار",
  Callback = function()
    if localPlayer2.Character and localPlayer2.Character:FindFirstChild("Humanoid") then
      localPlayer2.Character.Humanoid.Health = 0
    end
  end,
})

local tab3 = window:MakeTab({ "ترول اللاعبين", "ghost" })
local v46 = "باص"
local v47, findFirstChild5

local addDropdown = tab3:AddDropdown({
  Name = "اختر الهدف",
  Options = getPlayersList(),
  Default = "",
  Callback = function(value8)
    v47 = value8
    findFirstChild5 = players:FindFirstChild(value8)
  end,
})

tab3:AddButton({
  Name = "تحديث القائمة",
  Callback = function() addDropdown:Refresh(getPlayersList()) end,
})

tab3:AddButton({
  Name = "الانتقال إلى الهدف",
  Callback = function()
    if findFirstChild5 and findFirstChild5.Character then
      local humanoidRootPart2 = localPlayer2.Character
        and localPlayer2.Character:FindFirstChild("HumanoidRootPart")

      if humanoidRootPart2 then
        humanoidRootPart2.CFrame = findFirstChild5.Character.HumanoidRootPart.CFrame
      end
    end
  end,
})

tab3:AddSection({ "طرق الترول" })

tab3:AddDropdown({
  Name = "الطريقة",
  Options = {
    "باص", "كنبة", "كرة", "قارب", "قارب شرطة", "شاحنة سحب",
  },
  Default = "باص",
  Callback = function(value9) v46 = value9 end,
})

tab3:AddButton({
  Name = "بدء الترول",
  Callback = function()
    local v48 = not findFirstChild5
    local vehicleSeat, sit, findFirstChild6

    if v48 or not findFirstChild5.Character then
      ah1tWxcl:Notify({ Title = "خطأ", Text = "اختر هدفاً!", Duration = 3 })
      return
    else
      local character = localPlayer2.Character
      local humanoidRootPart3 = character and character:FindFirstChild("HumanoidRootPart")

      if not humanoidRootPart3 then
        return
      else
        local vehicles = workspace:FindFirstChild("Vehicles")

        if v46 == "باص" or v46 == "شاحنة سحب" then
          humanoidRootPart3.CFrame = CFrame.new(1118.81, 75.998, -1138.61)
          task.wait(0.5)

          local v49 = v46 == "باص" and { "PickingCar", "SchoolBus" }
            or { "PickingCar", "TowTruck" }

          replicatedStorage.RE:FindFirstChild("1Ca1r"):FireServer(unpack(v49))
        elseif v46 == "قارب" or v46 == "قارب شرطة" then
          humanoidRootPart3.CFrame = CFrame.new(1754, -2, 58)
          task.wait(0.5)

          local v50 = v46 == "قارب" and { "PickingBoat", "MilitaryBoatFree" }
            or { "PickingBoat", "PoliceBoatChangeable" }

          replicatedStorage.RE:FindFirstChild("1Ca1r"):FireServer(unpack(v50))
        elseif v46 == "كنبة" then
          replicatedStorage.RE:FindFirstChild("1Too1l"):InvokeServer("PickingTools", "Couch")
        elseif v46 == "كرة" then
          replicatedStorage.RE:FindFirstChild("1Too1l"):InvokeServer(
            "PickingTools", "SoccerBall"
          )
        end

        task.wait(1.5)
        findFirstChild6 = vehicles:FindFirstChild(localPlayer2.Name .. "Car")

        if findFirstChild6 then
          if v46 == "قارب" or v46 == "قارب شرطة" then
            vehicleSeat = findFirstChild6:FindFirstChild("Body")
              and findFirstChild6.Body:FindFirstChild("VehicleSeat")
          else
            vehicleSeat = findFirstChild6:FindFirstChild("Seats")
              and findFirstChild6.Seats:FindFirstChild("VehicleSeat")

            if not vehicleSeat then
              vehicleSeat = findFirstChild6:FindFirstChild("Body")
                and findFirstChild6.Body:FindFirstChild("VehicleSeat")
            end
          end

          if vehicleSeat then
            local humanoid = character:FindFirstChildOfClass("Humanoid")

            if humanoid then
              repeat
                humanoidRootPart3.CFrame = vehicleSeat.CFrame * CFrame.new(0, 2, 0)
                task.wait(0.1)
                sit = humanoid.Sit or not findFirstChild6.Parent
              until sit
            end

            task.spawn(function()
              local total = 0

              while findFirstChild5 and findFirstChild5.Character do
                local humanoidRootPart4 = findFirstChild5.Character:FindFirstChild("HumanoidRootPart")

                if humanoidRootPart4 then
                  local v51 = math.sin(total)
                  local v52 = math.cos(total * 0.7)

                  findFirstChild6:SetPrimaryPartCFrame(humanoidRootPart4.CFrame
                    * CFrame.new(v51 * 4, 0, v52 * 20))

                  total = total + 0.05
                end

                task.wait()
              end
            end)
          end
        end

        return
      end
    end
  end,
})

tab3:AddSection({ "فلنج الكنبة" })

local v53 = false

tab3:AddToggle({
  Name = "فلنج كنبة (إضافة بوتاتو)",
  Default = false,
  Callback = function(value10)
    v53 = value10

    if v53 then
      task.spawn(function()
        while v53 do
          if v47 then
            local findFirstChild7 = players:FindFirstChild(v47)

            if findFirstChild7 and findFirstChild7.Character then
              local character2 = localPlayer2.Character

              local humanoidRootPart5 = character2
                and character2:FindFirstChild("HumanoidRootPart")

              local humanoidRootPart6 = findFirstChild7.Character:FindFirstChild("HumanoidRootPart")
              local humanoid2 = findFirstChild7.Character:FindFirstChildOfClass("Humanoid")
              local humanoid3 = character2 and character2:FindFirstChildOfClass("Humanoid")

              if humanoidRootPart5 and humanoidRootPart6 and humanoid2 and humanoid3 then
                replicatedStorage.RE:FindFirstChild("1Clea1rTool1s"):FireServer("ClearAllTools")
                task.wait(0.3)

                replicatedStorage.RE:FindFirstChild("1Too1l"):InvokeServer(
                  "PickingTools", "Couch"
                )

                local cframe = humanoidRootPart5.CFrame
                local tool = localPlayer2.Backpack:FindFirstChildOfClass("Tool")

                if tool then
                  tool.Parent = character2
                end

                workspace.FallenPartsDestroyHeight = -math.huge

                local flingForce = Instance.new("BodyVelocity", humanoidRootPart5)
                flingForce.Name = "FlingForce"
                flingForce.Velocity = Vector3.new(900000000, 900000000, 900000000)
                flingForce.MaxForce = Vector3.new(math.huge, math.huge, math.huge)

                humanoid3:SetStateEnabled(Enum.HumanoidStateType.Seated, false)
                humanoid3.PlatformStand = false

                workspace.CurrentCamera.CameraSubject = humanoidRootPart6
                local total2 = 0

                while v53 and findFirstChild7 and findFirstChild7.Character
                  and findFirstChild7.Character:FindFirstChildOfClass("Humanoid") do
                  local humanoid4 = findFirstChild7.Character:FindFirstChildOfClass("Humanoid")
                  local humanoidRootPart7 = findFirstChild7.Character:FindFirstChild("HumanoidRootPart")

                  if not humanoidRootPart7 or humanoid4.Sit
                    or humanoidRootPart7.Position.Y >= 70000 then
                    break
                  else
                    local moveDirection = humanoid4.MoveDirection
                    local vector = Vector3.new(0, 0, 0)

                    if moveDirection.Magnitude >= 0.01 then
                      local walkSpeed = humanoid4.WalkSpeed
                      local v54 = 13

                      if walkSpeed > 16 then
                        v54 = v54 + math.floor((walkSpeed - 16) / 9) * 9
                      end

                      vector = moveDirection.Unit * v54
                    end

                    total2 = total2 + 30

                    humanoidRootPart5.CFrame = CFrame.new(humanoidRootPart7.Position + vector
                        + Vector3.new(0, 1, 0))
                      * CFrame.Angles(math.rad(total2), 0, 0)

                    humanoidRootPart5.Velocity = Vector3.new(900000000, 900000000, 900000000)
                    humanoidRootPart5.RotVelocity = Vector3.new(900000000, 900000000, 900000000)

                    task.wait()
                  end
                end

                flingForce:Destroy()

                humanoid3:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
                humanoid3.PlatformStand = false

                humanoidRootPart5.CFrame = cframe
                local getDescendants = character2.GetDescendants
                workspace.CurrentCamera.CameraSubject = humanoid3

                for key, value11 in pairs(getDescendants(character2)) do
                  if value11:IsA("BasePart") then
                    value11.Velocity = Vector3.zero
                    value11.RotVelocity = Vector3.zero
                  end
                end

                humanoid3:UnequipTools()

                replicatedStorage.RE:FindFirstChild("1Too1l"):InvokeServer(
                  "PickingTools", "Couch"
                )
              end
            end
          end

          task.wait(0.5)
        end
      end)
    end
  end,
})

local v55 = false

tab3:AddToggle({
  Name = "فلنج كنبة (طريقة السيرفر)",
  Default = false,
  Callback = function(value12)
    v55 = value12

    if v55 then
      task.spawn(function()
        while v55 do
          if v47 then
            local findFirstChild8 = players:FindFirstChild(v47)

            if findFirstChild8 and findFirstChild8.Character then
              local character3 = localPlayer2.Character

              local humanoidRootPart8 = character3
                and character3:FindFirstChild("HumanoidRootPart")

              local humanoidRootPart9 = findFirstChild8.Character:FindFirstChild("HumanoidRootPart")
              local humanoid5 = findFirstChild8.Character:FindFirstChildOfClass("Humanoid")
              local humanoid6 = character3 and character3:FindFirstChildOfClass("Humanoid")

              if humanoidRootPart8 and humanoidRootPart9 and humanoid5 and humanoid6 then
                replicatedStorage.RE:FindFirstChild("1Clea1rTool1s"):FireServer("ClearAllTools")
                task.wait(0.3)

                replicatedStorage.RE:FindFirstChild("1Too1l"):InvokeServer(
                  "PickingTools", "Couch"
                )

                local cframe2 = humanoidRootPart8.CFrame
                local tool2 = localPlayer2.Backpack:FindFirstChildOfClass("Tool")

                if tool2 then
                  tool2.Parent = character3
                end

                workspace.FallenPartsDestroyHeight = -math.huge

                local flingForce2 = Instance.new("BodyVelocity", humanoidRootPart8)
                flingForce2.Name = "FlingForce"
                flingForce2.Velocity = Vector3.new(900000000, 900000000, 900000000)
                flingForce2.MaxForce = Vector3.new(math.huge, math.huge, math.huge)

                humanoid6:SetStateEnabled(Enum.HumanoidStateType.Seated, false)
                humanoid6.PlatformStand = false

                workspace.CurrentCamera.CameraSubject = humanoidRootPart9
                local total3 = 0

                while v55 and findFirstChild8 and findFirstChild8.Character
                  and findFirstChild8.Character:FindFirstChildOfClass("Humanoid") do
                  local humanoid7 = findFirstChild8.Character:FindFirstChildOfClass("Humanoid")
                  local humanoidRootPart10 = findFirstChild8.Character:FindFirstChild("HumanoidRootPart")

                  if not humanoidRootPart10 or humanoid7.Sit
                    or humanoidRootPart10.Position.Y >= 70000 then
                    break
                  else
                    local moveDirection2 = humanoid7.MoveDirection
                    local vector2 = Vector3.new(0, 0, 0)

                    if moveDirection2.Magnitude >= 0.01 then
                      local walkSpeed2 = humanoid7.WalkSpeed
                      local v56 = 1

                      if walkSpeed2 > 16 then
                        v56 = v56 + math.floor((walkSpeed2 - 16) / 0) * 0
                      end

                      vector2 = moveDirection2.Unit * v56
                    end

                    total3 = total3 + 30

                    humanoidRootPart8.CFrame = CFrame.new(humanoidRootPart10.Position + vector2
                        + Vector3.new(0, 1, 0))
                      * CFrame.Angles(math.rad(total3), 0, 0)

                    humanoidRootPart8.Velocity = Vector3.new(900000000, 900000000, 900000000)
                    humanoidRootPart8.RotVelocity = Vector3.new(900000000, 900000000, 900000000)

                    task.wait()
                  end
                end

                flingForce2:Destroy()

                humanoid6:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
                humanoid6.PlatformStand = false

                humanoidRootPart8.CFrame = cframe2
                workspace.CurrentCamera.CameraSubject = humanoid6

                for key2, value13 in pairs(character3:GetDescendants()) do
                  if value13:IsA("BasePart") then
                    value13.Velocity = Vector3.zero
                    value13.RotVelocity = Vector3.zero
                  end
                end

                humanoid6:UnequipTools()

                replicatedStorage.RE:FindFirstChild("1Too1l"):InvokeServer(
                  "PickingTools", "Couch"
                )
              end
            end
          end

          task.wait(0.5)
        end
      end)
    end
  end,
})

tab3:AddButton({
  Name = "جليتش / فلنج كنبة",
  Callback = function()
    if not v47 then
      return
    else
      local findFirstChild9 = players:FindFirstChild(v47)

      if not findFirstChild9 or not findFirstChild9.Character then
        return
      else
        local character4 = localPlayer2.Character
        local humanoidRootPart11 = character4 and character4:FindFirstChild("HumanoidRootPart")

        findFirstChild9.Character:FindFirstChild("HumanoidRootPart")
        findFirstChild9.Character:FindFirstChildOfClass("Humanoid")

        if not character4 then
          return
        end

        character4:FindFirstChildOfClass("Humanoid")
      end
    end
  end,
})

tab3:AddSection({ "فلنج الكرة" })

tab3:AddButton({
  Name = "فلنج الكرة",
  Callback = function()
    if not v47 then
      return
    end

    players:FindFirstChild(v47)
  end,
})

tab3:AddButton({
  Name = "فلنج كرة السيارة",
  Callback = function()
    if not v47 then
      return
    end

    local findFirstChild10 = players:FindFirstChild(v47)
    local findFirstChild11 = nil
    local findFirstChild12 = nil
    local soccerBall

    if not findFirstChild10 then
      return
    else
      local character5 = localPlayer2.Character or localPlayer2.CharacterAdded:Wait()
      local backpack = localPlayer2:WaitForChild("Backpack")
      local waitForChild = workspace:WaitForChild("WorkspaceCom"):WaitForChild("001_SoccerBalls")

      if not backpack:FindFirstChild("SoccerBall")
        and not character5:FindFirstChild("SoccerBall") then
        replicatedStorage.RE:FindFirstChild("1Too1l"):InvokeServer("PickingTools", "SoccerBall")
      end

      if not backpack:FindFirstChild("SoccerBall") then
        character5:FindFirstChild("SoccerBall")
      end

      repeat
        task.wait()
        local soccerBall2 = backpack:FindFirstChild("SoccerBall")

        soccerBall = soccerBall2
        soccerBall = soccerBall2 or character5:FindFirstChild("SoccerBall")
      until soccerBall

      local soccerBall3 = backpack:FindFirstChild("SoccerBall")

      if soccerBall3 then
        soccerBall3.Parent = character5
      end

      waitForChild:FindFirstChild("Soccer" .. localPlayer2.Name)

      while true do
        task.wait()

        if waitForChild:FindFirstChild("Soccer" .. localPlayer2.Name) then
          break
        end
      end

      findFirstChild11 = waitForChild:FindFirstChild("Soccer" .. localPlayer2.Name)
      findFirstChild11.CanCollide = false
      findFirstChild11.Massless = true
      findFirstChild11.CustomPhysicalProperties = PhysicalProperties.new(0.0001, 0, 0)

      local vehicles2 = workspace:FindFirstChild("Vehicles")

      if not vehicles2 then
        return
      end

      findFirstChild12 = vehicles2:FindFirstChild(findFirstChild10.Name .. "Car")

      if not findFirstChild12 then
        return
      else
        if findFirstChild11:FindFirstChildWhichIsA("BodyVelocity") then
          findFirstChild11:FindFirstChildWhichIsA("BodyVelocity"):Destroy()
        end

        local flingPower = Instance.new("BodyVelocity")
        flingPower.Name = "FlingPower"
        flingPower.Velocity = Vector3.new(900000000, 900000000, 900000000)
        flingPower.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
        flingPower.P = math.huge
        flingPower.Parent = findFirstChild11

        task.spawn(function()
          while findFirstChild12 and findFirstChild12:IsDescendantOf(workspace)
            and findFirstChild10.Parent == players do
            if findFirstChild12.PrimaryPart then
              local v57 = tick()
              local v58 = math.sin(v57 * 3)
              local vector3 = Vector3.new(0, v58 * 2, 0)

              findFirstChild11.CFrame = CFrame.new(findFirstChild12.PrimaryPart.Position
                  + vector3)
                * CFrame.Angles(0, tick() * 2, 0)
            else
              local basePart = findFirstChild12:FindFirstChildWhichIsA("BasePart")

              if basePart then
                local v59 = tick()
                local v60 = math.sin(v59 * 3)
                local vector4 = Vector3.new(0, v60 * 2, 0)
                findFirstChild11.CFrame = CFrame.new(basePart.Position + vector4)
              end
            end

            task.wait(0.016666666666667)
          end
        end)

        return
      end
    end
  end,
})

tab3:AddSection({ "فلنج القارب" })

tab3:AddButton({
  Name = "فلنج القارب",
  Callback = function()
    local humanoid8, humanoid9, humanoidRootPart12, vehicles3, findFirstChild13, bodyGyro,
      humanoidRootPart13, f4

    if not v47 then
      return
    else
      local character6 = localPlayer2.Character
      humanoid9 = character6 and character6:FindFirstChildOfClass("Humanoid")
      humanoidRootPart12 = character6 and character6:FindFirstChild("HumanoidRootPart")
      vehicles3 = workspace:FindFirstChild("Vehicles")

      if not humanoid9 or not humanoidRootPart12 then
        return
      else
        local function f5()
          humanoidRootPart12.CFrame = CFrame.new(1754, -2, 58)
          task.wait(0.5)

          replicatedStorage.RE:FindFirstChild("1Ca1r"):FireServer(
            "PickingBoat", "MilitaryBoatFree"
          )

          task.wait(1)
          return vehicles3 and vehicles3:FindFirstChild(localPlayer2.Name .. "Car")
        end

        findFirstChild13 = vehicles3 and vehicles3:FindFirstChild(localPlayer2.Name .. "Car")
          or f5()

        if not findFirstChild13 then
          return
        else
          local body = findFirstChild13:FindFirstChild("Body")

          local vehicleSeat2 = body
          vehicleSeat2 = body and findFirstChild13.Body:FindFirstChild("VehicleSeat")

          if not vehicleSeat2 then
            return
          else
            while true do
              task.wait()

              humanoidRootPart12.CFrame = vehicleSeat2.CFrame
                * CFrame.new(0, math.random(-1, 1), 0)

              if humanoid9.Sit then
                break
              end
            end

            bodyGyro = Instance.new("BodyGyro")
            bodyGyro.Parent = findFirstChild13.PrimaryPart
            bodyGyro.MaxTorque = Vector3.new(10000000, 10000000, 10000000)
            bodyGyro.P = 10000000

            bodyGyro.CFrame = findFirstChild13.PrimaryPart.CFrame
              * CFrame.Angles(0, math.rad(90), 0)

            workspace.Gravity = 0.1
            local findFirstChild14 = players:FindFirstChild(v47)

            if not findFirstChild14 or not findFirstChild14.Character then
              return
            else
              local character7 = findFirstChild14.Character
              humanoid8 = character7:FindFirstChildOfClass("Humanoid")
              humanoidRootPart13 = character7:FindFirstChild("HumanoidRootPart")

              if not humanoidRootPart13 or not humanoid8 then
                return
              end

              function f4()
                local magnitude = humanoidRootPart13.Velocity.Magnitude
                local moveDirection3 = humanoid8.MoveDirection

                local function f6(p8, p9)
                  if findFirstChild13 and findFirstChild13.PrimaryPart then
                    findFirstChild13:SetPrimaryPartCFrame(CFrame.new(p8.Position) * p9)
                  end
                end

                f6(humanoidRootPart13, CFrame.new(0, 3, 0) + moveDirection3 * magnitude / 1.05)

                f6(
                  humanoidRootPart13,
                  CFrame.new(0, -2.25, 5) + moveDirection3 * magnitude / 1.05
                )

                f6(
                  humanoidRootPart13,
                  CFrame.new(0, 2.25, 0.25) + moveDirection3 * magnitude / 1.1
                )

                f6(
                  humanoidRootPart13,
                  CFrame.new(-2.25, -1.5, 2.25) + moveDirection3 * magnitude / 1.1
                )

                f6(
                  humanoidRootPart13, CFrame.new(0, 1.5, 0) + moveDirection3 * magnitude / 1.05
                )

                f6(
                  humanoidRootPart13, CFrame.new(0, -1.5, 0) + moveDirection3 * magnitude / 1.05
                )
              end

              task.spawn(function()
                local count2 = 0
                local cframe3 = CFrame.new(1754, 5, 58)

                while count2 < 5 do
                  task.wait(0.5)

                  if not findFirstChild13 or not findFirstChild13.Parent then
                    pcall(function() bodyGyro:Destroy() end)
                    humanoidRootPart12.CFrame = cframe3
                    count2 = count2 + 1
                    humanoid9.PlatformStand = true
                    task.wait(0.5)

                    bodyGyro = Instance.new("BodyGyro")
                    bodyGyro.Parent = findFirstChild13.PrimaryPart
                    bodyGyro.MaxTorque = Vector3.new(10000000, 10000000, 10000000)
                    bodyGyro.P = 10000000

                    bodyGyro.CFrame = findFirstChild13.PrimaryPart.CFrame
                      * CFrame.Angles(0, math.rad(90), 0)
                  else
                    break
                  end
                end

                while true do
                  task.wait(0.5)

                  if findFirstChild13 and findFirstChild13.Parent then
                    f4()
                  else
                    break
                  end
                end
              end)

              runService.Heartbeat:Connect(function()
                if not findFirstChild13 or not findFirstChild13.Parent then
                  workspace.Gravity = 196.2
                end
              end)

              return
            end
          end
        end
      end
    end
  end,
})

tab3:AddButton({
  Name = "فلنج القارب V2",
  Callback = function()
    local vehicles4, findFirstChild15, humanoidRootPart14, humanoidRootPart15, spinning, f7

    if not v47 then
      return
    else
      local character8 = localPlayer2.Character
      local humanoid10 = character8 and character8:FindFirstChildOfClass("Humanoid")
      humanoidRootPart14 = character8 and character8:FindFirstChild("HumanoidRootPart")
      local v61 = workspace
      local v62 = not humanoid10
      vehicles4 = v61:FindFirstChild("Vehicles")

      if v62 or not humanoidRootPart14 then
        return
      else
        local function f8()
          humanoidRootPart14.CFrame = CFrame.new(1754, -2, 58)
          task.wait(0.5)

          replicatedStorage.RE:FindFirstChild("1Ca1r"):FireServer(
            "PickingBoat", "MilitaryBoatFree"
          )

          task.wait(1)
          return vehicles4:FindFirstChild(localPlayer2.Name .. "Car")
        end

        findFirstChild15 = vehicles4:FindFirstChild(localPlayer2.Name .. "Car") or f8()

        if not findFirstChild15 then
          return
        else
          local body2 = findFirstChild15:FindFirstChild("Body")

          local vehicleSeat3 = body2
          vehicleSeat3 = body2 and findFirstChild15.Body:FindFirstChild("VehicleSeat")

          if not vehicleSeat3 then
            return
          else
            while true do
              task.wait(0.1)
              humanoidRootPart14.CFrame = vehicleSeat3.CFrame * CFrame.new(0, 1, 0)

              if humanoid10.SeatPart == vehicleSeat3 then
                break
              end
            end

            local findFirstChild16 = players:FindFirstChild(v47)

            if not findFirstChild16 or not findFirstChild16.Character then
              return
            else
              local character9 = findFirstChild16.Character
              local humanoid11 = character9:FindFirstChildOfClass("Humanoid")
              humanoidRootPart15 = character9:FindFirstChild("HumanoidRootPart")

              if not humanoidRootPart15 or not humanoid11 then
                return
              end

              spinning = Instance.new("BodyAngularVelocity")
              spinning.Name = "Spinning"
              spinning.Parent = findFirstChild15.PrimaryPart
              spinning.MaxTorque = Vector3.new(0, math.huge, 0)
              spinning.AngularVelocity = Vector3.new(0, 1845, 0)

              function f7(p10, p11)
                if findFirstChild15 and findFirstChild15.PrimaryPart then
                  findFirstChild15:SetPrimaryPartCFrame(CFrame.new(p10.Position + p11))
                end
              end

              task.spawn(function()
                while findFirstChild15 and findFirstChild15.Parent and humanoidRootPart15
                  and humanoidRootPart15.Parent do
                  task.wait(0.01)
                  local v63 = humanoidRootPart15.CFrame.LookVector * 2
                  f7(humanoidRootPart15, v63 + Vector3.new(0, 7.5, 0))

                  if humanoidRootPart15.Position.Y > 7000 then
                    pcall(function() spinning:Destroy() end)
                    pcall(function() findFirstChild15:Destroy() end)
                    break
                  elseif findFirstChild15 and findFirstChild15.PrimaryPart then
                    local v64 = math.rad(math.random(-369, 369))
                    local v65 = math.rad(math.random(-369, 369))
                    local cframe4 = CFrame.Angles(v64, v65, math.rad(math.random(-369, 369)))

                    findFirstChild15:SetPrimaryPartCFrame(CFrame.new(humanoidRootPart15.Position
                        + v63 + Vector3.new(0, 7.5, 0))
                      * cframe4)
                  end
                end
              end)

              return
            end
          end
        end
      end
    end
  end,
})

tab3:AddSection({ "فلنج الكانو" })

tab3:AddButton({
  Name = "فلنج الكانو",
  Callback = function()
    local sit2, instance4, instance5

    if not v47 then
      return
    else
      local findFirstChild17 = players:FindFirstChild(v47)

      if not findFirstChild17 then
        return
      else
        local character10 = localPlayer2.Character or localPlayer2.CharacterAdded:Wait()
        local humanoid12 = character10:WaitForChild("Humanoid")
        local humanoidRootPart16 = character10:WaitForChild("HumanoidRootPart")

        if humanoid12.Sit then
          humanoid12.Sit = false
          task.wait(0.5)
        end

        humanoidRootPart16.CFrame = workspace.WorkspaceCom["001_CanoeCloneButton"].Button.CFrame
        task.wait(0.4)

        fireclickdetector(
          workspace.WorkspaceCom["001_CanoeCloneButton"].Button.ClickDetector, 0
        )

        task.wait(0.4)
        local canoe = workspace.WorkspaceCom["001_CanoeStorage"].Canoe
        local vehicleSeat4 = canoe:FindFirstChild("VehicleSeat")

        if not canoe.PrimaryPart then
          canoe.PrimaryPart = vehicleSeat4
        end

        local count3 = 0

        repeat
          character10:MoveTo(vehicleSeat4.Position + Vector3.new(0, 3, 0))
          task.wait(0.05)
          vehicleSeat4:Sit(humanoid12)
          count3 = count3 + 1
          sit2 = humanoid12.Sit or count3 > 100
        until sit2

        if not humanoid12.Sit then
          return
        else
          local character11 = findFirstChild17.Character

          local wait = character11
          wait = character11 or findFirstChild17.CharacterAdded:Wait()

          local humanoidRootPart17 = wait:WaitForChild("HumanoidRootPart")
          local humanoid13 = wait:WaitForChild("Humanoid")
          instance4 = Instance.new("BodyForce", canoe.PrimaryPart)

          instance5 = Instance.new("BodyAngularVelocity", canoe.PrimaryPart)
          instance5.MaxTorque = Vector3.new(1000000000, 1000000000, 1000000000)
          instance5.AngularVelocity = Vector3.new(1000, 5000, 1000)
          instance5.P = 1000000000

          local v66 = 1
          local v67 = tick()

          while tick() - v67 < 10 and humanoid12.Sit and wait and humanoid13
            and humanoid13.Health > 0 do
            canoe:SetPrimaryPartCFrame(CFrame.new(humanoidRootPart17.Position
              + humanoidRootPart17.CFrame.LookVector * 10 * v66, humanoidRootPart17.Position))

            v66 = -v66
            local primaryPart = canoe.PrimaryPart

            instance4.Force = (humanoidRootPart17.Position - canoe.PrimaryPart.Position).Unit
                * 1000000
              + Vector3.new(0, workspace.Gravity * primaryPart:GetMass(), 0)

            task.wait()
          end

          pcall(function() instance4:Destroy() end)
          pcall(function() instance5:Destroy() end)

          return
        end
      end
    end
  end,
})

tab3:AddSection({ "فلنج الأبواب" })

tab3:AddButton({
  Name = "فلنج الأبواب",
  Callback = function()
    if not v47 then
      return
    end

    local findFirstChild18 = players:FindFirstChild(v47)

    if not findFirstChild18 or not findFirstChild18.Character
      or not findFirstChild18.Character:FindFirstChild("HumanoidRootPart") then
      return
    end

    local character12 = localPlayer2.Character or localPlayer2.CharacterAdded:Wait()
    local humanoidRootPart18 = character12:WaitForChild("HumanoidRootPart")

    local redzHubBlackHoleTarget = workspace:FindFirstChild("RedzHub_BlackHoleTarget")
      or Instance.new("Part")

    redzHubBlackHoleTarget.Size = Vector3.new(100000, 100000, 100000)
    redzHubBlackHoleTarget.Transparency = 1
    redzHubBlackHoleTarget.Anchored = true
    redzHubBlackHoleTarget.CanCollide = false
    redzHubBlackHoleTarget.Name = "RedzHub_BlackHoleTarget"
    redzHubBlackHoleTarget.Parent = workspace

    local redzHubBlackHoleAttachment = redzHubBlackHoleTarget:FindFirstChild("RedzHub_BlackHoleAttachment")
      or Instance.new("Attachment")

    redzHubBlackHoleAttachment.Name = "RedzHub_BlackHoleAttachment"
    redzHubBlackHoleAttachment.Parent = redzHubBlackHoleTarget

    runService.Heartbeat:Connect(function()
      pcall(function()
        if character12 and character12:FindFirstChild("HumanoidRootPart") then
          redzHubBlackHoleTarget.CFrame = humanoidRootPart18.CFrame
        end
      end)
    end)

    local v68 = {}

    local f9 = nil

    function f9(p12)
      if not p12:IsA("BasePart") or p12.Anchored or not string.find(p12.Name, "Door") then
        return
      elseif p12:FindFirstChild("RedzHub_Attached") then
        return
      else
        p12.CanCollide = false

        for index5, value14 in ipairs(p12:GetChildren()) do
          if value14:IsA("AlignPosition") or value14:IsA("Torque") or value14:IsA("Attachment") then
            value14:Destroy()
          end
        end

        Instance.new("BoolValue", p12).Name = "RedzHub_Attached"
        local instance6 = Instance.new("Attachment", p12)

        local instance7 = Instance.new("AlignPosition", p12)
        instance7.Attachment0 = instance6
        instance7.Attachment1 = redzHubBlackHoleAttachment
        instance7.MaxForce = 100000000000000000000
        instance7.MaxVelocity = math.huge
        instance7.Responsiveness = 99999

        local instance8 = Instance.new("Torque", p12)
        instance8.Attachment0 = instance6
        instance8.RelativeTo = Enum.ActuatorRelativeTo.World

        instance8.Torque = Vector3.new(
          math.random(-1000000, 1000000) * 1000, math.random(-1000000, 1000000) * 10000,
          math.random(-1000000, 1000000) * 100
        )

        table.insert(v68, { Part = p12, Align = instance7 })
        return
      end
    end

    for index6, value15 in ipairs(workspace:GetDescendants()) do
      if value15:IsA("BasePart") and string.find(value15.Name, "Door") then
        f9(value15)
      end
    end

    workspace.DescendantAdded:Connect(function(descendant)
      if descendant:IsA("BasePart") and string.find(descendant.Name, "Door") then
        f9(descendant)
      end
    end)

    local f10 = nil

    function f10(p13)
      local character13 = p13.Character

      if not character13 then
        return
      else
        local humanoidRootPart19 = character13:FindFirstChild("HumanoidRootPart")

        if not humanoidRootPart19 then
          return
        else
          local redzHubTargetAttachment = humanoidRootPart19:FindFirstChild("RedzHub_TargetAttachment")

          if not redzHubTargetAttachment then
            redzHubTargetAttachment = Instance.new("Attachment", humanoidRootPart19)
            redzHubTargetAttachment.Name = "RedzHub_TargetAttachment"
          end

          for index7, value16 in ipairs(v68) do
            if value16.Align then
              value16.Align.Attachment1 = redzHubTargetAttachment
            end
          end

          local v69 = tick()

          while tick() - v69 < 6 do
            if not character12 or not humanoidRootPart18 or not p13.Character
              or not humanoidRootPart19 then
              break
            else
              local magnitude2 = (humanoidRootPart18.Position - humanoidRootPart19.Position).Magnitude
              redzHubBlackHoleTarget.CFrame = humanoidRootPart19.CFrame

              if magnitude2 >= 3000 then
                break
              end

              runService.Heartbeat:Wait()
            end
          end

          for index8, value17 in ipairs(v68) do
            if value17.Align then
              value17.Align.Attachment1 = redzHubBlackHoleAttachment
            end
          end

          redzHubBlackHoleTarget.CFrame = humanoidRootPart18.CFrame
          return
        end
      end
    end

    task.defer(function() f10(findFirstChild18) end)
  end,
})

tab3:AddSection({ "قتل/جلب بالسيارة" })

tab3:AddButton({
  Name = "قتل الهدف بالسيارة",
  Callback = function()
    local sit3, findFirstChild19

    if not v47 then
      return
    else
      local character14 = localPlayer2.Character or localPlayer2.CharacterAdded:Wait()
      local humanoid14 = character14:FindFirstChildOfClass("Humanoid")
      local humanoidRootPart20 = character14:FindFirstChild("HumanoidRootPart")
      local vehicles5 = workspace:FindFirstChild("Vehicles")
      local cframe5 = humanoidRootPart20 and humanoidRootPart20.CFrame

      if not humanoid14 or not humanoidRootPart20 then
        return
      else
        humanoidRootPart20.CFrame = CFrame.new(1118.81, 75.998, -1138.61)
        task.wait(0.5)
        findFirstChild19 = vehicles5 and vehicles5:FindFirstChild(localPlayer2.Name .. "Car")

        if not findFirstChild19 then
          replicatedStorage.RE:FindFirstChild("1Ca1r"):FireServer("PickingCar", "SchoolBus")
          task.wait(1)
          findFirstChild19 = vehicles5:FindFirstChild(localPlayer2.Name .. "Car")
        end

        humanoidRootPart20.CFrame = CFrame.new(1108.079956, 78.852867, -1146.426147)
        task.wait(0.4)

        if findFirstChild19 then
          local body3 = findFirstChild19:FindFirstChild("Body")

          local vehicleSeat5 = body3
          vehicleSeat5 = body3 and findFirstChild19.Body:FindFirstChild("VehicleSeat")

          if vehicleSeat5 then
            local count4 = 0

            while true do
              count4 = 1 + count4

              if not (count4 <= 2) then
                break
              end

              vehicleSeat5:Sit(humanoid14)
              local v70 = tick() + 1

              if not humanoid14.Sit then
                tick()
              end

              repeat
                task.wait(0.2)
                sit3 = humanoid14.Sit or tick() > v70
              until sit3

              if humanoid14.Sit then
                break
              end
            end
          end
        end

        if findFirstChild19 and not findFirstChild19.PrimaryPart then
          local body4 = findFirstChild19:FindFirstChild("Body")

          if body4 and body4:FindFirstChild("VehicleSeat") then
            findFirstChild19.PrimaryPart = body4.VehicleSeat
          end
        end

        local findFirstChild20 = players:FindFirstChild(v47)

        if findFirstChild20 then
          local character15 = findFirstChild20.Character

          local humanoid15 = character15
          humanoid15 = character15 and character15:FindFirstChildOfClass("Humanoid")

          local humanoidRootPart21 = character15
          humanoidRootPart21 = character15 and character15:FindFirstChild("HumanoidRootPart")

          if character15 and humanoid15 and humanoidRootPart21 and not humanoid15.Sit then
            while humanoid15.Health > 0 and not humanoid15.Sit do
              task.wait()
              local v71 = math.random(-360, 360)
              local v72 = math.random(-360, 360)
              local v73 = math.random(-360, 360)

              local function f11(p14, p15, p16)
                if findFirstChild19 and findFirstChild19.PrimaryPart then
                  findFirstChild19:PivotTo(CFrame.new(p14.Position) * p15 * p16)
                end
              end

              local v74 = humanoid15.MoveDirection
                * (humanoidRootPart21.Velocity.Magnitude / 1.05)

              f11(
                humanoidRootPart21, CFrame.new(0, 1, 0) + v74,
                CFrame.Angles(math.rad(v71), math.rad(v72), math.rad(v73))
              )

              f11(
                humanoidRootPart21, CFrame.new(0, -2.25, 5) + v74,
                CFrame.Angles(math.rad(v71), math.rad(v72), math.rad(v73))
              )

              f11(
                humanoidRootPart21, CFrame.new(0, 2.25, 0.25) + v74,
                CFrame.Angles(math.rad(v71), math.rad(v72), math.rad(v73))
              )

              f11(
                humanoidRootPart21, CFrame.new(-2.25, -1.5, 2.25) + v74,
                CFrame.Angles(math.rad(v71), math.rad(v72), math.rad(v73))
              )

              f11(
                humanoidRootPart21, CFrame.new(0, 1.5, 0) + v74,
                CFrame.Angles(math.rad(v71), math.rad(v72), math.rad(v73))
              )

              f11(
                humanoidRootPart21, CFrame.new(0, -1.5, 0) + v74,
                CFrame.Angles(math.rad(v71), math.rad(v72), math.rad(v73))
              )
            end

            task.wait(0.1)

            if findFirstChild19 and findFirstChild19.PrimaryPart then
              findFirstChild19:PivotTo(CFrame.new(0, -470, 0))
            end

            task.wait(0.2)
            humanoid14.Sit = false
            task.wait(0.1)
            humanoidRootPart20.CFrame = cframe5
            replicatedStorage.RE:FindFirstChild("1Ca1r"):FireServer("DeleteAllVehicles")
          end
        end

        return
      end
    end
  end,
})

tab3:AddButton({
  Name = "جلب الهدف بالسيارة",
  Callback = function()
    local sit4, cframe6, v75

    if not v47 then
      return
    else
      local character16 = localPlayer2.Character or localPlayer2.CharacterAdded:Wait()
      local humanoidRootPart22 = character16:FindFirstChild("HumanoidRootPart")

      if not humanoidRootPart22 then
        return
      else
        local humanoid16 = character16:FindFirstChildOfClass("Humanoid")

        if not humanoid16 then
          return
        else
          cframe6 = humanoidRootPart22.CFrame

          local function f12()
            local vehicles6 = workspace:FindFirstChild("Vehicles")

            if vehicles6 then
              return vehicles6:FindFirstChild(localPlayer2.Name .. "Car")
            end

            return nil
          end

          v75 = f12()

          if not v75 then
            humanoidRootPart22.CFrame = CFrame.new(1118.81, 75.998, -1138.61)
            task.wait(0.5)
            local re2 = replicatedStorage:FindFirstChild("RE")

            if re2 and re2:FindFirstChild("1Ca1r") then
              re2["1Ca1r"]:FireServer("PickingCar", "SchoolBus")
            end

            task.wait(1)
            v75 = f12()
          end

          if not v75 or not v75.PrimaryPart then
            return
          else
            humanoidRootPart22.CFrame = CFrame.new(1108.079956, 78.852867, -1146.426147)
            task.wait(0.4)
            local body5 = v75:FindFirstChild("Body")

            local vehicleSeat6 = body5
            vehicleSeat6 = body5 and v75.Body:FindFirstChild("VehicleSeat")

            if vehicleSeat6 and not humanoid16.Sit then
              local count5 = 0

              while true do
                count5 = 1 + count5

                if not (5 >= count5) then
                  break
                end

                vehicleSeat6:Sit(humanoid16)
                local v76 = tick() + 1

                if not humanoid16.Sit then
                  tick()
                end

                repeat
                  task.wait(0.2)
                  sit4 = humanoid16.Sit or tick() > v76
                until sit4

                if humanoid16.Sit then
                  break
                end
              end
            end

            task.spawn(function()
              while true do
                if v47 then
                  local findFirstChild21 = players:FindFirstChild(v47)

                  if findFirstChild21 and findFirstChild21.Character
                    and findFirstChild21.Character:FindFirstChild("HumanoidRootPart") then
                    local humanoidRootPart23 = findFirstChild21.Character.HumanoidRootPart
                    local humanoid17 = findFirstChild21.Character:FindFirstChildOfClass("Humanoid")

                    if humanoid17 and humanoid17.Sit then
                      v75:SetPrimaryPartCFrame(cframe6)
                      task.wait(0.7)
                      replicatedStorage.RE:FindFirstChild("1Ca1r"):FireServer("DeleteAllVehicles")
                      break
                    end

                    local v77 = tick() * 35
                    local v78 = math.sin(v77)
                    local v79 = math.cos(v77)

                    v75:SetPrimaryPartCFrame(humanoidRootPart23.CFrame
                      * CFrame.new(v78 * 4, 0, v79 * 20))
                  end
                end

                runService.RenderStepped:Wait()
              end
            end)

            return
          end
        end
      end
    end
  end,
})

tab3:AddSection({ "حلقات وهالة" })

local v80 = false

tab3:AddToggle({
  Name = "تيليبورت متكرر للاعب",
  Default = false,
  Callback = function(value18)
    v80 = value18

    if v80 then
      task.spawn(function()
        while v80 and v47 do
          local findFirstChild22 = players:FindFirstChild(v47)

          if findFirstChild22 and findFirstChild22.Character
            and findFirstChild22.Character:FindFirstChild("HumanoidRootPart") then
            local character17 = localPlayer2.Character

            if character17 and character17:FindFirstChild("HumanoidRootPart") then
              character17.HumanoidRootPart.CFrame = findFirstChild22.Character.HumanoidRootPart.CFrame
            end
          end

          task.wait(0.02)
        end
      end)
    end
  end,
})

local v81 = false

tab3:AddToggle({
  Name = "فلنج كنبة متكرر",
  Default = false,
  Callback = function(value19)
    v81 = value19

    task.spawn(function()
      while v81 do
        if v47 then
          local findFirstChild23 = players:FindFirstChild(v47)

          if findFirstChild23 and findFirstChild23.Character then
            local character18 = localPlayer2.Character

            local humanoidRootPart24 = character18
              and character18:FindFirstChild("HumanoidRootPart")

            local humanoidRootPart25 = findFirstChild23.Character:FindFirstChild("HumanoidRootPart")
            local humanoid18 = findFirstChild23.Character:FindFirstChildOfClass("Humanoid")
            local humanoid19 = character18 and character18:FindFirstChildOfClass("Humanoid")

            if humanoidRootPart24 and humanoidRootPart25 and humanoid18 and humanoid19 then
              replicatedStorage.RE:FindFirstChild("1Clea1rTool1s"):FireServer("ClearAllTools")
              task.wait(0.3)

              replicatedStorage.RE:FindFirstChild("1Too1l"):InvokeServer(
                "PickingTools", "Couch"
              )

              local cframe7 = humanoidRootPart24.CFrame
              local tool3 = localPlayer2.Backpack:FindFirstChildOfClass("Tool")

              if tool3 then
                tool3.Parent = character18
              end

              workspace.FallenPartsDestroyHeight = -math.huge

              local flingForce3 = Instance.new("BodyVelocity")
              flingForce3.Name = "FlingForce"
              flingForce3.Velocity = Vector3.new(900000000, 900000000, 900000000)
              flingForce3.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
              flingForce3.Parent = humanoidRootPart24

              humanoid19:SetStateEnabled(Enum.HumanoidStateType.Seated, false)
              humanoid19.PlatformStand = false

              workspace.CurrentCamera.CameraSubject = humanoidRootPart25
              local total4 = 0

              while v81 and findFirstChild23 and findFirstChild23.Character
                and findFirstChild23.Character:FindFirstChildOfClass("Humanoid") do
                local humanoid20 = findFirstChild23.Character:FindFirstChildOfClass("Humanoid")
                local humanoidRootPart26 = findFirstChild23.Character:FindFirstChild("HumanoidRootPart")

                if not humanoidRootPart26 or humanoid20.Sit
                  or humanoidRootPart26.Position.Y >= 70000 then
                  break
                else
                  local moveDirection4 = humanoid20.MoveDirection
                  local vector5 = Vector3.new(0, 0, 0)

                  if moveDirection4.Magnitude >= 0.01 then
                    local walkSpeed3 = humanoid20.WalkSpeed
                    local v82 = 13

                    if walkSpeed3 > 16 then
                      v82 = v82 + math.floor((walkSpeed3 - 16) / 9) * 9
                    end

                    vector5 = moveDirection4.Unit * v82
                  end

                  total4 = total4 + 30

                  humanoidRootPart24.CFrame = CFrame.new(humanoidRootPart26.Position + vector5
                      + Vector3.new(0, 1, 0))
                    * CFrame.Angles(math.rad(total4), 0, 0)

                  humanoidRootPart24.Velocity = Vector3.new(900000000, 900000000, 900000000)
                  humanoidRootPart24.RotVelocity = Vector3.new(900000000, 900000000, 900000000)

                  task.wait()
                end
              end

              flingForce3:Destroy()

              humanoid19:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
              humanoid19.PlatformStand = false

              humanoidRootPart24.CFrame = cframe7
              workspace.CurrentCamera.CameraSubject = humanoid19

              for key3, value20 in pairs(character18:GetDescendants()) do
                if value20:IsA("BasePart") then
                  value20.Velocity = Vector3.zero
                  value20.RotVelocity = Vector3.zero
                end
              end

              humanoid19:UnequipTools()

              replicatedStorage.RE:FindFirstChild("1Too1l"):InvokeServer(
                "PickingTools", "Couch"
              )
            end
          end
        end

        task.wait(0.5)
      end
    end)
  end,
})

local v83 = false

tab3:AddToggle({
  Name = "فلنج كنبة سريع متكرر",
  Default = false,
  Callback = function(value21)
    v83 = value21

    task.spawn(function()
      while v83 do
        if v47 then
          local findFirstChild24 = players:FindFirstChild(v47)

          if findFirstChild24 and findFirstChild24.Character then
            local character19 = localPlayer2.Character

            local humanoidRootPart27 = character19
              and character19:FindFirstChild("HumanoidRootPart")

            local humanoidRootPart28 = findFirstChild24.Character:FindFirstChild("HumanoidRootPart")
            local humanoid21 = findFirstChild24.Character:FindFirstChildOfClass("Humanoid")
            local humanoid22 = character19 and character19:FindFirstChildOfClass("Humanoid")

            if humanoidRootPart27 and humanoidRootPart28 and humanoid21 and humanoid22 then
              replicatedStorage.RE:FindFirstChild("1Clea1rTool1s"):FireServer("ClearAllTools")
              task.wait(0.2)

              replicatedStorage.RE:FindFirstChild("1Too1l"):InvokeServer(
                "PickingTools", "Couch"
              )

              local cframe8 = humanoidRootPart27.CFrame
              local tool4 = localPlayer2.Backpack:FindFirstChildOfClass("Tool")

              if tool4 then
                tool4.Parent = character19
              end

              workspace.FallenPartsDestroyHeight = -math.huge

              local flingForce4 = Instance.new("BodyVelocity")
              flingForce4.Name = "FlingForce"
              flingForce4.Velocity = Vector3.new(900000000, 900000000, 900000000)
              flingForce4.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
              flingForce4.Parent = humanoidRootPart27

              humanoid22:SetStateEnabled(Enum.HumanoidStateType.Seated, false)
              humanoid22.PlatformStand = false

              workspace.CurrentCamera.CameraSubject = humanoidRootPart28
              local total5 = 0

              while v83 and findFirstChild24 and findFirstChild24.Character
                and findFirstChild24.Character:FindFirstChildOfClass("Humanoid") do
                local humanoid23 = findFirstChild24.Character:FindFirstChildOfClass("Humanoid")
                local humanoidRootPart29 = findFirstChild24.Character:FindFirstChild("HumanoidRootPart")

                if not humanoidRootPart29 or humanoid23.Sit
                  or humanoidRootPart29.Position.Y >= 70000 then
                  break
                else
                  local moveDirection5 = humanoid23.MoveDirection
                  local vector6 = Vector3.new(0, 0, 0)

                  if moveDirection5.Magnitude >= 0.01 then
                    local walkSpeed4 = humanoid23.WalkSpeed
                    local v84 = 13

                    if walkSpeed4 > 16 then
                      v84 = v84 + math.floor((walkSpeed4 - 16) / 9) * 9
                    end

                    vector6 = moveDirection5.Unit * v84
                  end

                  total5 = total5 + 90

                  humanoidRootPart27.CFrame = CFrame.new(humanoidRootPart29.Position + vector6
                      + Vector3.new(0, 1, 0))
                    * CFrame.Angles(math.rad(total5), 0, 0)

                  humanoidRootPart27.Velocity = Vector3.new(900000000, 900000000, 900000000)
                  humanoidRootPart27.RotVelocity = Vector3.new(900000000, 900000000, 900000000)

                  task.wait(0.02)
                end
              end

              flingForce4:Destroy()

              humanoid22:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
              humanoid22.PlatformStand = false

              humanoidRootPart27.CFrame = cframe8
              local getDescendants2 = character19.GetDescendants
              workspace.CurrentCamera.CameraSubject = humanoid22

              for key4, value22 in pairs(getDescendants2(character19)) do
                if value22:IsA("BasePart") then
                  value22.Velocity = Vector3.zero
                  value22.RotVelocity = Vector3.zero
                end
              end

              humanoid22:UnequipTools()

              replicatedStorage.RE:FindFirstChild("1Too1l"):InvokeServer(
                "PickingTools", "Couch"
              )
            end
          end
        end

        task.wait(0.2)
      end
    end)
  end,
})

local v85 = false
local shieldBall

tab3:AddToggle({
  Name = "هالة فلنج الكرة (درع)",
  Default = false,
  Callback = function(value23)
    v85 = value23
    local soccerBall4, humanoidRootPart30

    if v85 then
      local character20 = localPlayer2.Character or localPlayer2.CharacterAdded:Wait()
      local backpack2 = localPlayer2:WaitForChild("Backpack")
      local waitForChild2 = workspace.WorkspaceCom:WaitForChild("001_SoccerBalls")

      if character20:FindFirstChild("ShieldBall") then
        return
      else
        if not backpack2:FindFirstChild("SoccerBall")
          and not character20:FindFirstChild("SoccerBall") then
          if replicatedStorage.RE:FindFirstChild("1Too1l") then
            replicatedStorage.RE:FindFirstChild("1Too1l"):InvokeServer(
              "PickingTools", "SoccerBall"
            )
          end
        end

        if not backpack2:FindFirstChild("SoccerBall") then
          character20:FindFirstChild("SoccerBall")
        end

        repeat
          task.wait()
          local soccerBall5 = backpack2:FindFirstChild("SoccerBall")

          soccerBall4 = soccerBall5
          soccerBall4 = soccerBall5 or character20:FindFirstChild("SoccerBall")
        until soccerBall4

        local soccerBall6 = backpack2:FindFirstChild("SoccerBall")

        if soccerBall6 then
          soccerBall6.Parent = character20
        end

        waitForChild2:FindFirstChild("Soccer" .. localPlayer2.Name)

        while true do
          task.wait()

          if waitForChild2:FindFirstChild("Soccer" .. localPlayer2.Name) then
            break
          end
        end

        shieldBall = waitForChild2:FindFirstChild("Soccer" .. localPlayer2.Name)

        if not shieldBall then
          return
        else
          shieldBall.Name = "ShieldBall"
          shieldBall.CanCollide = false
          shieldBall.Massless = true
          shieldBall.CustomPhysicalProperties = PhysicalProperties.new(0.0001, 0, 0)

          local flingPower2 = Instance.new("BodyVelocity")
          flingPower2.Name = "FlingPower"
          flingPower2.Velocity = Vector3.new(900000000, 900000000, 900000000)
          flingPower2.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
          flingPower2.P = math.huge

          local findFirstChild25 = character20.FindFirstChild
          flingPower2.Parent = shieldBall

          humanoidRootPart30 = findFirstChild25(character20, "UpperTorso")
            or character20:FindFirstChild("HumanoidRootPart")

          task.spawn(function()
            while v85 and shieldBall and shieldBall.Parent and humanoidRootPart30
              and humanoidRootPart30.Parent do
              shieldBall.CFrame = humanoidRootPart30.CFrame
              task.wait(0.016666666666667)
            end
          end)

          return
        end
      end
    else
      if shieldBall then
        pcall(function() shieldBall:Destroy() end)
        shieldBall = nil
      end

      return
    end
  end,
})

local tab4 = window:MakeTab({ "التتبع", "search" })
tab4:AddSection({ "ESP" })

local v86 = {}

local function f13(p17)
  if p17 == localPlayer2 then
    return nil
  end

  if not p17.Character then
    return nil
  end

  local highlight = Instance.new("Highlight")
  highlight.Adornee = p17.Character
  highlight.FillColor = Color3.fromRGB(255, 0, 0)
  highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
  highlight.FillTransparency = 0.5
  highlight.OutlineTransparency = 0
  highlight.Parent = p17.Character

  p17.CharacterAdded:Connect(function(character21) highlight.Adornee = character21 end)
  return highlight
end

local v87 = ""

tab4:AddDropdown({
  Callback = function(value24) v87 = value24 end,
  Name = "اختر لاعب",
  Options = getPlayersList(),
})

tab4:AddButton({
  Name = "تحديث القائمة",
  Callback = function()
    local getElement = tab4:GetElement("اختر لاعب")

    if getElement then
      getElement:SetOptions(getPlayersList())
    end
  end,
})

tab4:AddToggle({
  Name = "ESP لاعب",
  Default = false,
  Callback = function(value25)
    if value25 then
      if v87 == "" then
        return
      else
        for index9, value26 in ipairs(v86) do
        end

        v86 = {}
        local findFirstChild26 = players:FindFirstChild(v87)

        if findFirstChild26 then
          local v88 = f13(findFirstChild26)

          if v88 then
            table.insert(v86, { player = findFirstChild26, highlight = v88 })
          end
        end

        return
      end
    else
      for index10, value27 in ipairs(v86) do
      end

      v86 = {}
      return
    end
  end,
})

tab4:AddToggle({
  Name = "ESP كل اللاعبين",
  Default = false,
  Callback = function(value28)
    if value28 then
      for index11, value29 in ipairs(v86) do
      end

      v86 = {}

      for index12, value30 in ipairs(players:GetPlayers()) do
        if value30 ~= localPlayer2 then
          local v89 = f13(value30)

          if v89 then
            table.insert(v86, { player = value30, highlight = v89 })
          end
        end
      end
    else
      for index13, value31 in ipairs(v86) do
      end

      v86 = {}
    end
  end,
})

tab4:AddToggle({
  Name = "مشاهدة لاعب",
  Default = false,
  Callback = function(value32)
    if value32 then
      if v87 == "" then
        return
      else
        local findFirstChild27 = players:FindFirstChild(v87)

        if findFirstChild27 and findFirstChild27.Character then
          v1.CurrentCamera.CameraSubject = findFirstChild27.Character
        end

        return
      end
    else
      if localPlayer2.Character then
        v1.CurrentCamera.CameraSubject = localPlayer2.Character
      end

      return
    end
  end,
})

local tab5 = window:MakeTab({ "أفاتار", "rbxassetid://13285615740" })
local remotes = replicatedStorage:WaitForChild("Remotes")
local v90

tab5:AddDropdown({
  Name = "اختر لاعب",
  Options = getPlayersList(),
  Default = "",
  Callback = function(value33) v90 = value33 end,
})

tab5:AddButton({
  Name = "نسخ المظهر",
  Callback = function()
    if not v90 then
      return
    else
      local findFirstChild28 = players:FindFirstChild(v90)

      if not findFirstChild28 or not findFirstChild28.Character then
        return
      else
        local character22 = localPlayer2.Character
        local humanoid24 = character22 and character22:FindFirstChildOfClass("Humanoid")
        local humanoid25 = findFirstChild28.Character:FindFirstChildOfClass("Humanoid")

        if humanoid24 and humanoid25 then
          local getAppliedDescription = humanoid25:GetAppliedDescription()

          remotes.ChangeCharacterBody:InvokeServer({
            getAppliedDescription.Torso, getAppliedDescription.RightArm,
            getAppliedDescription.LeftArm, getAppliedDescription.RightLeg,
            getAppliedDescription.LeftLeg, getAppliedDescription.Head,
          })

          task.wait(0.5)

          if tonumber(getAppliedDescription.Shirt) then
            remotes.Wear:InvokeServer(tonumber(getAppliedDescription.Shirt))
            task.wait(0.3)
          end

          if tonumber(getAppliedDescription.Pants) then
            remotes.Wear:InvokeServer(tonumber(getAppliedDescription.Pants))
            task.wait(0.3)
          end

          if tonumber(getAppliedDescription.Face) then
            remotes.Wear:InvokeServer(tonumber(getAppliedDescription.Face))
            task.wait(0.3)
          end

          for index14, value34 in ipairs(getAppliedDescription:GetAccessories(true)) do
            if value34.AssetId and tonumber(value34.AssetId) then
              remotes.Wear:InvokeServer(tonumber(value34.AssetId))
              task.wait(0.3)
            end
          end
        end

        return
      end
    end
  end,
})

tab5:AddSection({ "حزم الجسم" })

for index15, value35 in ipairs({
  {
    Name = "حزمة S15",
    IDs = {
      81547744637409, 129543160215230, 73001997018020, 133466157082150, 128776848621890,
      105374416180070,
    },
  },
  {
    Name = "حزمة 1",
    IDs = {
      96815508293389, 121515016872140, 130979316954930, 75131072791569, 75431561255575,
      89388160222262,
    },
  },
  {
    Name = "حزمة بريميوم",
    IDs = {
      114206707267910, 90600642507141, 116640907802000, 113423899851475, 133240263505720,
      121078279360900,
    },
  },
  {
    Name = "حزمة ميستيك",
    IDs = {
      118303475394830, 127241951574730, 16954718721, 75159926897589, 76683091425509,
      136406755314260,
    },
  },
  {
    Name = "حزمة كوربوكس",
    IDs = { 139607718, 111703956075430, 15365110905, 15365110917, 15365110924, 89388160222262 },
  },
  {
    Name = "حزمة ألوان",
    IDs = {
      127773775764780, 16973886243, 129543160215230, 73001997018020, 133466157082150, 62610,
    },
  },
}) do
  local v91 = value35

  tab5:AddButton({
    Name = v91.Name,
    Callback = function()
      remotes.ChangeCharacterBody:InvokeServer(v91.IDs)

      ah1tWxcl:Notify({
        Title = "حزمة",
        Text = v91.Name .. " تم تطبيقها!",
        Duration = 3,
      })
    end,
  })
end

local tab6 = window:MakeTab({ "جيمباس", "tag" })
tab6:AddSection("تأثيرات الأفاتار")

local v92 = {
  { name = "قلوب صفراء", id = "18635672195", code = "001HeartsYellow" },
  { name = "قلوب خضراء", id = "18635727693", code = "002HeartsGreen" },
  { name = "قلوب زرقاء", id = "18635732186", code = "003HeartsBlue" },
  { name = "قلوب بنفسجية", id = "18635723426", code = "004HeartsPurple" },
  { name = "قلوب وردية", id = "18635726250", code = "005HeartsPink" },
  { name = "قلوب حمراء", id = "18635729673", code = "006HeartsRed" },
  { name = "نقاط برتقالية", id = "18637252424", code = "010DotsOrange" },
  { name = "نقاط صفراء", id = "18637263004", code = "011DotsYellow" },
  { name = "نقاط خضراء", id = "18637265264", code = "013DotsGreen" },
  { name = "نقاط زرقاء", id = "18637256859", code = "014DotsBlue" },
  { name = "نقاط بنفسجية", id = "18637261058", code = "015DotsPurple" },
  { name = "نقاط وردية", id = "18637259328", code = "016DotsPink" },
  { name = "نقاط حمراء", id = "18637267290", code = "017DotsRed" },
  { name = "بريق أبيض", id = "18637115654", code = "020TwinkleWhite" },
  { name = "بريق أصفر", id = "18637118923", code = "021TwinkleYellow" },
  { name = "بريق أخضر", id = "18637151114", code = "022TwinkleGreen" },
  { name = "بريق بنفسجي", id = "18637153880", code = "023TwinklePurple" },
  { name = "بريق وردي", id = "18637157071", code = "024TwinklePink" },
  { name = "بريق أحمر", id = "18637155247", code = "025TwinkleRed" },
  { name = "نار بيضاء", id = "18637074370", code = "030FireWhite" },
  { name = "نار برتقالية", id = "18637025451", code = "031FireOrange" },
  { name = "نار خضراء", id = "18637078598", code = "032FireGreen" },
  { name = "نار زرقاء", id = "18637076370", code = "033FireBlue" },
  { name = "نار بنفسجية", id = "18637070174", code = "034FirePurple" },
  { name = "نار سوداء", id = "18637072603", code = "035FireBlack" },
  { name = "دخان أبيض", id = "18637791748", code = "080SmokeWhite" },
  { name = "دخان أصفر", id = "18637800482", code = "081SmokeYellow" },
  { name = "دخان برتقالي", id = "18637793920", code = "082SmokeOrange" },
  { name = "دخان أخضر", id = "18637789299", code = "083SmokeGreen" },
  { name = "دخان أزرق", id = "18637803021", code = "084SmokeBlue" },
  { name = "دخان بنفسجي", id = "18637813360", code = "085SmokePurple" },
  { name = "دخان أحمر", id = "18637796598", code = "086SmokeRed" },
  { name = "دخان أسود", id = "18637798529", code = "087SmokeBlack" },
}

local v93 = {}

for index16, value36 in ipairs(v92) do
  table.insert(v93, value36.name)
end

tab6:AddDropdown({
  Name = "اختر التأثير",
  Options = v93,
  Default = "قلوب صفراء",
  Callback = function(value37)
    for index17, value38 in ipairs(v92) do
      if value38.name == value37 then
        break
      end
    end
  end,
})

tab6:AddButton({
  Name = "تجهيز التأثير",
  Callback = function()
    replicatedStorage.Remotes.ApplyEmmiter:InvokeServer("18635672195", "001HeartsYellow")
  end,
})

local tab7 = window:MakeTab({ "أسماء RGB", "brush" })

tab7:AddToggle({
  Name = "اسم قوس قزح",
  Default = false,
  Callback = function(value39)
    if value39 then
      task.spawn(function()
        local total6 = 0

        while value39 do
          ExecuteRemoteEvent("1RPNam1eColo1r", { "PickingRPNameColor", getRainbowColor(total6) })
          total6 = total6 + 0.02
          task.wait(0.1)
        end
      end)
    end
  end,
})

tab7:AddToggle({
  Name = "بيو قوس قزح",
  Default = false,
  Callback = function(value40)
    if value40 then
      task.spawn(function()
        local total7 = 0

        while value40 do
          ExecuteRemoteEvent("1RPNam1eColo1r", { "PickingRPBioColor", getRainbowColor(total7) })
          total7 = total7 + 0.02
          task.wait(0.1)
        end
      end)
    end
  end,
})

tab7:AddToggle({
  Name = "اسم + بيو قوس قزح",
  Default = false,
  Callback = function(value41)
    if value41 then
      task.spawn(function()
        local total8 = 0

        while value41 do
          local v94 = getRainbowColor(total8)

          ExecuteRemoteEvent("1RPNam1eColo1r", { "PickingRPNameColor", v94 })
          ExecuteRemoteEvent("1RPNam1eColo1r", { "PickingRPBioColor", v94 })

          total8 = total8 + 0.02
          task.wait(0.1)
        end
      end)
    end
  end,
})

tab7:AddSection({ "أسماء مخصصة" })

for index18, value42 in ipairs({
  { "هاكر", "Hacker" }, { "سكريبتر", "Scripter" }, { "مطور", "Developer" },
  { "Nextrar3us", "Nextrar3us" }, { "aura", "aura" }, { "W user", "W user" }, { "God", "God" },
  { "Tubers93", "Tubers93" }, { "Anonymous", "Anonymous" }, { "PRO", "PRO" },
  { "ERROR", "ERROR" }, { "GHOST", "GHOST" }, { "ADMIN", "ADMIN" },
}) do
  local v95 = value42

  tab7:AddButton({
    Name = v95[1],
    Callback = function() ExecuteRemoteEvent("1RPNam1eTex1t", { "RolePlayName", v95[2] }) end,
  })
end

local tab8 = window:MakeTab({ "سيارة", "car" })
tab8:AddSection({ "سيارات السيرفر" })

tab8:AddButton({
  Name = "تدمير كل السيارات",
  Callback = function()
    replicatedStorage.RE:FindFirstChild("1Ca1r"):FireServer("DeleteAllVehicles")

    ah1tWxcl:Notify({
      Title = "سيارات",
      Text = "تم تدمير كل السيارات!",
      Duration = 3,
    })
  end,
})

tab8:AddButton({
  Name = "جلب كل السيارات",
  Callback = function()
    local humanoidRootPart31 = localPlayer2.Character
      and localPlayer2.Character:FindFirstChild("HumanoidRootPart")

    if not humanoidRootPart31 then
      return
    else
      local position = humanoidRootPart31.Position
      local vehicles7 = v1:FindFirstChild("Vehicles")

      if not vehicles7 then
        return
      end

      for key5, value43 in pairs(vehicles7:GetChildren()) do
        if value43:IsA("Model") and value43:FindFirstChild("Body", true) then
          local vehicleSeat7 = value43.Body:FindFirstChild("VehicleSeat")

          if vehicleSeat7 and not vehicleSeat7.Occupant then
            value43:SetPrimaryPartCFrame(CFrame.new(position + Vector3.new(
              math.random(-5, 5), 0, math.random(-5, 5)
            )))

            task.wait(0.1)
          end
        end
      end

      ah1tWxcl:Notify({
        Title = "سيارات",
        Text = "تم جلب السيارات!",
        Duration = 3,
      })

      return
    end
  end,
})

tab8:AddSection({ "RGB السيارة" })

tab8:AddToggle({
  Name = "RGB السيارة",
  Default = false,
  Callback = function(value44)
    if value44 then
      task.spawn(function()
        local total9 = 0

        while value44 do
          ExecuteRemoteEvent("1Player1sCa1r", { "PickingCarColor", getRainbowColor(total9) })
          total9 = total9 + 0.02
          task.wait(0.1)
        end
      end)
    end
  end,
})

tab8:AddSection({ "ألوان السيارة" })

for index19, value45 in ipairs({
  { "أحمر", Color3.new(1, 0, 0) }, { "أخضر", Color3.new(0, 1, 0) },
  { "أزرق", Color3.new(0, 0, 1) }, { "أصفر", Color3.new(1, 1, 0) },
  { "بنفسجي", Color3.new(0.5, 0, 0.5) }, { "برتقالي", Color3.new(1, 0.5, 0) },
  { "أبيض", Color3.new(1, 1, 1) }, { "أسود", Color3.new(0, 0, 0) },
}) do
  local v96 = value45

  tab8:AddButton({
    Name = v96[1],
    Callback = function() ExecuteRemoteEvent("1Player1sCa1r", { "PickingCarColor", v96[2] }) end,
  })
end

tab8:AddSection({ "البوق" })

tab8:AddToggle({
  Name = "سبام البوق",
  Default = false,
  Callback = function(value46)
    if value46 then
      task.spawn(function()
        while value46 do
          ExecuteRemoteEvent("1Player1sCa1r", { "Horn" })
          task.wait(0.1)
        end
      end)
    end
  end,
})

tab8:AddButton({
  Name = "بوق مرة واحدة",
  Callback = function() ExecuteRemoteEvent("1Player1sCa1r", { "Horn" }) end,
})

local tab9 = window:MakeTab({ "صوت للجميع", "play" })

local function f14(p18)
  for index20, value47 in ipairs(players:GetPlayers()) do
    if value47.Character and value47.Character:FindFirstChild("HumanoidRootPart") then
      local humanoidRootPart32 = value47.Character.HumanoidRootPart

      local v97 = {
        humanoidRootPart32, humanoidRootPart32, Vector3.new(0, -1, 0), Vector3.new(0, 0, 0),
        humanoidRootPart32, humanoidRootPart32, tostring(p18), tostring(p18), { true },
        {
          25, Vector3.new(0.25, 0.25, 100), BrickColor.new(24), 0.25,
          Enum.Material.SmoothPlastic, 0.25,
        },
        true, false,
      }

      local re3 = replicatedStorage:FindFirstChild("RE")

      if re3 and re3:FindFirstChild("1Gu1n") then
        pcall(function() re3["1Gu1n"]:FireServer(unpack(v97)) end)
      end
    end
  end
end

local v98 = false
local v99 = ""

tab9:AddTextBox({
  Name = "أدخل ايدي الصوت",
  Description = "اكتب ايدي الصوت اللي عايز تشغله للجميع",
  PlaceholderText = "مثال: 1234567890",
  ClearTextOnFocus = true,
  Callback = function(value48) v99 = tonumber(value48) end,
})

tab9:AddButton({
  Name = "تشغيل صوت عالمي",
  Description = "يشغل الصوت لكل اللاعبين",
  Callback = function()
    local sound

    if v99 then
      f14(v99)

      sound = Instance.new("Sound")
      sound.Parent = v1
      sound.SoundId = "rbxassetid://" .. v99
      sound.Volume = 3
      sound.Looped = false
      sound:Play()

      task.delay(5, function() sound:Destroy() end)
    end
  end,
})

tab9:AddToggle({
  Name = "تكرار عالمي",
  Description = "يكرر الصوت عالميًا",
  Default = false,
  Callback = function(value49)
    v98 = value49

    if v98 then
      task.spawn(function()
        while v98 do
          if v99 then
            f14(v99)

            local sound2 = Instance.new("Sound")
            sound2.Parent = v1
            sound2.SoundId = "rbxassetid://" .. v99
            sound2.Volume = 3
            sound2.Looped = false
            sound2:Play()

            task.delay(5, function() sound2:Destroy() end)
          end

          task.wait(3)
        end
      end)
    end
  end,
})

tab9:AddSection({ "ميمز" })

local v100 = {}
local v101 = {}

for index21, value50 in ipairs({
  { name = "lula vai todo mundo", id = "136804576009416" },
  { name = "troll face sussy", id = "9098738774" }, { name = "troll cut", id = "8389041427" },
  { name = "troll transition", id = "7705506391" }, { name = "troll laugh", id = "7816195044" },
  { name = "Magic2", id = "9066733515" }, { name = "homero brasileo", id = "115224076671067" },
  { name = "LOUD Youve been trolled", id = "6787686247" },
  { name = "Fart Meme Sound", id = "6454805792" },
  { name = "Metal Rattle 2 SFX", id = "9116788555" },
  { name = "Hentai wiaaaaan", id = "88332347208779" },
  { name = "iamete cunasai", id = "108494476595033" },
  { name = "dodichan onnn...", id = "134640594695384" },
  { name = "Toma jack", id = "132603645477541" },
  { name = "Toma jackV2", id = "100446887985203" },
  { name = "Toma jack no sol quente", id = "97476487963273" },
  { name = "ifood", id = "133843750864059" },
  { name = "pelo geito ela ta querendo ram", id = "94395705857835" },
  { name = "coringa", id = "84663543883498" }, { name = "shoope", id = "8747441609" },
  { name = "quenojo", id = "103440368630269" },
  { name = "sai dai lava prato", id = "101232400175829" },
  { name = "se e loko numconpeça", id = "78442476709262" },
  { name = "mita sequer que eu too uma", id = "94889439372168" },
  { name = "Hoje vou ser tua mulher e tu", id = "90844637105538" },
  { name = "Deita aqui eu mandei vc deitar sirens", id = "100291188941582" },
  { name = "miau", id = "131804436682424" }, { name = "skibidi", id = "128771670035179" },
  { name = "BIRULEIBI", id = "121569761604968" }, { name = "sai", id = "121169949217007" },
  { name = "risada boa dms", id = "127589011971759" },
  { name = "vacilo perna de pau", id = "106809680656199" },
  { name = "gomo gomo no!!!", id = "137067472449625" },
  { name = "arroto", id = "140203378050178" }, { name = "iraaaa", id = "136752451575091" },
  { name = "não fica se achando muito não", id = "101588606280167" },
  { name = "WhatsApp notificação", id = "107004225739474" },
  { name = "Samsung", id = "123767635061073" }, { name = "Shiiii", id = "120566727202986" },
  { name = "ai_tomaa miku", id = "139770074770361" },
  { name = "kuru_kuru", id = "122465710753374" }, { name = "PM ROCAM", id = "96161547081609" },
  { name = "cavalo!!", id = "78871573440184" },
  { name = "deixa os garoto brinca", id = "80291355054807" },
  { name = "flamengo", id = "137774355552052" },
  { name = "sai do mei satnas", id = "127944706557246" },
  { name = "namoral agora e a hora", id = "120677947987369" },
  { name = "n pode me chutar pq seu celebro e burro", id = "82284055473737" },
  { name = "vc ta fudido vou te pegar", id = "120214772725166" },
  { name = "deley", id = "102906880476838" }, { name = "Tu e um beta", id = "130233956349541" },
  { name = "Porfavor n tira eu nao", id = "85321374020324" },
  { name = "Olá beleza vc pode me dá muitos", id = "74235334504693" },
  { name = "Discord sus", id = "122662798976905" }, { name = "rojao apito", id = "6549021381" },
  { name = "off", id = "1778829098" }, { name = "Kazuma kazuma", id = "127954653962405" },
  { name = "sometourado", id = "123592956882621" },
  { name = "Estouradoespad", id = "136179020015211" },
  { name = "Alaku bommm", id = "110796593805268" }, { name = "busss", id = "139841197791567" },
  { name = "Estourado wItb", id = "137478052262430" }, { name = "sla", id = "116672405522828" },
  { name = "HA HA HA", id = "138236682866721" },
}) do
  table.insert(v100, value50.name)
  v101[value50.name] = value50.id
end

local v102 = false
local v103

tab9:AddDropdown({
  Name = "أصوات ميمز عالمية",
  Description = "اختر صوت لتشغله عالميًا",
  Default = "lula vai todo mundo",
  Options = v100,
  Callback = function(value51) v103 = v101[value51] end,
})

tab9:AddButton({
  Name = "تشغيل الصوت المحدد",
  Description = "يشغل الصوت عالميًا",
  Callback = function()
    local sound3

    if v103 then
      f14(v103)

      sound3 = Instance.new("Sound")
      sound3.SoundId = "rbxassetid://" .. v103
      sound3.Volume = 3
      sound3.Looped = false
      sound3.Parent = v1
      sound3:Play()

      task.delay(5, function() sound3:Destroy() end)
    end
  end,
})

tab9:AddToggle({
  Name = "تكرار الصوت العالمي",
  Description = "يكرر الصوت المحدد عالميًا",
  Default = false,
  Callback = function(value52)
    v102 = value52

    if v102 then
      task.spawn(function()
        while v102 do
          if v103 then
            f14(v103)

            local sound4 = Instance.new("Sound")
            sound4.SoundId = "rbxassetid://" .. v103
            sound4.Volume = 3
            sound4.Looped = false
            sound4.Parent = v1
            sound4:Play()

            task.delay(5, function() sound4:Destroy() end)
          end

          task.wait(1)
        end
      end)
    end
  end,
})

local tab10 = window:MakeTab({ "منزل", "rbxassetid://10723407389" })
tab10:AddSection({ "منزل RGB" })

tab10:AddToggle({
  Name = "منزل RGB",
  Default = false,
  Callback = function(value53)
    if value53 then
      task.spawn(function()
        local total10 = 0

        while value53 do
          ExecuteRemoteEvent("1Player1sHous1e", { "ColorPickHouse", getRainbowColor(total10) })
          total10 = total10 + 0.02
          task.wait(0.1)
        end
      end)
    end
  end,
})

tab10:AddToggle({
  Name = "نص المنزل RGB",
  Default = false,
  Callback = function(value54)
    if value54 then
      task.spawn(function()
        local total11 = 0

        while value54 do
          ExecuteRemoteEvent("1RPHous1eEven1tColo1r", {
            "PickingBusinessNameColor", getRainbowColor(total11),
          })

          total11 = total11 + 0.02
          task.wait(0.1)
        end
      end)
    end
  end,
})

tab10:AddSection({ "الأبواب" })

tab10:AddToggle({
  Name = "إزالة الأبواب",
  Default = false,
  Callback = function(value55)
    if value55 then
      task.spawn(function()
        while value55 do
          for key6, value56 in pairs(v1:WaitForChild("001_Lots"):GetChildren()) do
            if value56:FindFirstChild("HousePickedByPlayer") then
              local houseModel = value56.HousePickedByPlayer:FindFirstChild("HouseModel")

              if houseModel then
                local findFirstChild29 = houseModel:FindFirstChild("001_HouseDoors")

                if findFirstChild29 then
                  for key7, value57 in pairs(findFirstChild29:GetDescendants()) do
                    local v104 = value57

                    if v104.Name == "Door" then
                      pcall(function() v104:Destroy() end)
                    end
                  end
                end
              end
            end
          end

          task.wait(3)
        end
      end)
    end
  end,
})

tab10:AddSection({ "الحظر" })

tab10:AddToggle({
  Name = "فك الحظر تلقائي",
  Default = false,
  Callback = function(value58)
    if value58 then
      task.spawn(function()
        while value58 do
          for key8, value59 in pairs(v1:GetDescendants()) do
            local v105 = value59

            if v105.Name:match("BannedBlock") then
              pcall(function() v105:Destroy() end)
            end
          end

          task.wait(3)
        end
      end)
    end
  end,
})

tab10:AddButton({
  Name = "إزالة الحظر الآن",
  Callback = function()
    for key9, value60 in pairs(v1:GetDescendants()) do
      local v106 = value60

      if v106.Name:match("BannedBlock") then
        pcall(function() v106:Destroy() end)
      end
    end

    ah1tWxcl:Notify({ Title = "حظر", Text = "تم إزالة الحظر!", Duration = 3 })
  end,
})

tab10:AddSection({ "الجراج" })

tab10:AddToggle({
  Name = "جراج متكرر",
  Default = false,
  Callback = function(value61)
    if value61 then
      task.spawn(function()
        while value61 do
          ExecuteRemoteEvent("1Player1sHous1e", { "GarageDoor" })
          task.wait(7)
        end
      end)
    end
  end,
})

tab10:AddToggle({
  Name = "جراج وامض",
  Default = false,
  Callback = function(value62)
    if value62 then
      task.spawn(function()
        while value62 do
          ExecuteRemoteEvent("1Player1sHous1e", { "GarageDoor" })
          task.wait(0.5)
        end
      end)
    end
  end,
})

tab10:AddSection({ "البروبس" })

tab10:AddButton({
  Name = "حذف كل البروبس",
  Callback = function()
    pcall(function()
      v1:WaitForChild("001_Lots"):WaitForChild(localPlayer2.Name .. "House"):WaitForChild("HousePickedByPlayer"):WaitForChild("HouseModel"):WaitForChild("Permissions:ClearProps"):InvokeServer()
    end)
  end,
})

local tab11 = window:MakeTab({ "عناصر", "rbxassetid://127904742940104" })

for index22, value63 in ipairs({
  { "بلايدر", "Glider" }, { "مدفع", "Cannon" },
  { "كرة سلة ذهبية", "GoldenBasketball" }, { "قاذف بيض", "EggLauncher" },
  { "منجل", "Scythe" }, { "كريستال أخضر", "UraniumRod" },
  { "منشار", "Chainsaw" }, { "بالون ماء", "Water Balloon" },
}) do
  local v107 = value63

  tab11:AddButton({
    Title = v107[1],
    Locked = false,
    Callback = function()
      if v107[2] == "Water Balloon" then
        replicatedStorage.RE["1Too1l"]:InvokeServer("PickingTools", "Water Balloon")
      else
        replicatedStorage.RE:FindFirstChild("1Playe1rTrigge1rEven1t"):FireServer(unpack({
          "AcceptedToolToServer", v107[2], localPlayer2,
        }))
      end
    end,
  })
end

local tab12 = window:MakeTab({ "تيليبورت", "rbxassetid://10723434070" })

for index23, value64 in ipairs({
  { "فندق", CFrame.new(192, 4, 272) },
  { "المركز الحضري", CFrame.new(136, 4, 117) },
  { "المنطقة الإجرامية", CFrame.new(-119, -28, 235) },
  { "المنزل المهجور", CFrame.new(986, 4, 63) },
  { "الوكالة", CFrame.new(672, 4, -296) }, { "المخبأ", CFrame.new(505, -75, 143) },
  { "المدرسة", CFrame.new(-312, 4, 211) },
  { "برجر بارن", CFrame.new(161, 8, 52) },
  { "نقطة البداية", CFrame.new(-26, 4, -23) },
  { "القوس الرئيسي", CFrame.new(-589, 141, -59) },
  { "المستشفى", CFrame.new(-309, 4, 71) },
  { "الجزيرة المعزولة", CFrame.new(-1925, 23, 127) },
  { "الجبل", CFrame.new(-670, 251, 765) },
  { "البنك الرئيسي", CFrame.new(2.28, 4.65, 254.58) },
  { "محل الملابس", CFrame.new(-46.15, 4.65, 253.2) },
  { "الطبيب البيطري", CFrame.new(-88.48, 22.05, 262.34) },
  { "عيادة الأسنان", CFrame.new(-53.58, 22.15, 265.61) },
  { "المقهى", CFrame.new(-97.12, 4.65, 254.99) },
}) do
  local v108 = value64

  tab12:AddButton({
    Name = v108[1],
    Callback = function()
      local character23 = localPlayer2.Character

      if character23 and character23:FindFirstChild("HumanoidRootPart") then
        character23.HumanoidRootPart.CFrame = v108[2]
      end
    end,
  })
end

local tab13 = window:MakeTab({ "أمان", "key" })
tab13:AddSection({ "حماية من الفلنج" })

tab13:AddToggle({
  Name = "حماية من فلنج الكرة",
  Default = false,
  Callback = function(value65)
    if value65 then
      task.spawn(function()
        while value65 do
          local workspaceCom = v1:FindFirstChild("WorkspaceCom")

          local findFirstChild30 = workspaceCom
            and workspaceCom:FindFirstChild("001_SoccerBalls")

          if findFirstChild30 then
            for key10, value66 in pairs(findFirstChild30:GetChildren()) do
              local v109 = value66
              pcall(function() v109:Destroy() end)
            end
          end

          task.wait(0.1)
        end
      end)
    end
  end,
})

tab13:AddToggle({
  Name = "حماية من فلنج السيارات",
  Default = false,
  Callback = function(value67)
    if value67 then
      task.spawn(function()
        while value67 do
          local vehicles8 = v1:FindFirstChild("Vehicles")

          if vehicles8 then
            for key11, value68 in pairs(vehicles8:GetChildren()) do
              if value68:IsA("Model") then
                for key12, value69 in pairs(value68:GetDescendants()) do
                  if value69:IsA("BasePart") then
                    value69.Velocity = Vector3.zero
                    value69.RotVelocity = Vector3.zero
                  end
                end
              end
            end
          end

          task.wait(0.1)
        end
      end)
    end
  end,
})

tab13:AddToggle({
  Name = "حماية من فلنج الأبواب",
  Default = false,
  Callback = function(value70)
    if value70 then
      task.spawn(function()
        while value70 do
          for key13, value71 in pairs(v1:GetDescendants()) do
            if value71:IsA("BasePart") and value71.Name:lower():find("door") then
              value71.Transparency = 1
              value71.CanCollide = false
              value71.CastShadow = false
            end
          end

          task.wait(0.5)
        end
      end)
    end
  end,
})

tab13:AddSection({ "حماية أخرى" })

tab13:AddToggle({
  Name = "حماية من الصوت",
  Default = false,
  Callback = function(value72)
    if value72 then
      pcall(function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/BRENOPOOF/antaudiosdefdps/refs/heads/main/Main.txt"))()
      end)
    end
  end,
})

tab13:AddToggle({
  Name = "حماية من القتل (حماية من الفلنج)",
  Default = false,
  Callback = function(value73)
    if value73 then
      pcall(function()
        local v110
        local v111 = v110
        local v112, v113
        local v114

        if v110 then
          v111 = v112 and v113 and v114
        end

        local v115, v116

        if not v111 then
          return
        else
          b[K[6]][b[K[3]][b[K[4]]("J!", 9294721667304)]]:FindFirstChild(b[K[3]][b[K[4]](
            "Ϲ~}\16l\206\196}\205ǃ\241", 22292284598412
          )]):FireServer(b[K[3]][b[K[4]](
            "\241\24\29\198\206l\14\167\250\186\145w\165", 18935359152753
          )])

          task[b[K[3]][b[K[4]]("O\252\224\242", 585840247056)]](0.3)

          b[K[6]][b[K[3]][b[K[4]]("a\203", 32774878100381)]]:FindFirstChild(b[K[3]][b[K[4]](
            "\180\28\162\18\231\209", 12228186117694
          )]):InvokeServer(b[K[3]][b[K[4]](
            "\26\r\250<<3\179\248)\135\"\254", 7237924752682
          )], b[K[3]][b[K[4]](
            ";\208\241\191\183", 18388361273714
          )])

          local v117 = v110[b[K[3]][b[K[4]]("\169\220l\141\t\186", 14108417808809)]]

          local findFirstChildOfClass = b[K[5]][b[K[3]][b[K[4]]("z\179ܭ\252\187\242o", 10807525479336)]]:FindFirstChildOfClass(b[K[3]][b[K[4]](
            "\173\245\204v", 23921986694019
          )])

          if findFirstChildOfClass then
            findFirstChildOfClass[b[K[3]][b[K[4]]("\178^\134\169mf", 22698633455945)]] = v115
          end

          workspace[b[K[3]][b[K[4]](
            "!\135\197%\15\192\216*\157\"U\223cr\207\223̞\252\187\169W\231a", 15598599363679
          )]] = -math[b[K[3]][b[K[4]](
            ";\236i\144", 9465382834487
          )]]

          local instance9 = Instance[b[K[3]][b[K[4]]("#\183v", 24741166574849)]](b[K[3]][b[K[4]](
            "E\184E\172N\16\176\135v7U$", 11712597628238
          )], v110)

          instance9[b[K[3]][b[K[4]]("A\224\21Y", 7547891928506)]] = b[K[3]][b[K[4]](
            "뽋ȔoA\242Z\0", 26712271712406
          )]

          instance9[b[K[3]][b[K[4]]("Hx\27m$\186\209/", 9081497129092)]] = Vector3[b[K[3]][b[K[4]](
            "|\160\177", 24051121875903
          )]](
            900000000, 900000000, 900000000
          )

          instance9[b[K[3]][b[K[4]]("%\243C\4٣e\2", 569194332425)]] = Vector3[b[K[3]][b[K[4]](
            "\245f\159", 29735117796886
          )]](math[b[K[3]][b[K[4]](
            "\17\16\133\148", 29991551579789
          )]], math[b[K[3]][b[K[4]](
            "-\142,\3", 21137456424562
          )]], math[b[K[3]][b[K[4]](
            "\148\237\239\20", 11310985548947
          )]])

          v114:SetStateEnabled(
            Enum[b[K[3]][b[K[4]]("w\30\8\144ʡ1\28\175a!{iR$d\231", 23501758769855)]][b[K[3]][b[K[4]]("\15\204;\20\233\227", 18536189321655)]],
            false
          )

          v114[b[K[3]][b[K[4]]("\244\221i\144\5\178\133d`D\146\18q", 29836350961221)]] = false

          workspace[b[K[3]][b[K[4]]("\162\12\234\16\175A\247⛘\30\176\7", 8803492368387)]][b[K[3]][b[K[4]]("$\176\223\244H2;\25\189\2410R\169", 9015217295462)]] = v112
          local total12 = 0
          local v118 = tick()

          while tick() - v118 < 3 and v116 and v116[b[K[3]][b[K[4]]("/\253\130\142{\1899\tr", 2576750658735)]] and v116[b[K[3]][b[K[4]]("\155\2\151@\250\0019\149v", 18098214035691)]]:FindFirstChildOfClass(b[K[3]][b[K[4]](
            "\251\1867 \2445?\2", 31307501910258
          )]) do
            v116[b[K[3]][b[K[4]]("\152ܟ\16\192kEI|", 21512109827873)]]:FindFirstChildOfClass(b[K[3]][b[K[4]](
              "W()\133ǅ\133\203", 18684054282748
            )])

            local findFirstChild31 = v116[b[K[3]][b[K[4]]("\132&\206SN\242\160\20\182", 28898007905424)]]:FindFirstChild(b[K[3]][b[K[4]](
              "\150\173u)\4\16\15m\161\226H$s+\248\25", 33740295945567
            )])

            if not findFirstChild31 then
              break
            end

            total12 = total12 + 30

            v110[b[K[3]][b[K[4]]("9\31\183X\229\221", 25921979035430)]] = CFrame[b[K[3]][b[K[4]](
              "\146\200\127", 12101997090307
            )]](findFirstChild31[b[K[3]][b[K[4]](
              "\171H\r\186=~A\16", 12664341665545
            )]] + Vector3[b[K[3]][b[K[4]](
              "\15\159\130", 1545132409551
            )]](
              0, 1, 0
            )) * CFrame[b[K[3]][b[K[4]](
              "\184~a,;+", 839611679110
            )]](math[b[K[3]][b[K[4]](
              "\202M\162", 178603016275
            )]](total12), 0, 0)

            v110[b[K[3]][b[K[4]]("\230K\130$\154\180l\234", 17143731773231)]] = Vector3[b[K[3]][b[K[4]](
              "\201\223=", 10304994513598
            )]](
              900000000, 900000000, 900000000
            )

            v110[b[K[3]][b[K[4]]("\15\244\\\207\196C\2443\154E\165", 24919769591124)]] = Vector3[b[K[3]][b[K[4]](
              "\23\184\196", 28856329401469
            )]](
              900000000, 900000000, 900000000
            )

            task[b[K[3]][b[K[4]]("\239j\171\236", 17852886458489)]]()
          end

          instance9:Destroy()

          v114:SetStateEnabled(Enum[b[K[3]][b[K[4]](
            "\19\186\163\163\190\191\7\215U\195\\=\131\131\214\227'", 16447669198315
          )]][b[K[3]][b[K[4]]("\184\162\194\194'h", 2753454441730)]], true)

          v114[b[K[3]][b[K[4]]("ն+\8\220~M@?,\246\202I", 6719636229177)]] = false

          v110[b[K[3]][b[K[4]]("?X\243T\1840", 17016863530740)]] = v117
          workspace[b[K[3]][b[K[4]]("-\6\141\133\186\234]\160\138\213a\242\171", 32488572238616)]][b[K[3]][b[K[4]]("j\184\130\2088\177QR\189\241\11\210x", 1526815703750)]] = v114

          for key14, value74 in pairs(v115:GetDescendants()) do
            if value74:IsA(b[K[3]][b[K[4]]("Ձط\138\141\3f", 2969947866470)]) then
              value74[b[K[3]][b[K[4]]("\135\163g\136\2095\252\195", 8615185682347)]] = Vector3[b[K[3]][b[K[4]](
                "C\175DV", 25028574489990
              )]]

              value74[b[K[3]][b[K[4]]("rR\17k:\30\212t6\196\204", 21506137188126)]] = Vector3[b[K[3]][b[K[4]](
                "ӵ\142\238", 3267164538353
              )]]
            end
          end

          v114:UnequipTools()

          b[K[6]][b[K[3]][b[K[4]]("\163Z", 33832066858378)]]:FindFirstChild(b[K[3]][b[K[4]](
            "\200\220s\146*\"", 30521354499972
          )]):InvokeServer(b[K[3]][b[K[4]](
            "=\183f\7d;©\127*\166\226", 5843915213473
          )], b[K[3]][b[K[4]](
            "\231{\244\179\137", 16745908788853
          )])

          return
        end
      end)

      ah1tWxcl:Notify({
        Title = "حماية من القتل",
        Text = "تم التفعيل!",
        Duration = 3,
      })
    end
  end,
})

tab13:AddToggle({
  Name = "منع الجلوس",
  Default = false,
  Callback = function(value75)
    local function f15(p19)
      if value75 then
        p19:SetStateEnabled(Enum.HumanoidStateType.Seated, false)

        p19.StateChanged:Connect(function(p20, p21)
          if p21 == Enum.HumanoidStateType.Seated then
            p19:ChangeState(Enum.HumanoidStateType.GettingUp)
          end
        end)
      end
    end

    local function f16()
      local function f17(p22)
        f15(p22:WaitForChild("Humanoid"))
      end

      localPlayer2.CharacterAdded:Connect(f17)

      if localPlayer2.Character then
        f17(localPlayer2.Character)
      end
    end

    local function f18()
      local character24 = localPlayer2.Character

      if character24 then
        local humanoid26 = character24:FindFirstChildOfClass("Humanoid")

        if humanoid26 then
          humanoid26:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
        end
      end
    end

    if value75 then
      f16()

      runService.Heartbeat:Connect(function()
        local character25 = localPlayer2.Character

        if character25 then
          local humanoid27 = character25:FindFirstChildOfClass("Humanoid")

          if humanoid27 then
            humanoid27:SetStateEnabled(Enum.HumanoidStateType.Seated, false)
          end
        end
      end)
    else
      f18()
    end
  end,
})

tab13:AddToggle({
  Name = "منع AFK",
  Default = false,
  Callback = function(value76)
    if value76 then
      disableAFK()
    end
  end,
})

tab13:AddToggle({
  Name = "منع الفويد",
  Default = false,
  Callback = function(value77)
    if value77 then
      _G.AntiVoidLoop = runService.Heartbeat:Connect(function()
        local character26 = localPlayer2.Character

        if character26 and character26:FindFirstChild("HumanoidRootPart")
          and character26.HumanoidRootPart.Position.Y < -5 then
          character26.HumanoidRootPart.CFrame = CFrame.new(0, 10, 0)
        end
      end)
    elseif _G.AntiVoidLoop then
      _G.AntiVoidLoop:Disconnect()
      _G.AntiVoidLoop = nil
    end
  end,
})

players.LocalPlayer:WaitForChild("PlayerGui")
players.LocalPlayer:WaitForChild("PlayerGui")

local playerGui = players.LocalPlayer:WaitForChild("PlayerGui")
local v119 = false

local function f19()
  local taxHubKey = playerGui:FindFirstChild("TAXHubKey")

  if taxHubKey then
    taxHubKey:Destroy()
  end

  local taxHubKey2 = Instance.new("ScreenGui")
  taxHubKey2.Name = "TAXHubKey"
  taxHubKey2.ResetOnSpawn = false
  taxHubKey2.IgnoreGuiInset = true
  taxHubKey2.Parent = playerGui

  local instance10 = Instance.new("Frame", taxHubKey2)
  instance10.Size = UDim2.new(1, 0, 1, 0)
  instance10.BackgroundColor3 = Color3.new(0, 0, 0)
  instance10.BackgroundTransparency = 0.45
  instance10.BorderSizePixel = 0

  local instance11 = Instance.new("Frame", instance10)
  instance11.Size = UDim2.new(0, 340, 0, 190)
  instance11.Position = UDim2.new(0.5, -170, 0.5, -95)
  instance11.BackgroundColor3 = Color3.fromRGB(15, 15, 30)
  instance11.BorderSizePixel = 0

  Instance.new("UICorner", instance11).CornerRadius = UDim.new(0, 12)

  local instance12 = Instance.new("UIStroke", instance11)
  instance12.Color = Color3.fromRGB(90, 90, 255)
  instance12.Thickness = 2

  local instance13 = Instance.new("TextButton", instance11)
  instance13.Size = UDim2.new(0, 28, 0, 28)
  instance13.Position = UDim2.new(1, -34, 0, 8)
  instance13.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
  instance13.Text = "X"
  instance13.Font = Enum.Font.GothamBold
  instance13.TextSize = 14
  instance13.TextColor3 = Color3.new(1, 1, 1)

  Instance.new("UICorner", instance13).CornerRadius = UDim.new(0, 6)
  instance13.MouseButton1Click:Connect(function() taxHubKey2:Destroy() end)

  local instance14 = Instance.new("TextLabel", instance11)
  instance14.Size = UDim2.new(1, -50, 0, 35)
  instance14.Position = UDim2.new(0, 10, 0, 12)
  instance14.BackgroundTransparency = 1
  instance14.Text = "للحصول على مفتاح سوي فولو وشوف فيديو متبت تك توك:tometo.111"
  instance14.Font = Enum.Font.GothamBold
  instance14.TextSize = 22
  instance14.TextColor3 = Color3.fromRGB(160, 160, 255)
  instance14.TextXAlignment = Enum.TextXAlignment.Left

  local instance15 = Instance.new("TextLabel", instance11)
  instance15.Size = UDim2.new(1, -20, 0, 20)
  instance15.Position = UDim2.new(0, 10, 0, 48)
  instance15.BackgroundTransparency = 1
  instance15.Text = "سكربت الوحوش🎃"
  instance15.Font = Enum.Font.Gotham
  instance15.TextSize = 14
  instance15.TextColor3 = Color3.fromRGB(180, 180, 220)

  local instance16 = Instance.new("TextBox", instance11)
  instance16.Size = UDim2.new(1, -40, 0, 38)
  instance16.Position = UDim2.new(0, 20, 0, 80)
  instance16.BackgroundColor3 = Color3.fromRGB(30, 30, 55)
  instance16.BorderSizePixel = 0
  instance16.Font = Enum.Font.Gotham
  instance16.TextSize = 15
  instance16.TextColor3 = Color3.new(1, 1, 1)
  instance16.PlaceholderText = "Key..."
  instance16.PlaceholderColor3 = Color3.fromRGB(130, 130, 170)
  instance16.Text = ""
  instance16.ClearTextOnFocus = false

  Instance.new("UICorner", instance16).CornerRadius = UDim.new(0, 8)

  local instance17 = Instance.new("TextLabel", instance11)
  instance17.Size = UDim2.new(1, -20, 0, 18)
  instance17.Position = UDim2.new(0, 10, 0, 125)
  instance17.BackgroundTransparency = 1
  instance17.Text = ""
  instance17.Font = Enum.Font.Gotham
  instance17.TextSize = 13
  instance17.TextColor3 = Color3.fromRGB(255, 80, 80)

  local instance18 = Instance.new("TextButton", instance11)
  instance18.Size = UDim2.new(0, 130, 0, 32)
  instance18.Position = UDim2.new(0.5, -65, 1, -42)
  instance18.BackgroundColor3 = Color3.fromRGB(70, 70, 190)
  instance18.BorderSizePixel = 0
  instance18.Text = "Submit"
  instance18.Font = Enum.Font.GothamBold
  instance18.TextSize = 14
  instance18.TextColor3 = Color3.new(1, 1, 1)

  Instance.new("UICorner", instance18).CornerRadius = UDim.new(0, 8)

  local function f20()
    if instance16.Text == "TOMETOXPOTETO BEST SCRIPTER" then
      instance17.Text = "Key accepted!"
      instance17.TextColor3 = Color3.fromRGB(80, 220, 120)

      instance18.Text = "Loading..."
      instance18.BackgroundColor3 = Color3.fromRGB(40, 140, 70)

      task.wait(0.5)
      taxHubKey2:Destroy()
      v119 = true
    else
      instance17.Text = "Wrong key!"
      instance17.TextColor3 = Color3.fromRGB(255, 80, 80)
      instance16.Text = ""
    end
  end

  instance18.MouseButton1Click:Connect(f20)

  instance16.FocusLost:Connect(function(p23)
    if p23 then
      f20()
    end
  end)
end

-- تم تخطي نافذة المفتاح والانتظار؛ ستظهر الواجهة الأساسية مباشرة.

local function f21(p24)
  local v120, v121 = pcall(function() return game:HttpGet(p24) end)

  if v120 and v121 then
    local v122, v123 = loadstring(v121)

    if v122 then
      local v124, v125 = pcall(v122)

      if v124 then
        print("[ZX4] Script loaded successfully")
      else
        warn("[ZX4] Runtime error:", v125)
      end
    else
      warn("[ZX4] Compile error:", v123)
    end
  else
    warn("[ZX4] Failed to fetch script")
  end
end

local function f22()
  local taxhub = playerGui:FindFirstChild("TAXHUB")

  if taxhub then
    taxhub:Destroy()
  end

  local taxhub2 = Instance.new("ScreenGui")
  taxhub2.Name = "TAXHUB"
  taxhub2.ResetOnSpawn = false
  taxhub2.Parent = playerGui

  local mainFrame = Instance.new("Frame", taxhub2)
  mainFrame.Name = "MainFrame"
  mainFrame.Size = UDim2.new(0, 480, 0, 340)
  mainFrame.Position = UDim2.new(0.5, -240, 0.5, -170)
  mainFrame.BackgroundColor3 = Color3.fromRGB(18, 18, 32)
  mainFrame.BorderSizePixel = 0
  mainFrame.Active = true
  mainFrame.Draggable = true
  mainFrame.Visible = true

  Instance.new("UICorner", mainFrame).CornerRadius = UDim.new(0, 12)

  local instance19 = Instance.new("UIStroke", mainFrame)
  instance19.Color = Color3.fromRGB(90, 90, 255)
  instance19.Thickness = 2

  local instance20 = Instance.new("Frame", mainFrame)
  instance20.Size = UDim2.new(1, 0, 0, 36)
  instance20.BackgroundColor3 = Color3.fromRGB(25, 25, 50)
  instance20.BorderSizePixel = 0

  Instance.new("UICorner", instance20).CornerRadius = UDim.new(0, 12)

  local instance21 = Instance.new("TextLabel", instance20)
  instance21.Size = UDim2.new(1, -50, 1, 0)
  instance21.Position = UDim2.new(0, 12, 0, 0)
  instance21.BackgroundTransparency = 1
  instance21.Text = "ZX4"
  instance21.Font = Enum.Font.GothamBold
  instance21.TextSize = 18
  instance21.TextColor3 = Color3.fromRGB(170, 170, 255)
  instance21.TextXAlignment = Enum.TextXAlignment.Left

  local instance22 = Instance.new("TextButton", instance20)
  instance22.Size = UDim2.new(0, 30, 0, 30)
  instance22.Position = UDim2.new(1, -34, 0, 3)
  instance22.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
  instance22.Text = "X"
  instance22.Font = Enum.Font.GothamBold
  instance22.TextSize = 14
  instance22.TextColor3 = Color3.new(1, 1, 1)

  Instance.new("UICorner", instance22).CornerRadius = UDim.new(0, 6)
  instance22.MouseButton1Click:Connect(function() mainFrame.Visible = false end)

  local toggleIcon = Instance.new("TextButton", taxhub2)
  toggleIcon.Name = "ToggleIcon"
  toggleIcon.Size = UDim2.new(0, 50, 0, 50)
  toggleIcon.Position = UDim2.new(0, 15, 0.5, -25)
  toggleIcon.BackgroundColor3 = Color3.fromRGB(50, 50, 140)
  toggleIcon.Text = "ZX4"
  toggleIcon.Font = Enum.Font.GothamBold
  toggleIcon.TextSize = 14
  toggleIcon.TextColor3 = Color3.new(1, 1, 1)
  toggleIcon.Active = true
  toggleIcon.Draggable = true

  Instance.new("UICorner", toggleIcon).CornerRadius = UDim.new(1, 0)

  local instance23 = Instance.new("UIStroke", toggleIcon)
  instance23.Color = Color3.fromRGB(120, 120, 255)
  instance23.Thickness = 2

  toggleIcon.MouseButton1Click:Connect(function() mainFrame.Visible = not mainFrame.Visible end)

  local instance24 = Instance.new("Frame", mainFrame)
  instance24.Size = UDim2.new(0, 130, 1, -46)
  instance24.Position = UDim2.new(0, 8, 0, 42)
  instance24.BackgroundColor3 = Color3.fromRGB(25, 25, 48)
  instance24.BorderSizePixel = 0

  Instance.new("UICorner", instance24).CornerRadius = UDim.new(0, 8)

  local instance25 = Instance.new("Frame", mainFrame)
  instance25.Size = UDim2.new(1, -155, 1, -46)
  instance25.Position = UDim2.new(0, 145, 0, 42)
  instance25.BackgroundColor3 = Color3.fromRGB(25, 25, 48)
  instance25.BorderSizePixel = 0

  Instance.new("UICorner", instance25).CornerRadius = UDim.new(0, 8)
  local v126 = {}

  local function f23(p25, p26)
    local instance26 = Instance.new("TextButton", instance24)
    instance26.Size = UDim2.new(1, -12, 0, 34)
    instance26.Position = UDim2.new(0, 6, 0, 8 + (p26 - 1) * 40)
    instance26.BackgroundColor3 = Color3.fromRGB(45, 45, 100)
    instance26.Text = p25
    instance26.Font = Enum.Font.GothamBold
    instance26.TextSize = 13
    instance26.TextColor3 = Color3.new(1, 1, 1)

    Instance.new("UICorner", instance26).CornerRadius = UDim.new(0, 6)

    local instance27 = Instance.new("ScrollingFrame", instance25)
    instance27.Size = UDim2.new(1, -10, 1, -10)
    instance27.Position = UDim2.new(0, 5, 0, 5)
    instance27.BackgroundTransparency = 1
    instance27.BorderSizePixel = 0
    instance27.ScrollBarThickness = 5
    instance27.Visible = p26 == 1
    instance27.CanvasSize = UDim2.new(0, 0, 0, 0)

    v126[p25] = instance27

    instance26.MouseButton1Click:Connect(function()
      for key15, value78 in pairs(v126) do
        value78.Visible = false
      end

      instance27.Visible = true
    end)

    return instance27
  end

  local function f24(p27, text, p28, p29)
    local instance28 = Instance.new("TextButton", p27)
    instance28.Size = UDim2.new(1, -10, 0, 32)
    instance28.Position = UDim2.new(0, 5, 0, (p29 - 1) * 38)
    instance28.BackgroundColor3 = Color3.fromRGB(50, 50, 120)
    instance28.Text = text
    instance28.Font = Enum.Font.Gotham
    instance28.TextSize = 13
    instance28.TextColor3 = Color3.new(1, 1, 1)

    Instance.new("UICorner", instance28).CornerRadius = UDim.new(0, 6)

    instance28.MouseButton1Click:Connect(function()
      instance28.Text = "Loading..."
      instance28.BackgroundColor3 = Color3.fromRGB(40, 120, 70)

      task.spawn(function()
        f21(p28)
        task.wait(0.8)

        instance28.Text = text
        instance28.BackgroundColor3 = Color3.fromRGB(50, 50, 120)
      end)
    end)

    p27.CanvasSize = UDim2.new(0, 0, 0, p29 * 38)
  end

  local v127 = f23("سكربت وحوش", 1)

  for index24, value79 in ipairs({
    { "Wing Prop2", "https://pastefy.app/RM1MkrT4/raw" },
    { "Wing Prop", "https://pastefy.app/IJHHtWR6/raw" },
    { "Shark Prop", "https://pastefy.app/thWRWou1/raw" },
    { "B2 Spirit Prop", "https://pastefy.app/b0JRIsKj/raw" },
    { "Avarice Scythe", "https://pastefy.app/oneTZn9W/raw" },
    { "Gojo Controller", "https://pastefy.app/3MShESQ2/raw" },
    { "Wither Prop", "https://pastefy.app/q4Js0TjY/raw" },
    { "Wither Storm", "https://pastefy.app/5NOFcoUP/raw" },
    { "Wither Prop2", "https://pastefy.app/6jvLhYaS/raw" },
    { "B2 Spirit 2", "https://pastefy.app/we9aonad/raw" },
    { "Wither 3", "https://pastefy.app/0eGHRHNp/raw" },
    { "Wither Storm 2", "https://pastefy.app/r4nWQYzg/raw" },
    { "Verity Prop", "https://pastefy.app/x1BOck3z/raw" },
    {
      "Godzilla Prop",
      "https://raw.githubusercontent.com/Johan319/Fe-Godzilla-Obfuscator/refs/heads/main/godzilla",
    },
    { "Raiden", "https://encrypt-x.pages.dev/Scripts?Id=raidenmaru" },
    { "Nothing Panel", "https://rawscripts.net/raw/Brookhaven-RP-Nothing-Panel-223707" },
    { "Wing Prop 3", "https://pastefy.app/6ZVZWkbb/raw" },
    { "Ender Dragon", "https://pastefy.app/knN2ER4f/raw" },
    { "Radar Terror", "https://pastefy.app/lXwhhrxw/raw" },
    { "B2 Spirit 3", "https://pastefy.app/J35BTsjO/raw" },
    { "Rodan Prop", "https://pastefy.app/MeSs5ehk/raw" },
    {
      "Dual Spider Engine",
      "https://rawscripts.net/raw/Brookhaven-RP-Engine-spider-props-use-sit-props-243775",
    },
    { "Spear Prop", "https://pastefy.app/pDY43Jvl/raw" },
    { "Curse Engine", "https://pastefy.app/LCb15eUP/raw" },
    { "Sukuna", "https://pastefy.app/XvOVpQB0/raw" },
    {
      "SCMD Prop",
      "https://rawscripts.net/raw/Brookhaven-RP-Wings-cmback-use-prop-Brookhaven-key-xiandi-211092",
    },
    { "Avarice Prop", "https://rawscripts.net/raw/Brookhaven-RP-AVARICE-WINGS-BY-NIZAM-217994" },
    {
      "Eryx",
      "https://rawscripts.net/raw/Universal-Script-ErYx-Prop-Animations-by-vansh-238691",
    },
    {
      "TXR Prop",
      "https://rawscripts.net/raw/Universal-Script-TXR-ASHU-ROBOT-POWERFULL-TROLL-SCRIPT-241380",
    },
    { "Reptile", "https://pastefy.app/vtA0dM2D/raw" },
    { "Wings Prop V4", "https://rawscripts.net/raw/Universal-Script-Wings-By-yanzz-227428" },
    { "Immortal Demon", "https://pastefy.app/50yM3llG/raw" },
    { "Leviathan", "https://pastefy.app/tPvt3Uv8/raw" },
    { "Hand Prop", "https://pastefy.app/8oXtJqyl/raw" },
    { "Soul Revenger", "https://pastefy.app/DyTYj5Yu/raw" },
    { "Siren Head", "https://api.rubis.app/v2/scrap/sOHDXpo9eskJoAu4/raw" },
    { "Susano", "https://pastefy.app/90HgaYmZ/raw" },
    { "Susano 2", "https://pastefy.app/QSpPmcOu/raw" },
    { "Plane Prop", "https://pastefy.app/1cxYPFnt/raw" },
    { "Wither Storm 3", "https://pastefy.app/l4ELsID8/raw" },
    { "All Seeing Hand", "https://pastefy.app/cYwNpzjP/raw" },
  }) do
    f24(v127, value79[1], value79[2], index24)
  end

  local v128 = f23("ترول", 2)

  for index25, value80 in ipairs({
    { "Mickey Chat", "https://rawscripts.net/raw/Brookhaven-RP-Mickey-Chat-85762" },
    { "Slayer Hub", "https://rawscripts.net/raw/Brookhaven-RP-Slayer-Hub-246319" },
    { "Kill Player", "https://pastefy.app/IEtQc2AG/raw" },
    { "Quantum", "https://pastefy.app/5DHZpKqu/raw" },
    { "Report Script", "https://pastefy.app/CQJxqTMV/raw" },
  }) do
    f24(v128, value80[1], value80[2], index25)
  end

  local v129 = f23("إضافي", 3)

  for index26, value81 in ipairs({
    { "Prop Gui", "https://pastebin.com/raw/BnuJki8Z" },
    { "Rc7", "https://raw.githubusercontent.com/mowl3767/rc7old/refs/heads/main/67" },
    { "Prop Panel", "https://pastefy.app/xZEAQvWp/raw" },
  }) do
    f24(v129, value81[1], value81[2], index26)
  end
end

f22()

print("[ZX4] Loaded successfully")
players.LocalPlayer:WaitForChild("PlayerGui")
local tab14 = window:MakeTab({ "ادمن", "rbxassetid://7743878338" })
local v130 = false
local v131 = ""
tab14:AddSection({ "🔒 الأدمن مقفول" })
local v132 = ""

local function showZX4AdminMessage(message, success)
  pcall(function()
    local playerGui = players.LocalPlayer:WaitForChild("PlayerGui")
    local old = playerGui:FindFirstChild("ZX4AdminMessage")
    if old then old:Destroy() end
    local gui = Instance.new("ScreenGui")
    gui.Name = "ZX4AdminMessage"
    gui.ResetOnSpawn = false
    gui.DisplayOrder = 9999
    gui.Parent = playerGui
    local frame = Instance.new("Frame")
    frame.AnchorPoint = Vector2.new(0.5, 0)
    frame.Position = UDim2.new(0.5, 0, 0.12, 0)
    frame.Size = UDim2.new(0, 300, 0, 58)
    frame.BackgroundColor3 = success and Color3.fromRGB(25, 125, 75) or Color3.fromRGB(145, 45, 45)
    frame.BorderSizePixel = 0
    frame.Parent = gui
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 10)
    corner.Parent = frame
    local label = Instance.new("TextLabel")
    label.BackgroundTransparency = 1
    label.Size = UDim2.new(1, -16, 1, -8)
    label.Position = UDim2.new(0, 8, 0, 4)
    label.Font = Enum.Font.GothamBold
    label.Text = message
    label.TextColor3 = Color3.new(1, 1, 1)
    label.TextSize = 16
    label.TextWrapped = true
    label.Parent = frame
    task.delay(4, function()
      if gui and gui.Parent then gui:Destroy() end
    end)
  end)
end

tab14:AddTextBox({
  Name = "كود الأدمن",
  PlaceholderText = "أدخل الكود هنا...",
  Callback = function(value82)
    v132 = tostring(value82 or "")
  end,
})

tab14:AddButton({
  Name = "فتح الأدمن",
  Callback = function()
    if tostring(v132):match("^%s*(.-)%s*$") == "20162016" then
      v130 = true
      showZX4AdminMessage("الكود صحيح! تم التحقق بنجاح", true)
      print("[ZX4] Admin code accepted")
    else
      v130 = false
      showZX4AdminMessage("الكود خطأ", false)
      print("[ZX4] Admin code rejected")
    end
  end,
})

tab14:AddSection({ "تحكم باللاعبين (يظهر بعد فتح الأدمن)" })

tab14:AddDropdown({
  Name = "اختر لاعب",
  Options = getPlayersList(),
  Default = "",
  Callback = function(value83) v131 = value83 end,
})

tab14:AddButton({
  Name = "تحديث قائمة اللاعبين",
  Callback = function()
    ah1tWxcl:Notify({ Title = "ادمن", Text = "تم التحديث", Duration = 2 })
  end,
})

tab14:AddButton({
  Name = "💀 قتل اللاعب",
  Callback = function()
    if not v130 then
      ah1tWxcl:Notify({
        Title = "ادمن",
        Text = "الأدمن مقفول! أدخل الكود أولاً",
        Duration = 3,
      })

      return
    else
      local findFirstChild32 = players:FindFirstChild(v131)

      if findFirstChild32 and findFirstChild32.Character then
        local humanoid28 = findFirstChild32.Character:FindFirstChildOfClass("Humanoid")

        if humanoid28 then
          humanoid28.Health = 0
          ah1tWxcl:Notify({ Title = "ادمن", Text = "تم قتل " .. v131, Duration = 3 })
        end
      else
        ah1tWxcl:Notify({ Title = "ادمن", Text = "اختر لاعب صحيح", Duration = 3 })
      end

      return
    end
  end,
})

local connect

tab14:AddToggle({
  Name = "🕊️ طيران اللاعب",
  Default = false,
  Callback = function(value84)
    local humanoidRootPart33

    if not v130 then
      ah1tWxcl:Notify({ Title = "ادمن", Text = "الأدمن مقفول!", Duration = 3 })
      return
    else
      local findFirstChild33 = players:FindFirstChild(v131)

      if not findFirstChild33 or not findFirstChild33.Character then
        return
      end

      humanoidRootPart33 = findFirstChild33.Character:FindFirstChild("HumanoidRootPart")

      if not humanoidRootPart33 then
        return
      end

      if value84 then
        if connect then
          connect:Disconnect()
        end

        connect = runService.Heartbeat:Connect(function()
          if humanoidRootPart33 and humanoidRootPart33.Parent then
            humanoidRootPart33.Velocity = Vector3.new(0, 50, 0)
          end
        end)

        ah1tWxcl:Notify({
          Title = "ادمن",
          Text = "تم تفعيل الطيران",
          Duration = 2,
        })
      else
        if connect then
          connect:Disconnect()
          connect = nil
        end

        ah1tWxcl:Notify({
          Title = "ادمن",
          Text = "تم إيقاف الطيران",
          Duration = 2,
        })
      end

      return
    end
  end,
})

tab14:AddButton({
  Name = "🐢 تبطيء اللاعب",
  Callback = function()
    if not v130 then
      ah1tWxcl:Notify({ Title = "ادمن", Text = "الأدمن مقفول!", Duration = 3 })
      return
    else
      local findFirstChild34 = players:FindFirstChild(v131)

      if findFirstChild34 and findFirstChild34.Character then
        local humanoid29 = findFirstChild34.Character:FindFirstChildOfClass("Humanoid")

        if humanoid29 then
          humanoid29.WalkSpeed = 4
          ah1tWxcl:Notify({ Title = "ادمن", Text = "تم تبطيء " .. v131, Duration = 3 })
        end
      end

      return
    end
  end,
})

tab14:AddButton({
  Name = "❄️ تجميد / فك التجميد",
  Callback = function()
    if not v130 then
      ah1tWxcl:Notify({ Title = "ادمن", Text = "الأدمن مقفول!", Duration = 3 })
      return
    else
      local findFirstChild35 = players:FindFirstChild(v131)

      if findFirstChild35 and findFirstChild35.Character then
        local humanoidRootPart34 = findFirstChild35.Character:FindFirstChild("HumanoidRootPart")

        if humanoidRootPart34 then
          humanoidRootPart34.Anchored = not humanoidRootPart34.Anchored

          ah1tWxcl:Notify({
            Title = "ادمن",
            Text = humanoidRootPart34.Anchored and "تم تجميد اللاعب"
              or "تم فك التجميد",
            Duration = 3,
          })
        end
      end

      return
    end
  end,
})

tab14:AddButton({
  Name = "🪑 إجلاس على الأرض",
  Callback = function()
    if not v130 then
      ah1tWxcl:Notify({ Title = "ادمن", Text = "الأدمن مقفول!", Duration = 3 })
      return
    else
      local findFirstChild36 = players:FindFirstChild(v131)

      if findFirstChild36 and findFirstChild36.Character then
        local humanoid30 = findFirstChild36.Character:FindFirstChildOfClass("Humanoid")

        if humanoid30 then
          humanoid30.Sit = true
          humanoid30.WalkSpeed = 0
          humanoid30.JumpPower = 0

          ah1tWxcl:Notify({ Title = "ادمن", Text = "تم إجلاس " .. v131, Duration = 3 })
        end
      end

      return
    end
  end,
})

tab14:AddButton({
  Name = "🚫 طرد من السكربت",
  Callback = function()
    if not v130 then
      ah1tWxcl:Notify({ Title = "ادمن", Text = "الأدمن مقفول!", Duration = 3 })
      return
    end

    local findFirstChild37 = players:FindFirstChild(v131)

    if findFirstChild37 then
      pcall(function()
        local playerGui2 = findFirstChild37:FindFirstChild("PlayerGui")

        if playerGui2 then
          for key16, value85 in pairs(playerGui2:GetChildren()) do
            if value85:IsA("ScreenGui") then
              local v133 = string.lower(value85.Name)

              if v133:find("tax") or v133:find("hub") or v133:find("prop") then
                value85:Destroy()
              end
            end
          end
        end
      end)

      if findFirstChild37.Character then
        local humanoid31 = findFirstChild37.Character:FindFirstChildOfClass("Humanoid")

        if humanoid31 then
          humanoid31.WalkSpeed = 16
          humanoid31.JumpPower = 50
          humanoid31.Sit = false
        end

        local humanoidRootPart35 = findFirstChild37.Character:FindFirstChild("HumanoidRootPart")

        if humanoidRootPart35 then
          humanoidRootPart35.Anchored = false
        end
      end

      if connect then
        connect:Disconnect()
        connect = nil
      end

      ah1tWxcl:Notify({
        Title = "ادمن",
        Text = "تم طرد " .. v131 .. " من السكربت",
        Duration = 3,
      })
    end
  end,
})
