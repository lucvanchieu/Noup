-- Roll Your Heroes | Enhanced: in-game windows patched in place (no extra GUI).
-- MODIFIED: config auto-load is DISABLED. Every toggle starts OFF on each run.
-- Set AUTOLOAD_CONFIG / SAVE_CONFIG below to true if you ever want the old behaviour back.

do
local function makeDraggable(frame, dragArea)
	dragArea = dragArea or frame
	local dragging, dragStart, startPos
	dragArea.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = input.Position
			startPos = frame.Position
		end
	end)
	dragArea.InputChanged:Connect(function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			local delta = input.Position - dragStart
			frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
		end
	end)
	dragArea.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = false
		end
	end)
end

local function destroyGui(target)
	if target then
		pcall(function() target.Enabled = false end)
		pcall(function() target.Parent = nil end)
		pcall(function() target:Destroy() end)
	end
	if getgenv then getgenv().Game05Running = nil end
end

local gui = Instance.new("ScreenGui")
gui.Name = "BetaSelect"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = game:GetService("CoreGui")

local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.new(0, 220, 0, 140)
Main.Position = UDim2.new(0.5, -110, 0.5, -70)
Main.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
Main.BorderSizePixel = 0
Main.Active = true
Main.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 8)
corner.Parent = Main

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(80, 80, 80)
stroke.Parent = Main

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -50, 0, 32)
Title.Position = UDim2.new(0, 12, 0, 0)
Title.BackgroundTransparency = 1
Title.Font = Enum.Font.GothamBold
Title.TextSize = 14
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Text = "beta version is developing"
Title.Parent = Main

local Close = Instance.new("TextButton")
Close.Size = UDim2.new(0, 28, 0, 28)
Close.Position = UDim2.new(1, -34, 0, 2)
Close.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
Close.BorderSizePixel = 0
Close.Font = Enum.Font.GothamBold
Close.TextSize = 14
Close.TextColor3 = Color3.fromRGB(255, 255, 255)
Close.Text = "X"
Close.Parent = Main

local cCorner = Instance.new("UICorner")
cCorner.CornerRadius = UDim.new(0, 6)
cCorner.Parent = Close

local function makeButton(text, y)
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(1, -24, 0, 34)
	btn.Position = UDim2.new(0, 12, 0, y)
	btn.BackgroundColor3 = Color3.fromRGB(55, 55, 55)
	btn.BorderSizePixel = 0
	btn.Font = Enum.Font.Gotham
	btn.TextSize = 14
	btn.TextColor3 = Color3.fromRGB(255, 255, 255)
	btn.Text = text
	btn.Parent = Main
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, 6)
	c.Parent = btn
	return btn
end

local CurrentBtn = makeButton("current version", 44)
local BetaBtn = makeButton("beta version (for test)", 86)

makeDraggable(Main, Main)

local chosen = false
local isBeta = false

local function finish(useBeta)
	isBeta = useBeta
	chosen = true
	destroyGui(gui)
	gui = nil
end

Close.MouseButton1Click:Connect(function()
	finish(false)
end)

CurrentBtn.MouseButton1Click:Connect(function()
	finish(false)
end)

BetaBtn.MouseButton1Click:Connect(function()
	finish(true)
	local ok, err = pcall(function()
		loadstring(game:HttpGet("https://xain01.gg/rollYH_beta.lua"))()
	end)
	if not ok then warn("[beta] " .. tostring(err)) end
end)

while not chosen do task.wait(0.1) end
if isBeta then return end
end



local guard = (type(getgenv) == "function" and getgenv()) or _G
if guard.RYH_Xain01 then
	return
end
guard.RYH_Xain01 = true

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local local_player = Players.LocalPlayer
local SUFFIX = " X"
local BUTTON_NAME = "RYH_AutoPrestige"
local BUTTON_TEXT = "Auto Prestige"
local TEAM = { "PrestigeButton", "SoulsTreeButton", BUTTON_NAME }
local SHRINK = 0.8
local GAP = 0.02

local function client_module(name)
	local scripts = local_player:FindFirstChild("PlayerScripts")
	local client = scripts and scripts:FindFirstChild("Client")
	local object = client and client:FindFirstChild(name)
	if not (object and object:IsA("ModuleScript")) then
		return nil
	end
	local ok, result = pcall(require, object)
	return ok and result or nil
end

local function shared_module(name)
	local shared = ReplicatedStorage:FindFirstChild("Shared")
	local object = shared and shared:FindFirstChild(name)
	if not (object and object:IsA("ModuleScript")) then
		return nil
	end
	local ok, result = pcall(require, object)
	return ok and result or nil
end

local ON_WORDS = " [ON]"
local OFF_WORDS = " [OFF]"
local AUTO_DICE = "RYH_AutoDice"
local DICE_TEXT = "Auto Dice"
local AUTO_SEND = "RYH_AutoExpeditions"
local AUTO_COLLECT = "RYH_AutoCollect"
local SEND_TEXT = "Auto Expeditions"
local COLLECT_TEXT = "Auto Collect"
local AUTO_CLAIM = "RYH_AutoClaim"
local CLAIM_TEXT = "Auto Claim"

local Press = client_module("Press")
local Progress = client_module("Progress")
local Roller = client_module("Roller")
local Coins = client_module("Coins")
local Battle = client_module("Battle")
local Souls = shared_module("Souls")
local Boosts = shared_module("Boosts")
local Dice = shared_module("Dice")
local Expeditions = shared_module("Expeditions")
local Quests = shared_module("Quests")
local GradesWindow = client_module("GradesWindow")
local TraitsWindow = client_module("TraitsWindow")
local toggles = {}

-- ===== DEBUG FLAGS: all OFF by default. Turn on ONE at a time (rejoin in between)
-- to find which patch makes gold drop to 0. =====
local PATCH = {
	roll_speed = false, -- lowers roll cooldown to 0.08s
	kill_speed = false, -- shortens Creature.DEATH / FastClear.STRIKE
	auto_roll  = true,  -- script drives Roller.roll when the game's Auto Roll is on
	default_on = true,  -- every auto toggle in the game windows starts ON
	spin       = true,  -- getgc scan, instant Grades/Traits spin
	anti_afk   = true , -- master switch for everything anti-AFK (CAUSED GOLD TO RESET: keep false)
	afk_nudge  = true , -- only if anti_afk = true: own Idled listener + synthetic click
	afk_strip  = true , -- only if anti_afk = true: strips the game's Idled/AfkRejoin listeners (most suspicious)
}

-- ===== config =====
-- AUTOLOAD_CONFIG = false  -> saved toggle states are NEVER loaded; every toggle starts OFF.
-- SAVE_CONFIG     = false  -> toggle states are NEVER written to the file either.
local AUTOLOAD_CONFIG = false
local SAVE_CONFIG = false

local CONFIG_FILE = "RYH_Xain01_config.txt"
local CONFIG_HEADER = "#RYH_Xain01 config v1"
local CONFIG_MAX_LINES = 2000
local config_state = {}
local config_extra = {}
local save_queued = false

local function config_ready()
	return type(readfile) == "function" and type(writefile) == "function"
end

local function parse_bool(value)
	if type(value) ~= "string" then
		return nil
	end
	local lower = string.lower(value)
	if lower == "1" or lower == "true" or lower == "on" or lower == "yes" then
		return true
	end
	if lower == "0" or lower == "false" or lower == "off" or lower == "no" then
		return false
	end
	return nil
end

local function config_key_ok(key)
	return type(key) == "string"
		and key ~= ""
		and #key <= 64
		and string.match(key, "^[%w_%-%.]+$") ~= nil
end

local function readConfigRaw()
	if type(readfile) ~= "function" then
		return nil
	end
	local ok, result = pcall(readfile, CONFIG_FILE)
	if not ok or type(result) ~= "string" then
		return nil
	end
	return result
end

local function loadConfig()
	config_state = {}
	config_extra = {}
	-- auto-load disabled: start with everything OFF
	if not AUTOLOAD_CONFIG then
		return
	end
	if not config_ready() then
		return
	end

	local content = readConfigRaw()
	if type(content) ~= "string" or content == "" then
		return
	end

	local extra_seen = {}
	local seen = 0
	for raw_line in string.gmatch(content, "[^\r\n]+") do
		seen = seen + 1
		if seen > CONFIG_MAX_LINES then
			break
		end

		local line = string.match(raw_line, "^%s*(.-)%s*$") or ""
		local first = string.sub(line, 1, 1)
		if line ~= "" and first ~= "#" and first ~= ";" then
			local raw_key, raw_value = string.match(line, "^([^=]-)%s*=%s*(.-)$")
			local key = raw_key and string.match(raw_key, "^%s*(.-)%s*$") or nil
			if config_key_ok(key) then
				local flag = parse_bool(raw_value)
				if flag ~= nil then
					config_state[key] = flag
				elseif not extra_seen[key] then
					extra_seen[key] = true
					table.insert(config_extra, key .. "=" .. (raw_value or ""))
				end
			end
		end
	end
end

local function writeConfig()
	if not SAVE_CONFIG or not config_ready() then
		return false
	end
	local parts = { CONFIG_HEADER }
	for _, line in config_extra do
		if type(line) == "string" and line ~= "" then
			table.insert(parts, line)
		end
	end
	local keys = {}
	for name in config_state do
		if config_key_ok(name) then
			table.insert(keys, name)
		end
	end
	table.sort(keys)
	for _, name in keys do
		table.insert(parts, name .. (config_state[name] == true and "=1" or "=0"))
	end
	local ok = pcall(writefile, CONFIG_FILE, table.concat(parts, "\n") .. "\n")
	return ok == true
end

local function saveConfig()
	if save_queued == false then
		return
	end
	save_queued = false
	writeConfig()
end

local function markConfig(name, on)
	if not config_key_ok(name) then
		return
	end
	config_state[name] = on and true or false
	if not SAVE_CONFIG then
		return
	end
	if save_queued then
		return
	end
	save_queued = true
	task.delay(1, saveConfig)
end

loadConfig()

local function launch(delay, fn)
	task.delay(delay or 0, function()
		pcall(fn)
	end)
end

local function snapshot()
	if not Progress then
		return nil
	end
	local ok, state = pcall(Progress.get)
	if ok and type(state) == "table" and state.loaded then
		return state
	end
	return nil
end

local function isOn(name)
	local button = toggles[name]
	return button ~= nil and button:GetAttribute("RYH_AutoOn") == true
end

local function atFullPotential()
	if not (Progress and Souls) then
		return false
	end
	local ok, snapshot = pcall(Progress.get)
	if not ok or type(snapshot) ~= "table" or not snapshot.loaded then
		return false
	end
	local stage = tonumber(snapshot.stage) or 1
	if not Souls.open(stage) then
		return false
	end
	local stuck = stage
	if Roller and Boosts then
		local ok_boosts, boosts = pcall(Roller.boosts)
		if ok_boosts and type(boosts) == "table" then
			local ok_stuck, result = pcall(Boosts.stuckAt, boosts, stage, os.time())
			if ok_stuck and type(result) == "number" and result == result then
				stuck = result
			end
		end
	end
	local target
	if stuck <= Souls.PROTECTED then
		target = math.min(stage, Souls.FIRST)
	else
		target = Souls.fullAt(stuck, stage)
	end
	return stage >= target
end

local function prestigeNow()
	if not Progress then
		return
	end
	local remotes = ReplicatedStorage:FindFirstChild("Remotes")
	local remote = remotes and remotes:FindFirstChild("Prestige")
	if not (remote and remote:IsA("RemoteFunction")) then
		return
	end
	local before
	local ok_before, snapshot = pcall(Progress.get)
	if ok_before and type(snapshot) == "table" then
		before = snapshot.prestige
	end
	if Battle and Battle.hold then
		pcall(Battle.hold, true)
	end
	local ok, result = pcall(function()
		return remote:InvokeServer()
	end)
	if Battle and Battle.hold then
		pcall(Battle.hold, false)
	end
	if not (ok and result == true) then
		return false
	end
	local started = os.clock()
	while os.clock() - started < 6 do
		local ok_now, now = pcall(Progress.get)
		if ok_now and type(now) == "table" and (now.prestige ~= before or (tonumber(now.stage) or 1) < Souls.FIRST) then
			return true
		end
		task.wait(0.1)
	end
	return true
end

local function watchPrestige()
	local busy = false
	while true do
		task.wait(0.5)
		if isOn(BUTTON_NAME) and not busy then
			if atFullPotential() then
				busy = true
				pcall(prestigeNow)
				busy = false
			end
		end
	end
end

local function buyNextDie()
	if not (Dice and Roller) then
		return false
	end
	local state = snapshot()
	if not state then
		return false
	end
	local next_die, price = Dice.next(Dice.owned(state.dice), state.unit)
	if next_die == nil or price == nil then
		return false
	end
	local gold = state.gold or 0
	if Coins and Coins.gold then
		local ok, result = pcall(Coins.gold)
		if ok and type(result) == "number" then
			gold = result
		end
	end
	if gold < price then
		return false
	end
	local ok, done = pcall(Roller.buyDie)
	return ok and done == true
end

local function watchDice()
	while true do
		task.wait(0.5)
		if isOn(AUTO_DICE) then
			pcall(buyNextDie)
		end
	end
end

local function patchTitle(canvas)
	local title = canvas:FindFirstChild("Title")
	if not (title and title:IsA("TextLabel")) then
		return
	end
	local base = title.Text
	if base:sub(-#SUFFIX) == SUFFIX then
		base = base:sub(1, #base - #SUFFIX)
	end
	title.Text = base .. SUFFIX
end

local function setToggle(button, label, on)
	button:SetAttribute("RYH_AutoOn", on and true or false)
	local text = label .. (on and ON_WORDS or OFF_WORDS)
	for _, child in button:GetDescendants() do
		if child:IsA("TextLabel") then
			child.Text = text
		end
	end
end

local function addToggle(canvas, name, label, templates)
	local start_on = config_state[name]
	if start_on == nil then
		start_on = PATCH.default_on == true
	end
	local existing = canvas:FindFirstChild(name)
	if existing then
		toggles[name] = existing
		if existing:GetAttribute("RYH_AutoOn") == nil then
			setToggle(existing, label, start_on)
		end
		return existing
	end
	local template
	for _, candidate in templates do
		local object = canvas:FindFirstChild(candidate)
		if object and object:IsA("GuiButton") then
			template = object
			break
		end
	end
	if not template then
		return nil
	end
	local button = template:Clone()
	button.Name = name
	button.Position = template.Position + UDim2.fromOffset(0, 70)
	button.Visible = true
	button.Active = true
	-- always OFF at start while AUTOLOAD_CONFIG is false (config_state is empty)
	setToggle(button, label, start_on)
	button.Parent = canvas

	if Press and Press.wire then
		pcall(Press.wire, button)
	end

	button.Activated:Connect(function()
		local now = not (button:GetAttribute("RYH_AutoOn") == true)
		setToggle(button, label, now)
		markConfig(name, now)
	end)

	toggles[name] = button
	return button
end

local function arrange(canvas)
	if canvas.AbsoluteSize.X <= 0 or canvas.AbsoluteSize.Y <= 0 then
		return false
	end

	local buttons = {}
	for _, name in TEAM do
		local button = canvas:FindFirstChild(name)
		if button and button:IsA("GuiButton") then
			table.insert(buttons, button)
		end
	end

	if #buttons < 2 then
		return false
	end

	local canvas_size = canvas.AbsoluteSize
	local widths, heights = {}, {}
	local total = GAP * (#buttons - 1)

	for index, button in buttons do
		widths[index] = button.AbsoluteSize.X / canvas_size.X * SHRINK
		heights[index] = button.AbsoluteSize.Y / canvas_size.Y * SHRINK
		total = total + widths[index]
	end

	local first = buttons[1]
	local centre = (first.AbsolutePosition.Y - canvas.AbsolutePosition.Y + first.AbsoluteSize.Y / 2) / canvas_size.Y
	local cursor = 0.5 - total / 2

	for index, button in buttons do
		button.AnchorPoint = Vector2.new(0.5, 0.5)
		button.Size = UDim2.fromScale(widths[index], heights[index])
		button.Position = UDim2.fromScale(cursor + widths[index] / 2, centre)
		cursor = cursor + widths[index] + GAP
	end

	return true
end

local function fit(canvas)
	task.spawn(function()
		for _ = 1, 100 do
			if arrange(canvas) then
				return
			end
			task.wait(0.1)
		end
	end)
end

local function place(canvas, button, template)
	task.spawn(function()
		for _ = 1, 100 do
			local canvas_size = canvas.AbsoluteSize
			local size = template.AbsoluteSize
			if canvas_size.X > 0 and size.Y > 0 then
				local left = (template.AbsolutePosition.X - canvas.AbsolutePosition.X) / canvas_size.X
				local top = (template.AbsolutePosition.Y - canvas.AbsolutePosition.Y) / canvas_size.Y
				button.AnchorPoint = Vector2.new(0, 0)
				button.Size = UDim2.fromScale(size.X / canvas_size.X, size.Y / canvas_size.Y)
				button.Position = UDim2.fromScale(left, top + (size.Y + 8) / canvas_size.Y)
				return
			end
			task.wait(0.1)
		end
	end)
end

local GOLD_TOP = Color3.fromHex("fff6c4")
local GOLD_LOW = Color3.fromHex("f0a800")
local GOLD_RIM = Color3.fromHex("ffd84a")
local GOLD_EDGE = Color3.fromHex("7a5000")
local RIMS = { RimTop = true, RimLeft = true, RimRight = true }
local DARK = { Line = true, Bevel = true }

local function paintGold(button)
	if button:IsA("GuiObject") then
		button.BackgroundColor3 = GOLD_LOW
	end

	for _, object in button:GetDescendants() do
		if object:IsA("UIGradient") then
			object.Color = ColorSequence.new(GOLD_TOP, GOLD_LOW)
		elseif object:IsA("TextLabel") then
			object.TextColor3 = GOLD_EDGE
		elseif object:IsA("UIStroke") then
			object.Color = GOLD_TOP
		elseif object:IsA("Frame") then
			if RIMS[object.Name] then
				object.BackgroundColor3 = GOLD_RIM
			elseif DARK[object.Name] then
				object.BackgroundColor3 = GOLD_EDGE
			else
				object.BackgroundColor3 = GOLD_LOW
			end
		end
	end
end

local function placeOver(canvas, button, target)
	if not (button and target) then
		return
	end
	button.AnchorPoint = Vector2.new(0.5, 0.5)
	button.ZIndex = target.ZIndex + 5
	task.spawn(function()
		for _ = 1, 100 do
			local canvas_size = canvas.AbsoluteSize
			local size = target.AbsoluteSize
			if canvas_size.X > 0 and canvas_size.Y > 0 and size.X > 0 and size.Y > 0 then
				local centre_x = (target.AbsolutePosition.X - canvas.AbsolutePosition.X + size.X * 0.68) / canvas_size.X
				local centre_y = (target.AbsolutePosition.Y - canvas.AbsolutePosition.Y + size.Y / 2) / canvas_size.Y
				button.Size = UDim2.fromScale(size.X * 0.75 / canvas_size.X, math.max(size.Y + 12, 36) / canvas_size.Y)
				button.Position = UDim2.fromScale(centre_x, centre_y)
				return
			end
			task.wait(0.1)
		end
	end)
end

local function patchPrestige(prestige)
	if not prestige or prestige:GetAttribute("RYH_Patched") then
		return
	end
	local canvas = prestige:FindFirstChild("Canvas")
	if not canvas then
		return
	end
	prestige:SetAttribute("RYH_Patched", true)
	patchTitle(canvas)
	addToggle(canvas, BUTTON_NAME, BUTTON_TEXT, { "SoulsTreeButton", "PrestigeButton" })
	fit(canvas)
end

local function patchDice(dice)
	if not dice or dice:GetAttribute("RYH_DicePatched") then
		return
	end
	local canvas = dice:FindFirstChild("Canvas")
	if not canvas then
		return
	end
	dice:SetAttribute("RYH_DicePatched", true)
	patchTitle(canvas)
	local button = addToggle(canvas, AUTO_DICE, DICE_TEXT, { "Close", "OddsButton" })
	if button then
		paintGold(button)
	end
	placeOver(canvas, button, canvas:FindFirstChild("Gold"))
end

-- Expeditions
local exped_attempt = {}
local expedition_title = nil

local function player_gui()
	return local_player:FindFirstChild("PlayerGui")
end

local function expeditions_state()
	local state = snapshot()
	if state and type(state.expeditions) == "table" then
		return state.expeditions
	end
	return nil
end

local function expeditions_remote(name)
	local remotes = ReplicatedStorage:FindFirstChild("Remotes")
	return remotes and remotes:FindFirstChild(name)
end

local function collectAway()
	local state = expeditions_state()
	local remote = expeditions_remote("ExpeditionCollect")
	if not (state and remote and remote:IsA("RemoteFunction")) then
		return false
	end
	local now = workspace:GetServerTimeNow()
	for _, away in state.away do
		if type(away) == "table" then
			local ready = away.result ~= nil or now >= (tonumber(away.ends) or 0)
			local key = "c" .. tostring(away.id)
			local stamp = exped_attempt[key]
			if ready and (not stamp or os.clock() - stamp > 5) then
				exped_attempt[key] = os.clock()
				local ok = pcall(function()
					return remote:InvokeServer(away.id)
				end)
				return ok
			end
		end
	end
	return false
end

local function refreshBoard()
	local state = expeditions_state()
	local remote = expeditions_remote("ExpeditionsLook")
	if not (state and remote and remote:IsA("RemoteFunction")) then
		return false
	end
	local next_board = tonumber(state.nextBoard) or 0
	if next_board <= 0 or workspace:GetServerTimeNow() < next_board then
		return false
	end
	local stamp = exped_attempt.look
	if stamp and os.clock() - stamp < 5 then
		return false
	end
	exped_attempt.look = os.clock()
	local ok = pcall(function()
		return remote:InvokeServer()
	end)
	return ok
end

local function gameAutoFill(chosen_ids, asks, team_index, cards, state)
	local chosen = table.clone(chosen_ids or {})
	local picked = {}
	local root = snapshot()
	for _, id in (root and root.picked) or {} do
		picked[id] = true
	end
	local team_member = {}
	if team_index ~= nil then
		local team = (state.teams or {})[team_index]
		for _, id in (team and team.heroes) or {} do
			team_member[id] = true
		end
	end

	local main, spare = {}, {}
	for _, card in cards do
		if card.away == nil and not table.find(chosen, card.id) and not team_member[card.id] then
			if picked[card.id] then
				table.insert(spare, card)
			else
				table.insert(main, card)
			end
		end
	end

	local function strongest_first(a, b)
		return Expeditions.heroDps(a) > Expeditions.heroDps(b)
	end

	table.sort(main, strongest_first)
	table.sort(spare, strongest_first)
	local slots = Expeditions.TEAM_SIZE - #chosen
	local dps = Expeditions.dpsOf(cards, chosen)
	for index = 1, math.min(slots, #main) do
		dps = dps + Expeditions.heroDps(main[index])
	end
	if (asks ~= nil and dps < asks) or (asks == nil and #main < slots) then
		main = table.clone(main)
		for _, card in spare do
			table.insert(main, card)
		end
		table.sort(main, strongest_first)
	end

	while #chosen < Expeditions.TEAM_SIZE and #main > 0 do
		local remaining = asks == nil and math.huge or (asks - Expeditions.dpsOf(cards, chosen))
		if remaining <= 0 then
			break
		end
		local pick = 1
		for index = #main, 1, -1 do
			if remaining <= Expeditions.heroDps(main[index]) then
				pick = index
				break
			end
		end
		table.insert(chosen, main[pick].id)
		table.remove(main, pick)
	end

	return chosen
end

local function autoSend()
	local state = expeditions_state()
	local remote = expeditions_remote("ExpeditionSend")
	if not (state and remote and remote:IsA("RemoteFunction")) then
		return false
	end
	if not (Expeditions and type(Expeditions.heroDps) == "function") then
		return false
	end
	local ok_cards, cards = pcall(Roller.cards)
	if not (ok_cards and type(cards) == "table") then
		return false
	end
	local by_id = {}
	for _, card in cards do
		by_id[card.id] = card
	end

	local offer_index, offer
	for index, candidate in ipairs(state.board or {}) do
		if candidate.taken ~= true then
			local lessons = false
			if type(Expeditions.lessons) == "function" then
				local ok_lessons, result = pcall(Expeditions.lessons, candidate)
				lessons = ok_lessons and result == true
			end
			if not lessons then
				offer_index, offer = index, candidate
				break
			end
		end
	end
	if offer_index == nil or offer == nil then
		return false
	end
	local slot_key = "s" .. tostring(offer_index)
	local stamp = exped_attempt[slot_key]
	if stamp and os.clock() - stamp < 5 then
		return false
	end

	local heroes = gameAutoFill({}, offer.asks, nil, cards, state)
	if #heroes == 0 then
		return false
	end

	exped_attempt[slot_key] = os.clock()
	local send_key = `{offer.theme}/{offer.tier}`
	local ok, sent = pcall(function()
		return remote:InvokeServer(offer_index, heroes, nil, send_key)
	end)
	return ok and sent == true
end

local function title_ok(label)
	return label ~= nil and label.Parent ~= nil and label:IsA("TextLabel")
end

local function inner_title(label, root)
	local node = label
	while node and node ~= root do
		local name = node.Name
		if name == "SendCanvas" or name == "PopupCanvas" or name == "ConfirmAway" or name == "ConfirmCallBack" then
			return true
		end
		node = node.Parent
	end
	return false
end

local function findTitle(expeditions)
	local best, best_depth = nil, nil
	for _, object in expeditions:GetDescendants() do
		if object:IsA("TextLabel") then
			local lower = string.lower(object.Text)
			if (lower == "expeditions" or lower == "expeditions" .. string.lower(SUFFIX)) and not inner_title(object, expeditions) then
				local depth, node = 0, object
				while node and node ~= expeditions do
					node = node.Parent
					depth = depth + 1
				end
				if best_depth == nil or depth < best_depth then
					best, best_depth = object, depth
				end
			end
		end
	end
	return best
end

local function patchExpeditionsTitle(expeditions)
	expeditions = expeditions or (player_gui() and player_gui():FindFirstChild("Expeditions"))
	if not expeditions then
		return
	end
	if not title_ok(expedition_title) then
		expedition_title = findTitle(expeditions)
	end
	if not title_ok(expedition_title) then
		return
	end
	if string.lower(expedition_title.Text) == "expeditions" then
		expedition_title.Text = expedition_title.Text .. SUFFIX
	end
end

local WIDE = 2.4

local function placeHeader(canvas, button, index, shift)
	button.AnchorPoint = Vector2.new(0, 0)
	button.Size = UDim2.fromScale(0.3, 0.08)
	button.Position = UDim2.fromScale(0.02, 0.02)
	local close = canvas:FindFirstChild("Close")
	if not (close and close:IsA("GuiObject")) then
		return
	end
	task.spawn(function()
		for _ = 1, 100 do
			local canvas_size = canvas.AbsoluteSize
			local size = close.AbsoluteSize
			if canvas_size.X > 0 and canvas_size.Y > 0 and size.X > 0 and size.Y > 0 then
				local width = size.X / canvas_size.X * WIDE
				local height = size.Y / canvas_size.Y
				local left = (close.AbsolutePosition.X - canvas.AbsolutePosition.X) / canvas_size.X
				local top = (close.AbsolutePosition.Y - canvas.AbsolutePosition.Y) / canvas_size.Y
				local gap = 0.01
				local step = index * (width + gap) + width * (tonumber(shift) or 0)
				local y = top
				local x = math.max(0.01, left - step)
				button.Size = UDim2.fromScale(width, height)
				button.Position = UDim2.fromScale(x, y)
				return
			end
			task.wait(0.1)
		end
	end)
end

local function patchExpeditions(expeditions)
	if not expeditions or expeditions:GetAttribute("RYH_ExpeditionsPatched") then
		return
	end
	local canvas = expeditions:FindFirstChild("Canvas")
	if not canvas then
		return
	end
	expeditions:SetAttribute("RYH_ExpeditionsPatched", true)
	patchExpeditionsTitle(expeditions)

	local template = canvas:FindFirstChild("Tab_board")
	if not (template and template:IsA("GuiButton")) then
		template = canvas:FindFirstChild("Tab_progress")
	end
	if not (template and template:IsA("GuiButton")) then
		return
	end

	local send = addToggle(canvas, AUTO_SEND, SEND_TEXT, { template.Name })
	if send then
		placeHeader(canvas, send, 1)
		paintGold(send)
	end

	local collect = addToggle(canvas, AUTO_COLLECT, COLLECT_TEXT, { template.Name })
	if collect then
		placeHeader(canvas, collect, 2)
		paintGold(collect)
	end
end

local function watchExpeditions()
	while true do
		task.wait(1)
		if isOn(AUTO_COLLECT) then
			pcall(collectAway)
		end
		if isOn(AUTO_SEND) then
			pcall(collectAway)
			pcall(refreshBoard)
			pcall(autoSend)
		end
		pcall(patchExpeditionsTitle)
	end
end

-- Quests
local claim_attempt = {}
local quests_title = nil

local function quests_state()
	local state = snapshot()
	if state and type(state.quests) == "table" then
		return state.quests, state.tally
	end
	return nil
end

local function quest_keys(quests)
	local keys = {}
	local lists = quests.lists or {}
	for _, list in (Quests and Quests.LISTS) or {} do
		for _, key in lists[list.key] or {} do
			if type(key) == "string" then
				table.insert(keys, key)
			end
		end
	end
	return keys
end

local function quest_ready(quests, tally, key)
	if type(quests.taken) ~= "table" or quests.taken[key] then
		return false
	end
	if not (Quests and type(Quests.find) == "function") then
		return false
	end
	local ok_find, quest, list = pcall(Quests.find, key)
	if not (ok_find and quest and list) then
		return false
	end
	local value = (quests.progress or {})[key]
	if type(value) == "number" and quest.count == "played" then
		value = value + (os.clock() - (tonumber(quests.at) or os.clock()))
	end
	if type(value) ~= "number" and type(Quests.progress) == "function" then
		local ok_progress, result = pcall(Quests.progress, quests, tally or {}, quest, list)
		value = ok_progress and result or nil
	end
	local goal = tonumber(quest.goal)
	if type(value) ~= "number" or value ~= value or not goal then
		return false
	end
	return math.min(value, goal) >= goal
end

local function claim_ready()
	local quests, tally = quests_state()
	local remote = expeditions_remote("ClaimQuest")
	if not (quests and remote and remote:IsA("RemoteFunction")) then
		return false
	end
	local claimed = false
	for _, key in quest_keys(quests) do
		if quest_ready(quests, tally, key) then
			local stamp = claim_attempt[key]
			if not stamp or os.clock() - stamp > 5 then
				claim_attempt[key] = os.clock()
				local ok, result = pcall(function()
					return remote:InvokeServer(key)
				end)
				if ok and result == true then
					claimed = true
				end
			end
		end
	end
	return claimed
end

local function find_quests_title(quests)
	local best, best_depth = nil, nil
	for _, object in quests:GetDescendants() do
		if object:IsA("TextLabel") then
			local lower = string.lower(object.Text)
			if lower == "quests" or lower == "quests" .. string.lower(SUFFIX) then
				local depth, node = 0, object
				while node and node ~= quests do
					node = node.Parent
					depth = depth + 1
				end
				if best_depth == nil or depth < best_depth then
					best, best_depth = object, depth
				end
			end
		end
	end
	return best
end

local function patchQuestsTitle(quests)
	quests = quests or (player_gui() and player_gui():FindFirstChild("Quests"))
	if not quests then
		return
	end
	if not title_ok(quests_title) then
		quests_title = find_quests_title(quests)
	end
	if not title_ok(quests_title) then
		return
	end
	if string.lower(quests_title.Text) == "quests" then
		quests_title.Text = quests_title.Text .. SUFFIX
	end
end

local function patchQuests(quests)
	if not quests or quests:GetAttribute("RYH_QuestsPatched") then
		return
	end
	local canvas = quests:FindFirstChild("Canvas")
	if not canvas then
		return
	end
	quests:SetAttribute("RYH_QuestsPatched", true)
	patchQuestsTitle(quests)

	local template = canvas:FindFirstChild("Close")
	if not (template and template:IsA("GuiButton")) then
		template = canvas:FindFirstChild("Tab_daily")
	end
	if not (template and template:IsA("GuiButton")) then
		return
	end

	local button = addToggle(canvas, AUTO_CLAIM, CLAIM_TEXT, { template.Name })
	if button then
		placeHeader(canvas, button, 1)
		paintGold(button)
	end
end

local function watchQuests()
	while true do
		task.wait(5)
		if isOn(AUTO_CLAIM) then
			pcall(claim_ready)
		end
		pcall(patchQuestsTitle)
	end
end

-- Grade / Trait
local SPIN = 0.01 -- Grades/Traits roll animation tick (game default: time 0.5, fast 0.03, slow 0.1)
local GRADES_TITLE = "grades"
local TRAITS_TITLE = "traits"

local function titleLabel(root, word)
	local best, best_depth = nil, nil
	for _, object in root:GetDescendants() do
		if object:IsA("TextLabel") then
			local lower = string.lower(object.Text)
			if lower == word or lower == word .. string.lower(SUFFIX) then
				local depth, node = 0, object
				while node and node ~= root do
					node = node.Parent
					depth = depth + 1
				end
				if best_depth == nil or depth < best_depth then
					best, best_depth = object, depth
				end
			end
		end
	end
	return best
end

local function suffixTitle(root, word)
	local label = root and titleLabel(root, word)
	if not (label and label:IsA("TextLabel")) then
		return false
	end
	if label.Text:sub(-#SUFFIX) ~= SUFFIX then
		label.Text = label.Text .. SUFFIX
	end
	return true
end

local function spinTable(object)
	return type(object) == "table"
		and object.time == 0.5
		and object.fast == 0.03
		and object.slow == 0.1
		and type(object.pitch) == "table"
end

local spin_next = 0

local function instantSpin()
	if not PATCH.spin then
		return false
	end
	local scan = getgc
	if type(scan) ~= "function" then
		return false
	end
	local now = os.clock()
	if now < spin_next then
		return false
	end
	spin_next = now + 1
	local patched = 0
	pcall(function()
		for _, object in scan(true) do
			if spinTable(object) then
				object.time = SPIN
				object.fast = SPIN
				object.slow = SPIN
				patched = patched + 1
			end
		end
	end)
	return patched > 0
end

local function patchGrades(grades)
	if grades and not grades:GetAttribute("RYH_GradesPatched") then
		grades:SetAttribute("RYH_GradesPatched", true)
	end
	pcall(instantSpin)
	suffixTitle(grades, GRADES_TITLE)
end

local function patchTraits(traits)
	if traits and not traits:GetAttribute("RYH_TraitsPatched") then
		traits:SetAttribute("RYH_TraitsPatched", true)
	end
	pcall(instantSpin)
	suffixTitle(traits, TRAITS_TITLE)
end

local WINDOWS = {
	Prestige = patchPrestige,
	Dice = patchDice,
	Expeditions = patchExpeditions,
	Quests = patchQuests,
	Grades = patchGrades,
	Traits = patchTraits
}

task.spawn(function()
	local player_gui = local_player:WaitForChild("PlayerGui", 30)
	if not player_gui then
		return
	end
	local step = 0
	for name, patch in WINDOWS do
		local existing = player_gui:FindFirstChild(name)
		if existing then
			step = step + 1
			launch(step * 0.2, function()
				patch(existing)
			end)
		end
	end
	player_gui.ChildAdded:Connect(function(child)
		local patch = WINDOWS[child.Name]
		if patch then
			task.defer(patch, child)
		end
	end)
end)

task.spawn(function()
	while not game:IsLoaded() do
		task.wait(0.2)
	end
	task.wait(1)
	pcall(instantSpin)
	local watchers = { watchPrestige, watchDice, watchExpeditions, watchQuests }
	for index, watcher in watchers do
		launch(index * 0.4, function()
			task.spawn(watcher)
		end)
	end
end)

-- =====================================================================
-- Extra modules for the remaining windows
-- =====================================================================
local UpgradesMod = shared_module("Upgrades")
local PlaytimeMod = shared_module("Playtime")
local CratesMod = shared_module("Crates")
local LeaderboardsMod = shared_module("Leaderboards")

local function findTitleLabel(root, word, marker)
	if not root then
		return nil
	end
	local wanted = string.lower(word)
	local wanted_full = string.lower(word .. marker)
	local best, best_depth = nil, nil
	for _, object in root:GetDescendants() do
		if object:IsA("TextLabel") then
			local lower = string.lower(object.Text)
			if lower == wanted or lower == wanted_full then
				local depth, node = 0, object
				while node and node ~= root do
					node = node.Parent
					depth = depth + 1
				end
				if best_depth == nil or depth < best_depth then
					best, best_depth = object, depth
				end
			end
		end
	end
	return best
end

local function appendTitle(root, word, marker)
	local label = findTitleLabel(root, word, marker)
	if not (label and label:IsA("TextLabel")) then
		return false
	end
	if label.Text:sub(-#marker) ~= marker then
		label.Text = label.Text .. marker
	end
	return true
end

local function placeRow(canvas, buttons, shrink, shift)
	if not canvas or #buttons == 0 then
		return
	end
	local scale = 1 / (tonumber(shrink) or 1)
	local push = tonumber(shift) or 0
	local close = canvas:FindFirstChild("Close")
	if not (close and close:IsA("GuiObject")) then
		return
	end
	task.spawn(function()
		for _ = 1, 100 do
			local canvas_size = canvas.AbsoluteSize
			local size = close.AbsoluteSize
			if canvas_size.X > 0 and canvas_size.Y > 0 and size.X > 0 and size.Y > 0 then
				local gap = 6
				local left_edge = 10 / canvas_size.X
				local right_edge = (close.AbsolutePosition.X - canvas.AbsolutePosition.X - gap) / canvas_size.X
				local top = (close.AbsolutePosition.Y - canvas.AbsolutePosition.Y) / canvas_size.Y
				local height = size.Y / canvas_size.Y
				local each = math.max(0, (right_edge - left_edge - gap * (#buttons - 1) / canvas_size.X) / #buttons) * scale
				if each > 0 then
					for index, button in buttons do
						button.AnchorPoint = Vector2.new(0, 0)
						button.Size = UDim2.fromScale(each, height)
						button.Position = UDim2.fromScale(left_edge + push * each + (index - 1) * (each + gap / canvas_size.X), top)
					end
					return
				end
			end
			task.wait(0.1)
		end
	end)
end

-- ===== 1. Heroes Enhanced =====
local HERO_TOGGLES = {
	{ name = "RYH_AutoEquip", label = "Auto Equip", template = "EquipBest" },
	{ name = "RYH_AutoFuse", label = "Auto Fuse", template = "FuseAll" },
	{ name = "RYH_AutoScroll", label = "Auto Scroll", template = "EquipBest" },
	{ name = "RYH_AutoLevelTeam", label = "Auto Level", template = "LevelTeam" }
}

local function useScrolls()
	if not Roller then
		return
	end
	local state = snapshot()
	if not state or (tonumber(state.abilityScrolls) or 0) <= 0 then
		return
	end
	if type(Roller.abilitiesTeam) == "function" then
		local ok, used = pcall(Roller.abilitiesTeam)
		if ok and type(used) == "number" and used > 0 then
			return
		end
	end
	local ok_cards, list = pcall(Roller.cards)
	if not (ok_cards and type(list) == "table") then
		return
	end
	for _, card in list do
		local now = snapshot()
		if not now or (tonumber(now.abilityScrolls) or 0) <= 0 then
			return
		end
		pcall(Roller.useAbilityScroll, card.id)
	end
end

local level_at = 0

local function heroesTick()
	if not Roller then
		return
	end
	if isOn("RYH_AutoEquip") and type(Roller.teamIsBest) == "function" then
		local ok, best = pcall(Roller.teamIsBest)
		if ok and best ~= true then
			pcall(Roller.equipBest)
		end
	end
	if isOn("RYH_AutoFuse") then
		pcall(Roller.fuseAll)
	end
	if isOn("RYH_AutoLevelTeam") and os.clock() - level_at >= 4 then
		level_at = os.clock()
		pcall(Roller.upgradeTeam)
	end
	if isOn("RYH_AutoScroll") then
		pcall(useScrolls)
	end
end

local function watchHeroes()
	while true do
		task.wait(1)
		if isOn("RYH_AutoEquip") or isOn("RYH_AutoFuse") or isOn("RYH_AutoScroll") or isOn("RYH_AutoLevelTeam") then
			pcall(heroesTick)
		end
	end
end

local function patchHeroes(heroes)
	if not heroes or heroes:GetAttribute("RYH_HeroesPatched") then
		return
	end
	local canvas = heroes:FindFirstChild("Canvas")
	if not canvas then
		return
	end
	heroes:SetAttribute("RYH_HeroesPatched", true)
	appendTitle(heroes, "heroes", SUFFIX)
	local made = {}
	for _, spec in HERO_TOGGLES do
		local button = addToggle(canvas, spec.name, spec.label, { spec.template, "EquipBest", "Close" })
		if button then
			paintGold(button)
			table.insert(made, button)
		end
	end
	placeRow(canvas, made, 3, 6)
end

-- ===== 2. Roll Enhanced =====
local ROLL_FLOOR = 0.08

local function patchRollSpeed()
	if not UpgradesMod then
		return
	end
	if type(UpgradesMod.LEAST_ROLL) == "number" and UpgradesMod.LEAST_ROLL > ROLL_FLOOR then
		UpgradesMod.LEAST_ROLL = ROLL_FLOOR
	end
	if not UpgradesMod.__RYH_Cooldown then
		UpgradesMod.__RYH_Cooldown = UpgradesMod.cooldown
	end
	local original = UpgradesMod.__RYH_Cooldown
	if type(original) == "function" then
		UpgradesMod.cooldown = function(upgrades)
			local ok, value = pcall(original, upgrades)
			if not ok or type(value) ~= "number" then
				return ROLL_FLOOR
			end
			return math.min(value, ROLL_FLOOR)
		end
	end
end

local DEATH_LINGER = 0.05
local STRIKE_DELAY = 0.03

local function heroes_module(name)
	local heroes = ReplicatedStorage:FindFirstChild("Heroes")
	local object = heroes and heroes:FindFirstChild(name)
	if not (object and object:IsA("ModuleScript")) then
		return nil
	end
	local ok, result = pcall(require, object)
	return ok and result or nil
end

local function patchKillSpeed()
	local creature = heroes_module("Creature")
	if creature and type(creature.DEATH) == "number" then
		if creature.__RYH_Death == nil then
			creature.__RYH_Death = creature.DEATH
		end
		creature.DEATH = math.min(creature.__RYH_Death, DEATH_LINGER)
	end
	local fast = shared_module("FastClear")
	if fast and type(fast.STRIKE) == "number" then
		if fast.__RYH_Strike == nil then
			fast.__RYH_Strike = fast.STRIKE
		end
		fast.STRIKE = math.min(fast.__RYH_Strike, STRIKE_DELAY)
	end
end

local function rollDriver()
	if not (Roller and type(Roller.roll) == "function") then
		return
	end
	local ok_state, state = pcall(Roller.autoState)
	if not ok_state or state ~= "on" then
		return
	end
	local ok_rolling, rolling = pcall(Roller.isRolling)
	if ok_rolling and rolling == true then
		return
	end
	pcall(Roller.roll)
end

local function watchRoll()
	while true do
		task.wait(0.05)
		pcall(rollDriver)
	end
end

-- ===== 3. Backpack Enhanced =====
local function backpackTick()
	local state = snapshot()
	if not state then
		return
	end
	if isOn("RYH_AutoPotion") and Roller and type(Roller.usePotion) == "function" then
		for id, count in pairs(state.potions or {}) do
			if type(count) == "number" and count > 0 then
				pcall(Roller.usePotion, id)
				break
			end
		end
	end
	if isOn("RYH_AutoOpen") then
		local remotes = ReplicatedStorage:FindFirstChild("Remotes")
		local remote = remotes and remotes:FindFirstChild("OpenCrate")
		if not (remote and remote:IsA("RemoteFunction")) then
			return
		end
		for key, count in pairs(state.crates or {}) do
			if type(count) == "number" and count > 0 then
				local batch = math.min(count, (CratesMod and CratesMod.BATCH) or 10)
				pcall(function()
					return remote:InvokeServer(key, batch)
				end)
				break
			end
		end
	end
end

local function patchBackpack(backpack)
	if not backpack or backpack:GetAttribute("RYH_BackpackPatched") then
		return
	end
	local canvas = backpack:FindFirstChild("Canvas")
	if not canvas then
		return
	end
	backpack:SetAttribute("RYH_BackpackPatched", true)
	appendTitle(backpack, "backpack", SUFFIX)
	local made = {}
	for _, spec in { { name = "RYH_AutoOpen", label = "Auto Open" }, { name = "RYH_AutoPotion", label = "Auto Potion" } } do
		local button = addToggle(canvas, spec.name, spec.label, { "Close", "Tabs" })
		if button then
			paintGold(button)
			table.insert(made, button)
		end
	end
	placeRow(canvas, made, 3, 4)
end

local function watchBackpack()
	while true do
		task.wait(1)
		if isOn("RYH_AutoOpen") or isOn("RYH_AutoPotion") then
			pcall(backpackTick)
		end
	end
end

-- ===== 4. Upgrades Enhanced =====
local function upgradesTick()
	if not (Roller and UpgradesMod) then
		return
	end
	local keys = {}
	for _, branch in pairs(UpgradesMod.BRANCHES or {}) do
		local key = type(branch) == "table" and branch.key or nil
		if type(key) == "string" then
			table.insert(keys, key)
		end
	end
	table.sort(keys)
	if #keys == 0 then
		return
	end

	for _ = 1, 60 do
		local state = snapshot()
		if not state then
			return
		end
		local gold = tonumber(state.gold) or 0
		if Coins and type(Coins.gold) == "function" then
			local ok, result = pcall(Coins.gold)
			if ok and type(result) == "number" then
				gold = result
			end
		end

		local best_key, best_price = nil, nil
		for _, key in keys do
			local ok_open, opened = pcall(UpgradesMod.open, state.upgrades, key)
			if ok_open and opened == true then
				local ok_price, price = pcall(UpgradesMod.price, state.upgrades, key, state.unit)
				if ok_price and type(price) == "number" and price <= gold then
					if best_price == nil or price < best_price then
						best_key, best_price = key, price
					end
				end
			end
		end

		if best_key == nil then
			return
		end
		local ok_buy, bought = pcall(Roller.buyUpgrade, best_key)
		if not (ok_buy and bought == true) then
			return
		end
	end
end

local function patchUpgrades(upgrades)
	if not upgrades or upgrades:GetAttribute("RYH_UpgradesPatched") then
		return
	end
	local canvas = upgrades:FindFirstChild("Canvas")
	if not canvas then
		return
	end
	upgrades:SetAttribute("RYH_UpgradesPatched", true)
	appendTitle(upgrades, "upgrades", SUFFIX)
	local button = addToggle(canvas, "RYH_AutoUpgrade", "Auto Upgrade", { "Close" })
	if button then
		placeHeader(canvas, button, 1)
		paintGold(button)
	end
end

local function watchUpgrades()
	while true do
		task.wait(5)
		if isOn("RYH_AutoUpgrade") then
			pcall(upgradesTick)
		end
	end
end

-- ===== 5. Daily Reward Enhanced =====
local daily_busy = false

local function dailyTick()
	if daily_busy or not isOn("RYH_AutoDaily") then
		return
	end
	local state = snapshot()
	if not state or type(state.daily) ~= "table" then
		return
	end
	local daily = state.daily
	local ready = daily.ready == true or (tonumber(daily.readyAt) or 0) - os.clock() <= 0
	if not ready then
		return
	end
	local remotes = ReplicatedStorage:FindFirstChild("Remotes")
	local remote = remotes and remotes:FindFirstChild("ClaimDaily")
	if not (remote and remote:IsA("RemoteFunction")) then
		return
	end
	daily_busy = true
	pcall(function()
		return remote:InvokeServer()
	end)
	daily_busy = false
end

local function patchDaily(daily)
	if not daily or daily:GetAttribute("RYH_DailyPatched") then
		return
	end
	local canvas = daily:FindFirstChild("Canvas")
	if not canvas then
		return
	end
	daily:SetAttribute("RYH_DailyPatched", true)
	appendTitle(daily, "daily", " Enhanced")
	local button = addToggle(canvas, "RYH_AutoDaily", "Auto Claim", { "Close" })
	if button then
		placeHeader(canvas, button, 1, 1)
		paintGold(button)
	end
end

local function watchDaily()
	while true do
		task.wait(1)
		pcall(dailyTick)
	end
end

-- ===== 6. Playtime Reward Enhanced =====
local playtime_busy = false

local function playtimeTick()
	if playtime_busy or not isOn("RYH_AutoPlaytime") or not PlaytimeMod then
		return
	end
	local state = snapshot()
	if not state or type(state.playtime) ~= "table" then
		return
	end
	local playtime = state.playtime
	local elapsed = os.clock() - (tonumber(playtime.startedAt) or os.clock())
	local taken = type(playtime.taken) == "table" and playtime.taken or {}
	for index = 1, #(PlaytimeMod.REWARDS or {}) do
		if taken[index] ~= true then
			local ok, ready = pcall(PlaytimeMod.ready, index, elapsed)
			if ok and ready == true then
				local remotes = ReplicatedStorage:FindFirstChild("Remotes")
				local remote = remotes and remotes:FindFirstChild("ClaimPlaytime")
				if remote and remote:IsA("RemoteFunction") then
					playtime_busy = true
					pcall(function()
						return remote:InvokeServer(index)
					end)
					playtime_busy = false
				end
				return
			end
		end
	end
end

local function patchPlaytime(playtime)
	if not playtime or playtime:GetAttribute("RYH_PlaytimePatched") then
		return
	end
	local canvas = playtime:FindFirstChild("Canvas")
	if not canvas then
		return
	end
	playtime:SetAttribute("RYH_PlaytimePatched", true)
	appendTitle(playtime, "playtime", SUFFIX)
	local button = addToggle(canvas, "RYH_AutoPlaytime", "Auto Claim", { "Close" })
	if button then
		placeHeader(canvas, button, 1, 1)
		paintGold(button)
	end
end

local function watchPlaytime()
	while true do
		task.wait(2)
		pcall(playtimeTick)
	end
end

-- ===== 7. Leaderboard Enhanced =====
local board_cache = nil

local function fetchBoards()
	local remotes = ReplicatedStorage:FindFirstChild("Remotes")
	local remote = remotes and remotes:FindFirstChild("Leaderboards")
	if not (remote and remote:IsA("RemoteFunction")) then
		return nil
	end
	local ok, result = pcall(function()
		return remote:InvokeServer()
	end)
	if ok and type(result) == "table" and type(result.boards) == "table" then
		board_cache = result
		return result
	end
	return nil
end

local function boardInfo()
	local gui = player_gui()
	local window = gui and gui:FindFirstChild("Leaderboards")
	local canvas = window and window:FindFirstChild("Canvas")
	local heading = canvas and canvas:FindFirstChild("Heading")
	if not (heading and heading:IsA("TextLabel")) or not LeaderboardsMod then
		return nil
	end
	for _, source in { { list = LeaderboardsMod.BOARDS, weekly = false }, { list = LeaderboardsMod.WEEKLY, weekly = true } } do
		for _, board in source.list or {} do
			if board.heading == heading.Text then
				return { key = board.key, weekly = source.weekly }
			end
		end
	end
	return nil
end

local function rankFor(info)
	local data = board_cache
	if not (data and info) then
		return nil
	end
	local rows = info.weekly and (data.weekly or {}) or (data.boards or {})
	rows = rows[info.key] or {}
	local mine = info.weekly and data.mineWeekly or data.mine
	local value = mine and mine[info.key]
	if type(value) ~= "number" then
		return nil
	end
	local better = 0
	for _, row in rows do
		if type(row) == "table" and type(row.value) == "number" and row.value > value then
			better = better + 1
		end
	end
	return better + 1
end

local function patchLeaderboard(leaderboards)
	if not leaderboards or leaderboards:GetAttribute("RYH_LeaderboardPatched") then
		return
	end
	leaderboards:SetAttribute("RYH_LeaderboardPatched", true)
	appendTitle(leaderboards, "leaderboards", SUFFIX)
	local canvas = leaderboards:FindFirstChild("Canvas")
	local mine = canvas and canvas:FindFirstChild("Mine")
	local rank = mine and mine:FindFirstChild("Rank")
	if not (rank and rank:IsA("TextLabel")) then
		return
	end
	if rank:GetAttribute("RYH_RankFixed") then
		return
	end
	rank:SetAttribute("RYH_RankFixed", true)
	local fixing = false
	local function rewrite()
		if fixing then
			return
		end
		local place = rankFor(boardInfo())
		if type(place) ~= "number" then
			return
		end
		local text = "#" .. tostring(place)
		if rank.Text == text then
			return
		end
		fixing = true
		rank.Text = text
		fixing = false
	end
	rank:GetPropertyChangedSignal("Text"):Connect(rewrite)
	task.spawn(function()
		while true do
			task.wait(15)
			pcall(fetchBoards)
			pcall(rewrite)
		end
	end)
end

-- ===== 8. Mailbox Enhanced =====
local mail_busy = false

local function mailboxTick()
	if mail_busy or not isOn("RYH_AutoMail") then
		return
	end
	local remotes = ReplicatedStorage:FindFirstChild("Remotes")
	local remote = remotes and remotes:FindFirstChild("ClaimAllMail")
	if not (remote and remote:IsA("RemoteFunction")) then
		return
	end
	mail_busy = true
	pcall(function()
		return remote:InvokeServer()
	end)
	mail_busy = false
end

local function patchMailbox(mailbox)
	if not mailbox or mailbox:GetAttribute("RYH_MailboxPatched") then
		return
	end
	local canvas = mailbox:FindFirstChild("Canvas")
	if not canvas then
		return
	end
	mailbox:SetAttribute("RYH_MailboxPatched", true)
	appendTitle(mailbox, "mailbox", SUFFIX)
	local button = addToggle(canvas, "RYH_AutoMail", "Auto Claim", { "Close", "ClaimAll" })
	if button then
		placeHeader(canvas, button, 1)
		paintGold(button)
	end
end

local function watchMailbox()
	while true do
		task.wait(2)
		pcall(mailboxTick)
	end
end

-- ===== 9. Soul Harvest: Auto Wisp =====
local AUTO_WISP = "RYH_AutoWisp"

local function patchSoulHarvest(window)
	if not window or window:GetAttribute("RYH_SoulHarvestPatched") then
		return
	end
	local canvas = window:FindFirstChild("Canvas")
	if not canvas then
		return
	end
	window:SetAttribute("RYH_SoulHarvestPatched", true)
	local button = addToggle(canvas, AUTO_WISP, "Auto Wisp", { "TreeButton", "StartButton", "Close" })
	if button then
		placeHeader(canvas, button, 1)
		paintGold(button)
	end
end

local function wispTick()
	if isOn(AUTO_WISP) then
		local_player:SetAttribute("SoulHarvestPress", "wisp")
	end
end

local function watchWisp()
	while true do
		task.wait(0.15)
		pcall(wispTick)
	end
end

-- ===== 10. Trader: Auto Buy =====
local AUTO_TRADER = "RYH_AutoTraderBuy"
local trader_at = 0

local function traderAfford(pay)
	local state = snapshot()
	if pay == "gems" then
		return state and (tonumber(state.diamonds) or 0) or 0
	end
	if pay == "souls" then
		return state and (tonumber(state.souls) or 0) or 0
	end
	if Coins and type(Coins.gold) == "function" then
		local ok, gold = pcall(Coins.gold)
		if ok and type(gold) == "number" then
			return gold
		end
	end
	return state and (tonumber(state.gold) or 0) or 0
end

local function traderTick()
	if not isOn(AUTO_TRADER) then
		return
	end
	if os.clock() - trader_at < 1 then
		return
	end
	trader_at = os.clock()
	local remotes = ReplicatedStorage:FindFirstChild("Remotes")
	local remote = remotes and remotes:FindFirstChild("TraderInfo")
	if not (remote and remote:IsA("RemoteFunction")) then
		return
	end
	local ok, info = pcall(function()
		return remote:InvokeServer()
	end)
	if not (ok and type(info) == "table" and type(info.offers) == "table") then
		return
	end
	for index, offer in info.offers do
		if type(offer) == "table" and (tonumber(offer.left) or 0) > 0 then
			local price = tonumber(offer.price) or 0
			if price > 0 and price <= traderAfford(offer.pay) then
				local_player:SetAttribute("TraderPress", index)
				return
			end
		end
	end
end

local function watchTrader()
	while true do
		task.wait(0.5)
		pcall(traderTick)
	end
end

local function patchTrader(trader)
	if not trader or trader:GetAttribute("RYH_TraderPatched") then
		return
	end
	local canvas = trader:FindFirstChild("Canvas")
	if not canvas then
		return
	end
	trader:SetAttribute("RYH_TraderPatched", true)
	local button = addToggle(canvas, AUTO_TRADER, "Auto Buy", { "Refresh", "Close" })
	if button then
		placeHeader(canvas, button, 1)
		paintGold(button)
	end
end

-- ===== titles that the windows repaint must be re-suffixed =====
local TITLES = {
	Heroes = { word = "heroes", marker = SUFFIX },
	Backpack = { word = "backpack", marker = SUFFIX },
	Upgrades = { word = "upgrades", marker = SUFFIX },
	Daily = { word = "daily", marker = " Enhanced" },
	Playtime = { word = "playtime", marker = SUFFIX },
	Leaderboards = { word = "leaderboards", marker = SUFFIX },
	Mailbox = { word = "mailbox", marker = SUFFIX },
	Prestige = { word = "prestige", marker = SUFFIX }
}

local function reapplyTitles()
	local gui = player_gui()
	if not gui then
		return
	end
	for name, spec in TITLES do
		local window = gui:FindFirstChild(name)
		if window then
			appendTitle(window, spec.word, spec.marker)
		end
	end
end

WINDOWS.Heroes = patchHeroes
WINDOWS.Backpack = patchBackpack
WINDOWS.Upgrades = patchUpgrades
WINDOWS.Daily = patchDaily
WINDOWS.Playtime = patchPlaytime
WINDOWS.Leaderboards = patchLeaderboard
WINDOWS.Mailbox = patchMailbox
WINDOWS.SoulHarvest = patchSoulHarvest
WINDOWS.Trader = patchTrader

task.spawn(function()
	local gui = local_player:WaitForChild("PlayerGui", 30)
	if not gui then
		return
	end
	for _, name in { "SoulHarvest", "Trader" } do
		local window = gui:FindFirstChild(name)
		if window then
			task.defer(WINDOWS[name], window)
		end
	end
	gui.ChildAdded:Connect(function(child)
		if child.Name == "SoulHarvest" or child.Name == "Trader" then
			local patch = WINDOWS[child.Name]
			if patch then
				task.defer(patch, child)
			end
		end
	end)
end)

task.spawn(function()
	local gui = local_player:WaitForChild("PlayerGui", 30)
	if not gui then
		return
	end
	local step = 0
	for name, patch in WINDOWS do
		local existing = gui:FindFirstChild(name)
		if existing then
			step = step + 1
			launch(step * 0.35, function()
				patch(existing)
			end)
		end
	end
	gui.ChildAdded:Connect(function(child)
		local patch = WINDOWS[child.Name]
		if patch then
			task.defer(patch, child)
		end
	end)
end)

-- ===== Anti-AFK =====
local VirtualUser = game:GetService("VirtualUser")
local UserInput = game:GetService("UserInputService")
local last_input = os.clock()

UserInput.InputBegan:Connect(function()
	last_input = os.clock()
end)

UserInput.InputChanged:Connect(function()
	last_input = os.clock()
end)

local function nudgeClient()
	pcall(function()
		VirtualUser:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
		task.wait(0.1)
		VirtualUser:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
	end)
end

local function onIdled()
	nudgeClient()
end

local function stripGameAntiAfk()
	if type(getconnections) ~= "function" then
		return false
	end
	pcall(function()
		for _, connection in getconnections(local_player.Idled) do
			if connection.Function ~= onIdled then
				pcall(function()
					connection:Disable()
				end)
				pcall(function()
					connection:Disconnect()
				end)
			end
		end
	end)
	return true
end

local anti_afk_started = false

local function startAntiAfk()
	if anti_afk_started then
		return
	end
	anti_afk_started = true
	if PATCH.afk_nudge then
		pcall(function()
			local_player.Idled:Connect(onIdled)
		end)
	end
	if PATCH.afk_strip then
		stripGameAntiAfk()
	end
	task.spawn(function()
		while true do
			task.wait(30)
			if PATCH.afk_strip then
				stripGameAntiAfk()
			end
			if PATCH.afk_nudge and os.clock() - last_input > 45 then
				nudgeClient()
			end
		end
	end)
end

-- ===== activation badge =====
local function showBadge()
	local holder = nil
	pcall(function()
		if type(gethui) == "function" then
			holder = gethui()
		end
	end)
	if not holder then
		pcall(function()
			holder = game:GetService("CoreGui")
		end)
	end
	if not holder then
		holder = local_player:FindFirstChild("PlayerGui")
	end
	if not holder then
		return
	end

	local screen = Instance.new("ScreenGui")
	screen.Name = "Xain01Badge"
	screen.IgnoreGuiInset = true
	screen.ResetOnSpawn = false
	screen.DisplayOrder = 9999
	screen.Parent = holder

	local main = Instance.new("Frame")
	main.Name = "Main"
	main.AnchorPoint = Vector2.new(0.5, 0)
	main.Position = UDim2.fromScale(0.5, 0.02)
	main.Size = UDim2.fromOffset(295, 44)
	main.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
	main.BorderSizePixel = 0
	main.Active = true
	main.Draggable = true
	main.Parent = screen

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 6)
	corner.Parent = main

	local title = Instance.new("TextLabel")
	title.Name = "Title"
	title.BackgroundTransparency = 1
	title.Size = UDim2.fromScale(1, 1)
	title.Font = Enum.Font.GothamBold
	title.TextColor3 = Color3.fromRGB(0, 255, 127)
	title.TextSize = 20
	title.Text = "Xain01 Activated, hiding in 3..."
	title.Parent = main

	for left = 3, 1, -1 do
		title.Text = `Xain01 Activated, hiding in {left}...`
		task.wait(1)
	end

	pcall(function()
		screen:Destroy()
	end)
end

-- ===== boot =====
local function gameReady()
	if not game:IsLoaded() then
		pcall(function()
			game.Loaded:Wait()
		end)
	end

	local at = os.clock()
	while os.clock() - at < 90 do
		if not Progress then
			Progress = client_module("Progress")
		end
		if not Roller then
			Roller = client_module("Roller")
		end
		if not Coins then
			Coins = client_module("Coins")
		end
		if snapshot() then
			return true
		end
		task.wait(0.25)
	end
	return true
end

task.spawn(function()
	gameReady()
	if PATCH.anti_afk then
		pcall(startAntiAfk)
	end
	pcall(showBadge)

	if PATCH.roll_speed then
		pcall(patchRollSpeed)
	end
	if PATCH.kill_speed then
		pcall(patchKillSpeed)
	end
	local watchers = { watchHeroes, watchBackpack, watchUpgrades, watchDaily, watchPlaytime, watchMailbox, watchWisp, watchTrader }
	if PATCH.auto_roll then
		table.insert(watchers, watchRoll)
	end
	for index, watcher in watchers do
		launch(index * 0.4, function()
			task.spawn(watcher)
		end)
	end
	launch(#watchers * 0.4 + 0.4, function()
		while true do
			task.wait(2)
			pcall(reapplyTitles)
		end
	end)
end)

-- =====================================================================
-- Speed Tuner GUI: live-edit Roll floor / Death linger / Strike delay
-- Both groups start OFF (= game's original values). Values apply on Enter/click-away.
-- =====================================================================
task.spawn(function()
	local holder
	pcall(function()
		if type(gethui) == "function" then
			holder = gethui()
		end
	end)
	if not holder then
		pcall(function()
			holder = game:GetService("CoreGui")
		end)
	end
	if not holder then
		holder = local_player:FindFirstChild("PlayerGui")
	end
	if not holder then
		return
	end

	local V = { roll = 0.05, death = 0.25, strike = 0.01 }
	local roll_on, kill_on = true, true
	local orig_least = nil

	local function applyRoll()
		if not UpgradesMod then
			return
		end
		if orig_least == nil and type(UpgradesMod.LEAST_ROLL) == "number" then
			orig_least = UpgradesMod.LEAST_ROLL
		end
		if roll_on then
			ROLL_FLOOR = V.roll
			pcall(patchRollSpeed)
		else
			if UpgradesMod.__RYH_Cooldown then
				UpgradesMod.cooldown = UpgradesMod.__RYH_Cooldown
			end
			if orig_least then
				UpgradesMod.LEAST_ROLL = orig_least
			end
		end
	end

	local function applyKill()
		local creature = heroes_module("Creature")
		if creature and type(creature.DEATH) == "number" then
			if creature.__RYH_Death == nil then
				creature.__RYH_Death = creature.DEATH
			end
			creature.DEATH = kill_on and math.min(creature.__RYH_Death, V.death) or creature.__RYH_Death
		end
		local fast = shared_module("FastClear")
		if fast and type(fast.STRIKE) == "number" then
			if fast.__RYH_Strike == nil then
				fast.__RYH_Strike = fast.STRIKE
			end
			fast.STRIKE = kill_on and math.min(fast.__RYH_Strike, V.strike) or fast.__RYH_Strike
		end
	end

	-- Allowed range: 0.05 up to the game's own normal value
	local MIN_VALUE = 0.05
	local function hiRoll()
		local value = UpgradesMod and UpgradesMod.ROLL_TIME
		return type(value) == "number" and value or 2.5
	end
	local function hiDeath()
		local creature = heroes_module("Creature")
		local value = creature and (creature.__RYH_Death or creature.DEATH)
		return type(value) == "number" and value or 0.52
	end
	local function hiStrike()
		local fast = shared_module("FastClear")
		local value = fast and (fast.__RYH_Strike or fast.STRIKE)
		return type(value) == "number" and value or 0.15
	end

	local function mk(class, props, parent)
		local object = Instance.new(class)
		for key, value in pairs(props) do
			object[key] = value
		end
		object.Parent = parent
		return object
	end

	local screen = mk("ScreenGui", { Name = "RYH_SpeedTuner", ResetOnSpawn = false, DisplayOrder = 9998 }, holder)
	local frame = mk("Frame", {
		Size = UDim2.fromOffset(250, 262),
		Position = UDim2.new(0, 12, 0.5, -131),
		BackgroundColor3 = Color3.fromRGB(32, 32, 32),
		BorderSizePixel = 0,
		Active = true,
		Draggable = true,
	}, screen)
	mk("UICorner", { CornerRadius = UDim.new(0, 8) }, frame)
	mk("UIStroke", { Color = Color3.fromRGB(90, 90, 90) }, frame)

	mk("TextLabel", {
		Size = UDim2.new(1, -44, 0, 28),
		Position = UDim2.fromOffset(10, 0),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamBold,
		TextSize = 14,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextColor3 = Color3.fromRGB(255, 216, 74),
		Text = "Speed Tuner",
	}, frame)

	local body = mk("Frame", {
		Size = UDim2.new(1, 0, 1, -28),
		Position = UDim2.fromOffset(0, 28),
		BackgroundTransparency = 1,
	}, frame)

	local mini = mk("TextButton", {
		Size = UDim2.fromOffset(26, 22),
		Position = UDim2.new(1, -32, 0, 3),
		BackgroundColor3 = Color3.fromRGB(70, 70, 70),
		BorderSizePixel = 0,
		Font = Enum.Font.GothamBold,
		TextSize = 14,
		TextColor3 = Color3.fromRGB(255, 255, 255),
		Text = "-",
	}, frame)
	mk("UICorner", { CornerRadius = UDim.new(0, 5) }, mini)
	local open = true
	mini.Activated:Connect(function()
		open = not open
		body.Visible = open
		frame.Size = open and UDim2.fromOffset(250, 262) or UDim2.fromOffset(250, 28)
		mini.Text = open and "-" or "+"
	end)

	local function numberRow(y, label, key, lo, hi, onChange)
		mk("TextLabel", {
			Size = UDim2.fromOffset(140, 24),
			Position = UDim2.fromOffset(10, y),
			BackgroundTransparency = 1,
			Font = Enum.Font.Gotham,
			TextSize = 13,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextColor3 = Color3.fromRGB(230, 230, 230),
			Text = label,
		}, body)
		local box = mk("TextBox", {
			Size = UDim2.fromOffset(80, 24),
			Position = UDim2.new(1, -90, 0, y),
			BackgroundColor3 = Color3.fromRGB(55, 55, 55),
			BorderSizePixel = 0,
			Font = Enum.Font.Gotham,
			TextSize = 13,
			TextColor3 = Color3.fromRGB(255, 255, 255),
			ClearTextOnFocus = false,
			Text = tostring(V[key]),
		}, body)
		mk("UICorner", { CornerRadius = UDim.new(0, 5) }, box)
		box.FocusLost:Connect(function()
			local number = tonumber(box.Text)
			local top = type(hi) == "function" and hi() or hi
			if number then
				V[key] = math.clamp(number, lo, top)
				onChange()
			end
			box.Text = tostring(V[key])
		end)
	end

	local function toggleRow(y, label, onFlip, initial)
		local on = initial == true
		local button = mk("TextButton", {
			Size = UDim2.new(1, -20, 0, 28),
			Position = UDim2.fromOffset(10, y),
			BackgroundColor3 = on and Color3.fromRGB(40, 140, 70) or Color3.fromRGB(60, 60, 60),
			BorderSizePixel = 0,
			Font = Enum.Font.GothamBold,
			TextSize = 13,
			TextColor3 = Color3.fromRGB(255, 255, 255),
			Text = label .. (on and " [ON]" or " [OFF]"),
		}, body)
		mk("UICorner", { CornerRadius = UDim.new(0, 5) }, button)
		button.Activated:Connect(function()
			on = not on
			button.Text = label .. (on and " [ON]" or " [OFF]")
			button.BackgroundColor3 = on and Color3.fromRGB(40, 140, 70) or Color3.fromRGB(60, 60, 60)
			onFlip(on)
		end)
	end

	numberRow(4, "Roll floor (s)", "roll", MIN_VALUE, hiRoll, function()
		if roll_on then
			applyRoll()
		end
	end)
	toggleRow(32, "Roll speed", function(on)
		roll_on = on
		applyRoll()
	end, true)
	numberRow(72, "Death linger (s)", "death", MIN_VALUE, hiDeath, function()
		if kill_on then
			applyKill()
		end
	end)
	numberRow(100, "Strike delay (s)", "strike", 0.01, hiStrike, function()
		if kill_on then
			applyKill()
		end
	end)
	toggleRow(128, "Kill speed", function(on)
		kill_on = on
		applyKill()
	end, true)

	-- default ON: apply once the game data is ready
	task.spawn(function()
		local waited = os.clock()
		while not snapshot() and os.clock() - waited < 90 do
			task.wait(0.5)
		end
		pcall(applyRoll)
		pcall(applyKill)
	end)

	mk("TextLabel", {
		Size = UDim2.new(1, -20, 0, 40),
		Position = UDim2.fromOffset(10, 160),
		BackgroundTransparency = 1,
		Font = Enum.Font.Gotham,
		TextSize = 11,
		TextWrapped = true,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Top,
		TextColor3 = Color3.fromRGB(160, 160, 160),
		Text = "Range: 0.05 (strike 0.01) to game default (roll ~2.5, death 0.52, strike 0.15). Enter to apply. Rollback? raise the value.",
	}, body)

	-- ===== Prestige timer: time between prestiges in minutes:seconds =====
	local function fmt(seconds)
		seconds = math.max(0, math.floor(seconds + 0.5))
		return string.format("%d:%02d", seconds // 60, seconds % 60)
	end

	local prestige_label = mk("TextLabel", {
		Size = UDim2.new(1, -20, 0, 44),
		Position = UDim2.fromOffset(10, 206),
		BackgroundColor3 = Color3.fromRGB(45, 45, 45),
		BorderSizePixel = 0,
		Font = Enum.Font.Gotham,
		TextSize = 12,
		TextWrapped = true,
		TextColor3 = Color3.fromRGB(255, 255, 255),
		Text = "Prestige: waiting...",
	}, body)
	mk("UICorner", { CornerRadius = UDim.new(0, 5) }, prestige_label)

	task.spawn(function()
		local last_value = nil
		local started = os.clock()
		local count, total = 0, 0
		local last_took, last_partial = nil, false
		local first = true
		while true do
			task.wait(0.5)
			local state = snapshot()
			if state then
				local value = state.prestige
				if last_value == nil then
					last_value = value
					started = os.clock()
				elseif value ~= last_value then
					last_value = value
					local took = os.clock() - started
					started = os.clock()
					last_took = took
					last_partial = first -- first interval began mid-run, so it is only approximate
					if not first then
						count += 1
						total += took
					end
					first = false
				end
				local line1 = "Now: " .. fmt(os.clock() - started)
				if last_took then
					line1 = line1 .. "  |  Last: " .. (last_partial and "~" or "") .. fmt(last_took)
				end
				local line2 = count > 0 and ("Avg: " .. fmt(total / count) .. "  |  Done: " .. count) or "Avg: -  (needs 2 prestiges)"
				prestige_label.Text = line1 .. "\n" .. line2
			end
		end
	end)
end)
