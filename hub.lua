-- Esqueleto do Painel de UI (Sem conteúdo/menus/funções)
local Players = game:GetService("Players")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Destrói interface anterior se já existir (evita duplicação ao testar)
local existingUI = playerGui:FindFirstChild("MaruHubSkeleton")
if existingUI then existingUI:Destroy() end

-- Criando a ScreenGui principal
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "MaruHubSkeleton"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

-- Painel Principal (Background)
local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 700, 0, 500)
mainFrame.Position = UDim2.new(0.5, -350, 0.5, -250)
mainFrame.BackgroundColor3 = Color3.fromRGB(15, 20, 28)
mainFrame.BorderSizePixel = 0
mainFrame.Parent = screenGui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 12)
mainCorner.Parent = mainFrame

local mainStroke = Instance.new("UIStroke")
mainStroke.Thickness = 1.5
mainStroke.Color = Color3.fromRGB(35, 45, 58)
mainStroke.Parent = mainFrame

-- Barra de Topo
local topBar = Instance.new("Frame")
topBar.Name = "TopBar"
topBar.Size = UDim2.new(1, 0, 0, 45)
topBar.BackgroundTransparency = 1
topBar.Parent = mainFrame

-- Abas (Barra de Navegação Horizontal)
local navBar = Instance.new("Frame")
navBar.Name = "NavBar"
navBar.Size = UDim2.new(1, -20, 0, 45)
navBar.Position = UDim2.new(0, 10, 0, 45)
navBar.BackgroundColor3 = Color3.fromRGB(22, 28, 38)
navBar.BorderSizePixel = 0
navBar.Parent = mainFrame

local navCorner = Instance.new("UICorner")
navCorner.CornerRadius = UDim.new(0, 8)
navCorner.Parent = navBar

local navStroke = Instance.new("UIStroke")
navStroke.Thickness = 1
navStroke.Color = Color3.fromRGB(28, 36, 48)
navStroke.Parent = navBar

-- Área de Conteúdo (Duas colunas principais)
local contentArea = Instance.new("Frame")
contentArea.Name = "ContentArea"
contentArea.Size = UDim2.new(1, -20, 1, -145) -- Desconta TopBar, NavBar e Footer
contentArea.Position = UDim2.new(0, 10, 0, 100)
contentArea.BackgroundTransparency = 1
contentArea.Parent = mainFrame

-- Coluna Esquerda
local leftColumn = Instance.new("Frame")
leftColumn.Name = "LeftColumn"
leftColumn.Size = UDim2.new(0.485, 0, 1, 0)
leftColumn.Position = UDim2.new(0, 0, 0, 0)
leftColumn.BackgroundColor3 = Color3.fromRGB(20, 26, 35)
leftColumn.BorderSizePixel = 0
leftColumn.Parent = contentArea

local leftCorner = Instance.new("UICorner")
leftCorner.CornerRadius = UDim.new(0, 8)
leftCorner.Parent = leftColumn

local leftStroke = Instance.new("UIStroke")
leftStroke.Thickness = 1
leftStroke.Color = Color3.fromRGB(28, 36, 48)
leftStroke.Parent = leftColumn

-- Coluna Direita
local rightColumn = Instance.new("Frame")
rightColumn.Name = "RightColumn"
rightColumn.Size = UDim2.new(0.485, 0, 1, 0)
rightColumn.Position = UDim2.new(0.515, 0, 0, 0)
rightColumn.BackgroundColor3 = Color3.fromRGB(20, 26, 35)
rightColumn.BorderSizePixel = 0
rightColumn.Parent = contentArea

local rightCorner = Instance.new("UICorner")
rightCorner.CornerRadius = UDim.new(0, 8)
rightCorner.Parent = rightColumn

local rightStroke = Instance.new("UIStroke")
rightStroke.Thickness = 1
rightStroke.Color = Color3.fromRGB(28, 36, 48)
rightStroke.Parent = rightColumn

-- Rodapé (Footer)
local footerBar = Instance.new("Frame")
footerBar.Name = "FooterBar"
footerBar.Size = UDim2.new(1, -20, 0, 30)
footerBar.Position = UDim2.new(0, 10, 1, -40)
footerBar.BackgroundTransparency = 1
footerBar.Parent = mainFrame
