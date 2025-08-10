-- ⚡ FPS Unlocker + Ultra Optimización + Animación Naruto Mejorada
-- Para móviles, canaimas y PCs de bajos recursos

-- FPS inicial
local fpsInicial = 240
if setfpscap then
    setfpscap(fpsInicial)
else
    warn("⚠ Tu executor NO soporta setfpscap(), no se podrá desbloquear FPS reales")
end

local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()

-- GUI principal
local ScreenGui = Instance.new("ScreenGui", LocalPlayer:WaitForChild("PlayerGui"))
ScreenGui.ResetOnSpawn = false

-- Contador FPS RGB abajo derecha
local FpsLabel = Instance.new("TextLabel", ScreenGui)
FpsLabel.Size = UDim2.new(0, 250, 0, 60)
FpsLabel.Position = UDim2.new(1, -260, 1, -70)
FpsLabel.BackgroundTransparency = 1
FpsLabel.TextSize = 40
FpsLabel.Font = Enum.Font.SourceSansBold
FpsLabel.Text = "FPS: 0"

-- Panel para cambiar FPS
local Frame = Instance.new("Frame", ScreenGui)
Frame.Size = UDim2.new(0, 250, 0, 80)
Frame.Position = UDim2.new(0, 10, 0, 10)
Frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Frame.BorderSizePixel = 0

local CloseButton = Instance.new("TextButton", Frame)
CloseButton.Size = UDim2.new(0, 30, 0, 30)
CloseButton.Position = UDim2.new(1, -35, 0, 5)
CloseButton.Text = "X"
CloseButton.TextColor3 = Color3.fromRGB(255, 0, 0)
CloseButton.BackgroundColor3 = Color3.fromRGB(50, 0, 0)
CloseButton.BorderSizePixel = 0
CloseButton.MouseButton1Click:Connect(function()
    Frame.Visible = false
end)

local TextBox = Instance.new("TextBox", Frame)
TextBox.Size = UDim2.new(0, 150, 0, 30)
TextBox.Position = UDim2.new(0, 10, 0, 40)
TextBox.PlaceholderText = "Escribe FPS"
TextBox.Text = ""
TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
TextBox.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
TextBox.BorderSizePixel = 0
TextBox.ClearTextOnFocus = false

local ApplyButton = Instance.new("TextButton", Frame)
ApplyButton.Size = UDim2.new(0, 60, 0, 30)
ApplyButton.Position = UDim2.new(0, 170, 0, 40)
ApplyButton.Text = "Aplicar"
ApplyButton.TextColor3 = Color3.fromRGB(255, 255, 255)
ApplyButton.BackgroundColor3 = Color3.fromRGB(0, 120, 255)
ApplyButton.BorderSizePixel = 0
ApplyButton.MouseButton1Click:Connect(function()
    local valor = tonumber(TextBox.Text)
    if valor and setfpscap then
        setfpscap(valor)
        print("✅ FPS cambiados a", valor)
    else
        warn("⚠ Tu executor no soporta setfpscap() o valor inválido")
    end
end)

-- Contador FPS con RGB y actualización cada segundo
local hue = 0
local lastUpdate = tick()
local frameCount = 0
RunService.RenderStepped:Connect(function(deltaTime)
    hue = (hue + deltaTime * 0.3) % 1
    FpsLabel.TextColor3 = Color3.fromHSV(hue, 1, 1)

    frameCount += 1
    if tick() - lastUpdate >= 1 then
        FpsLabel.Text = "FPS: " .. tostring(frameCount)
        frameCount = 0
        lastUpdate = tick()
    end
end)

-- Ultra Optimización avanzada
pcall(function()
    -- Iluminación
    Lighting.GlobalShadows = false
    Lighting.FogEnd = 9e9
    Lighting.Brightness = 0
    Lighting.ShadowSoftness = 0
    Lighting.ExposureCompensation = -1
    Lighting.EnvironmentDiffuseScale = 0
    Lighting.EnvironmentSpecularScale = 0

    -- Terrain
    local Terrain = Workspace:FindFirstChildOfClass("Terrain")
    if Terrain then
        Terrain.WaterWaveSize = 0
        Terrain.WaterWaveSpeed = 0
        Terrain.WaterReflectance = 0
        Terrain.WaterTransparency = 1
    end

    -- Objetos en workspace
    for _, obj in pairs(Workspace:GetDescendants()) do
        if obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Fire") or obj:IsA("Smoke") then
            obj.Enabled = false
        elseif obj:IsA("Decal") or obj:IsA("Texture") then
            obj.Transparency = 1
        elseif obj:IsA("BasePart") then
            obj.Material = Enum.Material.SmoothPlastic
            obj.Reflectance = 0
            obj.CastShadow = false
            if obj.Name == "Water" or obj.Name == "WaterPart" then
                obj.Transparency = 1
            end
        elseif obj:IsA("Light") then
            obj.Enabled = false
        end
    end

    -- Ocultar modelos lejanos (LOD muy agresivo)
    for _, model in pairs(Workspace:GetChildren()) do
        if model:IsA("Model") then
            local rootPart = model:FindFirstChild("HumanoidRootPart") or model:FindFirstChildWhichIsA("BasePart")
            if rootPart and (rootPart.Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 200 then
                model.Parent = nil -- desconecta modelo para no renderizar
                wait(0.01)
                model.Parent = Workspace -- vuelve a conectar para evitar bugs visuales
            end
        end
    end

    -- Render settings
    settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
    settings().Physics.PhysicsEnvironmentalThrottle = Enum.EnviromentalPhysicsThrottle.Disabled
end)

-- Animación Naruto mejorada (solo al correr rápido, con delay y transición suave)
local humanoid = Character:WaitForChild("Humanoid")
local runAnim = Instance.new("Animation")
runAnim.AnimationId = "rbxassetid://616163682" -- Animación manos atrás
local runAnimTrack = humanoid:LoadAnimation(runAnim)
runAnimTrack.Priority = Enum.AnimationPriority.Movement
runAnimTrack:AdjustWeight(0)

local animPlaying = false
local smoothTransitionSpeed = 5 -- velocidad de transición
local runThreshold = 12 -- velocidad mínima para activar la animación (ajustable)
local activationDelay = 0.3 -- segundos para activar
local deactivationDelay = 0.3 -- segundos para desactivar

local runTimer = 0
local stopTimer = 0

RunService.Heartbeat:Connect(function(deltaTime)
    local speed = humanoid.MoveDirection.Magnitude * humanoid.WalkSpeed

    if speed >= runThreshold then
        stopTimer = 0
        runTimer = runTimer + deltaTime
        if runTimer >= activationDelay then
            if not animPlaying then
                runAnimTrack:Play()
                animPlaying = true
            end
            runAnimTrack:AdjustWeight(math.min(runAnimTrack.Weight + smoothTransitionSpeed * deltaTime, 1))
        end
    else
        runTimer = 0
        if animPlaying then
            stopTimer = stopTimer + deltaTime
            if stopTimer >= deactivationDelay then
                runAnimTrack:AdjustWeight(math.max(runAnimTrack.Weight - smoothTransitionSpeed * deltaTime, 0))
                if runAnimTrack.Weight <= 0 then
                    runAnimTrack:Stop()
                    animPlaying = false
                    stopTimer = 0
                end
            end
        end
    end
end)
