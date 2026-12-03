-- Esqueleto do Painel Responsivo + Resize + Botão Foto Arrastável + Aba "Status"
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local existingUI = playerGui:FindFirstChild("MaruHubSkeleton")
if existingUI then
	existingUI:Destroy()
end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "MaruHubSkeleton"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = playerGui

-- Botão flutuante com foto (arrastável no PC e celular + toggle abrir/fechar)
local toggleButton = Instance.new("ImageButton")
toggleButton.Name = "TogglePanelButton"
toggleButton.Size = UDim2.new(0, 48, 0, 48)
toggleButton.Position = UDim2.new(0.02, 0, 0.5, -24)
toggleButton.BackgroundColor3 = Color3.fromRGB(22, 28, 38)
toggleButton.BorderSizePixel = 0
toggleButton.Image = "rbxassetid://0" -- Coloque aqui o ID da foto/ícone
toggleButton.ScaleType = Enum.ScaleType.Fit
toggleButton.ZIndex = 20
toggleButton.Parent = screenGui

local toggleCorner = Instance.new("UICorner")
toggleCorner.CornerRadius = UDim.new(0, 10)
toggleCorner.Parent = toggleButton

local toggleStroke = Instance.new("UIStroke")
toggleStroke.Thickness = 1.5
toggleStroke.Color = Color3.fromRGB(45, 58, 76)
toggleStroke.Parent = toggleButton

-- Painel Principal
local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
mainFrame.Size = UDim2.new(0.55, 0, 0.65, 0)
mainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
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

local aspectRatio = Instance.new("UIAspectRatioConstraint")
aspectRatio.AspectRatio = 1.4
aspectRatio.DominantAxis = Enum.DominantAxis.Width
aspectRatio.Parent = mainFrame

local sizeConstraint = Instance.new("UISizeConstraint")
sizeConstraint.MinSize = Vector2.new(320, 230)
sizeConstraint.MaxSize = Vector2.new(950, 680)
sizeConstraint.Parent = mainFrame

-- Barra de Topo
local topBar = Instance.new("Frame")
topBar.Name = "TopBar"
topBar.Size = UDim2.new(1, 0, 0, 45)
topBar.BackgroundTransparency = 1
topBar.Parent = mainFrame

-- Barra de Abas (onde ficam os nomes pequenos tipo Status...)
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

local tabContainer = Instance.new("ScrollingFrame")
tabContainer.Name = "TabContainer"
tabContainer.Size = UDim2.new(1, -12, 1, -8)
tabContainer.Position = UDim2.new(0, 6, 0, 4)
tabContainer.BackgroundTransparency = 1
tabContainer.BorderSizePixel = 0
tabContainer.ScrollBarThickness = 0
tabContainer.ScrollingDirection = Enum.ScrollingDirection.X
tabContainer.AutomaticCanvasSize = Enum.AutomaticSize.X
tabContainer.CanvasSize = UDim2.new(0, 0, 0, 0)
tabContainer.Parent = navBar

local tabListLayout = Instance.new("UIListLayout")
tabListLayout.FillDirection = Enum.FillDirection.Horizontal
tabListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
tabListLayout.Padding = UDim.new(0, 6)
tabListLayout.Parent = tabContainer

-- Área de Conteúdo (esqueleto vazio das duas colunas)
local contentArea = Instance.new("Frame")
contentArea.Name = "ContentArea"
contentArea.Size = UDim2.new(1, -20, 1, -145)
contentArea.Position = UDim2.new(0, 10, 0, 100)
contentArea.BackgroundTransparency = 1
contentArea.Parent = mainFrame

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

-- Container específico do conteúdo da aba Status
local statusContent = Instance.new("Frame")
statusContent.Name = "StatusContent"
statusContent.Size = UDim2.new(1, -16, 1, -16)
statusContent.Position = UDim2.new(0, 8, 0, 8)
statusContent.BackgroundTransparency = 1
statusContent.Visible = false
statusContent.Parent = leftColumn

local statusListLayout = Instance.new("UIListLayout")
statusListLayout.FillDirection = Enum.FillDirection.Vertical
statusListLayout.Padding = UDim.new(0, 8)
statusListLayout.Parent = statusContent

local function createInfoCard(name: string, titleText: string, valueText: string, clickable: boolean?)
	local card = Instance.new(clickable and "TextButton" or "Frame")
	card.Name = name
	card.Size = UDim2.new(1, 0, 0, 56)
	card.BackgroundColor3 = Color3.fromRGB(26, 34, 46)
	card.BorderSizePixel = 0
	if card:IsA("TextButton") then
		card.Text = ""
		card.AutoButtonColor = false
	end
	card.Parent = statusContent

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 7)
	corner.Parent = card

	local stroke = Instance.new("UIStroke")
	stroke.Thickness = 1
	stroke.Color = Color3.fromRGB(40, 52, 70)
	stroke.Parent = card

	local titleLabel = Instance.new("TextLabel")
	titleLabel.Name = "Title"
	titleLabel.Size = UDim2.new(1, -16, 0, 18)
	titleLabel.Position = UDim2.new(0, 8, 0, 6)
	titleLabel.BackgroundTransparency = 1
	titleLabel.Font = Enum.Font.GothamMedium
	titleLabel.Text = titleText
	titleLabel.TextColor3 = Color3.fromRGB(155, 170, 192)
	titleLabel.TextSize = 12
	titleLabel.TextXAlignment = Enum.TextXAlignment.Left
	titleLabel.Parent = card

	local valueLabel = Instance.new("TextLabel")
	valueLabel.Name = "Value"
	valueLabel.Size = UDim2.new(1, -16, 0, 22)
	valueLabel.Position = UDim2.new(0, 8, 0, 26)
	valueLabel.BackgroundTransparency = 1
	valueLabel.Font = Enum.Font.GothamBold
	valueLabel.Text = valueText
	valueLabel.TextColor3 = Color3.fromRGB(238, 243, 250)
	valueLabel.TextSize = 14
	valueLabel.TextTruncate = Enum.TextTruncate.AtEnd
	valueLabel.TextXAlignment = Enum.TextXAlignment.Left
	valueLabel.Parent = card

	return card, titleLabel, valueLabel
end

local serverIdRaw = game.JobId ~= "" and game.JobId or "Sem JobId (Studio/Local)"
local serverIdCard, serverIdTitle, serverIdValue = createInfoCard(
	"ServerIdCard",
	"ID do Servidor (toque/clique para copiar)",
	serverIdRaw,
	true
)

local _, _, sessionTimeValue = createInfoCard("SessionTimeCard", "Tempo da Sessão", "00:00:00", false)
local _, _, serverTimeValue = createInfoCard("ServerTimeCard", "Tempo do Servidor", "00:00:00", false)

local function copyToClipboard(text: string): boolean
	local clipFn = (getgenv and getgenv().setclipboard) or setclipboard or toclipboard
	if typeof(clipFn) == "function" then
		local ok = pcall(clipFn, text)
		return ok
	end
	return false
end

local copyingFeedback = false
serverIdCard.MouseButton1Click:Connect(function()
	if copyingFeedback then
		return
	end
	copyingFeedback = true

	local targetText = game.JobId ~= "" and game.JobId or serverIdRaw
	local copied = copyToClipboard(targetText)

	local oldTitle = serverIdTitle.Text
	local oldColor = serverIdValue.TextColor3
	serverIdTitle.Text = copied and "Copiado!" or "Indisponível neste ambiente"
	serverIdValue.TextColor3 = copied and Color3.fromRGB(110, 225, 160) or Color3.fromRGB(235, 165, 105)

	task.delay(1.2, function()
		serverIdTitle.Text = oldTitle
		serverIdValue.TextColor3 = oldColor
		copyingFeedback = false
	end)
end)

local function formatHMS(totalSeconds: number): string
	local secs = math.max(0, math.floor(totalSeconds))
	local hours = math.floor(secs / 3600)
	local minutes = math.floor((secs % 3600) / 60)
	local seconds = secs % 60
	return string.format("%02d:%02d:%02d", hours, minutes, seconds)
end

local sessionStart = os.clock()
local lastUpdate = 0

RunService.Heartbeat:Connect(function()
	if not mainFrame.Visible or not statusContent.Visible then
		return
	end
	local now = os.clock()
	if now - lastUpdate < 0.25 then
		return
	end
	lastUpdate = now

	sessionTimeValue.Text = formatHMS(now - sessionStart)

	local serverElapsed = workspace.DistributedGameTime
	if serverElapsed <= 0 then
		serverElapsed = now - sessionStart
	end
	serverTimeValue.Text = formatHMS(serverElapsed)
end)

-- Gerenciamento das abas pequenas na barra
local tabButtons: { [string]: TextButton } = {}
local tabPages: { [string]: GuiObject? } = {}
local activeTabName: string? = nil

local function selectTab(tabName: string)
	activeTabName = tabName
	for name, btn in pairs(tabButtons) do
		local isSelected = (name == tabName)
		local stroke = btn:FindFirstChildOfClass("UIStroke")
		btn.BackgroundColor3 = isSelected and Color3.fromRGB(34, 43, 58) or Color3.fromRGB(22, 28, 38)
		btn.BackgroundTransparency = isSelected and 0 or 1
		btn.TextColor3 = isSelected and Color3.fromRGB(240, 244, 250) or Color3.fromRGB(150, 165, 185)
		if stroke then
			stroke.Enabled = isSelected
		end

		local page = tabPages[name]
		if page then
			page.Visible = isSelected
		end
	end
end

local function addSubMenu(tabName: string, contentObject: GuiObject?)
	local tabButton = Instance.new("TextButton")
	tabButton.Name = tabName .. "Tab"
	tabButton.Size = UDim2.new(0, 95, 1, 0)
	tabButton.BackgroundColor3 = Color3.fromRGB(34, 43, 58)
	tabButton.BackgroundTransparency = 1
	tabButton.BorderSizePixel = 0
	tabButton.Font = Enum.Font.GothamMedium
	tabButton.Text = tabName
	tabButton.TextColor3 = Color3.fromRGB(150, 165, 185)
	tabButton.TextSize = 13
	tabButton.AutoButtonColor = false
	tabButton.Parent = tabContainer

	local btnCorner = Instance.new("UICorner")
	btnCorner.CornerRadius = UDim.new(0, 6)
	btnCorner.Parent = tabButton

	local btnStroke = Instance.new("UIStroke")
	btnStroke.Thickness = 1
	btnStroke.Color = Color3.fromRGB(52, 66, 88)
	btnStroke.Enabled = false
	btnStroke.Parent = tabButton

	tabButtons[tabName] = tabButton
	tabPages[tabName] = contentObject
	if contentObject then
		contentObject.Visible = false
	end

	tabButton.MouseButton1Click:Connect(function()
		selectTab(tabName)
	end)

	if not activeTabName then
		selectTab(tabName)
	end

	return tabButton
end

-- Primeiro sub menu
addSubMenu("Status", statusContent)

-- Rodapé (Footer)
local footerBar = Instance.new("Frame")
footerBar.Name = "FooterBar"
footerBar.Size = UDim2.new(1, -20, 0, 30)
footerBar.Position = UDim2.new(0, 10, 1, -40)
footerBar.BackgroundTransparency = 1
footerBar.Parent = mainFrame

-- Alça / linha no canto inferior direito para aumentar e diminuir o painel
local resizeHandle = Instance.new("TextButton")
resizeHandle.Name = "ResizeHandle"
resizeHandle.AnchorPoint = Vector2.new(1, 1)
resizeHandle.Size = UDim2.new(0, 24, 0, 24)
resizeHandle.Position = UDim2.new(1, -4, 1, -4)
resizeHandle.BackgroundTransparency = 1
resizeHandle.Text = "⤡"
resizeHandle.TextColor3 = Color3.fromRGB(130, 148, 172)
resizeHandle.TextSize = 18
resizeHandle.AutoButtonColor = false
resizeHandle.ZIndex = 10
resizeHandle.Parent = mainFrame

-- Arrastar botão com foto no PC e celular + abrir/fechar ao clicar/tocar
local buttonDragging = false
local buttonMoved = false
local buttonDragStart = Vector2.zero
local buttonStartPos = Vector2.zero
local activeButtonInput: InputObject? = nil
local DRAG_THRESHOLD = 6

toggleButton.InputBegan:Connect(function(input)
	if activeButtonInput then
		return
	end
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		activeButtonInput = input
		buttonDragging = true
		buttonMoved = false
		buttonDragStart = Vector2.new(input.Position.X, input.Position.Y)
		buttonStartPos = toggleButton.AbsolutePosition
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if not buttonDragging or input ~= activeButtonInput then
		return
	end
	if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
		local currentPos = Vector2.new(input.Position.X, input.Position.Y)
		local delta = currentPos - buttonDragStart

		if delta.Magnitude > DRAG_THRESHOLD then
			buttonMoved = true
		end

		local viewportSize = screenGui.AbsoluteSize
		local btnSize = toggleButton.AbsoluteSize
		if viewportSize.X > 0 and viewportSize.Y > 0 then
			local maxX = math.max(0, viewportSize.X - btnSize.X)
			local maxY = math.max(0, viewportSize.Y - btnSize.Y)

			local clampedX = math.clamp(buttonStartPos.X + delta.X, 0, maxX)
			local clampedY = math.clamp(buttonStartPos.Y + delta.Y, 0, maxY)

			toggleButton.Position = UDim2.new(clampedX / viewportSize.X, 0, clampedY / viewportSize.Y, 0)
		end
	end
end)

UserInputService.InputEnded:Connect(function(input)
	if input == activeButtonInput then
		local wasClick = not buttonMoved
		buttonDragging = false
		activeButtonInput = nil

		if wasClick then
			mainFrame.Visible = not mainFrame.Visible
		end
	end
end)

-- Lógica para puxar o canto e redimensionar (funciona com mouse e toque)
local resizing = false
local dragStart = Vector2.zero
local startSize = Vector2.zero

resizeHandle.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		aspectRatio.Parent = nil
		resizing = true
		dragStart = input.Position
		startSize = mainFrame.AbsoluteSize

		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				resizing = false
			end
		end)
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if not resizing then
		return
	end
	if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
		local delta = input.Position - dragStart
		local minSize = sizeConstraint.MinSize
		local maxSize = sizeConstraint.MaxSize

		local newWidth = math.clamp(startSize.X + delta.X, minSize.X, maxSize.X)
		local newHeight = math.clamp(startSize.Y + delta.Y, minSize.Y, maxSize.Y)

		mainFrame.Size = UDim2.new(0, newWidth, 0, newHeight)
	end
end)
