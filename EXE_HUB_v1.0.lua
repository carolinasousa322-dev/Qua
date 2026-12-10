-- ===================== EXE HUB v1.0 =====================
-- Blox Fruits · Atualização futura: 2027
-- DEMONSTRAÇÃO VISUAL: todas as funções são simuladas e não alteram o jogo.
-- Local: StarterPlayer > StarterPlayerScripts (LocalScript)

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local C = {
	BG = Color3.fromRGB(0, 0, 0),
	PANEL = Color3.fromRGB(14, 12, 18),
	CARD = Color3.fromRGB(22, 19, 30),
	EDGE = Color3.fromRGB(70, 40, 100),
	TEXT = Color3.fromRGB(240, 240, 245),
	MUTED = Color3.fromRGB(150, 146, 165),
	RED = Color3.fromRGB(255, 45, 75),
	PURPLE = Color3.fromRGB(165, 75, 255),
	GREEN = Color3.fromRGB(60, 220, 120),
	GOLD = Color3.fromRGB(255, 190, 60),
	OFF = Color3.fromRGB(55, 52, 66),
}

local DEMO_NOTE = "Modo demonstração: os recursos abaixo são simulados e não executam ações reais no jogo."

-- ===================== HELPERS =====================
local seq = 0
local function nxt()
	seq += 1
	return seq
end

local function make(class, props, parent)
	local o = Instance.new(class)
	for k, v in pairs(props or {}) do
		o[k] = v
	end
	if parent then
		o.Parent = parent
	end
	return o
end

local function add(p, inst)
	inst.LayoutOrder = nxt()
	inst.Parent = p
	return inst
end

local function corner(o, r)
	make("UICorner", { CornerRadius = UDim.new(0, r or 10) }, o)
	return o
end

local function stroke(o, color, th)
	return make("UIStroke", { Color = color, Thickness = th or 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, o)
end

local function gradient(o, c1, c2, rot)
	return make("UIGradient", { Color = ColorSequence.new(c1, c2), Rotation = rot or 0 }, o)
end

local function tween(o, t, goal)
	TweenService:Create(o, TweenInfo.new(t or 0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), goal):Play()
end

local function text(props, parent)
	local base = {
		BackgroundTransparency = 1,
		Font = Enum.Font.Gotham,
		TextSize = 13,
		TextColor3 = C.TEXT,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextWrapped = true,
		Size = UDim2.new(1, 0, 0, 20),
	}
	for k, v in pairs(props) do
		base[k] = v
	end
	return make("TextLabel", base, parent)
end

local function para(p, str, color)
	return add(p, text({
		Text = str,
		TextColor3 = color or C.MUTED,
		AutomaticSize = Enum.AutomaticSize.Y,
		Size = UDim2.new(1, 0, 0, 0),
	}))
end

local function card(p, title, initial)
	local f = add(p, make("Frame", { Size = UDim2.new(1, 0, 0, 62), BackgroundColor3 = C.CARD, BorderSizePixel = 0 }))
	corner(f)
	stroke(f, C.EDGE)
	text({ Text = title, TextSize = 11, TextColor3 = C.MUTED, Position = UDim2.new(0, 12, 0, 8), Size = UDim2.new(1, -24, 0, 14) }, f)
	local v = text({
		Text = initial or "—",
		Font = Enum.Font.GothamBlack,
		TextSize = 20,
		Position = UDim2.new(0, 12, 0, 24),
		Size = UDim2.new(1, -24, 0, 26),
	}, f)
	return v
end

local function button(p, label, color)
	local b = add(p, make("TextButton", {
		Text = label,
		Font = Enum.Font.GothamBold,
		TextSize = 13,
		TextColor3 = C.TEXT,
		BackgroundColor3 = C.CARD,
		AutoButtonColor = false,
		Size = UDim2.new(1, 0, 0, 40),
		BorderSizePixel = 0,
	}))
	corner(b)
	stroke(b, color or C.PURPLE, 1.2)
	b.MouseEnter:Connect(function()
		tween(b, 0.18, { BackgroundColor3 = Color3.fromRGB(38, 30, 54) })
	end)
	b.MouseLeave:Connect(function()
		tween(b, 0.18, { BackgroundColor3 = C.CARD })
	end)
	return b
end

local function toggleRow(p, title, desc, onChange)
	local row = add(p, make("Frame", { Size = UDim2.new(1, 0, 0, 56), BackgroundColor3 = C.CARD, BorderSizePixel = 0 }))
	corner(row)
	stroke(row, C.EDGE)
	text({
		Text = title,
		Font = Enum.Font.GothamBold,
		TextSize = 14,
		Position = UDim2.new(0, 12, 0, 8),
		Size = UDim2.new(1, -120, 0, 18),
	}, row)
	text({
		Text = desc,
		TextSize = 11,
		TextColor3 = C.MUTED,
		Position = UDim2.new(0, 12, 0, 28),
		Size = UDim2.new(1, -120, 0, 16),
		TextTruncate = Enum.TextTruncate.AtEnd,
	}, row)
	local btn = make("TextButton", {
		Text = "OFF",
		Font = Enum.Font.GothamBold,
		TextSize = 12,
		TextColor3 = C.TEXT,
		BackgroundColor3 = C.OFF,
		AutoButtonColor = false,
		Size = UDim2.new(0, 80, 0, 30),
		Position = UDim2.new(1, -92, 0.5, -15),
		BorderSizePixel = 0,
	}, row)
	corner(btn, 8)
	local on = false
	btn.MouseButton1Click:Connect(function()
		on = not on
		btn.Text = on and "ON" or "OFF"
		tween(btn, 0.2, { BackgroundColor3 = on and C.GREEN or C.OFF })
		onChange(on)
	end)
	return row
end

local function progress(p)
	local bg = add(p, make("Frame", { Size = UDim2.new(1, 0, 0, 10), BackgroundColor3 = C.OFF, BorderSizePixel = 0 }))
	corner(bg, 5)
	local fill = make("Frame", { Size = UDim2.new(0, 0, 1, 0), BackgroundColor3 = C.PURPLE, BorderSizePixel = 0 }, bg)
	corner(fill, 5)
	gradient(fill, C.RED, C.PURPLE, 0)
	return function(scale)
		tween(fill, 0.6, { Size = UDim2.new(math.clamp(scale, 0, 1), 0, 1, 0) })
	end
end

local function pageHeader(p, title, sub, badgeText, badgeColor)
	local row = add(p, make("Frame", { Size = UDim2.new(1, 0, 0, 72), BackgroundTransparency = 1 }))
	text({ Text = title, Font = Enum.Font.GothamBlack, TextSize = 20, Size = UDim2.new(1, 0, 0, 26) }, row)
	text({ Text = sub, TextSize = 12, TextColor3 = C.MUTED, Position = UDim2.new(0, 0, 0, 28), Size = UDim2.new(1, 0, 0, 16) }, row)
	local badge = text({
		Text = "  " .. badgeText .. "  ",
		Font = Enum.Font.GothamBold,
		TextSize = 11,
		TextColor3 = badgeColor,
		TextXAlignment = Enum.TextXAlignment.Center,
		BackgroundColor3 = badgeColor,
		BackgroundTransparency = 0.82,
		Position = UDim2.new(0, 0, 0, 48),
		Size = UDim2.new(0, 0, 0, 18),
		AutomaticSize = Enum.AutomaticSize.X,
	}, row)
	corner(badge, 9)
	stroke(badge, badgeColor, 1)
end

-- ===================== ROOT GUI =====================
local screenGui = make("ScreenGui", {
	Name = "EXEHub",
	ResetOnSpawn = false,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}, playerGui)

local alive = true

local main = make("Frame", {
	Name = "Main",
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.new(0.5, 0, 0.5, 0),
	Size = UDim2.new(0.94, 0, 0.9, 0),
	BackgroundColor3 = C.BG,
	ClipsDescendants = true,
}, screenGui)
corner(main, 14)
make("UISizeConstraint", { MaxSize = Vector2.new(780, 480) }, main)
gradient(stroke(main, C.RED, 2), C.RED, C.PURPLE, 45)

-- Top bar
local topBar = make("Frame", {
	Name = "TopBar",
	Size = UDim2.new(1, 0, 0, 46),
	BackgroundColor3 = C.PANEL,
	BorderSizePixel = 0,
}, main)

local logo = text({
	Text = "EXE HUB",
	Font = Enum.Font.GothamBlack,
	TextSize = 20,
	TextColor3 = Color3.new(1, 1, 1),
	Position = UDim2.new(0, 14, 0, 0),
	Size = UDim2.new(0, 110, 1, 0),
}, topBar)
gradient(logo, C.RED, C.PURPLE, 0)

text({
	Text = player.DisplayName .. "  ·  Online  ·  v1.0",
	TextSize = 12,
	TextColor3 = C.MUTED,
	Position = UDim2.new(0, 128, 0, 0),
	Size = UDim2.new(1, -210, 1, 0),
	TextTruncate = Enum.TextTruncate.AtEnd,
}, topBar)

local btnMin = make("TextButton", {
	Text = "–",
	Font = Enum.Font.GothamBold,
	TextSize = 18,
	TextColor3 = C.TEXT,
	BackgroundColor3 = C.CARD,
	AutoButtonColor = false,
	Size = UDim2.new(0, 28, 0, 28),
	Position = UDim2.new(1, -72, 0.5, -14),
	BorderSizePixel = 0,
}, topBar)
corner(btnMin, 8)
stroke(btnMin, C.PURPLE, 1)

local btnClose = make("TextButton", {
	Text = "×",
	Font = Enum.Font.GothamBold,
	TextSize = 18,
	TextColor3 = C.TEXT,
	BackgroundColor3 = C.CARD,
	AutoButtonColor = false,
	Size = UDim2.new(0, 28, 0, 28),
	Position = UDim2.new(1, -38, 0.5, -14),
	BorderSizePixel = 0,
}, topBar)
corner(btnClose, 8)
stroke(btnClose, C.RED, 1)

make("Frame", {
	Size = UDim2.new(1, 0, 0, 1),
	Position = UDim2.new(0, 0, 1, -1),
	BackgroundColor3 = C.EDGE,
	BorderSizePixel = 0,
}, topBar)

-- Body
local body = make("Frame", {
	Name = "Body",
	Position = UDim2.new(0, 0, 0, 46),
	Size = UDim2.new(1, 0, 1, -46),
	BackgroundTransparency = 1,
}, main)

local sidebar = make("Frame", {
	Name = "Sidebar",
	Size = UDim2.new(0, 150, 1, -16),
	Position = UDim2.new(0, 8, 0, 8),
	BackgroundColor3 = C.PANEL,
	BorderSizePixel = 0,
}, body)
corner(sidebar)
make("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }, sidebar)
make("UIPadding", { PaddingTop = UDim.new(0, 8), PaddingLeft = UDim.new(0, 6), PaddingRight = UDim.new(0, 6) }, sidebar)

local content = make("Frame", {
	Name = "Content",
	Position = UDim2.new(0, 166, 0, 8),
	Size = UDim2.new(1, -176, 1, -16),
	BackgroundTransparency = 1,
}, body)

-- ===================== PAGES =====================
local pages = {}
local navBtns = {}

local function newPage(key)
	local p = make("ScrollingFrame", {
		Name = key,
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ScrollBarThickness = 3,
		ScrollBarImageColor3 = C.PURPLE,
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		CanvasSize = UDim2.new(0, 0, 0, 0),
		Visible = false,
	}, content)
	make("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }, p)
	make("UIPadding", { PaddingRight = UDim.new(0, 8), PaddingTop = UDim.new(0, 2), PaddingBottom = UDim.new(0, 8) }, p)
	pages[key] = p
	return p
end

local UI = {}
local stats = { cycles = 0, presents = 0, chests = 0, fruits = 0, raids = 0 }

-- ----- MAIN MENU -----
local home = newPage("home")
pageHeader(home, "Menu Principal", "Selecione uma categoria no menu lateral.", "Demonstração", C.GREEN)
card(home, "Jogador", player.DisplayName .. " (@" .. player.Name .. ")")
card(home, "Status do Hub", "Online · Demonstração")
card(home, "Versão atual", "1.0 — 2026")
card(home, "Próxima atualização", "2027")
para(home, DEMO_NOTE)

-- ----- 1. FARM -----
local farm = newPage("farm")
pageHeader(farm, "1 · FARM", "Auto Farm, Level, Mastery e Boss (simulados)", "Disponível na demonstração", C.GREEN)
para(farm, DEMO_NOTE)
UI.farmStatus = card(farm, "Status do farm", "Parado")
UI.farmCycles = card(farm, "Ciclos simulados", "0")
local setFarmProgress = progress(farm)

local farmFlags = { auto = false, level = false, mastery = false, boss = false }
local animProgress = true

local function farmActive()
	return farmFlags.auto or farmFlags.level or farmFlags.mastery or farmFlags.boss
end

local function refreshFarm()
	local any = farmActive()
	UI.farmStatus.Text = any and "Ativo (simulado)" or "Parado"
	UI.farmStatus.TextColor3 = any and C.GREEN or C.TEXT
end

toggleRow(farm, "Auto Farm (simulado)", "Simula ciclos de farm automático", function(v) farmFlags.auto = v refreshFarm() end)
toggleRow(farm, "Level Farm (simulado)", "Simula progresso de nível", function(v) farmFlags.level = v refreshFarm() end)
toggleRow(farm, "Mastery Farm (simulado)", "Simula progresso de maestria", function(v) farmFlags.mastery = v refreshFarm() end)
toggleRow(farm, "Boss Farm (simulado)", "Simula ciclos de chefe", function(v) farmFlags.boss = v refreshFarm() end)

text({ Text = "Configurações de demonstração", Font = Enum.Font.GothamBold, TextSize = 14, Size = UDim2.new(1, 0, 0, 22) }, farm)
add(farm, farm:FindFirstChild("Configurações de demonstração") or farm:GetChildren()[#farm:GetChildren()])
toggleRow(farm, "Barra de progresso visual", "Mostra a animação de progresso", function(v) animProgress = v end)
local resetFarm = button(farm, "Resetar demonstração", C.RED)
resetFarm.MouseButton1Click:Connect(function()
	stats.cycles = 0
	setFarmProgress(0)
end)

-- ----- 2. CHRISTMAS EVENT -----
local xmas = newPage("christmas")
pageHeader(xmas, "2 · CHRISTMAS EVENT", "Evento de Natal (demonstração)", "Disponível na demonstração", C.GREEN)
para(xmas, DEMO_NOTE)
UI.eventStatus = card(xmas, "Event Status", "Ativo — demonstração")
card(xmas, "Event Information", "Presentes ilustrativos, sem recompensas reais")
UI.presents = card(xmas, "Present Counter (simulado)", "0")
local openPresent = button(xmas, "Abrir presente (simulado)", C.GOLD)
openPresent.MouseButton1Click:Connect(function()
	stats.presents += 1
	UI.presents.Text = tostring(stats.presents)
end)

local snowOn = false
local snowLayer = add(xmas, make("Frame", {
	Size = UDim2.new(1, 0, 0, 140),
	BackgroundTransparency = 1,
	ClipsDescendants = true,
}))

local function spawnFlake()
	local f = make("Frame", {
		Size = UDim2.new(0, 4, 0, 4),
		Position = UDim2.new(math.random(), 0, 0, -6),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BackgroundTransparency = 0.25,
		BorderSizePixel = 0,
	}, snowLayer)
	corner(f, 4)
	local dur = 3 + math.random() * 2
	tween(f, dur, { Position = UDim2.new(f.Position.X.Scale, 0, 1, 6) })
	task.delay(dur + 0.5, function()
		f:Destroy()
	end)
end

local function runSnow()
	while alive and snowOn and snowLayer.Parent do
		spawnFlake()
		task.wait(0.4)
	end
end

toggleRow(xmas, "Efeitos visuais de Natal", "Neve decorativa dentro da página", function(v)
	snowOn = v
	if v then
		task.spawn(runSnow)
	end
end)

-- ----- 3. CHEST FARM -----
local chest = newPage("chest")
pageHeader(chest, "3 · CHEST FARM", "Chest Finder, contador e informações (simulados)", "Disponível na demonstração", C.GREEN)
para(chest, DEMO_NOTE)
UI.chestStatus = card(chest, "Farm Status", "Parado")
UI.chestCount = card(chest, "Chest Counter (simulado)", "0")
local chestInfo = para(chest, "Chest Information: os baús encontrados nesta demonstração aparecem aqui.", C.TEXT)

local chestFarmOn = false
toggleRow(chest, "Farm de baús (simulado)", "Simula a busca automática por baús", function(v)
	chestFarmOn = v
	UI.chestStatus.Text = v and "Ativo (simulado)" or "Parado"
	UI.chestStatus.TextColor3 = v and C.GREEN or C.TEXT
end)

local chestFlavors = {
	"Baú comum encontrado (simulado)",
	"Baú raro encontrado (simulado)",
	"Baú lendário encontrado (simulado)",
}
local findChest = button(chest, "Procurar baú (simulado)", C.PURPLE)
findChest.MouseButton1Click:Connect(function()
	stats.chests += 1
	UI.chestCount.Text = tostring(stats.chests)
	local flavor = chestFlavors[((stats.chests - 1) % #chestFlavors) + 1]
	chestInfo.Text = flavor
end)

-- ----- 4. FRUITS AND RAIDS -----
local fruits = newPage("fruits")
pageHeader(fruits, "4 · FRUITS AND RAIDS", "Frutas e raids — painel ilustrativo", "Somente simulação", C.GREEN)
para(fruits, DEMO_NOTE)
UI.fruitCount = card(fruits, "Frutas simuladas", "0")
UI.raidCount = card(fruits, "Raids simuladas", "0")

local fruitButton = button(fruits, "Simular fruta encontrada", C.PURPLE)
fruitButton.MouseButton1Click:Connect(function()
	stats.fruits += 1
	UI.fruitCount.Text = tostring(stats.fruits)
end)

local raidButton = button(fruits, "Simular raid concluída", C.RED)
raidButton.MouseButton1Click:Connect(function()
	stats.raids += 1
	UI.raidCount.Text = tostring(stats.raids)
end)

-- ----- 5. VISUAL ADMIN -----
local visual = newPage("visual")
pageHeader(visual, "5 · VISUAL ADMIN", "Aparência demonstrativa — sem permissões administrativas", "Visual", C.GOLD)
para(visual, "Esta página apenas altera indicadores desta interface. Ela não concede comandos, permissões ou privilégios no Roblox.")
local adminStatus = card(visual, "Status visual", "Desativado")
toggleRow(visual, "Ativar modo visual", "Muda somente o indicador desta página", function(v)
	adminStatus.Text = v and "Ativado (visual)" or "Desativado"
	adminStatus.TextColor3 = v and C.GREEN or C.TEXT
end)
card(visual, "Permissões reais", "Nenhuma")
card(visual, "Ações administrativas", "Não disponíveis nesta demonstração")

-- ----- 6. SETTINGS -----
local settings = newPage("settings")
pageHeader(settings, "6 · SETTINGS", "Configurações da interface", "Preferências", C.PURPLE)
para(settings, "As opções abaixo controlam somente elementos visuais do EXE HUB.")
local showDemoNotice = true
local showUserName = true
local settingsStatus = card(settings, "Estado das configurações", "Padrão")

toggleRow(settings, "Aviso de demonstração", "Alterna o aviso nas páginas", function(v)
	showDemoNotice = v
	settingsStatus.Text = "Configuração atualizada"
end)
toggleRow(settings, "Nome no cabeçalho", "Alterna a exibição do nome do jogador", function(v)
	showUserName = v
	local label = topBar:FindFirstChildWhichIsA("TextLabel")
	if label then
		label.Text = v and (player.DisplayName .. "  ·  Online  ·  v1.0") or "EXE HUB  ·  v1.0"
	end
	settingsStatus.Text = "Configuração atualizada"
end)

local resetAll = button(settings, "Resetar contadores da demonstração", C.RED)
resetAll.MouseButton1Click:Connect(function()
	stats.cycles = 0
	stats.presents = 0
	stats.chests = 0
	stats.fruits = 0
	stats.raids = 0
	UI.presents.Text = "0"
	UI.chestCount.Text = "0"
	UI.fruitCount.Text = "0"
	UI.raidCount.Text = "0"
	UI.farmCycles.Text = "0"
	setFarmProgress(0)
	settingsStatus.Text = "Contadores resetados"
end)

-- ----- 7. CREDITS -----
local credits = newPage("credits")
pageHeader(credits, "7 · CREDITS", "Informações do projeto", "EXE HUB", C.PURPLE)
card(credits, "Nome", "EXE HUB")
card(credits, "Versão", "1.0")
card(credits, "Projeto", "Demonstração visual")
card(credits, "Atualização planejada", "2027")
para(credits, "Criado como uma interface de demonstração em Lua para Roblox.")
para(credits, "Todas as funções de Farm, Christmas Event, Chest Farm, Fruits and Raids e Visual Admin são simuladas. Nenhuma delas interage com o jogo, coleta itens ou altera o progresso da conta.")

-- ===================== NAVIGATION =====================
local pageOrder = {
	{ key = "home", label = "⌂  Main Menu" },
	{ key = "farm", label = "1  Farm" },
	{ key = "christmas", label = "2  Christmas Event" },
	{ key = "chest", label = "3  Chest Farm" },
	{ key = "fruits", label = "4  Fruits And Raids" },
	{ key = "visual", label = "5  Visual Admin" },
	{ key = "settings", label = "6  Settings" },
	{ key = "credits", label = "7  Credits" },
}

local currentPage = nil
local function showPage(key)
	if not pages[key] then
		return
	end
	for pageKey, page in pairs(pages) do
		page.Visible = (pageKey == key)
	end
	for pageKey, navButton in pairs(navBtns) do
		local selected = pageKey == key
		navButton.BackgroundColor3 = selected and Color3.fromRGB(42, 27, 58) or C.CARD
		local outline = navButton:FindFirstChildWhichIsA("UIStroke")
		if outline then
			outline.Color = selected and C.RED or C.EDGE
		end
	end
	currentPage = key
end

for _, item in ipairs(pageOrder) do
	local nav = make("TextButton", {
		Name = "Nav_" .. item.key,
		Text = item.label,
		Font = Enum.Font.GothamBold,
		TextSize = 11,
		TextColor3 = C.TEXT,
		TextXAlignment = Enum.TextXAlignment.Left,
		BackgroundColor3 = C.CARD,
		AutoButtonColor = false,
		Size = UDim2.new(1, 0, 0, 34),
		BorderSizePixel = 0,
	}, sidebar)
	corner(nav, 8)
	stroke(nav, C.EDGE, 1)
	nav.MouseButton1Click:Connect(function()
		showPage(item.key)
	end)
	navBtns[item.key] = nav
end

showPage("home")

-- ===================== WINDOW CONTROLS =====================
local minimized = false
btnMin.MouseButton1Click:Connect(function()
	minimized = not minimized
	body.Visible = not minimized
	main.Size = minimized and UDim2.new(0.94, 0, 0, 46) or UDim2.new(0.94, 0, 0.9, 0)
	btnMin.Text = minimized and "+" or "–"
end)

btnClose.MouseButton1Click:Connect(function()
	alive = false
	snowOn = false
	screenGui:Destroy()
end)

-- ===================== DEMO LOOP =====================
task.spawn(function()
	while alive and screenGui.Parent do
		task.wait(1)
		if farmActive() then
			stats.cycles += 1
			UI.farmCycles.Text = tostring(stats.cycles)
			if animProgress then
				setFarmProgress((stats.cycles % 10) / 10)
			end
		end
	end
end)

-- Finalização
print("EXE HUB v1.0 carregado em modo demonstração.")
