-- Esqueleto do Painel Responsivo + Resize + Botão Foto Arrastável + Aba "Status" + Auto Update
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HttpService = game:GetService("HttpService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local CURRENT_VERSION = "1.0.0"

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
toggleButton.Image = "rbxassetid://119253828449428"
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

-- Área de Conteúdo (duas colunas principais)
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

-- =========================
-- CONTEÚDO DA ABA STATUS
-- =========================
local statusRoot = Instance.new("Frame")
statusRoot.Name = "StatusRoot"
statusRoot.Size = UDim2.new(1, 0, 1, 0)
statusRoot.BackgroundTransparency = 1
statusRoot.Visible = false
statusRoot.Parent = contentArea

local function makeColumnScroll(parentColumn: Frame, name: string): ScrollingFrame
	local scroll = Instance.new("ScrollingFrame")
	scroll.Name = name
	scroll.Size = UDim2.new(1, -12, 1, -12)
	scroll.Position = UDim2.new(0, 6, 0, 6)
	scroll.BackgroundTransparency = 1
	scroll.BorderSizePixel = 0
	scroll.ScrollBarThickness = 3
	scroll.ScrollBarImageColor3 = Color3.fromRGB(70, 88, 114)
	scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
	scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
	scroll.Parent = parentColumn

	local layout = Instance.new("UIListLayout")
	layout.FillDirection = Enum.FillDirection.Vertical
	layout.Padding = UDim.new(0, 7)
	layout.Parent = scroll

	return scroll
end

local statusLeftScroll = makeColumnScroll(leftColumn, "StatusLeftList")
local statusRightScroll = makeColumnScroll(rightColumn, "StatusRightList")
statusLeftScroll.Parent = statusRoot
statusRightScroll.Parent = statusRoot

local function createStatusCard(
	parentList: ScrollingFrame,
	name: string,
	titleText: string,
	initialValue: string,
	clickable: boolean?
)
	local card = Instance.new(clickable and "TextButton" or "Frame")
	card.Name = name
	card.Size = UDim2.new(1, 0, 0, 50)
	card.BackgroundColor3 = Color3.fromRGB(26, 34, 46)
	card.BorderSizePixel = 0
	if card:IsA("TextButton") then
		card.Text = ""
		card.AutoButtonColor = false
	end
	card.Parent = parentList

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 7)
	corner.Parent = card

	local stroke = Instance.new("UIStroke")
	stroke.Thickness = 1
	stroke.Color = Color3.fromRGB(40, 52, 70)
	stroke.Parent = card

	local titleLabel = Instance.new("TextLabel")
	titleLabel.Name = "Title"
	titleLabel.Size = UDim2.new(1, -14, 0, 16)
	titleLabel.Position = UDim2.new(0, 8, 0, 5)
	titleLabel.BackgroundTransparency = 1
	titleLabel.Font = Enum.Font.GothamMedium
	titleLabel.Text = titleText
	titleLabel.TextColor3 = Color3.fromRGB(155, 170, 192)
	titleLabel.TextSize = 11
	titleLabel.TextXAlignment = Enum.TextXAlignment.Left
	titleLabel.Parent = card

	local valueLabel = Instance.new("TextLabel")
	valueLabel.Name = "Value"
	valueLabel.Size = UDim2.new(1, -14, 0, 20)
	valueLabel.Position = UDim2.new(0, 8, 0, 23)
	valueLabel.BackgroundTransparency = 1
	valueLabel.Font = Enum.Font.GothamBold
	valueLabel.Text = initialValue
	valueLabel.TextColor3 = Color3.fromRGB(238, 243, 250)
	valueLabel.TextSize = 13
	valueLabel.TextTruncate = Enum.TextTruncate.AtEnd
	valueLabel.TextXAlignment = Enum.TextXAlignment.Left
	valueLabel.Parent = card

	return card, titleLabel, valueLabel
end

local StatusConfig = {
	doughNpcGoal = 500,
	doughNpcAttrCandidates = { "DoughProgress", "CakePrinceProgress", "DoughNPC" },
	hakiDodgeGoal = 5000,
	hakiDodgeAttrCandidates = { "ObservationDodge", "KenDodge", "HakiDodge" },
	chaliceFistAttrCandidates = { "Chalice", "GodChalice", "FistOfDarkness" },
	chaliceFistToolNames = { "God's Chalice", "Sweet Chalice", "Fist of Darkness" },
	mapSearchFolders = { workspace:FindFirstChild("Map"), workspace:FindFirstChild("_WorldOrigin"), workspace },
	islandNames = {
		volcano = { "Volcano", "VolcanoIsland", "PrehistoricIsland", "DragonIsland" },
		kitsune = { "Kitsune", "KitsuneIsland", "Shrine" },
		mirage = { "Mirage", "MirageIsland", "MysticIsland" },
		leviathan = { "LeviathanGate", "Leviathan Portal", "FrozenDimensionPortal", "Leviathan" },
	},
}

-- Coluna Esquerda: Servidor, Versão, Tempo e Jogadores
local serverIdRaw = game.JobId ~= "" and game.JobId or "Sem JobId (Studio/Local)"
local serverIdCard, serverIdTitle, serverIdValue = createStatusCard(
	statusLeftScroll,
	"ServerIdCard",
	"ID do Servidor (toque/clique p/ copiar)",
	serverIdRaw,
	true
)
local _, _, playersCountValue = createStatusCard(
	statusLeftScroll,
	"PlayersCountCard",
	"Membros no Servidor",
	"0/12",
	false
)
local _, _, versionStatusValue = createStatusCard(
	statusLeftScroll,
	"VersionStatusCard",
	"Versão / Atualização",
	"v" .. CURRENT_VERSION .. " (Aguardando checagem)",
	false
)
local _, _, sessionTimeValue = createStatusCard(
	statusLeftScroll,
	"SessionTimeCard",
	"Tempo da Sessão",
	"00:00:00",
	false
)
local _, _, serverTimeValue = createStatusCard(
	statusLeftScroll,
	"ServerTimeCard",
	"Tempo do Servidor",
	"00:00:00",
	false
)

-- Coluna Direita: Boss Dough, Haki, Cálice/Fist e Ilhas/Eventos
local _, _, doughNpcValue = createStatusCard(
	statusRightScroll,
	"DoughNpcCard",
	"NPCs para Boss Dough",
	"0/" .. tostring(StatusConfig.doughNpcGoal),
	false
)
local _, _, chaliceFistValue = createStatusCard(
	statusRightScroll,
	"ChaliceFistCard",
	"Cálice / Fist no Servidor",
	"Não detectado",
	false
)
local _, _, hakiDodgeValue = createStatusCard(
	statusRightScroll,
	"HakiDodgeCard",
	"Desvios do Haki",
	"0/" .. tostring(StatusConfig.hakiDodgeGoal),
	false
)
local _, _, volcanoValue = createStatusCard(
	statusRightScroll,
	"VolcanoIslandCard",
	"Ilha do Vulcão",
	"Não spawnada",
	false
)
local _, _, kitsuneValue = createStatusCard(
	statusRightScroll,
	"KitsuneIslandCard",
	"Ilha da Kitsune",
	"Não spawnada",
	false
)
local _, _, mirageValue = createStatusCard(
	statusRightScroll,
	"MirageIslandCard",
	"Ilha da Miragem",
	"Não spawnada",
	false
)
local _, _, leviathanPortalValue = createStatusCard(
	statusRightScroll,
	"LeviathanPortalCard",
	"Portal do Leviathan",
	"Não encontrado",
	false
)

-- =========================
-- SISTEMA DE ATUALIZAÇÃO AUTOMÁTICA
-- =========================
local UpdateConfig = {
	enabled = true,
	checkInterval = 60, -- segundos entre checagens
	-- Se versionUrl apontar para um JSON com {"version":"1.0.1","scriptUrl":"https://..."}, ele compara e atualiza
	versionUrl = "",
	scriptUrl = "https://raw.githubusercontent.com/fiuc3013-gif/Hub/refs/heads/main/hub.lua",
}

local lastAppliedVersion: string? = nil
local isUpdating = false

local function parseSemVer(verStr: string): { number }
	local parts = {}
	for num in string.gmatch(tostring(verStr), "%d+") do
		table.insert(parts, tonumber(num) or 0)
	end
	return parts
end

local function isRemoteVersionNewer(remoteVer: string, currentVer: string): boolean
	local a = parseSemVer(remoteVer)
	local b = parseSemVer(currentVer)
	local len = math.max(#a, #b)
	for i = 1, len do
		local va = a[i] or 0
		local vb = b[i] or 0
		if va > vb then
			return true
		elseif va < vb then
			return false
		end
	end
	return false
end

local function httpGetSafe(url: string): (boolean, string)
	if url == "" then
		return false, "URL não configurada"
	end

	local reqFn = (syn and syn.request)
		or (http and http.request)
		or http_request
		or (request)
		or (getgenv and getgenv().request)

	if typeof(reqFn) == "function" then
		local ok, res = pcall(reqFn, { Url = url, Method = "GET" })
		if ok and res and (res.StatusCode == nil or (res.StatusCode >= 200 and res.StatusCode < 300)) and typeof(res.Body) == "string" then
			return true, res.Body
		end
		return false, "Falha na requisição HTTP"
	end

	local okGame, bodyGame = pcall(function()
		return game:HttpGet(url)
	end)
	if okGame and typeof(bodyGame) == "string" and bodyGame ~= "" then
		return true, bodyGame
	end

	return false, "HttpGet indisponível neste ambiente"
end

local function applyUpdatedScript(scriptCode: string, newVersion: string)
	if isUpdating or lastAppliedVersion == newVersion then
		return
	end
	isUpdating = true
	lastAppliedVersion = newVersion

	versionStatusValue.Text = "Atualizando para v" .. newVersion .. "..."
	versionStatusValue.TextColor3 = Color3.fromRGB(115, 225, 165)

	local loader = loadstring or (getgenv and getgenv().loadstring)
	if typeof(loader) ~= "function" then
		versionStatusValue.Text = "v" .. CURRENT_VERSION .. " (loadstring indisponível)"
		versionStatusValue.TextColor3 = Color3.fromRGB(235, 165, 105)
		isUpdating = false
		return
	end

	local compiled, compileErr = pcall(loader, scriptCode)
	if not compiled or typeof(compileErr) ~= "function" then
		versionStatusValue.Text = "v" .. CURRENT_VERSION .. " (erro no código novo)"
		versionStatusValue.TextColor3 = Color3.fromRGB(235, 130, 130)
		isUpdating = false
		return
	end

	if screenGui then
		screenGui:Destroy()
	end

	local ran, runErr = pcall(compileErr)
	if not ran then
		warn("[AutoUpdater] Falha ao executar nova versão:", runErr)
	end
	isUpdating = false
end

local function checkForUpdate()
	if not UpdateConfig.enabled or isUpdating then
		return
	end

	if UpdateConfig.versionUrl == "" then
		versionStatusValue.Text = "v" .. CURRENT_VERSION .. " (Configure versionUrl)"
		versionStatusValue.TextColor3 = Color3.fromRGB(185, 198, 216)
		return
	end

	local ok, rawBody = httpGetSafe(UpdateConfig.versionUrl)
	if not ok then
		versionStatusValue.Text = "v" .. CURRENT_VERSION .. " (sem conexão/HTTP)"
		versionStatusValue.TextColor3 = Color3.fromRGB(235, 165, 105)
		return
	end

	local remoteVersion: string? = nil
	local remoteScriptUrl: string? = nil

	local decodedOk, decoded = pcall(function()
		return HttpService:JSONDecode(rawBody)
	end)

	if decodedOk and typeof(decoded) == "table" then
		if typeof(decoded.version) == "string" then
			remoteVersion = decoded.version
		end
		if typeof(decoded.scriptUrl) == "string" then
			remoteScriptUrl = decoded.scriptUrl
		end
	else
		local trimmed = string.match(rawBody, "^%s*(.-)%s*$")
		if trimmed and trimmed ~= "" then
			remoteVersion = trimmed
		end
	end

	if not remoteVersion then
		versionStatusValue.Text = "v" .. CURRENT_VERSION .. " (resposta inválida)"
		versionStatusValue.TextColor3 = Color3.fromRGB(235, 165, 105)
		return
	end

	if isRemoteVersionNewer(remoteVersion, CURRENT_VERSION) then
		local targetCodeUrl = remoteScriptUrl or UpdateConfig.scriptUrl
		local okCode, codeBody = httpGetSafe(targetCodeUrl)
		if okCode and codeBody ~= "" then
			applyUpdatedScript(codeBody, remoteVersion)
		else
			versionStatusValue.Text = "Nova v" .. remoteVersion .. " (falha ao baixar)"
			versionStatusValue.TextColor3 = Color3.fromRGB(235, 130, 130)
		end
	else
		versionStatusValue.Text = "v" .. CURRENT_VERSION .. " (Atualizado)"
		versionStatusValue.TextColor3 = Color3.fromRGB(115, 225, 165)
	end
end

-- Funções auxiliares de leitura e formatação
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
	serverIdTitle.Text = copied and "Copiado!" or "Indisponível aqui"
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

local function readNumberFromSources(attrNames: { string }, fallback: number): number
	for _, attrName in ipairs(attrNames) do
		local v1 = workspace:GetAttribute(attrName)
		if typeof(v1) == "number" then
			return v1
		end
		local v2 = ReplicatedStorage:GetAttribute(attrName)
		if typeof(v2) == "number" then
			return v2
		end
		local v3 = player:GetAttribute(attrName)
		if typeof(v3) == "number" then
			return v3
		end
	end
	return fallback
end

local function checkChaliceOrFist(): string
	for _, attrName in ipairs(StatusConfig.chaliceFistAttrCandidates) do
		local a1 = workspace:GetAttribute(attrName)
		if a1 == true or (typeof(a1) == "string" and a1 ~= "") then
			return typeof(a1) == "string" and a1 or "Presente"
		end
		local a2 = ReplicatedStorage:GetAttribute(attrName)
		if a2 == true or (typeof(a2) == "string" and a2 ~= "") then
			return typeof(a2) == "string" and a2 or "Presente"
		end
	end

	for _, plr in ipairs(Players:GetPlayers()) do
		local containers = { plr:FindFirstChild("Backpack"), plr.Character }
		for _, bag in ipairs(containers) do
			if bag then
				for _, toolName in ipairs(StatusConfig.chaliceFistToolNames) do
					if bag:FindFirstChild(toolName) then
						return toolName .. " (" .. plr.Name .. ")"
					end
				end
			end
		end
	end

	return "Não detectado"
end

local function checkSpawnedByNames(nameList: { string }): boolean
	local lowerList = {}
	for _, n in ipairs(nameList) do
		table.insert(lowerList, string.lower(n))
	end

	for _, rootFolder in ipairs(StatusConfig.mapSearchFolders) do
		if rootFolder then
			for _, child in ipairs(rootFolder:GetChildren()) do
				local childLower = string.lower(child.Name)
				for _, targetLower in ipairs(lowerList) do
					if string.find(childLower, targetLower, 1, true) then
						return true
					end
				end
			end
		end
	end
	return false
end

local function setBoolStatusLabel(label: TextLabel, found: boolean, yesText: string, noText: string)
	label.Text = found and yesText or noText
	label.TextColor3 = found and Color3.fromRGB(115, 225, 165) or Color3.fromRGB(238, 243, 250)
end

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

-- Primeiro sub menu: Status
addSubMenu("Status", statusRoot)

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

-- Loop assíncrono de atualização automática em segundo plano
task.spawn(function()
	task.wait(2)
	while screenGui.Parent do
		checkForUpdate()
		task.wait(UpdateConfig.checkInterval)
	end
end)

-- Atualização periódica da aba Status
local sessionStart = os.clock()
local lastUpdate = 0

RunService.Heartbeat:Connect(function()
	if not mainFrame.Visible or not statusRoot.Visible then
		return
	end
	local now = os.clock()
	if now - lastUpdate < 0.35 then
		return
	end
	lastUpdate = now

	sessionTimeValue.Text = formatHMS(now - sessionStart)

	local serverElapsed = workspace.DistributedGameTime
	if serverElapsed <= 0 then
		serverElapsed = now - sessionStart
	end
	serverTimeValue.Text = formatHMS(serverElapsed)

	local currentPlayers = #Players:GetPlayers()
	local maxPlayers = math.max(1, Players.MaxPlayers)
	playersCountValue.Text = string.format("%d/%d", currentPlayers, maxPlayers)

	local doughNpcs = readNumberFromSources(StatusConfig.doughNpcAttrCandidates, 0)
	doughNpcValue.Text = string.format("%d/%d NPCs", math.floor(doughNpcs), StatusConfig.doughNpcGoal)

	local hakiDodges = readNumberFromSources(StatusConfig.hakiDodgeAttrCandidates, 0)
	hakiDodgeValue.Text = string.format("%d/%d", math.floor(hakiDodges), StatusConfig.hakiDodgeGoal)

	chaliceFistValue.Text = checkChaliceOrFist()

	setBoolStatusLabel(
		volcanoValue,
		checkSpawnedByNames(StatusConfig.islandNames.volcano),
		"Spawnada",
		"Não spawnada"
	)
	setBoolStatusLabel(
		kitsuneValue,
		checkSpawnedByNames(StatusConfig.islandNames.kitsune),
		"Spawnada",
		"Não spawnada"
	)
	setBoolStatusLabel(
		mirageValue,
		checkSpawnedByNames(StatusConfig.islandNames.mirage),
		"Spawnada",
		"Não spawnada"
	)
	setBoolStatusLabel(
		leviathanPortalValue,
		checkSpawnedByNames(StatusConfig.islandNames.leviathan),
		"Ativo / Spawnado",
		"Não encontrado"
	)
end)
