-- ==================================================
-- 🚀 NOCTERIS AIM & ESP • BETA
-- ✅ VISUAL LIMPO • LINHAS ORGANIZADAS • MIRA POTENTE
-- ✅ PAINEL BONITO • TEXTO DE RODAPÉ
-- ==================================================

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

-- ⚙️ CONFIGURAÇÕES
local Config = {
    ESP = false,
    Aimbot = false,
    MiraPotente = true,
    CorESP = Color3.fromRGB(255, 50, 50),
    CorLinha = Color3.fromRGB(255, 80, 80),
    CorLinhaDistante = Color3.fromRGB(255, 150, 0),
    DistanciaMax = 800,
    SuavidadeMira = 4,
    MiraNaCabeca = true
}

local Marcadores = {}
local UI, Janela, Area = nil, nil, nil

-- ==================================================
-- 🎨 PAINEL BONITO E ORGANIZADO
-- ==================================================
local function CriarInterface()
    UI = Instance.new("ScreenGui")
    UI.Name = "Nocteris_Painel"
    UI.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    UI.DisplayOrder = 999
    UI.ResetOnSpawn = false
    UI.Parent = PlayerGui

    Janela = Instance.new("Frame")
    Janela.Size = UDim2.new(0, 380, 0, 380)
    Janela.Position = UDim2.new(0.35, 0, 0.15, 0)
    Janela.BackgroundColor3 = Color3.fromRGB(15, 17, 23)
    Janela.BorderSizePixel = 0
    Janela.Active = true
    Janela.Draggable = true
    Janela.Parent = UI
    Instance.new("UICorner", Janela).CornerRadius = UDim.new(0, 16)

    local Sombra = Instance.new("Frame")
    Sombra.Size = UDim2.new(1, 10, 1, 10)
    Sombra.Position = UDim2.new(0, -5, 0, -5)
    Sombra.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    Sombra.BackgroundTransparency = 0.5
    Sombra.ZIndex = -1
    Sombra.Parent = Janela
    Instance.new("UICorner", Sombra).CornerRadius = UDim.new(0, 16)

    local Cabecalho = Instance.new("Frame")
    Cabecalho.Size = UDim2.new(1, 0, 0, 55)
    Cabecalho.BackgroundColor3 = Color3.fromRGB(30, 33, 42)
    Cabecalho.Parent = Janela
    Instance.new("UICorner", Cabecalho).CornerRadius = UDim.new(0, 16)

    local GradCab = Instance.new("UIGradient")
    GradCab.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(220, 40, 40)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(160, 20, 20))
    })
    GradCab.Parent = Cabecalho

    local Titulo = Instance.new("TextLabel")
    Titulo.Size = UDim2.new(1, -90, 1, 0)
    Titulo.Position = UDim2.new(0, 20, 0, 0)
    Titulo.BackgroundTransparency = 1
    Titulo.Text = "✨ NOCTERIS AIM & ESP"
    Titulo.TextColor3 = Color3.new(1, 1, 1)
    Titulo.Font = Enum.Font.GothamBold
    Titulo.TextSize = 18
    Titulo.TextXAlignment = Enum.TextXAlignment.Left
    Titulo.Parent = Cabecalho

    local BtnMin = Instance.new("TextButton")
    BtnMin.Size = UDim2.new(0, 34, 0, 34)
    BtnMin.Position = UDim2.new(1, -75, 0, 10)
    BtnMin.BackgroundColor3 = Color3.fromRGB(45, 48, 60)
    BtnMin.Text = "−"
    BtnMin.TextColor3 = Color3.new(1, 1, 1)
    BtnMin.Font = Enum.Font.GothamBold
    BtnMin.TextSize = 22
    BtnMin.AutoLocalize = false
    BtnMin.Parent = Cabecalho
    Instance.new("UICorner", BtnMin).CornerRadius = UDim.new(0, 10)

    local BtnFechar = Instance.new("TextButton")
    BtnFechar.Size = UDim2.new(0, 34, 0, 34)
    BtnFechar.Position = UDim2.new(1, -40, 0, 10)
    BtnFechar.BackgroundColor3 = Color3.fromRGB(70, 35, 40)
    BtnFechar.Text = "✕"
    BtnFechar.TextColor3 = Color3.fromRGB(255, 180, 180)
    BtnFechar.Font = Enum.Font.GothamBold
    BtnFechar.TextSize = 18
    BtnFechar.AutoLocalize = false
    BtnFechar.Parent = Cabecalho
    Instance.new("UICorner", BtnFechar).CornerRadius = UDim.new(0, 10)

    Area = Instance.new("Frame")
    Area.Size = UDim2.new(0.9, 0, 0, 260)
    Area.Position = UDim2.new(0.05, 0, 0, 65)
    Area.BackgroundTransparency = 1
    Area.Parent = Janela

    local function CriarAlavanca(Nome, Posicao, ChaveConfig)
        local Container = Instance.new("Frame")
        Container.Size = UDim2.new(1, 0, 0, 50)
        Container.Position = Posicao
        Container.BackgroundColor3 = Color3.fromRGB(25, 28, 36)
        Container.Parent = Area
        Instance.new("UICorner", Container).CornerRadius = UDim.new(0, 12)

        local Texto = Instance.new("TextLabel")
        Texto.Size = UDim2.new(0.7, 0, 1, 0)
        Texto.Position = UDim2.new(0, 18, 0, 0)
        Texto.BackgroundTransparency = 1
        Texto.Text = Nome
        Texto.TextColor3 = Color3.fromRGB(230, 230, 230)
        Texto.Font = Enum.Font.GothamSemibold
        Texto.TextSize = 15
        Texto.TextXAlignment = Enum.TextXAlignment.Left
        Texto.Parent = Container

        local Fundo = Instance.new("TextButton")
        Fundo.Size = UDim2.new(0, 54, 0, 28)
        Fundo.Position = UDim2.new(1, -72, 0.5, -14)
        Fundo.BackgroundColor3 = Color3.fromRGB(50, 54, 68)
        Fundo.Text = ""
        Fundo.AutoLocalize = false
        Fundo.Parent = Container
        Instance.new("UICorner", Fundo).CornerRadius = UDim.new(0, 14)

        local Bolinha = Instance.new("Frame")
        Bolinha.Size = UDim2.new(0, 22, 0, 22)
        Bolinha.Position = UDim2.new(0, 3, 0.5, -11)
        Bolinha.BackgroundColor3 = Color3.new(1, 1, 1)
        Bolinha.Parent = Fundo
        Instance.new("UICorner", Bolinha).CornerRadius = UDim.new(0, 11)

        Fundo.MouseButton1Click:Connect(function()
            Config[ChaveConfig] = not Config[ChaveConfig]
            TweenService:Create(Fundo, TweenInfo.new(0.2), {
                BackgroundColor3 = Config[ChaveConfig] and Config.CorESP or Color3.fromRGB(50, 54, 68)
            }):Play()
            TweenService:Create(Bolinha, TweenInfo.new(0.2), {
                Position = Config[ChaveConfig] and UDim2.new(1, -25, 0.5, -11) or UDim2.new(0, 3, 0.5, -11)
            }):Play()
        end)
    end

    CriarAlavanca("🔴 Marcar Inimigos", UDim2.new(0, 0, 0, 5), "ESP")
    CriarAlavanca("🎯 Mira Automática", UDim2.new(0, 0, 0, 65), "Aimbot")
    CriarAlavanca("🔥 Mira Potente (Mais Dano)", UDim2.new(0, 0, 0, 125), "MiraPotente")

    local Rodape = Instance.new("TextLabel")
    Rodape.Size = UDim2.new(1, 0, 0, 35)
    Rodape.Position = UDim2.new(0, 0, 1, -40)
    Rodape.BackgroundTransparency = 1
    Rodape.Text = "⚠️ Este mod está em fase BETA • Criador: Salvatori"
    Rodape.TextColor3 = Color3.fromRGB(140, 140, 140)
    Rodape.Font = Enum.Font.Gotham
    Rodape.TextSize = 13
    Rodape.Parent = Janela

    local Minimizado = false
    BtnMin.MouseButton1Click:Connect(function()
        Minimizado = not Minimizado
        TweenService:Create(Janela, TweenInfo.new(0.3), {
            Size = Minimizado and UDim2.new(0, 380, 0, 55) or UDim2.new(0, 380, 0, 380)
        }):Play()
        Area.Visible = not Minimizado
        Rodape.Visible = not Minimizado
    end)

    BtnFechar.MouseButton1Click:Connect(function() UI:Destroy() end)
end

-- ==================================================
-- 🔍 MARCAÇÃO LIMPA • LINHAS ORGANIZADAS
-- ==================================================
local function CriarMarcador(Jogador)
    local Marcador = {}

    local Nome = Instance.new("TextLabel")
    Nome.BackgroundTransparency = 1
    Nome.Text = Jogador.Name
    Nome.TextColor3 = Config.CorESP
    Nome.Font = Enum.Font.GothamBold
    Nome.TextSize = 15
    Nome.TextStrokeTransparency = 0
    Nome.TextStrokeColor3 = Color3.new(0, 0, 0)
    Nome.Size = UDim2.new(0, 200, 0, 26)
    Nome.Parent = UI

    local Caixa = Instance.new("Frame")
    Caixa.Size = UDim2.new(0, 55, 0, 80)
    Caixa.BackgroundTransparency = 0.65
    Caixa.BackgroundColor3 = Config.CorESP
    Caixa.BorderColor3 = Color3.new(1, 1, 1)
    Caixa.BorderSizePixel = 3
    Caixa.Parent = UI
    Instance.new("UICorner", Caixa).CornerRadius = UDim.new(0, 8)

    local Brilho = Instance.new("Frame")
    Brilho.Size = UDim2.new(1, 0, 1, 0)
    Brilho.BackgroundColor3 = Config.CorESP
    Brilho.BackgroundTransparency = 0.85
    Brilho.Parent = Caixa
    Instance.new("UICorner", Brilho).CornerRadius = UDim.new(0, 8)

    local Vida = Instance.new("Frame")
    Vida.Size = UDim2.new(0, 6, 0, 80)
    Vida.Position = UDim2.new(1, 4, 0, 0)
    Vida.BackgroundColor3 = Color3.fromRGB(50, 205, 80)
    Vida.BackgroundTransparency = 0.1
    Vida.BorderSizePixel = 1
    Vida.BorderColor3 = Color3.new(1, 1, 1)
    Vida.Parent = Caixa

    local Linha = Instance.new("Frame")
    Linha.Size = UDim2.new(0, 2, 0, 2)
    Linha.BackgroundColor3 = Config.CorLinha
    Linha.BorderSizePixel = 0
    Linha.Parent = UI

    local Seta = Instance.new("TextLabel")
    Seta.BackgroundTransparency = 1
    Seta.Text = "➡️"
    Seta.TextColor3 = Config.CorESP
    Seta.Font = Enum.Font.GothamBold
    Seta.TextSize = 22
    Seta.TextStrokeTransparency = 0
    Seta.TextStrokeColor3 = Color3.new(0, 0, 0)
    Seta.Size = UDim2.new(0, 26, 0, 26)
    Seta.Parent = UI

    Marcador.Nome = Nome
    Marcador.Caixa = Caixa
    Marcador.Vida = Vida
    Marcador.Linha = Linha
    Marcador.Seta = Seta
    Marcador.Brilho = Brilho
    Marcadores[Jogador] = Marcador
end

local function RemoverMarcador(Jogador)
    if Marcadores[Jogador] then
        Marcadores[Jogador].Nome:Destroy()
        Marcadores[Jogador].Caixa:Destroy()
        Marcadores[Jogador].Linha:Destroy()
        Marcadores[Jogador].Seta:Destroy()
        Marcadores[Jogador] = nil
    end
end

-- ==================================================
-- ♻️ LOOP PRINCIPAL • LIMPO E ORGANIZADO
-- ==================================================
RunService.RenderStepped:Connect(function()
    if not UI then return end
    local Camera = Workspace.CurrentCamera
    local CentroX = Camera.ViewportSize.X / 2
    local CentroY = Camera.ViewportSize.Y / 2
    local Me = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if not Me then return end

    for Jogador in pairs(Marcadores) do
        if not Jogador:IsDescendantOf(Players) or Jogador == LocalPlayer then
            RemoverMarcador(Jogador)
        end
    end

    if Config.ESP then
        for _, Jogador in pairs(Players:GetPlayers()) do
            if Jogador ~= LocalPlayer and Jogador.Character then
                local HRP = Jogador.Character:FindFirstChild("HumanoidRootPart")
                local Hum = Jogador.Character:FindFirstChild("Humanoid")
                local Cabeca = Jogador.Character:FindFirstChild("Head")
                if not HRP or not Hum or Hum.Health <= 0 then
                    RemoverMarcador(Jogador)
                    continue
                end
                if not Marcadores[Jogador] then CriarMarcador(Jogador) end

                local Distancia = (Me.Position - HRP.Position).Magnitude
                if Distancia <= Config.DistanciaMax then
                    local AlturaAlvo = Cabeca and Cabeca.Position + Vector3.new(0, 0.5, 0) or HRP.Position + Vector3.new(0, 3, 0)
                    local Tela, Visivel = Camera:WorldToViewportPoint(AlturaAlvo)
                    local Marc = Marcadores[Jogador]

                    if Visivel then
                        Marc.Nome.Position = UDim2.new(0, Tela.X - 100, 0, Tela.Y - 65)
                        Marc.Nome.Text = "🔴 " .. Jogador.Name .. " [" .. math.floor(Distancia) .. "m]"
                        Marc.Caixa.Position = UDim2.new(0, Tela.X - 27, 0, Tela.Y - 40)
                        Marc.Vida.Size = UDim2.new(0, 6, 0, 80 * (Hum.Health / Hum.MaxHealth))
                        Marc.Vida.Position = UDim2.new(1, 4, 0, 80 * (1 - Hum.Health / Hum.MaxHealth))

                        local TamLinha = math.sqrt((Tela.X - CentroX)^2 + (Tela.Y - CentroY)^2)
                        local AnguloLinha = math.deg(math.atan2(Tela.Y - CentroY, Tela.X - CentroX))
                        Marc.Linha.Size = UDim2.new(0, TamLinha, 0, 2)
                        Marc.Linha.Position = UDim2.new(0, CentroX, 0, CentroY)
                        Marc.Linha.Rotation = AnguloLinha
                        Marc.Linha.BackgroundColor3 = Distancia > 200 and Config.CorLinhaDistante or Config.CorLinha

                        Marc.Seta.Position = UDim2.new(0, Tela.X - 125, 0, Tela.Y - 68)
                        Marc.Seta.Rotation = AnguloLinha

                        Marc.Nome.Visible = true
                        Marc.Caixa.Visible = true
                        Marc.Linha.Visible = true
                        Marc.Seta.Visible = true
                    else
                        local Direcao = (HRP.Position - Me.Position).Unit
                        local Angulo = math.atan2(Direcao.X, Direcao.Z) - math.atan2(Camera.CFrame.LookVector.X, Camera.CFrame.LookVector.Z)
                        local Dist = math.min(Distancia / 3, 200)
                        local SetaX = CentroX + math.sin(Angulo) * Dist
                        local SetaY = CentroY - 70

                        Marc.Nome.Position = UDim2.new(0, SetaX - 100, 0, SetaY - 35)
                        Marc.Nome.Text = "➡️ " .. Jogador.Name .. " [" .. math.floor(Distancia) .. "m]"
                        Marc.Caixa.Visible = false

                        local TamLinha = math.sqrt((SetaX - CentroX)^2 + (SetaY - CentroY)^2)
                        local AnguloLinha = math.deg(math.atan2(SetaY - CentroY, SetaX - CentroX))
                        Marc.Linha.Size = UDim2.new(0, TamLinha, 0, 2)
                        Marc.Linha.Position = UDim2.new(0, CentroX, 0, CentroY)
                        Marc.Linha.Rotation = AnguloLinha
                        Marc.Linha.BackgroundColor3 = Config.CorLinhaDistante

                        Marc.Seta.Position = UDim2.new(0, SetaX - 13, 0, SetaY - 32)
                        Marc.Seta.Rotation = AnguloLinha
                        Marc.Seta.Text = "➡️"

                        Marc.Nome.Visible = true
                        Marc.Linha.Visible = true
                        Marc.Seta.Visible = true
                    end
                else
                    local Marc = Marcadores[Jogador]
                    if Marc then
                        Marc.Nome.Visible = false
                        Marc.Caixa.Visible = false
                        Marc.Linha.Visible = false
                        Marc.Seta.Visible = false
                    end
                end
            end
        end
    else
        for _, v in pairs(Marcadores) do
            v.Nome.Visible = false
            v.Caixa.Visible = false
            v.Linha.Visible = false
            v.Seta.Visible = false
        end
    end

    -- 🎯 MIRA POTENTE • MAIS PRECISA E RÁPIDA
    if Config.Aimbot then
        local Alvo, MelhorDist = nil, math.huge
        local CentroX, CentroY = Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2
        local Suavidade = Config.MiraPotente and 2 or Config.SuavidadeMira

        for _, Jogador in pairs(Players:GetPlayers()) do
            if Jogador ~= LocalPlayer and Jogador.Character then
                local HRP = Jogador.Character:FindFirstChild("HumanoidRootPart")
                local Cabeca = Jogador.Character:FindFirstChild("Head")
                local Hum = Jogador.Character:FindFirstChild("Humanoid")
                if HRP and Cabeca and Hum and Hum.Health > 0 then
                    local AlvoPos = Config.MiraNaCabeca and Cabeca.Position or HRP.Position + Vector3.new(0, 1.7, 0)
                    local Tela, Visivel = Camera:WorldToViewportPoint(AlvoPos)
                    if Visivel then
                        local Dist = math.sqrt((Tela.X - CentroX)^2 + (Tela.Y - CentroY)^2)
                        if Dist < MelhorDist and Dist < 200 then
                            MelhorDist = Dist
                            Alvo = AlvoPos
                        end
                    end
                end
            end
        end

        if Alvo then
            Camera.CFrame = Camera.CFrame:Lerp(
                CFrame.new(Camera.CFrame.Position, Alvo),
                1 / Suavidade
            )
        end
    end
end)

-- 🚀 INICIAR
CriarInterface()
print("[NOCTERIS] ✅ BETA INICIADO • Visual limpo • Mira potente • Criador: Salvatori")

