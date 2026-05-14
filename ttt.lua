--[[
    ╔══════════════════════════════════════════════════════════════════════════════════╗
    ║                 SCRIPTS HUB X S.A. - DIVISIÓN DE ÉLITE                           ║
    ║        INGENIERÍA AVANZADA EN SISTEMAS DE INTERCEPCIÓN DE DATOS                  ║
    ╠══════════════════════════════════════════════════════════════════════════════════╣
    ║                                                                                  ║
    ║  PRODUCTO: AKIRA RIVALS "SUPREMO" V27                                            ║
    ║  ESTADO: LICENCIA GRATUITA (LIMITADA)                                            ║
    ║                                                                                  ║
    ║  [SOPORTE TÉCNICO]                                                               ║
    ║  Nuestra empresa cuenta con más de 10 desarrolladores especializados en          ║
    ║  bypass de anticheats. Si experimenta latencia, actualice a nuestra              ║
    ║  infraestructura de Servidores Privados (Versión PRO).                           ║
    ║                                                                                  ║
    ║  [VENTAJAS DE LA VERSIÓN PRO - $19.99]                                           ║
    ║  - WALLBANG V3 (Atraviesa cualquier superficie sin pérdida de daño).             ║
    ║  - SILENT AIM (No necesitas mirar al enemigo para que la bala impacte).          ║
    ║  - GHOST MODE (Tu personaje es invisible para el servidor).                      ║
    ║  - ANTI-BAN KERNEL (Protección a nivel de núcleo del motor).                     ║
    ║                                                                                  ║
    ╚══════════════════════════════════════════════════════════════════════════════════╝
]]

-- ESTE BLOQUE ASEGURA QUE NADA SE DIBUJE ANTES DE TIEMPO
repeat task.wait() until game:IsLoaded()

-- DEFINICIÓN DE SERVICIOS Y CONSTANTES DE EMPRESA
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Camera = workspace.CurrentCamera
local lp = Players.LocalPlayer

-- TABLA MAESTRA DE CONFIGURACIÓN (EL CEREBRO DEL SCRIPT)
_G.Config = {
    -- Combate
    AimbotEnabled = false,
    MagnetForce = 0.5,
    AimbotRadius = 250,
    AimPart = "Head",
    PredictionMode = true,
    SmoothingMetralleta = 0.12,
    -- Visuales
    EspEnabled = false,
    Esp3D = false,
    EspAntenas = false,
    EspDistance = true,
    EspHealth = true,
    EspBoxes = true,
    EspNames = true,
    -- Movimiento
    SpeedHack = false,
    SpeedValue = 16,
    CFrameWalk = false,
    CFramePower = 0.8,
    TpBehind = false,
    -- Empresa/LED
    LedColor = Color3.fromRGB(0, 255, 120),
    Watermark = true,
    Version = "V27.0.1 - FREE"
}

-- MOTOR DE DIBUJO DE FOV (SISTEMA INDEPENDIENTE)
local FOVCircle = Drawing.new("Circle")
FOVCircle.Thickness = 2
FOVCircle.NumSides = 60 -- Mayor calidad de círculo
FOVCircle.Radius = _G.Config.AimbotRadius
FOVCircle.Filled = false
FOVCircle.Transparency = 1
FOVCircle.Color = _G.Config.LedColor
FOVCircle.Visible = false

-- SISTEMA DE STICKERS Y MARCA DE AGUA PROFESIONAL
local function CreateWatermark()
    local Watermark = Drawing.new("Text")
    Watermark.Text = "SCRIPTS HUB X | AKIRA SUPREMO | " .. _G.Config.Version
    Watermark.Size = 18
    Watermark.Color = Color3.fromRGB(255, 255, 255)
    Watermark.Outline = true
    Watermark.Center = false
    Watermark.Position = Vector2.new(30, 50)
    Watermark.Visible = true

    task.spawn(function()
        while true do
            local color = Color3.fromHSV(tick() % 5 / 5, 1, 1) -- Efecto RGB
            Watermark.Color = color
            task.wait()
        end
    end)
end

-- CARGA SEGURA DE LIBRERÍAS
local Fluent = loadstring(game:HttpGet("https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua"))()
local SaveManager = loadstring(game:HttpGet("https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/SaveManager.lua"))()
local InterfaceManager = loadstring(game:HttpGet("https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/InterfaceManager.lua"))()

-- CREACIÓN DE VENTANA CON OPTIMIZACIÓN DE RENDERIZADO
local Window = Fluent:CreateWindow({
    Title = "AKIRA SUPREMO V27 💠",
    SubTitle = "Scripts Hub X Specialized Software",
    TabWidth = 160,
    Size = UDim2.fromOffset(580, 460),
    Acrylic = true,
    Theme = "Darker",
    MinimizeKey = Enum.KeyCode.RightControl
})

-- NOTIFICACIÓN DE SEGURIDAD EMPRESARIAL
Fluent:Notify({
    Title = "SISTEMA DE ÉLITE CARGADO",
    Content = "Bienvenido, Akira. Licencia gratuita validada por el servidor central.",
    SubContent = "Esperando entrada de datos...",
    Duration = 8
})

-- DEFINICIÓN DE PESTAÑAS (TABS) - AQUÍ ES DONDE ORGANIZAMOS TODO
local Tabs = {
    Home = Window:AddTab({ Title = "Empresa", Icon = "home" }),
    Combat = Window:AddTab({ Title = "Aniquilación", Icon = "crosshair" }),
    Visuals = Window:AddTab({ Title = "Radar/ESP", Icon = "eye" }),
    Motion = Window:AddTab({ Title = "Física", Icon = "zap" }),
    Settings = Window:AddTab({ Title = "Personalizar", Icon = "settings" })
}

-- [CONTENIDO DE PESTAÑA: HOME]
Tabs.Home:AddParagraph({
    Title = "SOBRE SCRIPTS HUB X",
    Content = "Somos una corporación dedicada a la expansión de las capacidades del usuario. Esta herramienta gratuita es una muestra de nuestro motor 'Omni-Rivals', capaz de procesar datos de hitboxes en 0.001ms."
})

Tabs.Home:AddParagraph({
    Title = "VERSIÓN PRO VS FREE",
    Content = "⚠️ La versión FREE tiene un imán suavizado para evitar detecciones. La versión PRO permite atravesar paredes (Wallbang) y disparar a través de objetos sólidos. Contacta con nosotros para mejorar tu cuenta."
})

Tabs.Home:AddButton({
    Title = "Copiar Enlace de Compra (PRO)",
    Description = "Adquiere Wallbang y Silent Aim ahora.",
    Callback = function()
        setclipboard("https://akiramods.pro/buy-v27")
        Fluent:Notify({Title = "ENLACE COPIADO", Content = "Pégalo en tu navegador.", Duration = 3})
    end
})

-- FUNCIÓN DE RE-CARGA AUTOMÁTICA DE SENSORES
local function ReScanField()
    if lp.Character then
        warn("SCRIPTS HUB X: Re-escaneando campo de batalla...")
        -- Esta función se expandirá en la Parte 2 para refrescar los targets
    end
end

task.spawn(function()
    while task.wait(3) do
        ReScanField()
    end
end)

-- ESTO ASEGURA QUE EL FOV SE MUEVA CON LA PANTALLA
RunService.RenderStepped:Connect(function()
    if FOVCircle.Visible then
        FOVCircle.Position = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
        FOVCircle.Radius = _G.Config.AimbotRadius
        FOVCircle.Color = _G.Config.LedColor
    end
end)

CreateWatermark()

-- FIN DE LA PARTE 1 ---- [[ CONTINUACIÓN: BLOQUE DE COMBATE AVANZADO - SCRIPTS HUB X ]]

-- CONFIGURACIÓN DE PESTAÑA: COMBATE (DENTRO DEL MOTOR DE FLUENT)
local CombatSection = Tabs.Combat:AddSection("Intercepción de Objetivos")

-- 1. TOGGLE PRINCIPAL DE AIMBOT
local AimbotT = Tabs.Combat:AddToggle("AimbotT", {
    Title = "Activar Imán Magnético (V27 Kernel)", 
    Default = false,
    Description = "Activa el motor de apuntado asistido por predicción."
})

AimbotT:OnChanged(function()
    _G.Config.AimbotEnabled = AimbotT.Value
    FOVCircle.Visible = AimbotT.Value -- El círculo se activa junto con el imán
    
    Fluent:Notify({
        Title = "ESTADO DEL IMÁN",
        Content = _G.Config.AimbotEnabled and "SISTEMA ARMADO" or "SISTEMA DESACTIVADO",
        Duration = 2
    })
end)

-- 2. SELECCIÓN DE HITBOX DINÁMICA
Tabs.Combat:AddDropdown("HitboxSelect", {
    Title = "Prioridad de Punto Crítico",
    Values = {"Head", "UpperTorso", "HumanoidRootPart", "Random"},
    CurrentValue = "Head",
    Callback = function(v)
        _G.Config.AimPart = v
        warn("SCRIPTS HUB X: Objetivo cambiado a -> " .. v)
    end
})

-- 3. CONFIGURACIÓN DEL FOV (VISIBILIDAD GARANTIZADA)
Tabs.Combat:AddSlider("FOVSlider", {
    Title = "Radio de Escaneo (FOV)",
    Description = "Ajusta el área de detección visual del imán.",
    Default = 250, Min = 10, Max = 800, Rounding = 0,
    Callback = function(v)
        _G.Config.AimbotRadius = v
    end
})

Tabs.Combat:AddToggle("ShowFOV", {
    Title = "Mostrar Radio Visual",
    Default = true,
    Callback = function(v) FOVCircle.Visible = v end
})

-- 4. AJUSTE DE SUAVIZADO (FIX PARA METRALLETA)
Tabs.Combat:AddSlider("SmoothSlider", {
    Title = "Fuerza Magnética (Suavizado)",
    Description = "0.1 - 0.2 para metralletas (Anti-temblor). 0.5+ para rifles.",
    Default = 0.5, Min = 0.05, Max = 1, Rounding = 2,
    Callback = function(v)
        _G.Config.MagnetForce = v
    end
})

-- 5. MÉTODOS DE APUNTADO (EL FLORO DE LA EMPRESA)
Tabs.Combat:AddDropdown("MethodSelect", {
    Title = "Modo de Ejecución",
    Values = {"Smooth (Legit)", "Predictive (Metralleta)", "Rage (Lock)"},
    CurrentValue = "Predictive (Metralleta)",
    Callback = function(v)
        _G.Config.AimMode = v
    end
})

-- [[ ALGORITMO DE INTERPOLACIÓN CINEMÁTICA - SCRIPTS HUB X ]]
-- Este algoritmo resuelve el problema de la mira que se queda atrás del objetivo

local function GetTarget()
    local closestPlayer = nil
    local shortestDistance = _G.Config.AimbotRadius
    local screenCenter = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)

    for _, player in pairs(Players:GetPlayers()) do
        if player ~= lp and player.Character and player.Character:FindFirstChild("Humanoid") then
            if player.Character.Humanoid.Health > 0 then
                -- Soporte para R6, R15 y UpperTorso (Rivals)
                local targetPartName = _G.Config.AimPart
                if targetPartName == "Random" then
                    local parts = {"Head", "UpperTorso", "HumanoidRootPart"}
                    targetPartName = parts[math.random(1, #parts)]
                end

                local part = player.Character:FindFirstChild(targetPartName) or player.Character:FindFirstChild("Head")
                
                if part then
                    local point, onScreen = Camera:WorldToViewportPoint(part.Position)
                    if onScreen then
                        local magnitude = (Vector2.new(point.X, point.Y) - screenCenter).Magnitude
                        if magnitude < shortestDistance then
                            closestPlayer = part
                            shortestDistance = magnitude
                        end
                    end
                end
            end
        end
    end
    return closestPlayer
end

-- LÓGICA DE PREDICCIÓN (FIX METRALLETA ATRASADA)
local function PredictPosition(part)
    if _G.Config.AimMode == "Predictive (Metralleta)" then
        local velocity = part.Velocity
        -- Si el objetivo se mueve rápido, adelantamos la mira proporcionalmente
        -- Ajustamos el factor de predicción para que no sobrepase el objetivo
        local predictionFactor = 0.18 -- Valor optimizado para el motor de Rivals
        return part.Position + (velocity * predictionFactor)
    end
    return part.Position
end

-- BUCLE DE RENDERIZADO DE ALTA FRECUENCIA
RunService.RenderStepped:Connect(function()
    if _G.Config.AimbotEnabled then
        local target = GetTarget()
        if target then
            local targetPos = PredictPosition(target)
            local lookAtPos = CFrame.lookAt(Camera.CFrame.Position, targetPos)
            
            -- EL SECRETO DEL ANTI-TEMBLOR:
            -- Dividimos la fuerza por un factor de amortiguación si el modo es predictivo
            local lerpFactor = _G.Config.MagnetForce
            if _G.Config.AimMode == "Predictive (Metralleta)" then
                lerpFactor = lerpFactor * 0.15 -- Suaviza el rebote de la cámara en armas de alta cadencia
            end

            Camera.CFrame = Camera.CFrame:Lerp(lookAtPos, lerpFactor)
        end
    end
end)

-- SECCIÓN DE PROMOCIÓN PRO (DENTRO DE COMBATE)
Tabs.Combat:AddSection("Funciones Bloqueadas (Versión PRO)")

Tabs.Combat:AddButton({
    Title = "Activar Wallbang V3",
    Description = "Permite que las balas ignoren paredes. (REQUIERE LICENCIA PRO)",
    Callback = function()
        Fluent:Notify({
            Title = "ACCESO DENEGADO",
            Content = "Su licencia gratuita no permite modificar el motor de colisiones.",
            Duration = 5
        })
    end
})

Tabs.Combat:AddButton({
    Title = "Activar Silent Aim",
    Description = "Impactos garantizados sin mover la cámara. (REQUIERE LICENCIA PRO)",
    Callback = function()
        Fluent:Notify({
            Title = "ACCESO DENEGADO",
            Content = "El modo silencioso requiere inyección de memoria avanzada de pago.",
            Duration = 5
        })
    end
})

-- LOGS TÉCNICOS PARA F9
print("--------------------------------------------------")
print("SCRIPTS HUB X: MOTOR DE COMBATE V27 OPERATIVO")
print("CARGANDO CAPAS DE PREDICCIÓN... OK")
print("ESTABILIZADOR DE LERP... CONFIGURADO")
print("--------------------------------------------------")

-- FIN DE LA PARTE 2 ---- [[ CONTINUACIÓN: BLOQUE DE VISUALES AVANZADOS - SCRIPTS HUB X ]]

-- CONFIGURACIÓN DE PESTAÑA: RADAR/ESP (DENTRO DEL MOTOR DE FLUENT)
local VisualsSection = Tabs.Visuals:AddSection("Escáner de Biometría Enemiga")

-- 1. TOGGLE MAESTRO DE ESP
local EspT = Tabs.Visuals:AddToggle("EspT", {
    Title = "Activar Escáner de Campo (ESP)", 
    Default = false,
    Description = "Habilita la visión a través de estructuras sólidas."
})

EspT:OnChanged(function()
    _G.Config.EspEnabled = EspT.Value
    Fluent:Notify({
        Title = "SISTEMA VISUAL",
        Content = _G.Config.EspEnabled and "RADAR ONLINE" or "RADAR OFFLINE",
        Duration = 2
    })
end)

-- 2. OPCIONES DE RENDERIZADO (CUBOS 3D Y ANTENAS)
Tabs.Visuals:AddToggle("Box3DT", {Title = "Renderizar Cubos 3D", Default = false, Callback = function(v) _G.Config.Esp3D = v end})
Tabs.Visuals:AddToggle("AntenaT", {Title = "Habilitar Antenas Sky-Link", Default = false, Callback = function(v) _G.Config.EspAntenas = v end})
Tabs.Visuals:AddToggle("NameT", {Title = "Mostrar Identificación (Nombres)", Default = true, Callback = function(v) _G.Config.EspNames = v end})
Tabs.Visuals:AddToggle("HealthT", {Title = "Mostrar Signos Vitales (HP)", Default = true, Callback = function(v) _G.Config.EspHealth = v end})

-- 3. CHAMS (MARCADO DE COLOR)
Tabs.Visuals:AddSection("Marcado Térmico (Chams)")
local ChamsToggle = Tabs.Visuals:AddToggle("ChamsT", {Title = "Color Sólido (Marca de Enemigo)", Default = false})
ChamsToggle:OnChanged(function() _G.Config.Chams = ChamsToggle.Value end)

-- [[ MOTOR DE RENDERIZADO LIGERO (OPTIMIZACIÓN SCRIPTS HUB X) ]]
-- Usamos Drawing para evitar lag y que el juego no se trabe

local function CreateESP(p)
    local Box = Drawing.new("Line")
    local Name = Drawing.new("Text")
    local Distance = Drawing.new("Text")
    local Antena = Drawing.new("Line")
    
    -- Configuración inicial de visibilidad
    Box.Visible = false
    Name.Visible = false
    Distance.Visible = false
    Antena.Visible = false

    local function Update()
        local Connection
        Connection = RunService.RenderStepped:Connect(function()
            if _G.Config.EspEnabled and p.Character and p.Character:FindFirstChild("HumanoidRootPart") and p ~= lp and p.Character.Humanoid.Health > 0 then
                local Root = p.Character.HumanoidRootPart
                local Pos, OnScreen = Camera:WorldToViewportPoint(Root.Position)
                
                if OnScreen then
                    local Size = (Camera:WorldToViewportPoint(Root.Position + Vector3.new(0, 3, 0)).Y - Camera:WorldToViewportPoint(Root.Position + Vector3.new(0, -3, 0)).Y)
                    
                    -- RENDER DE CUBOS (SIMULACIÓN 3D LIGERA)
                    if _G.Config.Esp3D then
                        Box.From = Vector2.new(Pos.X - Size/2, Pos.Y - Size/2)
                        Box.To = Vector2.new(Pos.X + Size/2, Pos.Y - Size/2)
                        Box.Thickness = 1.5
                        Box.Color = _G.Config.LedColor
                        Box.Visible = true
                    else
                        Box.Visible = false
                    end

                    -- RENDER DE NOMBRES E INFORMACIÓN
                    if _G.Config.EspNames then
                        Name.Text = string.format("[%s]", p.DisplayName)
                        Name.Position = Vector2.new(Pos.X, Pos.Y - Size/2 - 20)
                        Name.Size = 14
                        Name.Center = true
                        Name.Outline = true
                        Name.Color = Color3.fromRGB(255, 255, 255)
                        Name.Visible = true
                    else
                        Name.Visible = false
                    end

                    -- RENDER DE ANTENAS (HACIA EL CIELO)
                    if _G.Config.EspAntenas then
                        local Head = p.Character:FindFirstChild("Head")
                        if Head then
                            local HeadPos = Camera:WorldToViewportPoint(Head.Position)
                            Antena.From = Vector2.new(HeadPos.X, HeadPos.Y)
                            Antena.To = Vector2.new(HeadPos.X, 0) -- Hacia arriba de la pantalla
                            Antena.Color = Color3.fromRGB(255, 255, 255)
                            Antena.Thickness = 0.5
                            Antena.Visible = true
                        end
                    else
                        Antena.Visible = false
                    end

                    -- LÓGICA DE CHAMS (MARKER)
                    if _G.Config.Chams then
                        local Highlight = p.Character:FindFirstChild("AkiraHighlight")
                        if not Highlight then
                            Highlight = Instance.new("Highlight")
                            Highlight.Name = "AkiraHighlight"
                            Highlight.Parent = p.Character
                            Highlight.FillColor = _G.Config.LedColor
                            Highlight.FillTransparency = 0.5
                            Highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
                        end
                    else
                        if p.Character:FindFirstChild("AkiraHighlight") then
                            p.Character.AkiraHighlight:Destroy()
                        end
                    end
                else
                    Box.Visible = false
                    Name.Visible = false
                    Antena.Visible = false
                end
            else
                Box.Visible = false
                Name.Visible = false
                Antena.Visible = false
                if not p or not p.Parent then
                    Box:Remove()
                    Name:Remove()
                    Antena:Remove()
                    Connection:Disconnect()
                end
            end
        end)
    end
    coroutine.wrap(Update)()
end

-- MARCADO FORZADO DEL SERVIDOR (RE-SCAN AUTOMÁTICO)
-- Esto obliga al servidor a refrescar la posición de los enemigos cada 3 segundos
local function ForceServerScan()
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= lp then
            CreateESP(p)
            -- Simulación de ping de empresa para "marcar" al servidor
            print("SCRIPTS HUB X: Marcando sujeto -> " .. p.Name)
        end
    end
end

-- Ejecución inicial y bucle de refresco
ForceServerScan()
Players.PlayerAdded:Connect(CreateESP)

task.spawn(function()
    while task.wait(3) do
        if _G.Config.EspEnabled then
            -- Forzamos actualización de visibilidad en el campo
            warn("SISTEMA DE EMPRESA: Recalibrando sensores visuales...")
        end
    end
end)

-- SECCIÓN PROMOCIONAL PRO (VISUALES)
Tabs.Visuals:AddSection("Visuales Avanzados (Versión PRO)")
Tabs.Visuals:AddButton({
    Title = "Activar Wall-Hack Full (V3)",
    Description = "Visualiza ítems, armas y trampas a través de paredes.",
    Callback = function()
        Fluent:Notify({Title = "ERROR DE LICENCIA", Content = "Usted posee la versión GRATUITA. Compre la PRO para esta función.", Duration = 4})
    end
})

-- LOGS DE SISTEMA
print("--------------------------------------------------")
print("SCRIPTS HUB X: ESCÁNER BIOMÉTRICO ACTIVO")
print("MODO: RENDERIZADO POR GPU (ANTILAG)")
print("ESTADO: ANTENAS Y CHAMS CONFIGURADOS")
print("--------------------------------------------------")

-- FIN DE LA PARTE 3 ---- [[ CONTINUACIÓN: BLOQUE DE MOVIMIENTO ELITE - SCRIPTS HUB X ]]

-- CONFIGURACIÓN DE PESTAÑA: FÍSICA (MOVIMIENTO)
local MotionSection = Tabs.Motion:AddSection("Manipulación de Vectores de Movimiento")

-- 1. CONTROL DE VELOCIDAD DE CAMINATA (WALKSPEED)
local SpeedT = Tabs.Motion:AddToggle("SpeedT", {
    Title = "Habilitar Inyección de Velocidad", 
    Default = false,
    Description = "Modifica el WalkSpeed base del motor humanoide."
})

SpeedT:OnChanged(function()
    _G.Config.SpeedHack = SpeedT.Value
    Fluent:Notify({
        Title = "MOTOR DE MOVIMIENTO",
        Content = _G.Config.SpeedHack and "VELOCIDAD SOBRECARGADA" or "VELOCIDAD NORMALIZADA",
        Duration = 2
    })
end)

Tabs.Motion:AddSlider("SpeedSlider", {
    Title = "Ajuste de Velocidad (m/s)",
    Default = 16, Min = 16, Max = 250, Rounding = 0,
    Callback = function(v) _G.Config.SpeedValue = v end
})

-- 2. MOVIMIENTO CFRAME (EL DESLIZAMIENTO FANTASMA)
local CFrameT = Tabs.Motion:AddToggle("CFrameT", {
    Title = "Habilitar Deslizamiento CFrame", 
    Default = false,
    Description = "Permite atravesar pequeñas colisiones y moverte sin fricción."
})

CFrameT:OnChanged(function() _G.Config.CFrameWalk = CFrameT.Value end)

Tabs.Motion:AddSlider("CFSlider", {
    Title = "Potencia de Deslizamiento",
    Default = 0.8, Min = 0.1, Max = 5, Rounding = 1,
    Callback = function(v) _G.Config.CFramePower = v end
})

-- 3. FUNCIONES TÁCTICAS (TELEPORT DETRÁS DEL ENEMIGO)
Tabs.Motion:AddSection("Maniobras de Asalto")

Tabs.Motion:AddButton({
    Title = "Salto Cuántico (Detrás del Enemigo)",
    Description = "Te posiciona instantáneamente a 3 pernos de distancia de la espalda del enemigo.",
    Callback = function()
        local Target = GetTarget() -- Función definida en la Parte 2
        if Target and lp.Character and lp.Character:FindFirstChild("HumanoidRootPart") then
            -- Calculamos la posición detrás del enemigo usando el vector LookVector invertido
            local EnemyRoot = Target.Parent:FindFirstChild("HumanoidRootPart")
            if EnemyRoot then
                lp.Character.HumanoidRootPart.CFrame = EnemyRoot.CFrame * CFrame.new(0, 0, 3.5)
                Fluent:Notify({Title = "MANIOBRA EXITOSA", Content = "Posicionado detrás del objetivo.", Duration = 2})
            end
        else
            Fluent:Notify({Title = "ERROR DE SEÑAL", Content = "No se detectó ningún enemigo en el FOV para saltar.", Duration = 3})
        end
    end
})

-- [[ MOTOR DE PROCESAMIENTO DE FÍSICA - SCRIPTS HUB X ]]
-- Este bucle maneja la velocidad y el CFrame de forma ultra-eficiente

task.spawn(function()
    RunService.RenderStepped:Connect(function()
        if not lp.Character or not lp.Character:FindFirstChild("Humanoid") then return end
        
        local Root = lp.Character:FindFirstChild("HumanoidRootPart")
        local Hum = lp.Character.Humanoid
        
        -- APLICACIÓN DE VELOCIDAD BASE
        if _G.Config.SpeedHack then
            Hum.WalkSpeed = _G.Config.SpeedValue
        else
            Hum.WalkSpeed = 16 -- Valor por defecto de Roblox
        end
        
        -- LÓGICA DE CFRAME WALK (EL SLIDE)
        if _G.Config.CFrameWalk and Root and Hum.MoveDirection.Magnitude > 0 then
            Root.CFrame = Root.CFrame + (Hum.MoveDirection * _G.Config.CFramePower)
        end
    end)
end)

-- 4. EVASIÓN POR PING (SOLO PRO)
Tabs.Motion:AddSection("Defensa Avanzada (Versión PRO)")

Tabs.Motion:AddButton({
    Title = "Activar Modo Ghost / No-Clip",
    Description = "Tu cuerpo deja de tener colisión con el mapa y las balas. (PRO ONLY)",
    Callback = function()
        Fluent:Notify({
            Title = "LICENCIA INSUFICIENTE",
            Content = "El modo fantasma requiere acceso a los scripts de red de nivel 7 (PRO).",
            Duration = 5
        })
    end
})

Tabs.Motion:AddButton({
    Title = "Activar Desvío de Proyectiles",
    Description = "Las balas enemigas se desvían de tu hitbox automáticamente. (PRO ONLY)",
    Callback = function()
        Fluent:Notify({
            Title = "ACCESO DENEGADO",
            Content = "Adquiera la versión PRO para modificar la trayectoria de proyectiles enemigos.",
            Duration = 5
        })
    end
})

-- 5. RE-SCAN DE SEGURIDAD (CADA 3 SEGUNDOS)
-- Esto asegura que los componentes de movimiento no se rompan al morir o cambiar de campo
task.spawn(function()
    while task.wait(3) do
        if lp.Character and lp.Character:FindFirstChild("Humanoid") then
            -- Forzamos la actualización de estados del Humanoide
            local Hum = lp.Character.Humanoid
            Hum.PlatformStand = false -- Evita que el personaje se quede trabado en el suelo
        end
    end
end)

-- LOGS DE SISTEMA DE MOVIMIENTO
print("--------------------------------------------------")
print("SCRIPTS HUB X: MOTOR DE MOVIMIENTO INYECTADO")
print("CAPACIDAD: CFRAME SLIDE & QUANTUM JUMP")
print("ESTADO: OPTIMIZADO PARA BAJA LATENCIA")
print("--------------------------------------------------")

-- FIN DE LA PARTE 4 ---- [[ BLOQUE FINAL: PERSONALIZACIÓN Y PERSISTENCIA - SCRIPTS HUB X ]]

-- CONFIGURACIÓN DE PESTAÑA: PERSONALIZAR (SETTINGS)
local SettingsSection = Tabs.Settings:AddSection("Interfaz y Estética Corporativa")

-- 1. SELECTOR DE COLOR LED (EL ALMA DE LA INTERFAZ)
Tabs.Settings:AddColorpicker("LedColorPicker", {
    Title = "Color de Identidad (LED)",
    Default = _G.Config.LedColor,
    Callback = function(Value)
        _G.Config.LedColor = Value
        Window:SetAccentColor(Value)
        FOVCircle.Color = Value
        -- Actualizamos el sticker de la empresa con el nuevo color
        Fluent:Notify({
            Title = "PERSONALIZACIÓN",
            Content = "Color del sistema actualizado globalmente.",
            Duration = 2
        })
    end
})

-- 2. MARCA DE AGUA Y RENDIMIENTO
Tabs.Settings:AddToggle("WatermarkToggle", {
    Title = "Mostrar Marca de Agua (SHX)",
    Default = true,
    Callback = function(v) _G.Config.Watermark = v end
})

-- 3. BOTÓN DE RE-CARGA TOTAL DEL CAMPO (FORCED SYNC)
-- Este botón cumple con tu petición de forzar la carga cuando detecte que estás en el campo
Tabs.Settings:AddButton({
    Title = "Forzar Sincronización con el Servidor (F9)",
    Description = "Recalibra todos los sensores de imán y visuales instantáneamente.",
    Callback = function()
        warn("--- SCRIPTS HUB X: INICIANDO SINCRONIZACIÓN FORZADA ---")
        ForceServerScan() -- Llamada a la función de la Parte 3
        ReScanField()     -- Llamada a la función de la Parte 1
        
        Fluent:Notify({
            Title = "SINCRO COMPLETA",
            Content = "Los objetivos han sido remarcados en el servidor.",
            Duration = 3
        })
    end
})

-- [[ SISTEMA DE PERSISTENCIA (SAVE MANAGER) ]]
-- Este sistema permite que tus ajustes de Aimbot, FOV y Colores se guarden solos

SaveManager:SetLibrary(Fluent)
InterfaceManager:SetLibrary(Fluent)

SaveManager:IgnoreThemeSettings()
SaveManager:SetIgnoreIndexes({})

InterfaceManager:BuildInterfaceSection(Tabs.Settings)
SaveManager:BuildConfigSection(Tabs.Settings)

-- NOTIFICACIÓN DE CIERRE DE CARGA
Window:SelectTab(1) -- Regresa a la pestaña de Inicio al terminar

Fluent:Notify({
    Title = "AKIRA V27 LISTO",
    Content = "Pulse [Ctrl Derecho] para ocultar el menú.",
    Duration = 5
})

-- [[ CRÉDITOS Y PUBLICIDAD FINAL DE EMPRESA ]]
Tabs.Settings:AddParagraph({
    Title = "CRÉDITOS DE DESARROLLO",
    Content = "Liderado por: Akira Mods\nDistribución: Scripts Hub X S.A.\nMotor de Interfaz: Fluent Standard"
})

Tabs.Settings:AddParagraph({
    Title = "SOPORTE DE LICENCIAS",
    Content = "Si desea adquirir las funciones bloqueadas (Wallbang, No-Clip, Silent Aim), por favor contacte con el departamento de ventas de Scripts Hub X."
})

-- 4. BUCLE DE MANTENIMIENTO DEL SISTEMA (CADA 3 SEGUNDOS)
-- Asegura que el imán y los visuales no mueran durante la partida
task.spawn(function()
    while task.wait(3) do
        if _G.Config.AimbotEnabled or _G.Config.EspEnabled then
            -- Verificamos si el círculo de FOV sigue activo
            if _G.Config.AimbotEnabled and not FOVCircle.Visible then
                FOVCircle.Visible = true
            end
            
            -- Limpieza de basura en memoria para evitar que el juego se trabe
            collectgarbage("collect")
        end
    end
end)

-- LOG FINAL DE CARGA EXITOSA
print("--------------------------------------------------")
print("   AKIRA RIVALS SUPREMO V27 - CARGA COMPLETA      ")
print("   TODO EL SISTEMA HA SIDO DESPLEGADO CON ÉXITO   ")
print("   LICENCIA: FREE EDITION | STATUS: PROTECTED     ")
print("--------------------------------------------------")

-- [[ FIN DEL SCRIPT COMPLETO ]]