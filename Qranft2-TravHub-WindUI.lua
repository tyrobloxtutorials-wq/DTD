if not game:IsLoaded() then
	game.Loaded:Wait()
end

if game.GameId ~= 66654135 then
	game:GetService("Players").LocalPlayer:Kick("قرانفت: هذا السكربت مخصص للعبة Murder Mystery 2 فقط.")
	return
end

local tbl = {Print = print}
tbl.Started = os.clock()
tbl.Last = os.clock()
tbl.Done = 0
tbl.Total = 4
local ok, result = pcall(getrenv)

if ok and type(result) == "table" and type(result.print) == "function" then
	tbl.Print = result.print
end

function tbl.Show()
	local ok, result = pcall(identifyexecutor)
	local resultRef = result

	if not ok or type(resultRef) ~= "string" then
		resultRef = "Unknown"
	end

	local v1 = string.rep("=", 54)

	tbl.Print(table.concat({
		"",
		v1,
		"   QRANFT 2  //  Murder Mystery 2",
		"   Executor: " .. resultRef .. "   //   Player: " .. game:GetService("Players").LocalPlayer.Name,
		v1,
	}, "\n"))
end

function tbl.Step(arg1)
	local v1 = os.clock()
	tbl.Done = math.min(tbl.Done + 1, tbl.Total)
	local v2 = math.floor(tbl.Done / tbl.Total * 20 + 0.5)
	local Print = tbl.Print
	local format = string.format
	local v3 = string.rep("#", v2) .. string.rep(".", 20 - v2)
	local floor = math.floor
	local Done = tbl.Done

	Print(format(
		"[Qranft] [%s] %3d%%  %-24s +%dms",
		v3,
		floor(Done / tbl.Total * 100),
		arg1,
		math.floor((v1 - tbl.Last) * 1000)
	))

	tbl.Last = v1
end

function tbl.Ready()
	local v1 = string.rep("=", 54)
	tbl.Print(table.concat(
		{v1, string.format("   >> QRANFT 2 READY in %dms", math.floor((os.clock() - tbl.Started) * 1000)), v1},
		"\n"
	))
end

pcall(tbl.Show)
pcall(tbl.Step, "Core")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local VirtualUser = game:GetService("VirtualUser")
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")
local Lighting = game:GetService("Lighting")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer
local tbl1 = {}

tbl1.Config = {
	TeamName = "قرانفت",
	LogoId = "",
	SplashDuration = 6,
	SaveFolder = "Qranft2_MM2",
	UpdateLog = {
		{
			"قرانفت 2",
			"دمج سكربتين في واحد بدون تكرار: دائرة الإطلاق، بيض الحدث، مربعات وخطوط، زر إطلاق عائم، تفادي الرصاص",
		},
		{
			"قرانفت",
			"واجهة متكيفة (كمبيوتر وجوال)\nتحسين الزراعة والقتال والحركة",
		},
	},
	LoadTimeout = 10,
	AlertTries = 20,
	AlertRetry = 0.5,
	JobFailLimit = 5,
	JobFailWindow = 10,
	StatusRefresh = 1,
	TickDelay = 0.5,
	RoleRefresh = 1,
	ShootStands = {
		Vector3.new(0, 0, 6),
		Vector3.new(0, 0, -6),
		Vector3.new(6, 0, 0),
		Vector3.new(-6, 0, 0),
		Vector3.new(0, 6, 3),
	},
	ShootAttempts = 3,
	ShootConfirm = 0.8,
	ShootSettle = 0.25,
	ShootReturn = 0.3,
	ShootCooldown = 1.2,
	StabCooldown = 0.9,
	BusyTimeout = 6,
	StabOffset = 2,
	KillAuraRange = 18,
	GunGrabHold = 0.35,
	FarmSpeed = 25,
	FarmSpeedMax = 28,
	FarmMurdererRadius = 30,
	FarmArrive = 1.5,
	FarmBrake = 20,
	FarmGroundLift = 4,
	FarmGroundReach = 400,
	FarmIdleWait = 0.3,
	FarmSettle = 0.15,
	FarmSkipTime = 4,
	FlingVelocityCap = 120,
	XRayTransparency = 0.6,
	DodgeRange = 22,
	DodgeCooldown = 2.5,
	VictimPriority = {Sheriff = 1, Hero = 1, Innocent = 2},
	FlingForce = 90000,
	FlingTime = 2.5,
	FlySpeed = 70,
	FovDefault = 120,
	FovMin = 40,
	FovMax = 500,
	FovPredictionDefault = 165,
	EggPattern = "egg",
	EggSkipTime = 6,
	EggHold = 0.3,
	GunDodgeDot = 0.85,
	GunDodgeRange = 80,
	GunDodgeStep = 18,
	GunDodgeCooldown = 0.6,
	HitboxDefault = 5,
	ShotButtonSize = 56,
	ServerListLimit = 100,
	ColorNames = {"أبيض", "أحمر", "أخضر", "أزرق", "أصفر", "بنفسجي"},
	NamedColors = {
		["أبيض"] = Color3.fromRGB(255, 255, 255),
		["أحمر"] = Color3.fromRGB(255, 70, 70),
		["أخضر"] = Color3.fromRGB(80, 230, 120),
		["أزرق"] = Color3.fromRGB(70, 140, 255),
		["أصفر"] = Color3.fromRGB(255, 220, 70),
		["بنفسجي"] = Color3.fromRGB(170, 100, 255),
	},
	SpeedDefault = 16,
	JumpDefault = 50,
	LobbyName = "RegularLobby",
	Colors = {
		Murderer = Color3.fromHSV(0, 0.75, 1),
		Sheriff = Color3.fromHSV(0.6, 0.7, 1),
		Hero = Color3.fromHSV(0.14, 0.8, 1),
		Innocent = Color3.fromHSV(0.33, 0.6, 0.95),
		Gun = Color3.fromHSV(0.12, 0.9, 1),
		Coin = Color3.fromHSV(0.15, 0.6, 1),
	},
}

local Config = tbl1.Config

-- UI library: same release URL Trav Hub loads. "latest" is not pinned, so a WindUI update can change behavior.
Config.WindUIUrl = "https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"
Config.DefaultTheme = "Midnight"
Config.ThemeNames = {
	"Rose", "Easter", "CottonCandy", "Dark", "Light", "Midnight", "Crimson", "Violet", "Indigo",
	"Sky", "Plant", "Red", "Emerald", "Amber", "MonokaiPro", "Mellowsi", "Rainbow",
}
Config.ReportIntervals = {"معطّل", "1", "5", "10", "15", "30", "60"}
Config.EventMultipliers = {"2", "3", "4", "5", "10", "20", "50", "100"}
Config.WebhookPrefixes = {
	"https://discord.com/api/webhooks/",
	"https://discordapp.com/api/webhooks/",
	"https://ptb.discord.com/api/webhooks/",
	"https://canary.discord.com/api/webhooks/",
}
-- Source: Trav Hub "Open Item Spawner" button. The script behind this URL has not been reviewed.
Config.SpawnerUrl = "https://pastefy.app/6s9N6uHP/raw"
table.insert(Config.UpdateLog, 1, {
	"قرانفت 2 + Trav Hub",
	"واجهة WindUI بدل المكتبة القديمة\nكشف العملات وتقارير الجلسة والويب هوك\nقذف القاتل عند امتلاء الحقيبة\nتبويب الحدث والمظهر",
})

local tbl2 = {
	Alive = true,
	Conns = {},
	Roles = {},
	LastRoleFetch = 0,
	LastShoot = 0,
	LastStab = 0,
	ActionBusy = false,
	BusySince = 0,
	ShootBusy = false,
	LastDodge = 0,
	FarmBusy = false,
}

tbl2.FarmHome = nil
tbl2.FarmMover = nil
tbl2.Bag = {Current = 0, Max = 0}
tbl2.SkippedCoins = {}
tbl2.XRayMap = nil
tbl2.XRayParts = {}
tbl2.Skins = {}
tbl2.KillBusy = false
tbl2.NoclipConn = nil
tbl2.NoclipSaved = {}
tbl2.FlyConn = nil
tbl2.FlyVelocity = nil
tbl2.StickTarget = nil
tbl2.Hook = nil
local tbl3 = {Players = {}}
tbl3.Gun = nil
tbl2.Esp = tbl3
tbl2.LightingDefaults = nil
tbl2.Halted = {}
tbl2.FovCircle = nil
tbl2.LastGunDodge = 0
tbl2.GunDropSeen = nil
tbl2.EggSet = {}
tbl2.EggSkipped = {}
tbl2.EggConns = {}
tbl2.EggScanned = false
tbl2.EggBusy = false
tbl2.Hitboxes = {}
tbl2.DrawEsp = {}
tbl2.ShotGui = nil
tbl2.ShotButtonRef = nil

local tbl4 = {
	AutoGrabGun = false,
	AutoShoot = false,
	SilentAim = false,
	AutoKillAll = false,
	KillAura = false,
	KnifeAim = false,
	AutoDodge = false,
	Kaitun = false,
	AutoFarm = false,
	FarmSpeed = 25,
	ResetWhenFull = false,
	AntiFling = false,
	XRay = false,
	Aimbot = false,
	AimSmooth = 70,
}

tbl4.SkinSource = nil
tbl4.EspPlayers = false
tbl4.EspGun = false
tbl4.RoleNotify = false
tbl4.SpeedOn = false
tbl4.WalkSpeed = 24
tbl4.JumpOn = false
tbl4.JumpPower = 70
tbl4.InfJump = false
tbl4.Noclip = false
tbl4.Fly = false
tbl4.Fullbright = false
tbl4.AntiAfk = false
tbl4.TrollTarget = nil
tbl4.TeleportTarget = nil
tbl4.FovShoot = false
tbl4.FovRadius = Config.FovDefault
tbl4.FovPrediction = Config.FovPredictionDefault
tbl4.FovPart = "Head"
tbl4.FovWallCheck = true
tbl4.FovCircle = true
tbl4.FovColor = "أبيض"
tbl4.ShotButton = false
tbl4.ShotButtonSize = Config.ShotButtonSize
tbl4.GunDodge = false
tbl4.BoxEsp = false
tbl4.TracerEsp = false
tbl4.GunNotify = false
tbl4.Hitbox = false
tbl4.HitboxSize = Config.HitboxDefault
tbl4.HitboxColor = "أحمر"
tbl4.EggFarm = false
tbl4.CoinWatch = false
tbl4.FlingMurdererAtMax = false
tbl4.ReportInterval = Config.ReportIntervals[1]
tbl4.WebhookUrl = ""
tbl4.WebhookEnabled = false
tbl4.EventMultiplier = 2
tbl2.Opt = tbl4
tbl1.State = tbl2
local State = tbl1.State

for _, v1 in ipairs({
	"Util",
	"Round",
	"Sheriff",
	"Murderer",
	"Troll",
	"Survive",
	"Kaitun",
	"Farm",
	"Aim",
	"Skin",
	"Teleport",
	"Movement",
	"Esp",
	"Visual",
	"Session",
	"Scheduler",
	"Fov",
	"Egg",
	"Hitbox",
	"DrawEsp",
	"ShotButton",
	"Server",
	"Notify",
	"Coins",
	"Event",
}) do
	tbl1[v1] = {}
end

function tbl1.Util.Try(arg1, ...)
	local ok, result = pcall(arg1, ...)

	if not ok then
		warn("[Qranft]", result)
	end

	return ok, result
end

function tbl1.Util.RoleName(arg1)
	local names = {Murderer = "القاتل", Sheriff = "الشريف", Hero = "البطل", Innocent = "بريء", Dead = "ميت"}
	return names[arg1] or tostring(arg1)
end

function tbl1.Util.Alert(arg1)
	warn("[Qranft] " .. arg1)
	task.spawn(function()
		local StarterGui = game:GetService("StarterGui")
		for _ = 1, tonumber(Config.AlertTries) do
			if pcall(StarterGui.SetCore, StarterGui, "SendNotification", {Title = "قرانفت", Text = arg1, Duration = 8}) then
				return
			end
			task.wait(Config.AlertRetry)
		end
	end)
end

function tbl1.Util.HttpGet(arg1)
	local ok, result = pcall(game.HttpGet, game, arg1)

	if ok and type(result) == "string" then
		return result
	end

	local v1 = type(request) == "function" and request or type(http_request) == "function" and http_request or type(syn) == "table" and syn.request or type(http) == "table" and http.request

	if type(v1) ~= "function" then
		return nil
	end

	local ok1, result1 = pcall(v1, {Url = arg1, Method = "GET"})

	if ok1 and type(result1) == "table" and tonumber(result1.StatusCode) == 200 and type(result1.Body) == "string" then
		return result1.Body
	end

	return nil
end

function tbl1.Util.Mount(arg1)
	local ok, result = pcall(gethui)

	if ok and typeof(result) == "Instance" and pcall(function()
		arg1.Parent = result
	end) then
		return
	end

	if pcall(function()
		arg1.Parent = game:GetService("CoreGui")
	end) then
		return
	end

	arg1.Parent = LocalPlayer:FindFirstChildOfClass("PlayerGui") or LocalPlayer:WaitForChild("PlayerGui", Config.LoadTimeout)
end

function tbl1.Util.CopyClipboard(arg1)
	local v1 = setclipboard or toclipboard or Clipboard and Clipboard.set

	if type(v1) == "function" then
		pcall(v1, arg1)
		return true
	end

	return false
end


-- WindUI adapter: exposes the same Library surface the Qranft UI code was written against
-- (Toggles, Options, Notify, Every, OnUnload, Unload, Compat, CreateWindow, tabs and groupboxes),
-- but every control is a native WindUI element. Game logic below this block is untouched.
function tbl1.Util.LoadLibrary()
	local source = tbl1.Util.HttpGet(Config.WindUIUrl)

	if not source then
		tbl1.Util.Alert("تعذّر تحميل مكتبة الواجهة WindUI")
		return nil
	end

	local chunk, compileError = loadstring(source)

	if not chunk then
		tbl1.Util.Alert("تعذّر تجهيز مكتبة WindUI: " .. tostring(compileError))
		return nil
	end

	local loaded, WindUI = pcall(chunk)

	if not loaded or type(WindUI) ~= "table" or type(WindUI.CreateWindow) ~= "function" then
		tbl1.Util.Alert("مكتبة WindUI لم تعمل كما هو متوقع")
		return nil
	end

	local tbl = {
		Toggles = {},
		Options = {},
		UnloadCallbacks = {},
		Hotkeys = {},
		PlayerDropdowns = {},
		WindUI = WindUI,
		Closed = false,
	}

	tbl.Compat = {
		Caps = {
			Touch = type(firetouchinterest) == "function",
			Namecall = type(hookmetamethod) == "function" or type(getrawmetatable) == "function",
			CheckCaller = type(checkcaller) == "function",
			Drawing = (function()
				local ok, result = pcall(function()
					return type(Drawing.new) == "function"
				end)
				return ok and result == true
			end)(),
		},
		Has = function(arg1)
			for _, v1 in ipairs(arg1 or {}) do
				if not tbl.Compat.Caps[v1] then
					return false
				end
			end
			return true
		end,
		HookMeta = function(arg1, arg2, arg3)
			if type(hookmetamethod) == "function" then
				local v1 = hookmetamethod(arg1, arg2, function(...)
					return arg3(...)
				end)
				return v1, function()
					pcall(hookmetamethod, arg1, arg2, v1)
				end
			end

			if type(getrawmetatable) == "function" then
				local v2 = getrawmetatable(arg1)

				local v3 = setreadonly or make_writeable and function(arg1, arg2)
					if not arg2 then
						make_writeable(arg1)
					end
				end

				if v3 then
					pcall(v3, v2, false)
				end

				local v4 = v2[arg2]
				v2[arg2] = arg3

				if v3 then
					pcall(v3, v2, true)
				end

				return v4, function()
					if v3 then
						pcall(v3, v2, false)
					end

					v2[arg2] = v4

					if v3 then
						pcall(v3, v2, true)
					end
				end
			end

			return nil, function() end
		end,
		NeedCap = function(arg1, arg2)
			if not tbl.Compat.Has(arg2) then
				tbl.Compat.Block(arg1, "غير مدعوم في الإكسكيوتر الخاص بك")
			end
		end,
		Block = function(arg1, arg2)
			local v1 = tbl.Options[arg1] or tbl.Toggles[arg1]
			if v1 and v1.SetLocked then
				v1:SetLocked(true, arg2)
			end
		end,
	}

	local warned = {}

	local function warnOnce(key, message)
		if not warned[key] then
			warned[key] = true
			warn("[Qranft] " .. message)
		end
	end

	-- Optional WindUI methods differ between releases, so every call that is not
	-- guaranteed goes through here: a missing method is a no-op, not a crash.
	local function call(element, method, ...)
		if not element then
			return false
		end

		local fn = element[method]

		if type(fn) ~= "function" then
			return false
		end

		return (pcall(fn, element, ...))
	end

	local function playerNames()
		local names = {}

		for _, player in ipairs(Players:GetPlayers()) do
			if player ~= LocalPlayer then
				names[#names + 1] = player.Name
			end
		end

		table.sort(names)
		return names
	end

	local function makeElement(container, kind, spec)
		local method = container[kind]

		if type(method) ~= "function" then
			warnOnce("kind" .. kind, "WindUI has no '" .. kind .. "' element in this release")
			return nil
		end

		local ok, element = pcall(method, container, spec)

		if not ok then
			warn("[Qranft] WindUI " .. kind .. " '" .. tostring(spec.Title) .. "' failed:", element)
			return nil
		end

		return element
	end

	local notifyIcons = {
		Success = "check-circle",
		Warning = "alert-triangle",
		Danger = "x-circle",
		Error = "x-circle",
	}

	function tbl:Notify(arg2, arg3, arg4, arg5)
		local title = arg2
		local text = arg3

		if not arg3 then
			text = tostring(arg2)
			title = "قرانفت"
		end

		pcall(WindUI.Notify, WindUI, {
			Title = title,
			Content = text,
			Desc = text,
			Duration = arg4 or 4,
			Icon = notifyIcons[arg5] or "info",
		})
	end

	function tbl:SetTheme(name)
		local ok, err = pcall(WindUI.SetTheme, WindUI, name)

		if ok then
			self:Notify("السمة", "تم التغيير إلى " .. tostring(name), 3, "Success")
		else
			warn("[Qranft] SetTheme failed:", err)
		end
	end

	function tbl:Every(arg2, arg3)
		task.spawn(function()
			while State.Alive and not self.Closed do
				tbl1.Util.Try(arg3)
				task.wait(arg2)
			end
		end)
	end

	function tbl:OnUnload(arg2)
		table.insert(self.UnloadCallbacks, arg2)
	end

	function tbl:Unload()
		if self.Closed then
			return
		end

		self.Closed = true

		for _, unloadCallback in ipairs(self.UnloadCallbacks) do
			tbl1.Util.Try(unloadCallback)
		end

		if self.Window then
			call(self.Window.Native, "Destroy")
		end
	end

	function tbl.LoadAutoloadConfig(_)
	end

	-- ===== groupbox: a header section plus elements appended to the tab =====

	local Group = {}
	Group.__index = Group

	function Group:AddToggle(name, spec)
		local default = spec.Default == true
		local obj = {Name = name, Text = spec.Text, Value = default, Locked = false}

		local function fire(value)
			if spec.Callback then
				tbl1.Util.Try(spec.Callback, value)
			end
		end

		obj.Element = makeElement(self.Tab, "Toggle", {
			Title = spec.Risky and (spec.Text .. " ⚠") or spec.Text,
			Desc = spec.Description,
			Value = default,
			Default = default,
			Callback = function(value)
				value = value == true

				if obj.Value == value then
					return
				end

				if obj.Locked and value then
					call(obj.Element, "Set", false)
					return
				end

				obj.Value = value
				fire(value)
			end,
		})

		function obj:SetValue(value)
			value = value == true

			if self.Value == value or (self.Locked and value) then
				return
			end

			self.Value = value
			call(self.Element, "Set", value)
			fire(value)
		end

		function obj:SetLocked(locked, reason)
			self.Locked = locked and true or false

			if self.Locked then
				if self.Value then
					self:SetValue(false)
				end

				call(self.Element, "Lock")
				call(self.Element, "SetDesc", reason or "غير متاح")
			else
				call(self.Element, "Unlock")
			end
		end

		function obj:AddKeyPicker(keyName, keySpec)
			table.insert(tbl.Hotkeys, {
				Name = keyName,
				Toggle = self,
				Key = keySpec.Default or "None",
				Mode = keySpec.Mode or "Toggle",
			})

			return self
		end

		tbl.Toggles[name] = obj
		tbl.Options[name] = obj
		return obj
	end

	function Group:AddSlider(name, spec)
		local minimum = spec.Min
		local maximum = spec.Max
		local default = math.clamp(tonumber(spec.Default) or minimum, minimum, maximum)
		local obj = {Name = name, Value = default}

		local function fire(value)
			if spec.Callback then
				tbl1.Util.Try(spec.Callback, value)
			end
		end

		obj.Element = makeElement(self.Tab, "Slider", {
			Title = spec.Suffix and (spec.Text .. " (" .. spec.Suffix .. ")") or spec.Text,
			Desc = spec.Description,
			Step = 10 ^ -(spec.Rounding or 0),
			Value = {Min = minimum, Max = maximum, Default = default},
			Callback = function(value)
				value = tonumber(value)

				if not value then
					return
				end

				obj.Value = value
				fire(value)
			end,
		})

		function obj:SetValue(value)
			value = math.clamp(tonumber(value) or self.Value, minimum, maximum)
			self.Value = value
			call(self.Element, "Set", value)
			fire(value)
		end

		tbl.Options[name] = obj
		return obj
	end

	function Group:AddDropdown(name, spec)
		local isPlayer = spec.SpecialType == "Player"
		local values = isPlayer and playerNames() or table.clone(spec.Values or {})
		local obj = {Name = name, Value = spec.Default}

		local function fire(value)
			if spec.Callback then
				tbl1.Util.Try(spec.Callback, value)
			end
		end

		obj.Element = makeElement(self.Tab, "Dropdown", {
			Title = spec.Text,
			Desc = spec.Description,
			Values = values,
			Value = spec.Default,
			Default = spec.Default,
			AllowNone = isPlayer,
			Callback = function(value)
				obj.Value = value
				fire(value)
			end,
		})

		function obj:SetValue(value)
			self.Value = value

			if not call(self.Element, "Select", value) then
				call(self.Element, "Set", value)
			end

			fire(value)
		end

		if isPlayer then
			table.insert(tbl.PlayerDropdowns, obj)
		end

		tbl.Options[name] = obj
		return obj
	end

	function Group:AddInput(name, spec)
		local obj = {Name = name, Value = spec.Default or ""}

		obj.Element = makeElement(self.Tab, "Input", {
			Title = spec.Text,
			Desc = spec.Description,
			Value = obj.Value,
			Placeholder = spec.Placeholder,
			PlaceholderText = spec.Placeholder,
			Callback = function(text)
				obj.Value = tostring(text or "")

				if spec.Callback then
					tbl1.Util.Try(spec.Callback, obj.Value)
				end
			end,
		})

		function obj:SetValue(value)
			self.Value = tostring(value or "")
			call(self.Element, "Set", self.Value)
		end

		tbl.Options[name] = obj
		return obj
	end

	function Group:AddLabel(text)
		local obj = {Value = text}
		obj.Element = makeElement(self.Tab, "Paragraph", {Title = text})

		function obj:SetText(newText)
			self.Value = newText

			if not call(self.Element, "SetTitle", newText) then
				warnOnce("settitle", "this WindUI release cannot update Paragraph titles, status labels stay static")
			end
		end

		return obj
	end

	function Group:AddParagraph(spec)
		local obj = {}
		obj.Element = makeElement(self.Tab, "Paragraph", {Title = spec.Title, Desc = spec.Content})
		return obj
	end

	function Group:AddProgressBar(name, spec)
		local obj = {Name = name, Value = spec.Default or 0}
		obj.Element = makeElement(self.Tab, "Paragraph", {Title = spec.Text, Desc = "0%"})

		function obj:SetValue(value)
			self.Value = value
			call(self.Element, "SetDesc", string.format("%d%%", math.floor(math.clamp(value, 0, 1) * 100 + 0.5)))
		end

		tbl.Options[name] = obj
		return obj
	end

	function Group:AddButton(spec)
		local obj = {}
		local lastClick = -math.huge

		makeElement(self.Tab, "Button", {
			Title = spec.Text,
			Callback = function()
				if spec.DoubleClick then
					local now = os.clock()

					if now - lastClick > 2.5 then
						lastClick = now
						tbl:Notify(spec.Text, "اضغط مرة أخرى للتأكيد", 2.5, "Warning")
						return
					end

					lastClick = -math.huge
				end

				tbl1.Util.Try(spec.Func)
			end,
		})

		-- WindUI has no side-by-side pair in this API surface, so chained buttons stack.
		function obj:AddButton(nextSpec)
			return Group.AddButton(self.Group, nextSpec)
		end

		obj.Group = self
		return obj
	end

	-- ===== tabs and window =====

	local function addGroup(shim, title)
		if shim.Groups > 0 then
			call(shim.Native, "Space")
		end

		shim.Groups = shim.Groups + 1

		if title then
			makeElement(shim.Native, "Section", {Title = title})
		end

		return setmetatable({Tab = shim.Native}, Group)
	end

	local TabShim = {}
	TabShim.__index = TabShim

	function TabShim:AddLeftGroupbox(title)
		return addGroup(self, title)
	end

	function TabShim:AddRightGroupbox(title)
		return addGroup(self, title)
	end

	local WindowShim = {}
	WindowShim.__index = WindowShim

	function WindowShim:AddTabSection(name)
		self.Section = self.Native:Section({
			Title = name,
			Box = false,
			Opened = true,
		})

		return self.Section
	end

	function WindowShim:AddTab(name, icon, desc)
		local parent = self.Section or self.Native
		local native = parent:Tab({
			Title = name,
			Icon = icon,
			Desc = desc,
			IconShape = "Square",
			Border = true,
		})

		return setmetatable({Native = native, Groups = 0}, TabShim)
	end

	local hotkeyNames = {
		"None", "Q", "E", "R", "T", "Y", "F", "G", "H", "J", "K", "L", "Z", "X", "C", "V", "B", "N", "M",
		"One", "Two", "Three", "Four", "Five",
		"F1", "F2", "F3", "F4", "F5", "F6", "F7", "F8", "F9", "F10", "F11", "F12",
		"Insert", "Home", "End", "PageUp", "PageDown", "LeftAlt",
	}

	function WindowShim:AddSettingsTab()
		local tab = self:AddTab("الإعدادات", "settings", "الاختصارات والتحكم بالواجهة")
		local profile = tab:AddLeftGroupbox("الملف الشخصي")

		profile:AddParagraph({
			Title = LocalPlayer.DisplayName,
			Content = "@" .. LocalPlayer.Name .. "  •  المعرّف: " .. tostring(LocalPlayer.UserId),
		})

		local controls = tab:AddRightGroupbox("التحكم بالواجهة")
		controls:AddLabel("إظهار/إخفاء القائمة (كمبيوتر): " .. self.MenuKeyName)
		controls:AddLabel("جوال: اضغط زر قرانفت العائم")

		controls:AddButton({
			Text = "إلغاء تحميل قرانفت",
			DoubleClick = true,
			Func = function()
				tbl:Unload()
			end,
		})

		if #tbl.Hotkeys == 0 then
			return
		end

		local keys = tab:AddLeftGroupbox("الاختصارات")

		for _, entry in ipairs(tbl.Hotkeys) do
			local values = table.clone(hotkeyNames)

			if not table.find(values, entry.Key) then
				table.insert(values, entry.Key)
			end

			keys:AddDropdown("Hotkey_" .. entry.Name, {
				Text = entry.Toggle.Text .. (entry.Mode == "Hold" and " (ضغط مطوّل)" or ""),
				Values = values,
				Default = entry.Key,
				Callback = function(value)
					entry.Key = value or "None"
				end,
			})
		end
	end

	function tbl:CreateWindow(cfg)
		pcall(WindUI.SetTheme, WindUI, Config.DefaultTheme)

		local options = {
			Title = cfg.Title,
			Author = cfg.SubTitle,
			Folder = cfg.ConfigFolder,
			NewElements = true,
			HideSearchBar = false,
			OpenButton = {
				Title = "قرانفت",
				CornerRadius = UDim.new(0, 10),
				StrokeThickness = 3,
				Enabled = true,
				Draggable = true,
				OnlyMobile = false,
				Scale = 1,
				Position = UDim2.new(0, 20, 1, -70),
				Color = ColorSequence.new(Color3.fromRGB(170, 110, 255), Color3.fromRGB(110, 70, 220)),
			},
		}

		local ok, native = pcall(WindUI.CreateWindow, WindUI, options)

		if not ok or not native then
			warn("[Qranft] CreateWindow with full options failed, retrying minimal:", native)
			ok, native = pcall(WindUI.CreateWindow, WindUI, {
				Title = cfg.Title,
				Author = cfg.SubTitle,
				Folder = cfg.ConfigFolder,
			})
		end

		if not ok or not native then
			tbl1.Util.Alert("تعذّر إنشاء نافذة WindUI")
			return nil
		end

		local menuKey = cfg.MenuKey or Enum.KeyCode.RightShift
		call(native, "SetToggleKey", menuKey)

		local window = setmetatable({Native = native, MenuKeyName = menuKey.Name}, WindowShim)
		tbl.Window = window

		call(native, "OnDestroy", function()
			tbl:Unload()
		end)

		tbl1.Util.Connect(UserInputService.InputBegan, function(input, processed)
			if processed or input.UserInputType ~= Enum.UserInputType.Keyboard then
				return
			end

			local keyName = input.KeyCode.Name

			for _, entry in ipairs(tbl.Hotkeys) do
				if entry.Key ~= "None" and entry.Key == keyName then
					if entry.Mode == "Hold" then
						entry.Toggle:SetValue(true)
					else
						entry.Toggle:SetValue(not entry.Toggle.Value)
					end
				end
			end
		end)

		tbl1.Util.Connect(UserInputService.InputEnded, function(input)
			if input.UserInputType ~= Enum.UserInputType.Keyboard then
				return
			end

			local keyName = input.KeyCode.Name

			for _, entry in ipairs(tbl.Hotkeys) do
				if entry.Mode == "Hold" and entry.Key == keyName then
					entry.Toggle:SetValue(false)
				end
			end
		end)

		local function refreshPlayers()
			local names = playerNames()

			for _, dropdown in ipairs(tbl.PlayerDropdowns) do
				call(dropdown.Element, "Refresh", names)
			end
		end

		tbl1.Util.Connect(Players.PlayerAdded, refreshPlayers)
		tbl1.Util.Connect(Players.PlayerRemoving, function()
			task.defer(refreshPlayers)
		end)

		if cfg.OnUnlocked then
			tbl1.Util.Try(cfg.OnUnlocked)
		end

		return window
	end

	return tbl
end

tbl1.GameLib = {}
local GameLib = tbl1.GameLib

function GameLib.Remote(arg1, name, className)
	local v1 = arg1 and arg1:FindFirstChild(name) or ReplicatedStorage:FindFirstChild(name, true)
	return v1 and v1:IsA(className) and v1 or nil
end

local Remotes = ReplicatedStorage:WaitForChild("Remotes", Config.LoadTimeout)
local v2 = Remotes and Remotes:WaitForChild("Gameplay", Config.LoadTimeout)
local v3 = Remotes and Remotes:FindFirstChild("Extras")
GameLib.PlayerData = GameLib.Remote(v2, "GetCurrentPlayerData", "RemoteFunction")
GameLib.CoinCollected = GameLib.Remote(v2, "CoinCollected", "BaseRemoteEvent")
GameLib.CoinsStarted = GameLib.Remote(v2, "CoinsStarted", "BaseRemoteEvent")
GameLib.RoundStart = GameLib.Remote(v2, "RoundStart", "BaseRemoteEvent")
GameLib.RedeemCode = GameLib.Remote(v3, "RedeemCode", "RemoteFunction")
GameLib.Needs = {RoleNotify = {"RoundStart"}, ResetWhenFull = {"CoinCollected"}}

function GameLib.Missing(arg1)
	for _, v1 in ipairs(GameLib.Needs[arg1] or {}) do
		if not GameLib[v1] then
			return v1
		end
	end
	return nil
end

function tbl1.Util:Connect(arg2)
	local connection = self:Connect(arg2)
	table.insert(State.Conns, connection)
	return connection
end

function tbl1.Util.Root(arg1)
	local Character = (arg1 or LocalPlayer).Character
	return Character and Character:FindFirstChild("HumanoidRootPart")
end

function tbl1.Util.Humanoid(arg1)
	local Character = (arg1 or LocalPlayer).Character
	return Character and Character:FindFirstChildOfClass("Humanoid")
end

function tbl1.Util.Tool(player, name)
	local Character = player.Character
	local Backpack = player:FindFirstChild("Backpack")
	return Character and Character:FindFirstChild(name) or Backpack and Backpack:FindFirstChild(name)
end

function tbl1.Round.RefreshRoles()
	if os.clock() - State.LastRoleFetch < Config.RoleRefresh then
		return
	end

	State.LastRoleFetch = os.clock()

	if not GameLib.PlayerData then
		return
	end

	local ok, result = pcall(GameLib.PlayerData.InvokeServer, GameLib.PlayerData)

	if ok and type(result) == "table" then
		State.Roles = result
	end
end

function tbl1.Round.RoleOf(arg1)
	local v1 = State.Roles[arg1.Name]

	if v1 and not v1.Dead and v1.Role then
		return v1.Role
	end

	if tbl1.Util.Tool(arg1, "Knife") then
		return "Murderer"
	end

	if tbl1.Util.Tool(arg1, "Gun") then
		return "Sheriff"
	end

	return v1 and v1.Dead and "Dead" or "Innocent"
end

function tbl1.Round.FindByRole(arg1)
	for _, player in ipairs(Players:GetPlayers()) do
		if player ~= LocalPlayer and tbl1.Round.RoleOf(player) == arg1 and tbl1.Util.Root(player) then
			return player
		end
	end
	return nil
end

function tbl1.Round.Map()
	for _, child in ipairs(workspace:GetChildren()) do
		if child.Name ~= Config.LobbyName and child:IsA("Model") and child:FindFirstChild("CoinContainer") then
			return child
		end
	end
	return nil
end

function tbl1.Round.Lobby()
	local v1 = workspace:FindFirstChild(Config.LobbyName)

	if v1 then
		return v1
	end

	for _, child in ipairs(workspace:GetChildren()) do
		if child:IsA("Model") and child.Name:find("Lobby") then
			return child
		end
	end

	return nil
end

function tbl1.Round.IAmPlaying()
	local v1 = State.Roles[LocalPlayer.Name]
	local v2 = tbl1.Util.Humanoid()
	return tbl1.Round.Map() ~= nil and v2 ~= nil and v2.Health > 0 and v1 ~= nil and not v1.Dead
end

function tbl1.Round.GunDrop()
	local v1 = tbl1.Round.Map()
	return v1 and v1:FindFirstChild("GunDrop", true) or workspace:FindFirstChild("GunDrop")
end

function tbl1.Movement.SetNoclip(arg1)
	if State.NoclipConn then
		State.NoclipConn:Disconnect()
		State.NoclipConn = nil
	end

	if not arg1 then
		tbl1.Movement.RestoreCollision()
		return
	end

	local NoclipSaved = State.NoclipSaved

	State.NoclipConn = tbl1.Util.Connect(RunService.Stepped, function()
		local Character = LocalPlayer.Character

		if not Character then
			return
		end

		for _, child in ipairs(Character:GetChildren()) do
			if child:IsA("BasePart") then
				if NoclipSaved[child] == nil then
					NoclipSaved[child] = child.CanCollide
				end
				child.CanCollide = false
			end
		end
	end)
end

function tbl1.Movement.RestoreCollision()
	for k, v1 in pairs(State.NoclipSaved) do
		if k.Parent then
			k.CanCollide = v1
		end
	end
	table.clear(State.NoclipSaved)
end

function tbl1.Movement.RefreshNoclip()
	tbl1.Movement.SetNoclip(State.Opt.Noclip or State.FarmBusy)
end

function tbl1.Movement.Apply()
	local v1 = tbl1.Util.Humanoid()

	if not v1 then
		return
	end

	local Opt = State.Opt

	if Opt.SpeedOn then
		v1.WalkSpeed = Opt.WalkSpeed
	end

	if Opt.JumpOn then
		v1.UseJumpPower = true
		v1.JumpPower = Opt.JumpPower
	end
end

function tbl1.Movement.RestoreSpeed()
	local v1 = tbl1.Util.Humanoid()
	if v1 then
		v1.WalkSpeed = Config.SpeedDefault
	end
end

function tbl1.Movement.RestoreJump()
	local v1 = tbl1.Util.Humanoid()
	if v1 then
		v1.JumpPower = Config.JumpDefault
	end
end

function tbl1.Movement.InitInfJump()
	tbl1.Util.Connect(UserInputService.JumpRequest, function()
		local v1 = tbl1.Util.Humanoid()
		if State.Opt.InfJump and v1 then
			v1:ChangeState(Enum.HumanoidStateType.Jumping)
		end
	end)
end

function tbl1.Movement.SetFly(arg1)
	if State.FlyConn then
		State.FlyConn:Disconnect()
		State.FlyConn = nil
	end

	if State.FlyVelocity then
		State.FlyVelocity:Destroy()
		State.FlyVelocity = nil
	end

	local v1 = tbl1.Util.Humanoid()

	if v1 then
		v1.PlatformStand = false
	end

	if not arg1 then
		return
	end

	local bodyVelocity = Instance.new("BodyVelocity")
	bodyVelocity.MaxForce = Vector3.one * 1000000000
	bodyVelocity.Velocity = Vector3.zero
	State.FlyVelocity = bodyVelocity

	State.FlyConn = tbl1.Util.Connect(RunService.RenderStepped, function()
		local v1 = tbl1.Util.Root()
		local v2 = tbl1.Util.Humanoid()

		if not v1 or not v2 then
			return
		end

		bodyVelocity.Parent = v1
		v2.PlatformStand = true
		local v3 = (UserInputService:IsKeyDown(Enum.KeyCode.Space) and 1 or 0) - (UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) and 1 or 0)
		bodyVelocity.Velocity = (v2.MoveDirection + Vector3.yAxis * v3) * Config.FlySpeed
	end)
end

function tbl1.Util.Busy()
	return State.ActionBusy and os.clock() - State.BusySince < Config.BusyTimeout
end

function tbl1.Util.SetBusy(actionBusy)
	State.ActionBusy = actionBusy
	State.BusySince = os.clock()
end

function tbl1.Util.WarpAndReturn(cFrame, arg2)
	local v1 = tbl1.Util.Root()

	if not v1 or not cFrame or tbl1.Util.Busy() then
		return false
	end

	tbl1.Util.SetBusy(true)
	local CFrame1 = v1.CFrame

	local v2 = tbl1.Util.Try(function()
		v1.CFrame = cFrame
		v1.AssemblyLinearVelocity = Vector3.zero
		arg2()
	end)

	local v3 = tbl1.Util.Root()

	if v3 then
		v3.CFrame = CFrame1
	end

	tbl1.Util.SetBusy(false)
	return v2
end

function tbl1.Sheriff.Gun()
	return tbl1.Util.Tool(LocalPlayer, "Gun")
end

function tbl1.Sheriff.Equip(arg1)
	local v1 = tbl1.Util.Humanoid()
	if v1 and arg1.Parent ~= LocalPlayer.Character then
		v1:EquipTool(arg1)
	end
end

function tbl1.Sheriff.ClearStand(player, arg2)
	local raycastParams = RaycastParams.new()
	raycastParams.FilterType = Enum.RaycastFilterType.Exclude
	raycastParams.FilterDescendantsInstances = {LocalPlayer.Character, player.Character}

	for _, shootStand in ipairs(Config.ShootStands) do
		local Position = (arg2.CFrame * CFrame.new(shootStand)).Position
		if not workspace:Raycast(Position, arg2.Position - Position, raycastParams) then
			return CFrame.lookAt(Position, arg2.Position)
		end
	end

	return CFrame.lookAt((arg2.CFrame * CFrame.new(Config.ShootStands[1])).Position, arg2.Position)
end

function tbl1.Sheriff.ShootTarget(arg1)
	local v1 = tbl1.Sheriff.Gun()
	local v2 = tbl1.Util.Root(arg1)

	if not v1 or not v2 or os.clock() - State.LastShoot < Config.ShootCooldown then
		return false
	end

	State.LastShoot = os.clock()
	tbl1.Sheriff.Equip(v1)

	return tbl1.Util.WarpAndReturn(tbl1.Sheriff.ClearStand(arg1, v2), function()
		task.wait(Config.ShootSettle)
		local v3 = tbl1.Util.Root()
		local v4 = v3 and v3:FindFirstChild("GunRaycastAttachment")
		local v5 = tbl1.Util.Root(arg1)
		v1.Shoot:FireServer(v4 and v4.WorldCFrame or v3.CFrame, (v5 or v2).CFrame)
		task.wait(Config.ShootReturn)
	end)
end

function tbl1.Util.IsDead(arg1)
	local v1 = tbl1.Util.Humanoid(arg1)
	return not v1 or v1.Health <= 0
end

function tbl1.Sheriff.ShootMurderer()
	tbl1.Round.RefreshRoles()
	local v1 = tbl1.Round.FindByRole("Murderer")

	if not v1 then
		return false, "لم يتم العثور على القاتل"
	end

	for _ = 1, tonumber(Config.ShootAttempts) do
		if not tbl1.Sheriff.Gun() then
			break
		end

		tbl1.Sheriff.ShootTarget(v1)
		task.wait(Config.ShootConfirm)

		if tbl1.Util.IsDead(v1) then
			return true, v1.Name
		end

		task.wait(math.max(0, Config.ShootCooldown - Config.ShootConfirm))
	end

	return false, v1.Name .. " survived"
end

function tbl1.Sheriff.AutoShootStep()
	if not State.Opt.AutoShoot or State.ShootBusy or not tbl1.Sheriff.Gun() or not tbl1.Round.IAmPlaying() then
		return
	end

	State.ShootBusy = true

	task.spawn(function()
		tbl1.Util.Try(tbl1.Sheriff.ShootMurderer)
		State.ShootBusy = false
	end)
end

function tbl1.Sheriff.GrabGun()
	local v1 = tbl1.Round.GunDrop()

	if not v1 or tbl1.Sheriff.Gun() or not tbl1.Round.IAmPlaying() then
		return false
	end

	local v2 = v1:IsA("BasePart") and v1 or v1:FindFirstChildWhichIsA("BasePart", true)

	if not v2 then
		return false
	end

	return tbl1.Util.WarpAndReturn(v2.CFrame, function()
		local v1 = tbl1.Util.Root()

		if v1 and tbl1.Library.Compat.Caps.Touch then
			firetouchinterest(v1, v2, 0)
			firetouchinterest(v1, v2, 1)
		end

		task.wait(Config.GunGrabHold)
	end)
end

function tbl1.Sheriff.AutoGrabStep()
	if State.Opt.AutoGrabGun and tbl1.Round.RoleOf(LocalPlayer) ~= "Murderer" and tbl1.Round.GunDrop() then
		task.spawn(tbl1.Sheriff.GrabGun)
	end
end

function tbl1.Murderer.Knife()
	return tbl1.Util.Tool(LocalPlayer, "Knife")
end

function tbl1.Murderer.Stab(arg1)
	local v1 = tbl1.Murderer.Knife()
	local v2 = tbl1.Util.Root(arg1)

	if not v1 or not v2 then
		return false
	end

	tbl1.Sheriff.Equip(v1)
	local Events = v1:FindFirstChild("Events")

	if not Events then
		return false
	end

	local v3 = v2.CFrame * CFrame.new(0, 0, Config.StabOffset)

	return tbl1.Util.WarpAndReturn(v3, function()
		Events.KnifeStabbed:FireServer()
		task.wait()
		local v1 = tbl1.Util.Root(arg1)
		Events.HandleTouched:FireServer(v1 or v2)
		task.wait(Config.StabCooldown)
	end)
end

function tbl1.Murderer.Victims()
	local tbl = {}

	for _, player in ipairs(Players:GetPlayers()) do
		local v1 = tbl1.Util.Humanoid(player)
		local v2 = State.Roles[player.Name]
		local v3 = v2 == nil or not v2.Dead

		if player ~= LocalPlayer and v1 and v1.Health > 0 and v3 and tbl1.Util.Root(player) then
			table.insert(tbl, player)
		end
	end

	table.sort(tbl, function(a, b)
		return (Config.VictimPriority[tbl1.Round.RoleOf(a)] or 3) < (Config.VictimPriority[tbl1.Round.RoleOf(b)] or 3)
	end)

	return tbl
end

function tbl1.Murderer.KillAll()
	if not tbl1.Murderer.Knife() then
		return 0
	end

	local num = 0

	for _, v1 in ipairs(tbl1.Murderer.Victims()) do
		if not State.Alive or not tbl1.Murderer.Knife() then
			break
		end
		if tbl1.Murderer.Stab(v1) then
			num = num + 1
		end
	end

	return num
end

function tbl1.Murderer.AutoKillStep()
	if not State.Opt.AutoKillAll or State.KillBusy or not tbl1.Murderer.Knife() or not tbl1.Round.IAmPlaying() then
		return
	end

	State.KillBusy = true

	task.spawn(function()
		tbl1.Util.Try(tbl1.Murderer.KillAll)
		State.KillBusy = false
	end)
end

function tbl1.Murderer.KillAuraStep()
	local v1 = tbl1.Murderer.Knife()
	local v2 = tbl1.Util.Root()

	if not State.Opt.KillAura or not v1 or not v2 or os.clock() - State.LastStab < Config.StabCooldown then
		return
	end

	local Events = v1:FindFirstChild("Events")

	for _, v3 in ipairs(tbl1.Murderer.Victims()) do
		local v4 = tbl1.Util.Root(v3)
		if Events and v4 and (v4.Position - v2.Position).Magnitude <= Config.KillAuraRange then
			State.LastStab = os.clock()
			tbl1.Sheriff.Equip(v1)
			Events.KnifeStabbed:FireServer()
			Events.HandleTouched:FireServer(v4)
			return
		end
	end
end

function tbl1.Murderer.NearestVictimRoot(arg1)
	local v4
	local v5

	for _, v1 in ipairs(tbl1.Murderer.Victims()) do
		local v2 = tbl1.Util.Root(v1)
		local v3 = v2 and (v2.Position - arg1).Magnitude

		if v3 and (not v5 or v3 < v5) then
			v4 = v2
			v5 = v3
		end
	end

	return v4
end

function tbl1.Sheriff.SyncAimHook()
	local v1 = State.Alive and (State.Opt.SilentAim or State.Opt.KnifeAim)
	if v1 and not State.Hook then
		tbl1.Util.Try(tbl1.Sheriff.InstallAimHook)
	elseif not v1 and State.Hook then
		local Hook = State.Hook
		State.Hook = nil
		tbl1.Util.Try(Hook)
	end
end

function tbl1.Sheriff.InstallAimHook()
	if not tbl1.Library.Compat.Has({"Namecall", "CheckCaller"}) then
		return
	end

	local v3

	local v1, v2 = tbl1.Library.Compat.HookMeta(game, "__namecall", function(arg1, ...)
		if not State.Alive or getnamecallmethod() ~= "FireServer" or checkcaller() then
			return v3(arg1, ...)
		end

		local Parent = arg1.Parent
		local Opt = State.Opt

		if Opt.SilentAim and arg1.Name == "Shoot" and Parent and Parent.Name == "Gun" then
			local v1 = tbl1.Round.FindByRole("Murderer")
			local v2 = v1 and tbl1.Util.Root(v1)

			if v2 then
				return v3(arg1, (...), v2.CFrame)
			end
		elseif Opt.KnifeAim and arg1.Name == "KnifeThrown" and Parent and Parent.Name == "Events" then
			local v4 = (...)
			local v5 = tbl1.Murderer.NearestVictimRoot(v4.Position)

			if v5 then
				return v3(arg1, v4, v5.Position)
			end
		end

		return v3(arg1, ...)
	end)

	v3 = v1
	State.Hook = v2
end

function tbl1.Survive.SafestSpot(arg1)
	local v1 = tbl1.Round.Map()
	local v3
	local v4

	for _, v2 in ipairs(v1 and v1.CoinContainer:GetChildren() or {}) do
		if v2:IsA("BasePart") then
			local Magnitude = (v2.Position - arg1).Magnitude
			if not v4 or Magnitude > v4 then
				v3 = v2
				v4 = Magnitude
			end
		end
	end

	return v3 and CFrame.new(v3.Position + Vector3.new(0, 3, 0))
end

function tbl1.Survive.DodgeStep()
	local v1 = tbl1.Util.Root()
	local v2 = tbl1.Round.FindByRole("Murderer")
	local v3 = v2 and tbl1.Util.Root(v2)

	if not State.Opt.AutoDodge or not v1 or not v3 or tbl1.Murderer.Knife() or tbl1.Util.Busy() then
		return
	end

	if os.clock() - State.LastDodge < Config.DodgeCooldown or (v3.Position - v1.Position).Magnitude > Config.DodgeRange then
		return
	end

	local v4 = tbl1.Survive.SafestSpot(v3.Position)

	if v4 then
		State.LastDodge = os.clock()
		v1.CFrame = v4
		v1.AssemblyLinearVelocity = Vector3.zero
	end
end

function tbl1.Kaitun.Step()
	if not State.Opt.Kaitun or not tbl1.Round.IAmPlaying() then
		return
	end

	local Opt = State.Opt
	Opt.AutoKillAll = tbl1.Murderer.Knife() ~= nil
	Opt.AutoShoot = tbl1.Sheriff.Gun() ~= nil
	Opt.AutoGrabGun = true
	Opt.AutoDodge = true
	Opt.AutoFarm = true
end

function tbl1.Farm.NearestCoin(arg1, arg2)
	local v1 = not tbl1.Murderer.Knife() and tbl1.Round.FindByRole("Murderer")
	local v2 = v1 and tbl1.Util.Root(v1)
	local v6
	local v7

	for _, child in ipairs(arg1.CoinContainer:GetChildren()) do
		local CoinVisual = child:FindFirstChild("CoinVisual")
		local v3 = State.SkippedCoins[child]
		local v4 = v3 and os.clock() - v3 < Config.FarmSkipTime
		local v5 = v2 and (child.Position - v2.Position).Magnitude < Config.FarmMurdererRadius

		if child:IsA("BasePart") and CoinVisual and not CoinVisual:GetAttribute("Collected") and not v4 and not v5 then
			local Magnitude = (child.Position - arg2).Magnitude
			if not v7 or Magnitude < v7 then
				v6 = child
				v7 = Magnitude
			end
		end
	end

	return v6
end

function tbl1.Farm.BagFull()
	return State.Bag.Max > 0 and State.Bag.Current >= State.Bag.Max
end

function tbl1.Farm.CanRun()
	return State.Alive and State.Opt.AutoFarm and tbl1.Round.IAmPlaying() and not tbl1.Farm.BagFull()
end

function tbl1.Farm.AttachMover(parent)
	local attachment = Instance.new("Attachment")
	attachment.Parent = parent
	local linearVelocity = Instance.new("LinearVelocity")
	linearVelocity.Attachment0 = attachment
	linearVelocity.MaxForce = math.huge
	linearVelocity.RelativeTo = Enum.ActuatorRelativeTo.World
	linearVelocity.VectorVelocity = Vector3.zero
	linearVelocity.Parent = parent
	State.FarmMover = {Attachment = attachment, Velocity = linearVelocity}
	return linearVelocity
end

function tbl1.Farm.DetachMover()
	local FarmMover = State.FarmMover
	if FarmMover then
		FarmMover.Velocity:Destroy()
		FarmMover.Attachment:Destroy()
		State.FarmMover = nil
	end
end

function tbl1.Farm.GlideTo(arg1)
	local v1 = tbl1.Util.Root()
	local FarmMover = State.FarmMover

	if not v1 or not FarmMover or FarmMover.Velocity.Parent ~= v1 then
		tbl1.Farm.DetachMover()
		FarmMover = v1 and {Velocity = tbl1.Farm.AttachMover(v1)}
	end

	while FarmMover and tbl1.Farm.CanRun() and v1.Parent do
		local v2 = arg1 - v1.Position

		if v2.Magnitude <= Config.FarmArrive then
			break
		end

		FarmMover.Velocity.VectorVelocity = v2.Unit * math.min(State.Opt.FarmSpeed, v2.Magnitude * Config.FarmBrake)
		RunService.Heartbeat:Wait()
	end

	if FarmMover then
		FarmMover.Velocity.VectorVelocity = Vector3.zero
	end
end

function tbl1.Farm.Run()
	local v1 = tbl1.Util.Root()

	if v1 then
		tbl1.Farm.AttachMover(v1)
	end

	tbl1.Movement.RefreshNoclip()
	State.FarmHome = v1 and v1.CFrame

	while tbl1.Farm.CanRun() do
		local v2 = tbl1.Round.Map()
		local v3 = tbl1.Util.Root()
		local v4 = v2 and v3 and tbl1.Farm.NearestCoin(v2, v3.Position)

		if v4 and not tbl1.Util.Busy() then
			tbl1.Farm.GlideTo(v4.Position)
			task.wait(Config.FarmSettle)
			State.SkippedCoins[v4] = os.clock()
		else
			local FarmMover = State.FarmMover

			if FarmMover then
				FarmMover.Velocity.VectorVelocity = Vector3.zero
			end

			task.wait(Config.FarmIdleWait)
		end
	end
end

function tbl1.Farm.Settle()
	local v1 = tbl1.Util.Root()
	local FarmHome = State.FarmHome
	State.FarmHome = nil

	if not v1 then
		return
	end

	v1.AssemblyLinearVelocity = Vector3.zero
	local raycastParams = RaycastParams.new()
	raycastParams.FilterType = Enum.RaycastFilterType.Exclude
	raycastParams.FilterDescendantsInstances = {LocalPlayer.Character}

	if workspace:Raycast(
		v1.Position + Vector3.new(0, Config.FarmGroundLift, 0),
		Vector3.new(0, -Config.FarmGroundReach, 0),
		raycastParams
	) or not FarmHome then
		return
	end

	v1.CFrame = FarmHome
end

function tbl1.Farm.Step()
	if State.FarmBusy or not tbl1.Farm.CanRun() then
		return
	end

	State.FarmBusy = true

	task.spawn(function()
		local v1 = tbl1.Util.Try(tbl1.Farm.Run)
		tbl1.Farm.DetachMover()
		tbl1.Farm.Settle()
		State.FarmBusy = false
		tbl1.Movement.RefreshNoclip()
		local v2 = tbl1.Util.Humanoid()

		if v1 and v2 and State.Opt.ResetWhenFull and tbl1.Farm.BagFull() then
			v2.Health = 0
		end
	end)
end

function tbl1.Farm.InitBagTracking()
	if GameLib.CoinCollected then
		tbl1.Util.Connect(GameLib.CoinCollected.OnClientEvent, function(_, arg2, arg3)
			State.Bag.Current = tonumber(arg2) or 0
			State.Bag.Max = tonumber(arg3) or 0
		end)
	end

	if GameLib.CoinsStarted then
		tbl1.Util.Connect(GameLib.CoinsStarted.OnClientEvent, function()
			local Bag = State.Bag
			State.Bag.Current = 0
			Bag.Max = 0
			table.clear(State.SkippedCoins)
		end)
	end

	if not GameLib.RoundStart then
		return
	end

	tbl1.Util.Connect(GameLib.RoundStart.OnClientEvent, function()
		local Bag = State.Bag
		State.Bag.Current = 0
		Bag.Max = 0
		table.clear(State.Roles)
	end)
end

function tbl1.Movement.AntiFlingStep()
	if not State.Opt.AntiFling then
		return
	end

	for _, player in ipairs(Players:GetPlayers()) do
		local v1 = player ~= LocalPlayer and player.Character
		if v1 then
			for _, child in ipairs(v1:GetChildren()) do
				if child:IsA("BasePart") then
					child.CanCollide = false
				end
			end
		end
	end

	local v2 = tbl1.Util.Root()

	if
		v2
		and not tbl1.Util.Busy()
		and not State.Opt.Fly
		and v2.AssemblyLinearVelocity.Magnitude > Config.FlingVelocityCap
	then
		v2.AssemblyLinearVelocity = Vector3.zero
		v2.AssemblyAngularVelocity = Vector3.zero
	end
end

function tbl1.Aim.Target()
	if tbl1.Murderer.Knife() then
		return tbl1.Murderer.Victims()[1]
	end
	return tbl1.Round.FindByRole("Murderer")
end

function tbl1.Aim.Step(arg1)
	if not State.Opt.Aimbot then
		return
	end

	local v1 = tbl1.Aim.Target()
	local v2 = v1 and v1.Character and v1.Character:FindFirstChild("Head")

	if not v2 then
		return
	end

	local CurrentCamera = workspace.CurrentCamera
	local v3 = CFrame.lookAt(CurrentCamera.CFrame.Position, v2.Position)
	local v4 = 1 - (State.Opt.AimSmooth / 100) ^ (arg1 * 60)
	CurrentCamera.CFrame = CurrentCamera.CFrame:Lerp(v3, math.clamp(v4, 0, 1))
end

function tbl1.Visual.ClearXRay()
	for k, xRayPart in pairs(State.XRayParts) do
		if k.Parent then
			k.Transparency = xRayPart
		end
	end

	table.clear(State.XRayParts)
	State.XRayMap = nil
end

function tbl1.Visual.XRayStep()
	if not State.Opt.XRay then
		if State.XRayMap then
			tbl1.Visual.ClearXRay()
		end
		return
	end

	local v1 = tbl1.Round.Map() or tbl1.Round.Lobby()

	if not v1 or State.XRayMap == v1 then
		return
	end

	tbl1.Visual.ClearXRay()
	State.XRayMap = v1
	local CoinContainer = v1:FindFirstChild("CoinContainer")

	for _, descendant in ipairs(v1:GetDescendants()) do
		if descendant:IsA("BasePart") and not (CoinContainer and descendant:IsDescendantOf(CoinContainer)) then
			State.XRayParts[descendant] = descendant.Transparency
			descendant.Transparency = math.max(descendant.Transparency, Config.XRayTransparency)
		end
	end
end

function tbl1.Skin.MeshOf(arg1)
	local v1 = arg1 and arg1:FindFirstChild("Handle")
	return v1 and v1:FindFirstChildWhichIsA("SpecialMesh")
end

function tbl1.Skin.Copy(name, arg2)
	local v1 = name and Players:FindFirstChild(name)
	local v2 = v1 and tbl1.Skin.MeshOf(tbl1.Util.Tool(v1, arg2))

	if not v2 then
		return false
	end

	State.Skins[arg2] = {MeshId = v2.MeshId, TextureId = v2.TextureId, Scale = v2.Scale}
	return true
end

function tbl1.Skin.ApplyStep()
	for k, skin in pairs(State.Skins) do
		local v1 = tbl1.Skin.MeshOf(tbl1.Util.Tool(LocalPlayer, k))
		if v1 and v1.MeshId ~= skin.MeshId then
			local TextureId = skin.TextureId
			local Scale = skin.Scale
			v1.MeshId = skin.MeshId
			v1.TextureId = TextureId
			v1.Scale = Scale
		end
	end
end

function tbl1.Troll.Target()
	return State.Opt.TrollTarget and Players:FindFirstChild(State.Opt.TrollTarget)
end

function tbl1.Troll.Fling(arg1)
	local v1 = tbl1.Util.Root()
	local v2 = tbl1.Util.Root(arg1)

	if not v1 or not v2 or tbl1.Util.Busy() then
		return false
	end

	tbl1.Util.SetBusy(true)
	local CFrame1 = v1.CFrame
	local bodyAngularVelocity = Instance.new("BodyAngularVelocity")
	bodyAngularVelocity.MaxTorque = Vector3.one * math.huge
	bodyAngularVelocity.AngularVelocity = Vector3.new(0, Config.FlingForce, 0)
	bodyAngularVelocity.Parent = v1
	tbl1.Movement.SetNoclip(true)
	local v3 = os.clock()

	while os.clock() - v3 < Config.FlingTime do
		local v4 = tbl1.Util.Root(arg1)

		if not v4 or not v1.Parent then
			break
		end

		v1.CFrame = v4.CFrame
		v1.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
		RunService.Heartbeat:Wait()
	end

	bodyAngularVelocity:Destroy()

	if v1.Parent then
		v1.AssemblyAngularVelocity = Vector3.zero
		v1.AssemblyLinearVelocity = Vector3.zero
		v1.CFrame = CFrame1
	end

	tbl1.Util.SetBusy(false)
	tbl1.Movement.RefreshNoclip()
	return true
end

function tbl1.Troll.Spectate(arg1)
	local v1 = arg1 and tbl1.Util.Humanoid(arg1) or tbl1.Util.Humanoid()
	if v1 then
		workspace.CurrentCamera.CameraSubject = v1
	end
end

function tbl1.Troll.StickStep()
	local v1 = State.StickTarget and Players:FindFirstChild(State.StickTarget)
	local v2 = tbl1.Util.Root()
	local v3 = v1 and tbl1.Util.Root(v1)

	if v2 and v3 and not tbl1.Util.Busy() then
		v2.CFrame = v3.CFrame * CFrame.new(0, 0, 2)
	end
end

function tbl1.Teleport.To(arg1)
	local v1 = tbl1.Util.Root()

	if v1 and arg1 then
		v1.CFrame = arg1 + Vector3.new(0, 3, 0)
		return true
	end

	return false
end

function tbl1.Teleport.ToPlayer(name)
	local v1 = name and Players:FindFirstChild(name)
	local v2 = v1 and tbl1.Util.Root(v1)
	return tbl1.Teleport.To(v2 and v2.CFrame)
end

function tbl1.Teleport.ToLobby()
	local v1 = tbl1.Round.Lobby()
	local v2 = v1 and (v1:FindFirstChild("Spawns", true) or v1:FindFirstChildWhichIsA("SpawnLocation", true))
	local v3 = v2 and (v2:IsA("BasePart") and v2 or v2:FindFirstChildWhichIsA("BasePart"))

	if not v3 and v1 then
		v3 = v1:FindFirstChildWhichIsA("BasePart", true)
	end

	return tbl1.Teleport.To(v3 and v3.CFrame)
end

function tbl1.Teleport.ToMap()
	local v1 = tbl1.Round.Map()
	local v2 = v1 and v1:FindFirstChild("Spawns")
	local v3 = v2 and v2:FindFirstChildWhichIsA("BasePart") or v1 and v1.CoinContainer:FindFirstChildWhichIsA("BasePart")
	return tbl1.Teleport.To(v3 and v3.CFrame)
end

function tbl1.Esp.Init()
	tbl1.Esp.Folder = Instance.new("Folder")
	tbl1.Esp.Folder.Name = HttpService:GenerateGUID(false)
	tbl1.Util.Mount(tbl1.Esp.Folder)
end

function tbl1.Esp.MakeHighlight(adornee, fillColor)
	local highlight = Instance.new("Highlight")
	highlight.FillColor = fillColor
	highlight.OutlineColor = fillColor
	highlight.FillTransparency = 0.65
	highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
	highlight.Adornee = adornee
	highlight.Parent = tbl1.Esp.Folder
	return highlight
end

function tbl1.Esp.MakeLabel(adornee, textColor3)
	local billboardGui = Instance.new("BillboardGui")
	billboardGui.Size = UDim2.fromOffset(180, 36)
	billboardGui.StudsOffset = Vector3.new(0, 3.5, 0)
	billboardGui.AlwaysOnTop = true
	billboardGui.Adornee = adornee
	local textLabel = Instance.new("TextLabel")
	textLabel.Size = UDim2.fromScale(1, 1)
	textLabel.BackgroundTransparency = 1
	textLabel.TextColor3 = textColor3
	textLabel.TextStrokeTransparency = 0.4
	textLabel.Font = Enum.Font.GothamBold
	textLabel.TextSize = 13
	textLabel.Parent = billboardGui
	billboardGui.Parent = tbl1.Esp.Folder
	return billboardGui, textLabel
end

function tbl1.Esp.DropEntry(arg1)
	if arg1 then
		arg1.Highlight:Destroy()
		arg1.Gui:Destroy()
	end
end

function tbl1.Esp.RefreshPlayers()
	local Players1 = State.Esp.Players
	local v1 = tbl1.Util.Root()

	for _, player in ipairs(Players:GetPlayers()) do
		local Character = player.Character
		local v2 = tbl1.Util.Root(player)
		local v3 = Players1[player]
		local v4 = tbl1.Round.RoleOf(player)

		if not (State.Opt.EspPlayers and player ~= LocalPlayer and Character and v2 and v4 ~= "Dead") then
			tbl1.Esp.DropEntry(v3)
			Players1[player] = nil
		else
			if not v3 or v3.Character ~= Character then
				tbl1.Esp.DropEntry(v3)
				local v5, v6 = tbl1.Esp.MakeLabel(v2, Color3.new(1, 1, 1))

				local tbl = {
					Character = Character,
					Highlight = tbl1.Esp.MakeHighlight(Character, Color3.new(1, 1, 1)),
					Gui = v5,
					Label = v6,
				}

				v3 = tbl
				Players1[player] = tbl
			end

			local v7 = Config.Colors[v4] or Config.Colors.Innocent
			local v8 = v1 and math.floor((v2.Position - v1.Position).Magnitude) or 0
			local Highlight = v3.Highlight
			local Label = v3.Label
			v3.Highlight.FillColor = v7
			Highlight.OutlineColor = v7
			Label.TextColor3 = v7
			v3.Label.Text = string.format("%s [%s] %dم", player.DisplayName, tbl1.Util.RoleName(v4), v8)
		end
	end

	for k, v9 in pairs(Players1) do
		if not k.Parent then
			tbl1.Esp.DropEntry(v9)
			Players1[k] = nil
		end
	end
end

function tbl1.Esp.RefreshGun()
	local v1 = State.Opt.EspGun and tbl1.Round.GunDrop()
	local Gun = State.Esp.Gun

	if Gun and Gun.Adornee == v1 then
		return
	end

	tbl1.Esp.DropEntry(Gun)
	State.Esp.Gun = nil

	if v1 then
		local v2, v3 = tbl1.Esp.MakeLabel(v1, Config.Colors.Gun)
		v3.Text = "المسدس"
		State.Esp.Gun = {Adornee = v1, Highlight = tbl1.Esp.MakeHighlight(v1, Config.Colors.Gun), Gui = v2}
	end
end

function tbl1.Esp.Destroy()
	if tbl1.Esp.Folder then
		tbl1.Esp.Folder:Destroy()
	end

	table.clear(State.Esp.Players)
	State.Esp.Gun = nil
end

function tbl1.Visual.SetFullbright(arg1)
	if arg1 and not State.LightingDefaults then
		State.LightingDefaults = {
			Ambient = Lighting.Ambient,
			Brightness = Lighting.Brightness,
			ClockTime = Lighting.ClockTime,
			FogEnd = Lighting.FogEnd,
			GlobalShadows = Lighting.GlobalShadows,
		}

		Lighting.Ambient = Color3.new(1, 1, 1)
		Lighting.Brightness = 2
		Lighting.ClockTime = 14
		Lighting.FogEnd = 1000000000
		Lighting.GlobalShadows = false
	elseif not arg1 and State.LightingDefaults then
		for k, lightingDefault in pairs(State.LightingDefaults) do
			Lighting[k] = lightingDefault
		end
		State.LightingDefaults = nil
	end
end

function tbl1.Session.RedeemCode(arg1)
	local RedeemCode = GameLib.RedeemCode

	if not RedeemCode then
		return "لم يتم العثور على خانة الأكواد في هذا الإصدار من اللعبة"
	end

	local ok, result = pcall(RedeemCode.InvokeServer, RedeemCode, arg1)
	return ok and tostring(result) or "فشل الطلب"
end

function tbl1.Session.Rejoin()
	TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer)
end

function tbl1.Session.Hop()
	local v1 = string.format("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Desc&limit=100", game.PlaceId)
	local v2 = tbl1.Util.HttpGet(v1)
	local ok, result = pcall(HttpService.JSONDecode, HttpService, v2 or "")

	if not ok or type(result) ~= "table" then
		return
	end

	for _, v3 in ipairs(result.data or {}) do
		if v3.id ~= game.JobId and v3.playing < v3.maxPlayers then
			TeleportService:TeleportToPlaceInstance(game.PlaceId, v3.id, LocalPlayer)
			return
		end
	end
end

function tbl1.Session.InitAntiAfk()
	tbl1.Util.Connect(LocalPlayer.Idled, function()
		if State.Opt.AntiAfk then
			VirtualUser:CaptureController()
			VirtualUser:ClickButton2(Vector2.new())
		end
	end)
end

function tbl1.Session.InitRoleNotify(arg1)
	if not GameLib.RoundStart then
		return
	end
	tbl1.Util.Connect(GameLib.RoundStart.OnClientEvent, function()
		task.wait(2)
		State.LastRoleFetch = 0
		tbl1.Round.RefreshRoles()

		if not State.Opt.RoleNotify then
			return
		end

		local v1 = tbl1.Round.FindByRole("Murderer")
		local v2 = tbl1.Round.FindByRole("Sheriff")

		arg1(string.format(
			"القاتل: %s | الشريف: %s | أنت: %s",
			v1 and v1.Name or "?",
			v2 and v2.Name or "?",
			tbl1.Util.RoleName(tbl1.Round.RoleOf(LocalPlayer))
		))
	end)
end

-- ===== Trav Hub features merged onto Qranft: coin watch, session reports, webhook, event display, item spawner =====

State.Session = {Started = os.clock(), Total = 0, Last = 0, FullHandled = false, LastReport = os.clock()}

function tbl1.Util.HttpPost(url, body)
	local requestFn = type(request) == "function" and request
		or type(http_request) == "function" and http_request
		or type(syn) == "table" and syn.request
		or type(http) == "table" and http.request

	if type(requestFn) ~= "function" then
		return false, "no request function in this executor"
	end

	local ok, response = pcall(requestFn, {
		Url = url,
		Method = "POST",
		Headers = {["Content-Type"] = "application/json"},
		Body = body,
	})

	if not ok then
		return false, tostring(response)
	end

	local status = type(response) == "table" and tonumber(response.StatusCode) or nil
	return status ~= nil and status >= 200 and status < 300, status
end

function tbl1.Coins.PerHour(total, seconds)
	-- under a minute of data gives a meaningless rate
	if seconds < 60 then
		return 0
	end

	return math.floor(total / (seconds / 3600))
end

function tbl1.Coins.WebhookValid(url)
	if type(url) ~= "string" then
		return false
	end

	for _, prefix in ipairs(Config.WebhookPrefixes) do
		if #url > #prefix and url:sub(1, #prefix) == prefix then
			return true
		end
	end

	return false
end

function tbl1.Coins.Reset()
	local session = State.Session
	session.Started = os.clock()
	session.LastReport = session.Started
	session.Total = 0
	session.Last = State.Bag.Current
	session.FullHandled = State.Bag.Max > 0 and State.Bag.Current >= State.Bag.Max
end

function tbl1.Coins.StatusText()
	local session = State.Session

	if not State.Opt.CoinWatch then
		return "الجلسة: الكشف متوقف"
	end

	return string.format(
		"الجلسة: %d عملة | %d / ساعة",
		session.Total,
		tbl1.Coins.PerHour(session.Total, os.clock() - session.Started)
	)
end

function tbl1.Coins.OnBagFull()
	if not tbl1.Round.IAmPlaying() then
		return
	end

	if State.Opt.FlingMurdererAtMax then
		State.LastRoleFetch = 0
		tbl1.Round.RefreshRoles()
		local murderer = tbl1.Round.FindByRole("Murderer")

		if murderer then
			local flung = false

			for _ = 1, 5 do
				if tbl1.Troll.Fling(murderer) then
					flung = true
					break
				end

				task.wait(0.5)
			end

			tbl1.Library:Notify("كشف العملات", flung and "تم قذف القاتل" or "تعذّر قذف القاتل", 3, flung and "Success" or "Warning")
		else
			tbl1.Library:Notify("كشف العملات", "القاتل غير موجود", 3, "Warning")
		end
	end

	local humanoid = tbl1.Util.Humanoid()

	if humanoid then
		humanoid.Health = 0
		tbl1.Library:Notify("كشف العملات", "امتلأت الحقيبة: تمت إعادة ظهورك", 4, "Success")
	end
end

function tbl1.Coins.Init()
	local session = State.Session

	if GameLib.CoinCollected then
		tbl1.Util.Connect(GameLib.CoinCollected.OnClientEvent, function(_, current, maximum)
			current = tonumber(current)
			maximum = tonumber(maximum)

			if not current or not maximum then
				return
			end

			local watching = State.Opt.CoinWatch

			if watching and current > session.Last then
				session.Total = session.Total + (current - session.Last)
			end

			session.Last = current

			if watching and maximum > 0 and current >= maximum and not session.FullHandled then
				session.FullHandled = true
				task.spawn(tbl1.Coins.OnBagFull)
			end
		end)
	else
		tbl1.Library.Compat.Block("CoinWatch", "غير موجود بعد تحديث اللعبة")
	end

	local function newRound()
		session.Last = 0
		session.FullHandled = false
	end

	if GameLib.CoinsStarted then
		tbl1.Util.Connect(GameLib.CoinsStarted.OnClientEvent, newRound)
	end

	if GameLib.RoundStart then
		tbl1.Util.Connect(GameLib.RoundStart.OnClientEvent, newRound)
	end
end

function tbl1.Coins.ReportBody(title)
	local session = State.Session
	local perHour = tbl1.Coins.PerHour(session.Total, os.clock() - session.Started)

	return HttpService:JSONEncode({
		username = "Qranft 2",
		embeds = {{
			title = title,
			description = string.format("**Total coins:** %d\n**Coins per hour (est.):** %d", session.Total, perHour),
			color = 16762880,
			footer = {text = "Qranft 2 | MM2"},
		}},
	})
end

function tbl1.Coins.SendReport()
	local session = State.Session
	local perHour = tbl1.Coins.PerHour(session.Total, os.clock() - session.Started)

	tbl1.Library:Notify(
		"تقرير الجلسة",
		string.format("العملات: %d | المعدل التقريبي: %d / ساعة", session.Total, perHour),
		7,
		"Success"
	)

	if State.Opt.WebhookEnabled and tbl1.Coins.WebhookValid(State.Opt.WebhookUrl) then
		local body = tbl1.Coins.ReportBody("Session Report")

		task.spawn(function()
			local ok, status = tbl1.Util.HttpPost(State.Opt.WebhookUrl, body)

			if not ok then
				warn("[Qranft] webhook report failed:", tostring(status))
			end
		end)
	end
end

function tbl1.Coins.SendTest()
	if not tbl1.Coins.WebhookValid(State.Opt.WebhookUrl) then
		return false, "الرابط غير صالح"
	end

	local body = HttpService:JSONEncode({
		username = "Qranft 2",
		embeds = {{
			title = "Webhook test",
			description = "If you can read this, the webhook works.",
			color = 65280,
			footer = {text = "Qranft 2 | MM2"},
		}},
	})

	local ok, status = tbl1.Util.HttpPost(State.Opt.WebhookUrl, body)

	if ok then
		return true
	end

	return false, "فشل الإرسال: " .. tostring(status)
end

function tbl1.Coins.Tick()
	local session = State.Session

	if not State.Opt.CoinWatch then
		session.LastReport = os.clock()
		return
	end

	local minutes = tonumber(State.Opt.ReportInterval)

	if minutes and os.clock() - session.LastReport >= minutes * 60 then
		session.LastReport = os.clock()
		tbl1.Coins.SendReport()
	end
end

-- Event display: the label paths below come from Trav Hub's dupe code (BattlePass, MysteryBox,
-- PurchaseCurrency -> Info.Tokens.Container.TextLabel). The event folder name is looked up, not hardcoded.
function tbl1.Event.TokenLabels()
	local gui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
	local cross = gui and gui:FindFirstChild("CrossPlatform")
	local frames = cross and cross:FindFirstChild("EventFrames", true)

	if not frames then
		return nil
	end

	local labels = {}

	for _, name in ipairs({"BattlePass", "MysteryBox", "PurchaseCurrency"}) do
		local frame = frames:FindFirstChild(name)
		local info = frame and frame:FindFirstChild("Info")
		local tokens = info and info:FindFirstChild("Tokens")
		local container = tokens and tokens:FindFirstChild("Container")
		local label = container and container:FindFirstChild("TextLabel")

		if label and label:IsA("TextLabel") then
			labels[#labels + 1] = label
		end
	end

	return #labels > 0 and labels or nil
end

function tbl1.Event.MultiplyDisplay(multiplier)
	local labels = tbl1.Event.TokenLabels()

	if not labels then
		return false, "لم يُعثر على واجهة الحدث"
	end

	local base = tonumber((labels[1].Text:gsub("[,%s]", "")))

	if not base then
		return false, "تعذّرت قراءة الرقم الحالي"
	end

	local value = math.floor(base * multiplier)

	for _, label in ipairs(labels) do
		label.Text = tostring(value)
	end

	return true, value
end

function tbl1.Event.OpenSpawner()
	local source = tbl1.Util.HttpGet(Config.SpawnerUrl)

	if not source then
		return false, "تعذّر تحميل الأداة"
	end

	local chunk, compileError = loadstring(source)

	if not chunk then
		return false, tostring(compileError)
	end

	local ok, result = pcall(chunk)

	if ok then
		return true
	end

	return false, tostring(result)
end

-- ===== Qranft 2: modules merged from the second script (features Qranft did not have) =====

function tbl1.Util.ViewCenter()
	local camera = workspace.CurrentCamera

	if camera and UserInputService.TouchEnabled and not UserInputService.MouseEnabled then
		return camera.ViewportSize / 2
	end

	return UserInputService:GetMouseLocation()
end

-- Fov: auto shoot when the murderer is inside an on-screen circle (no teleport, no camera snap)

function tbl1.Fov.EnsureCircle()
	if State.FovCircle then
		return State.FovCircle
	end

	if not tbl1.Library.Compat.Caps.Drawing then
		return nil
	end

	local ok, circle = pcall(Drawing.new, "Circle")

	if not ok or not circle then
		return nil
	end

	circle.Thickness = 1.5
	circle.NumSides = 64
	circle.Filled = false
	circle.Visible = false
	State.FovCircle = circle
	return circle
end

function tbl1.Fov.Destroy()
	local circle = State.FovCircle
	State.FovCircle = nil

	if circle then
		pcall(function()
			circle:Remove()
		end)
	end
end

function tbl1.Fov.AimPart(character)
	local name = State.Opt.FovPart or "Head"
	local part = character:FindFirstChild(name)

	if not part and name == "Torso" then
		part = character:FindFirstChild("UpperTorso")
	end

	return part or character:FindFirstChild("HumanoidRootPart")
end

function tbl1.Fov.IsVisible(camera, part, targetCharacter)
	local ignore = {targetCharacter}

	if LocalPlayer.Character then
		table.insert(ignore, LocalPlayer.Character)
	end

	local raycastParams = RaycastParams.new()
	raycastParams.FilterType = Enum.RaycastFilterType.Exclude
	raycastParams.FilterDescendantsInstances = ignore
	local origin = camera.CFrame.Position
	return workspace:Raycast(origin, part.Position - origin, raycastParams) == nil
end

function tbl1.Fov.Pick()
	local camera = workspace.CurrentCamera
	local murderer = tbl1.Round.FindByRole("Murderer")
	local character = murderer and murderer.Character

	if not camera or not character or tbl1.Util.IsDead(murderer) then
		return nil
	end

	local part = tbl1.Fov.AimPart(character)
	local root = tbl1.Util.Root(murderer)

	if not part or not root then
		return nil
	end

	local Opt = State.Opt
	local aim = part.Position + root.AssemblyLinearVelocity * ((tonumber(Opt.FovPrediction) or 0) / 1000)
	local screen, onScreen = camera:WorldToViewportPoint(aim)

	if not onScreen then
		return nil
	end

	local center = tbl1.Util.ViewCenter()

	if (Vector2.new(screen.X, screen.Y) - center).Magnitude > Opt.FovRadius then
		return nil
	end

	if Opt.FovWallCheck and not tbl1.Fov.IsVisible(camera, part, character) then
		return nil
	end

	return murderer, aim
end

function tbl1.Fov.Step()
	local Opt = State.Opt
	local circle = State.FovCircle

	if not Opt.FovShoot then
		if circle then
			circle.Visible = false
		end
		return
	end

	circle = circle or tbl1.Fov.EnsureCircle()

	if circle then
		local show = Opt.FovCircle == true and State.Alive
		circle.Visible = show == true

		if show then
			circle.Position = tbl1.Util.ViewCenter()
			circle.Radius = Opt.FovRadius
			circle.Color = Config.NamedColors[Opt.FovColor] or Config.NamedColors["أبيض"]
		end
	end

	local gun = tbl1.Sheriff.Gun()

	if not State.Alive or not gun or gun.Parent ~= LocalPlayer.Character then
		return
	end

	if State.ShootBusy or tbl1.Util.Busy() or not tbl1.Round.IAmPlaying() then
		return
	end

	if os.clock() - State.LastShoot < Config.ShootCooldown then
		return
	end

	local target, aim = tbl1.Fov.Pick()

	if not target then
		return
	end

	local shoot = gun:FindFirstChild("Shoot")
	local root = tbl1.Util.Root()

	if not shoot or not root then
		return
	end

	State.LastShoot = os.clock()
	local attachment = root:FindFirstChild("GunRaycastAttachment")
	shoot:FireServer(attachment and attachment.WorldCFrame or root.CFrame, CFrame.new(aim))
end

-- Sheriff: grab the dropped gun, then shoot the murderer in one press

function tbl1.Sheriff.GrabAndShoot()
	if not tbl1.Sheriff.Gun() and not tbl1.Sheriff.GrabGun() then
		return false, "لا يوجد مسدس"
	end

	task.wait(0.2)

	if not tbl1.Sheriff.Gun() then
		return false, "لم يتم التقاط المسدس"
	end

	return tbl1.Sheriff.ShootMurderer()
end

-- ShotButton: floating on-screen button that shoots the murderer (useful on mobile)

function tbl1.ShotButton.Resize()
	local button = State.ShotButtonRef

	if button then
		local size = State.Opt.ShotButtonSize
		button.Size = UDim2.fromOffset(size, size)
	end
end

function tbl1.ShotButton.Set(enabled)
	local old = State.ShotGui
	State.ShotGui = nil
	State.ShotButtonRef = nil

	if old then
		old:Destroy()
	end

	if not enabled then
		return
	end

	local size = State.Opt.ShotButtonSize
	local screenGui = Instance.new("ScreenGui")
	screenGui.Name = HttpService:GenerateGUID(false)
	screenGui.ResetOnSpawn = false
	screenGui.DisplayOrder = 999
	local button = Instance.new("TextButton")
	button.AnchorPoint = Vector2.new(1, 0.5)
	button.Position = UDim2.new(1, -20, 0.5, 0)
	button.Size = UDim2.fromOffset(size, size)
	button.BackgroundColor3 = Color3.fromRGB(110, 70, 220)
	button.BackgroundTransparency = 0.15
	button.AutoButtonColor = true
	button.Font = Enum.Font.GothamBold
	button.TextSize = 14
	button.TextColor3 = Color3.new(1, 1, 1)
	button.Text = "إطلاق"
	button.Parent = screenGui
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0.3, 0)
	corner.Parent = button

	button.Activated:Connect(function()
		if State.ShootBusy or tbl1.Util.Busy() then
			return
		end

		State.ShootBusy = true

		task.spawn(function()
			local ok, shot, info = pcall(tbl1.Sheriff.ShootMurderer)
			State.ShootBusy = false

			if not ok then
				warn("[Qranft]", shot)
				return
			end

			tbl1.Library:Notify(
				"قرانفت",
				shot and ("تم الإطلاق " .. tostring(info)) or tostring(info or "تحتاج إلى المسدس"),
				4,
				shot and "Success" or "Warning"
			)
		end)
	end)

	tbl1.Util.Mount(screenGui)
	State.ShotGui = screenGui
	State.ShotButtonRef = button
end

-- Egg: collect event eggs, one at a time, and return to the previous position

function tbl1.Egg.Matches(instance)
	if not instance:IsA("BasePart") or not instance.Name:lower():find(Config.EggPattern, 1, true) then
		return false
	end

	local model = instance:FindFirstAncestorOfClass("Model")
	return not (model and Players:GetPlayerFromCharacter(model))
end

function tbl1.Egg.Scan()
	State.EggScanned = true
	table.clear(State.EggSet)

	for _, instance in ipairs(workspace:GetDescendants()) do
		if tbl1.Egg.Matches(instance) then
			State.EggSet[instance] = true
		end
	end

	State.EggConns = {
		workspace.DescendantAdded:Connect(function(instance)
			if tbl1.Egg.Matches(instance) then
				State.EggSet[instance] = true
			end
		end),
		workspace.DescendantRemoving:Connect(function(instance)
			State.EggSet[instance] = nil
		end),
	}
end

function tbl1.Egg.Stop()
	for _, connection in ipairs(State.EggConns) do
		connection:Disconnect()
	end

	State.EggConns = {}
	table.clear(State.EggSet)
	table.clear(State.EggSkipped)
	State.EggScanned = false
end

function tbl1.Egg.Nearest(origin)
	local best
	local bestDistance
	local now = os.clock()

	for egg in pairs(State.EggSet) do
		if not egg.Parent then
			State.EggSet[egg] = nil
		else
			local skippedAt = State.EggSkipped[egg]

			if not (skippedAt and now - skippedAt < Config.EggSkipTime) then
				local distance = (egg.Position - origin).Magnitude

				if not bestDistance or distance < bestDistance then
					best = egg
					bestDistance = distance
				end
			end
		end
	end

	return best
end

function tbl1.Egg.Step()
	if not State.Opt.EggFarm then
		if State.EggScanned then
			tbl1.Egg.Stop()
		end
		return
	end

	if State.EggBusy or State.FarmBusy or tbl1.Util.Busy() or not tbl1.Library.Compat.Caps.Touch then
		return
	end

	local root = tbl1.Util.Root()
	local humanoid = tbl1.Util.Humanoid()

	if not root or not humanoid or humanoid.Health <= 0 then
		return
	end

	if not State.EggScanned then
		tbl1.Egg.Scan()
	end

	local egg = tbl1.Egg.Nearest(root.Position)

	if not egg then
		return
	end

	State.EggBusy = true
	State.EggSkipped[egg] = os.clock()

	task.spawn(function()
		tbl1.Util.Try(function()
			tbl1.Util.WarpAndReturn(CFrame.new(egg.Position + Vector3.new(0, 3, 0)), function()
				local hrp = tbl1.Util.Root()

				if hrp and egg.Parent then
					firetouchinterest(hrp, egg, 0)
					firetouchinterest(hrp, egg, 1)
				end

				task.wait(Config.EggHold)
			end)
		end)

		State.EggBusy = false
	end)
end

-- Hitbox: visual box around every other player (display only, the real hitbox is not changed)

function tbl1.Hitbox.Clear()
	for player, box in pairs(State.Hitboxes) do
		box:Destroy()
		State.Hitboxes[player] = nil
	end
end

function tbl1.Hitbox.Step()
	local Opt = State.Opt

	if not Opt.Hitbox then
		if next(State.Hitboxes) then
			tbl1.Hitbox.Clear()
		end
		return
	end

	local folder = tbl1.Esp.Folder

	if not folder then
		return
	end

	local size = Vector3.one * Opt.HitboxSize
	local color = Config.NamedColors[Opt.HitboxColor] or Config.NamedColors["أحمر"]

	for _, player in ipairs(Players:GetPlayers()) do
		if player ~= LocalPlayer then
			local root = tbl1.Util.Root(player)
			local box = State.Hitboxes[player]

			if root and not tbl1.Util.IsDead(player) then
				if box and box.Adornee ~= root then
					box:Destroy()
					box = nil
				end

				if not box then
					box = Instance.new("BoxHandleAdornment")
					box.AlwaysOnTop = true
					box.ZIndex = 5
					box.Transparency = 0.55
					box.Adornee = root
					box.Parent = folder
					State.Hitboxes[player] = box
				end

				box.Size = size
				box.Color3 = color
			elseif box then
				box:Destroy()
				State.Hitboxes[player] = nil
			end
		end
	end

	for player, box in pairs(State.Hitboxes) do
		if not player.Parent then
			box:Destroy()
			State.Hitboxes[player] = nil
		end
	end
end

-- DrawEsp: 2D box and tracer line per player (needs the Drawing library)

function tbl1.DrawEsp.Make()
	local ok, box = pcall(Drawing.new, "Square")

	if not ok or not box then
		return nil
	end

	local ok1, line = pcall(Drawing.new, "Line")

	if not ok1 or not line then
		pcall(function()
			box:Remove()
		end)
		return nil
	end

	box.Thickness = 1
	box.Filled = false
	box.Visible = false
	line.Thickness = 1
	line.Visible = false
	return {Box = box, Line = line}
end

function tbl1.DrawEsp.Drop(player)
	local entry = State.DrawEsp[player]
	State.DrawEsp[player] = nil

	if entry then
		pcall(function()
			entry.Box:Remove()
		end)
		pcall(function()
			entry.Line:Remove()
		end)
	end
end

function tbl1.DrawEsp.Clear()
	for player in pairs(State.DrawEsp) do
		tbl1.DrawEsp.Drop(player)
	end
end

function tbl1.DrawEsp.Step()
	local Opt = State.Opt
	local entries = State.DrawEsp
	local camera = workspace.CurrentCamera

	if not (Opt.BoxEsp or Opt.TracerEsp) or not camera or not tbl1.Library.Compat.Caps.Drawing then
		if next(entries) then
			tbl1.DrawEsp.Clear()
		end
		return
	end

	local viewport = camera.ViewportSize
	local tracerOrigin = Vector2.new(viewport.X / 2, viewport.Y)

	for _, player in ipairs(Players:GetPlayers()) do
		if player ~= LocalPlayer then
			local root = tbl1.Util.Root(player)
			local role = tbl1.Round.RoleOf(player)
			local entry = entries[player]
			local shown = false

			if root and role ~= "Dead" then
				local top = camera:WorldToViewportPoint(root.Position + Vector3.new(0, 3, 0))
				local bottom = camera:WorldToViewportPoint(root.Position - Vector3.new(0, 3.5, 0))

				if top.Z > 0 and bottom.Z > 0 then
					if not entry then
						entry = tbl1.DrawEsp.Make()
						entries[player] = entry
					end

					if entry then
						shown = true
						local color = Config.Colors[role] or Config.Colors.Innocent
						local height = math.abs(bottom.Y - top.Y)
						local width = height * 0.55
						entry.Box.Visible = Opt.BoxEsp == true

						if Opt.BoxEsp then
							entry.Box.Size = Vector2.new(width, height)
							entry.Box.Position = Vector2.new(bottom.X - width / 2, math.min(top.Y, bottom.Y))
							entry.Box.Color = color
						end

						entry.Line.Visible = Opt.TracerEsp == true

						if Opt.TracerEsp then
							entry.Line.From = tracerOrigin
							entry.Line.To = Vector2.new(bottom.X, bottom.Y)
							entry.Line.Color = color
						end
					end
				end
			end

			if not shown and entry then
				entry.Box.Visible = false
				entry.Line.Visible = false
			end
		end
	end

	for player in pairs(entries) do
		if not player.Parent then
			tbl1.DrawEsp.Drop(player)
		end
	end
end

-- Notify: tell the player when a dropped gun appears

function tbl1.Notify.GunDropStep()
	local drop = State.Opt.GunNotify and tbl1.Round.GunDrop() or nil

	if drop == State.GunDropSeen then
		return
	end

	State.GunDropSeen = drop

	if drop then
		tbl1.Library:Notify("قرانفت", "سقط المسدس على الأرض", 5, "Warning")
	end
end

-- Survive: as the murderer, sidestep when the sheriff aims at you

function tbl1.Survive.GunDodgeStep()
	local Opt = State.Opt

	if not Opt.GunDodge or os.clock() - State.LastGunDodge < Config.GunDodgeCooldown then
		return
	end

	if not tbl1.Murderer.Knife() or tbl1.Util.Busy() or State.FarmBusy or Opt.Fly then
		return
	end

	local root = tbl1.Util.Root()
	local humanoid = tbl1.Util.Humanoid()

	if not root or not humanoid then
		return
	end

	local shooter = tbl1.Round.FindByRole("Sheriff") or tbl1.Round.FindByRole("Hero")
	local character = shooter and shooter.Character
	local head = character and character:FindFirstChild("Head")

	if not head or not character:FindFirstChild("Gun") then
		return
	end

	local delta = root.Position - head.Position

	if delta.Magnitude < 0.001 or delta.Magnitude > Config.GunDodgeRange then
		return
	end

	if head.CFrame.LookVector:Dot(delta.Unit) <= Config.GunDodgeDot then
		return
	end

	State.LastGunDodge = os.clock()
	local side = math.random(0, 1) == 0 and -1 or 1
	humanoid:MoveTo(root.Position + head.CFrame.RightVector * side * Config.GunDodgeStep)
	humanoid.Jump = true
end

-- Server: join the least crowded public server, and a short server status line

function tbl1.Server.Servers()
	local url = string.format(
		"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=%d",
		game.PlaceId,
		Config.ServerListLimit
	)

	local body = tbl1.Util.HttpGet(url)
	local ok, result = pcall(HttpService.JSONDecode, HttpService, body or "")

	if ok and type(result) == "table" and type(result.data) == "table" then
		return result.data
	end

	return nil
end

function tbl1.Server.JoinLow()
	local list = tbl1.Server.Servers()

	if not list then
		return false
	end

	local best

	for _, server in ipairs(list) do
		local valid = type(server) == "table"
			and server.id ~= game.JobId
			and type(server.playing) == "number"
			and type(server.maxPlayers) == "number"
			and server.playing < server.maxPlayers

		if valid and (not best or server.playing < best.playing) then
			best = server
		end
	end

	if not best then
		return false
	end

	TeleportService:TeleportToPlaceInstance(game.PlaceId, best.id, LocalPlayer)
	return true
end

function tbl1.Server.Info()
	local ping = "?"

	pcall(function()
		ping = game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValueString()
	end)

	return string.format("اللاعبون: %d / %d | الاستجابة: %s", #Players:GetPlayers(), Players.MaxPlayers, ping)
end

function tbl1.Scheduler.CleanupExtras()
	for _, cleanup in ipairs({
		tbl1.Fov.Destroy,
		tbl1.DrawEsp.Clear,
		tbl1.Hitbox.Clear,
		tbl1.Egg.Stop,
		function()
			tbl1.ShotButton.Set(false)
		end,
	}) do
		tbl1.Util.Try(cleanup)
	end
end

tbl1.Scheduler.Jobs = {
	Tick = {
		{"الأدوار", tbl1.Round.RefreshRoles},
		{"الفوز التلقائي", tbl1.Kaitun.Step, "Kaitun"},
		{"الزراعة التلقائية", tbl1.Farm.Step, "AutoFarm"},
		{"الأشعة السينية", tbl1.Visual.XRayStep, "XRay"},
		{"المظاهر", tbl1.Skin.ApplyStep},
		{"الحركة", tbl1.Movement.Apply, {"SpeedOn", "JumpOn"}},
		{"التقاط المسدس تلقائيًا", tbl1.Sheriff.AutoGrabStep, "AutoGrabGun"},
		{"الإطلاق التلقائي", tbl1.Sheriff.AutoShootStep, "AutoShoot"},
		{"قتل الجميع تلقائيًا", tbl1.Murderer.AutoKillStep, "AutoKillAll"},
		{"كشف الأدوار", tbl1.Esp.RefreshPlayers, "EspPlayers"},
		{"كشف المسدس", tbl1.Esp.RefreshGun, "EspGun"},
		{"بيض الحدث", tbl1.Egg.Step, "EggFarm"},
		{"إشعار المسدس", tbl1.Notify.GunDropStep, "GunNotify"},
		{"الهيتبوكس", tbl1.Hitbox.Step, "Hitbox"},
	},
	Stepped = {{"مضاد القذف", tbl1.Movement.AntiFlingStep, "AntiFling"}},
	Render = {
		{"التصويب التلقائي", tbl1.Aim.Step, "Aimbot"},
		{"دائرة الإطلاق", tbl1.Fov.Step, "FovShoot"},
		{"مربعات وخطوط", tbl1.DrawEsp.Step, {"BoxEsp", "TracerEsp"}},
	},
	Heartbeat = {
		{"هالة القتل", tbl1.Murderer.KillAuraStep, "KillAura"},
		{"المراوغة التلقائية", tbl1.Survive.DodgeStep, "AutoDodge"},
		{"الالتصاق باللاعب", tbl1.Troll.StickStep, "StickTo"},
		{"تفادي الرصاص", tbl1.Survive.GunDodgeStep, "GunDodge"},
	},
}

function tbl1.Scheduler.OnToggles(arg1)
	local tbl = {}

	if not tbl1.Library or arg1[3] == nil then
		return tbl
	end

	for _, v1 in ipairs(type(arg1[3]) == "table" and arg1[3] or {arg1[3]}) do
		local v2 = tbl1.Library.Toggles[v1]
		if v2 and v2.Value then
			tbl[#tbl + 1] = v2
		end
	end

	return tbl
end

function tbl1.Scheduler.Halt(arg1, arg2)
	local v1 = tostring(arg2):match("^[^\n]*")
	arg1.Streak = nil

	if #tbl1.Scheduler.OnToggles(arg1) == 0 then
		arg1.Stopped = true
		warn("[Qranft] " .. arg1[1] .. " paused until turned on:", v1)
		return
	end

	arg1.Halting = true
	warn("[Qranft] " .. arg1[1] .. " stopped:", v1)
	table.insert(State.Halted, {arg1, v1})
end

function tbl1.Scheduler.Run(arg1, ...)
	if arg1.Halting then
		return
	end

	if arg1.Stopped then
		if #tbl1.Scheduler.OnToggles(arg1) == 0 then
			return
		end
		arg1.Stopped = nil
	end

	local ok, result = pcall(arg1[2], ...)

	if ok then
		arg1.Streak = nil
		return
	end

	local Streak = arg1.Streak

	if not Streak then
		local tbl = {count = 0, since = os.clock()}
		Streak = tbl
		arg1.Streak = tbl
		warn("[Qranft] " .. arg1[1] .. ":", result)
	end

	Streak.count = Streak.count + 1

	if arg1[3] == nil or Streak.count < Config.JobFailLimit or os.clock() - Streak.since < Config.JobFailWindow then
		return
	end

	tbl1.Scheduler.Halt(arg1, result)
end

function tbl1.Scheduler.RunLane(arg1, ...)
	for _, v1 in ipairs(tbl1.Scheduler.Jobs[arg1]) do
		tbl1.Scheduler.Run(v1, ...)
	end
end

function tbl1.Scheduler.Boot(arg1)
	tbl1.Esp.Init()
	tbl1.Farm.InitBagTracking()

	tbl1.Util.Connect(RunService.Stepped, function()
		tbl1.Scheduler.RunLane("Stepped")
	end)

	tbl1.Movement.InitInfJump()
	tbl1.Session.InitAntiAfk()
	tbl1.Session.InitRoleNotify(arg1)

	tbl1.Util.Connect(RunService.RenderStepped, function(arg1)
		tbl1.Scheduler.RunLane("Render", arg1)
	end)

	tbl1.Util.Connect(RunService.Heartbeat, function()
		tbl1.Scheduler.RunLane("Heartbeat")
	end)

	task.spawn(function()
		while State.Alive do
			tbl1.Scheduler.RunLane("Tick")
			task.wait(Config.TickDelay)
		end
	end)
end

function tbl1.Scheduler.Stop()
	State.Alive = false
	getgenv().MurderMystery2Unload = nil
	tbl1.Sheriff.SyncAimHook()
	State.StickTarget = nil
	tbl1.Movement.SetFly(false)
	tbl1.Movement.SetNoclip(false)

	for _, conn in ipairs(State.Conns) do
		conn:Disconnect()
	end

	table.clear(State.Conns)

	if State.Opt.SpeedOn then
		tbl1.Movement.RestoreSpeed()
	end

	if State.Opt.JumpOn then
		tbl1.Movement.RestoreJump()
	end

	tbl1.Troll.Spectate(nil)
	tbl1.Visual.SetFullbright(false)
	tbl1.Visual.ClearXRay()
	tbl1.Farm.DetachMover()
	tbl1.Scheduler.CleanupExtras()
	tbl1.Esp.Destroy()
end

local function func()
	local v1 = tbl1.Util.LoadLibrary()

	if not v1 then
		return false
	end

	tbl1.Library = v1
	pcall(tbl.Step, "UI Library")
	local Opt = State.Opt
	local tbl2 = {}

	local function func(arg1, arg2)
		v1:Notify("قرانفت", arg1, 5, arg2 or "Info")
	end

	local function func1(arg1)
		local v2 = v1.Options[arg1]
		Opt[arg1] = v2 and v2.Value or nil
		return Opt[arg1]
	end

	local function func2(arg1)
		local combatTab = arg1:AddTab("القتال", "crosshair", "أدوات الشريف والقاتل")
		local LeftGroupbox = combatTab:AddLeftGroupbox("الشريف / البطل")
		local tbl = {Text = "التصويب الصامت", Description = "كل رصاصة تطلقها تتجه إلى القاتل", Default = false}
		local str = "SilentAim"

		function tbl.Callback(arg1)
			Opt[str] = arg1
			tbl1.Sheriff.SyncAimHook()
		end

		LeftGroupbox:AddToggle("SilentAim", tbl):AddKeyPicker("SilentAimKey", {Default = "None", Mode = "Toggle"})
		v1.Compat.NeedCap("SilentAim", {"Namecall", "CheckCaller"})

		local tbl2 = {
			Text = "إطلاق النار التلقائي على القاتل",
			Description = "يقتل القاتل فور حملك المسدس",
			Default = false,
			Risky = true,
		}

		local str1 = "AutoShoot"

		function tbl2.Callback(arg1)
			Opt[str1] = arg1
		end

		LeftGroupbox:AddToggle("AutoShoot", tbl2):AddKeyPicker("AutoShootKey", {Default = "None", Mode = "Toggle"})

		LeftGroupbox:AddButton({
			Text = "أطلق النار على القاتل الآن",
			Style = "Primary",
			Func = function()
				local v2, v3 = tbl1.Sheriff.ShootMurderer()
				local v4 = v2 and "تم الإطلاق " .. tostring(v3) or tostring(v3 or "تحتاج إلى المسدس")
				v1:Notify("قرانفت", v4, 5, v2 and "Success" or "Warning" or "Info")
			end,
		})

		local tbl3 = {
			Text = "التقاط المسدس تلقائيًا",
			Description = "يلتقط المسدس الساقط لحظة موت الشريف",
			Default = false,
		}

		local str2 = "AutoGrabGun"

		function tbl3.Callback(arg1)
			Opt[str2] = arg1
		end

		LeftGroupbox:AddToggle("AutoGrabGun", tbl3):AddKeyPicker("AutoGrabGunKey", {Default = "None", Mode = "Toggle"})

		LeftGroupbox:AddButton({
			Text = "التقط المسدس الآن",
			Func = function()
				local v2 = tbl1.Sheriff.GrabGun()
				v1:Notify(
					"قرانفت",
					v2 and "تم التقاط المسدس" or "لا يوجد مسدس على الأرض",
					5,
					v2 and "Success" or "Warning" or "Info"
				)
			end,
		})

		local murdererGroupbox = combatTab:AddRightGroupbox("القاتل")

		local tbl4 = {
			Text = "قتل الجميع تلقائيًا",
			Description = "ينهي الجولة بقتل الجميع عندما تكون أنت القاتل",
			Default = false,
			Risky = true,
		}

		local str3 = "AutoKillAll"

		function tbl4.Callback(arg1)
			Opt[str3] = arg1
		end

		murdererGroupbox:AddToggle("AutoKillAll", tbl4):AddKeyPicker("AutoKillAllKey", {Default = "None", Mode = "Toggle"})

		murdererGroupbox:AddButton({
			Text = "اقتل الجميع الآن",
			Style = "Primary",
			Func = function()
				task.spawn(function()
					local v2, v3 = string.format("تم قتل %d لاعبين", tbl1.Murderer.KillAll())
					v1:Notify("قرانفت", v2, 5, v3 or "Info")
				end)
			end,
		})

		local tbl5 = {
			Text = "هالة القتل",
			Description = "يقتل كل من يقترب منك وأنت تحمل السكين",
			Default = false,
			Risky = true,
		}

		local str4 = "KillAura"

		function tbl5.Callback(arg1)
			Opt[str4] = arg1
		end

		murdererGroupbox:AddToggle("KillAura", tbl5):AddKeyPicker("KillAuraKey", {Default = "None", Mode = "Toggle"})
		local tbl6 = {Text = "تصويب رمي السكين", Description = "السكاكين المرمية تطير إلى أقرب لاعب", Default = false}
		local str5 = "KnifeAim"

		function tbl6.Callback(arg1)
			Opt[str5] = arg1
		end

		murdererGroupbox:AddToggle("KnifeAim", tbl6)
		v1.Compat.NeedCap("KnifeAim", {"Namecall", "CheckCaller"})
		local aimbotGroupbox = combatTab:AddRightGroupbox("التصويب التلقائي")

		local tbl7 = {
			Text = "التصويب التلقائي",
			Description = "يثبّت الكاميرا على القاتل، أو على الضحية التالية عندما تحمل السكين",
			Default = false,
		}

		local str6 = "Aimbot"

		function tbl7.Callback(arg1)
			Opt[str6] = arg1
		end

		aimbotGroupbox:AddToggle("Aimbot", tbl7):AddKeyPicker("AimbotKey", {Default = "Q", Mode = "Hold"})

		aimbotGroupbox:AddSlider("AimSmooth", {
			Text = "النعومة",
			Min = 0,
			Max = 95,
			Default = Opt.AimSmooth,
			Rounding = 0,
			Suffix = "%",
			Callback = function(value)
				Opt.AimSmooth = tonumber(value) or 0
			end,
		})

		local autoPlayGroupbox = combatTab:AddLeftGroupbox("اللعب التلقائي")

		autoPlayGroupbox:AddToggle("Kaitun", {
			Text = "الفوز التلقائي",
			Description = "يلعب كل جولة بدلاً منك في أي دور",
			Default = false,
			Risky = true,
			Callback = function(value)
				Opt.Kaitun = value

				if value then
					return
				end

				for _, v2 in ipairs({"AutoKillAll", "AutoShoot", "AutoGrabGun", "AutoDodge", "AutoFarm"}) do
					Opt[v2] = v1.Options[v2].Value
				end
			end,
		}):AddKeyPicker("KaitunKey", {Default = "None", Mode = "Toggle"})

		local tbl8 = {
			Text = "مراوغة القاتل تلقائيًا",
			Description = "يهرب إلى الطرف البعيد من الخريطة عندما يقترب القاتل",
			Default = false,
		}

		local str7 = "AutoDodge"

		function tbl8.Callback(arg1)
			Opt[str7] = arg1
		end

		autoPlayGroupbox:AddToggle("AutoDodge", tbl8):AddKeyPicker("AutoDodgeKey", {Default = "None", Mode = "Toggle"})

		return combatTab
	end

	local function func3(arg1)
		local teleportTab = arg1:AddTab("الانتقال", "globe", "الخريطة واللوبي واللاعبون")
		local placesGroupbox = teleportTab:AddLeftGroupbox("الأماكن")
		placesGroupbox:AddButton({Text = "اللوبي", Func = tbl1.Teleport.ToLobby}):AddButton({Text = "الخريطة", Func = tbl1.Teleport.ToMap})

		placesGroupbox:AddButton({
			Text = "إلى القاتل",
			Func = function()
				local v1 = tbl1.Round.FindByRole("Murderer")
				tbl1.Teleport.ToPlayer(v1 and v1.Name)
			end,
		}):AddButton({
			Text = "إلى الشريف",
			Func = function()
				local v1 = tbl1.Round.FindByRole("Sheriff")
				tbl1.Teleport.ToPlayer(v1 and v1.Name)
			end,
		})

		local playersGroupbox = teleportTab:AddRightGroupbox("اللاعبون")
		local tbl = {Text = "اللاعب", SpecialType = "Player", Searchable = true}
		local str = "TeleportTarget"

		function tbl.Callback(arg1)
			Opt[str] = arg1
		end

		playersGroupbox:AddDropdown("TeleportTarget", tbl)

		playersGroupbox:AddButton({
			Text = "انتقال",
			Style = "Primary",
			Func = function()
				tbl1.Teleport.ToPlayer((func1("TeleportTarget")))
			end,
		})
	end

	local function func4(arg1)
		local trollTab = arg1:AddTab("المقالب", "zap", "القذف والالتصاق والمشاهدة")
		local targetGroupbox = trollTab:AddLeftGroupbox("الهدف")

		targetGroupbox:AddDropdown("TrollTarget", {
			Text = "اللاعب",
			SpecialType = "Player",
			Searchable = true,
			Callback = function(value)
				Opt.TrollTarget = value
				local StickTo = v1.Options.StickTo
				local Spectate = v1.Options.Spectate

				if StickTo and StickTo.Value then
					State.StickTarget = value
				end

				if Spectate and Spectate.Value then
					tbl1.Troll.Spectate(tbl1.Troll.Target())
				end
			end,
		})

		targetGroupbox:AddButton({
			Text = "قذف",
			Style = "Primary",
			Func = function()
				func1("TrollTarget")
				local v1 = tbl1.Troll.Target()

				if v1 then
					task.spawn(tbl1.Troll.Fling, v1)
				end
			end,
		}):AddButton({
			Text = "قذف القاتل",
			Func = function()
				local v1 = tbl1.Round.FindByRole("Murderer")
				if v1 then
					task.spawn(tbl1.Troll.Fling, v1)
				end
			end,
		})

		targetGroupbox:AddButton({
			Text = "قذف الجميع",
			Style = "Warning",
			DoubleClick = true,
			Func = function()
				task.spawn(function()
					for _, player in ipairs(Players:GetPlayers()) do
						if player ~= LocalPlayer and tbl1.Util.Root(player) then
							tbl1.Troll.Fling(player)
						end
					end
				end)
			end,
		})

		local followGroupbox = trollTab:AddRightGroupbox("المتابعة")

		followGroupbox:AddToggle("StickTo", {
			Text = "الالتصاق باللاعب",
			Description = "يبقى ملتصقًا خلف اللاعب المحدد مباشرة",
			Default = false,
			Callback = function(value)
				State.StickTarget = value and func1("TrollTarget") or nil
			end,
		})

		followGroupbox:AddToggle("Spectate", {
			Text = "مشاهدة",
			Default = false,
			Callback = function(value)
				func1("TrollTarget")
				tbl1.Troll.Spectate(value and tbl1.Troll.Target() or nil)
			end,
		})

		return trollTab
	end

	local function func5(arg1)
		local playerTab = arg1:AddTab("اللاعب", "user", "الحركة")
		local movementGroupbox = playerTab:AddLeftGroupbox("الحركة")

		movementGroupbox:AddToggle("SpeedOn", {
			Text = "سرعة المشي",
			Default = false,
			Callback = function(value)
				Opt.SpeedOn = value
				if not value then
					tbl1.Movement.RestoreSpeed()
				end
			end,
		})

		movementGroupbox:AddSlider("WalkSpeed", {
			Text = "السرعة",
			Min = 16,
			Max = 120,
			Default = Opt.WalkSpeed,
			Rounding = 0,
			Callback = function(value)
				Opt.WalkSpeed = tonumber(value) or Config.SpeedDefault
			end,
		})

		movementGroupbox:AddToggle("JumpOn", {
			Text = "قوة القفز",
			Default = false,
			Callback = function(value)
				Opt.JumpOn = value
				if not value then
					tbl1.Movement.RestoreJump()
				end
			end,
		})

		movementGroupbox:AddSlider("JumpPower", {
			Text = "القوة",
			Min = 50,
			Max = 200,
			Default = Opt.JumpPower,
			Rounding = 0,
			Callback = function(value)
				Opt.JumpPower = tonumber(value) or Config.JumpDefault
			end,
		})

		local extraGroupbox = playerTab:AddRightGroupbox("إضافات")
		local tbl = {Text = "مضاد القذف", Description = "لا يستطيع اللاعبون الآخرون دفعك أو قذفك", Default = false}
		local str = "AntiFling"

		function tbl.Callback(arg1)
			Opt[str] = arg1
		end

		extraGroupbox:AddToggle("AntiFling", tbl)
		local tbl2 = {Text = "قفز لا نهائي", Default = false}
		local str1 = "InfJump"

		function tbl2.Callback(arg1)
			Opt[str1] = arg1
		end

		extraGroupbox:AddToggle("InfJump", tbl2)

		extraGroupbox:AddToggle("Noclip", {
			Text = "اختراق الجدران",
			Default = false,
			Callback = function(value)
				Opt.Noclip = value
				tbl1.Movement.RefreshNoclip()
			end,
		}):AddKeyPicker("NoclipKey", {Default = "None", Mode = "Toggle"})

		extraGroupbox:AddToggle("Fly", {
			Text = "الطيران",
			Description = "مسافة للصعود، Left Ctrl للنزول",
			Default = false,
			Callback = function(value)
				Opt.Fly = value
				tbl1.Movement.SetFly(value)
			end,
		}):AddKeyPicker("FlyKey", {Default = "None", Mode = "Toggle"})
	end

	local function func6(arg1)
		local visualsTab = arg1:AddTab("المرئيات", "eye", "الأدوار والمسدس")
		local espGroupbox = visualsTab:AddLeftGroupbox("الكشف")

		local tbl = {
			Text = "كشف الأدوار",
			Description = "القاتل أحمر، الشريف أزرق، البطل أصفر، الأبرياء أخضر",
			Default = false,
		}

		local str = "EspPlayers"

		function tbl.Callback(arg1)
			Opt[str] = arg1
		end

		espGroupbox:AddToggle("EspPlayers", tbl)
		local tbl2 = {Text = "كشف المسدس الساقط", Default = false}
		local str1 = "EspGun"

		function tbl2.Callback(arg1)
			Opt[str1] = arg1
		end

		espGroupbox:AddToggle("EspGun", tbl2)

		local tbl3 = {
			Text = "إشعار الأدوار",
			Description = "يخبرك من هو القاتل ومن هو الشريف عند بداية الجولة",
			Default = false,
		}

		local str2 = "RoleNotify"

		function tbl3.Callback(arg1)
			Opt[str2] = arg1
		end

		espGroupbox:AddToggle("RoleNotify", tbl3)
		local worldGroupbox = visualsTab:AddRightGroupbox("العالم")
		local tbl4 = {Text = "الأشعة السينية", Description = "رؤية ما خلف الجدران في كل خريطة", Default = false}
		local str3 = "XRay"

		function tbl4.Callback(arg1)
			Opt[str3] = arg1
		end

		worldGroupbox:AddToggle("XRay", tbl4)

		worldGroupbox:AddToggle("Fullbright", {
			Text = "إضاءة كاملة",
			Default = false,
			Callback = function(value)
				Opt.Fullbright = value
				tbl1.Visual.SetFullbright(value)
			end,
		})

		local skinsGroupbox = visualsTab:AddRightGroupbox("المظاهر")
		local tbl5 = {Text = "نسخ من", SpecialType = "Player", Searchable = true}
		local str4 = "SkinSource"

		function tbl5.Callback(arg1)
			Opt[str4] = arg1
		end

		skinsGroupbox:AddDropdown("SkinSource", tbl5)

		skinsGroupbox:AddButton({
			Text = "نسخ السكين",
			Style = "Primary",
			Func = function()
				local v2 = tbl1.Skin.Copy(func1("SkinSource"), "Knife")
				v1:Notify(
					"قرانفت",
					v2 and "تم تطبيق مظهر السكين" or "هذا اللاعب لا يملك سكينًا محمّلة",
					5,
					v2 and "Success" or "Warning" or "Info"
				)
			end,
		}):AddButton({
			Text = "نسخ المسدس",
			Func = function()
				local v2 = tbl1.Skin.Copy(func1("SkinSource"), "Gun")
				v1:Notify(
					"قرانفت",
					v2 and "تم تطبيق مظهر المسدس" or "هذا اللاعب لا يملك مسدسًا محمّلاً",
					5,
					v2 and "Success" or "Warning" or "Info"
				)
			end,
		})

		skinsGroupbox:AddButton({
			Text = "إعادة ضبط المظاهر",
			Func = function()
				table.clear(State.Skins)
			end,
		})

		return visualsTab
	end

	local function func7(arg1)
		local farmTab = arg1:AddTab("الزراعة", "cookie", "عملات في كل جولة")
		local coinFarmGroupbox = farmTab:AddLeftGroupbox("زراعة العملات")

		local tbl = {
			Text = "زراعة العملات تلقائيًا",
			Description = "ينزلق بسلاسة إلى كل عملة حتى تمتلئ حقيبتك ويبتعد عن القاتل",
			Default = false,
		}

		local str = "AutoFarm"

		function tbl.Callback(arg1)
			Opt[str] = arg1
		end

		coinFarmGroupbox:AddToggle("AutoFarm", tbl):AddKeyPicker("AutoFarmKey", {Default = "None", Mode = "Toggle"})

		coinFarmGroupbox:AddSlider("FarmSpeed", {
			Text = "سرعة الزراعة",
			Min = 16,
			Max = Config.FarmSpeedMax,
			Default = Config.FarmSpeed,
			Rounding = 0,
			Callback = function(value)
				Opt.FarmSpeed = tonumber(value) or Config.FarmSpeed
			end,
		})

		local tbl1 = {
			Text = "إعادة الظهور عند امتلاء الحقيبة",
			Description = "يعيد ظهورك بعد امتلاء الحقيبة حتى لا يمسك بك القاتل",
			Default = false,
		}

		local str1 = "ResetWhenFull"

		function tbl1.Callback(arg1)
			Opt[str1] = arg1
		end

		coinFarmGroupbox:AddToggle("ResetWhenFull", tbl1)
		tbl2.Bag = coinFarmGroupbox:AddProgressBar("StatusBag", {Text = "حقيبة العملات", Max = 1, Default = 0})
		local infoGroupbox = farmTab:AddRightGroupbox("معلومات قرانفت", "bell")
		local v1 = math.min(2, #Config.UpdateLog)

		for i = 1, v1 do
			local v2 = Config.UpdateLog[i]
			infoGroupbox:AddParagraph({Title = v2[1], Content = v2[2]})
		end

		local roundGroupbox = farmTab:AddRightGroupbox("الجولة")
		tbl2.Role = roundGroupbox:AddLabel("أنت: -")
		tbl2.Murderer = roundGroupbox:AddLabel("القاتل: ?")
		tbl2.Sheriff = roundGroupbox:AddLabel("الشريف: ?")
		tbl2.BagCount = roundGroupbox:AddLabel("الحقيبة: 0 / 0")

		return farmTab
	end

	local function func8(arg1)
		local miscTab = arg1:AddTab("متفرقات", "sliders-horizontal", "أدوات الجلسة")
		local sessionGroupbox = miscTab:AddLeftGroupbox("الجلسة")
		local tbl = {Text = "مضاد الخمول", Default = false}
		local str = "AntiAfk"

		function tbl.Callback(arg1)
			Opt[str] = arg1
		end

		sessionGroupbox:AddToggle("AntiAfk", tbl)
		sessionGroupbox:AddButton({Text = "إعادة الدخول", DoubleClick = true, Func = tbl1.Session.Rejoin}):AddButton({Text = "تبديل السيرفر", DoubleClick = true, Func = tbl1.Session.Hop})

		sessionGroupbox:AddButton({
			Text = "إيقاف طارئ - إطفاء الكل",
			Style = "Danger",
			Func = function()
				for _, toggle in pairs(v1.Toggles) do
					if toggle.Value == true then
						toggle:SetValue(false)
					end
				end
			end,
		})

		local codesGroupbox = miscTab:AddRightGroupbox("الأكواد")
		local str1 = ""

		codesGroupbox:AddInput("RedeemCodeInput", {
			Text = "الكود",
			Default = "",
			Placeholder = "أدخل الكود",
			NoSave = true,
			Callback = function(value)
				str1 = value
			end,
		})

		codesGroupbox:AddButton({
			Text = "استبدال",
			Style = "Primary",
			Func = function()
				if str1 == "" then
					return
				end

				local v2, v3 = tbl1.Session.RedeemCode(str1)
				v1:Notify("قرانفت", v2, 5, v3 or "Info")
			end,
		})

		return miscTab
	end

	local function func9()
		while #State.Halted > 0 do
			local v2 = table.remove(State.Halted, 1)
			local v3 = v2[1]

			for _, v4 in ipairs(tbl1.Scheduler.OnToggles(v3)) do
				v4:SetValue(false)
			end

			v3.Halting = nil
			v1:Notify("قرانفت", v3[1] .. " توقف: " .. v2[2], 5, "Warning")
		end
	end

	local tbl3 = {}

	local function func10(arg1, arg2)
		if tbl3[arg1] == arg2 or not tbl2[arg1] then
			return
		end

		tbl3[arg1] = arg2
		tbl2[arg1]:SetText(arg2)
	end

	local function func11()
		local v1 = tbl1.Round.Map() ~= nil
		local v2 = v1 and tbl1.Round.FindByRole("Murderer")
		local v3 = v1 and (tbl1.Round.FindByRole("Sheriff") or tbl1.Round.FindByRole("Hero"))
		local v4 = tbl1.Round.IAmPlaying() and tostring(tbl1.Round.RoleOf(LocalPlayer))
		local v5 = v1 and State.Bag.Current or 0
		local v6 = v1 and State.Bag.Max or 0
		func10("Role", "أنت: " .. (v4 and tbl1.Util.RoleName(v4) or "اللوبي"))
		func10("Murderer", "القاتل: " .. (v2 and v2.Name or "?"))
		func10("Sheriff", "الشريف: " .. (v3 and v3.Name or "?"))
		func10("BagCount", string.format("الحقيبة: %d / %d", v5, v6))
		func10("Session", tbl1.Coins.StatusText())
		func10("Server", tbl1.Server.Info())
		local v7 = v6 > 0 and math.min(v5 / v6, 1) or 0

		if tbl2.Bag and tbl2.Bag.Value ~= v7 then
			tbl2.Bag:SetValue(v7)
		end
	end

	local function func12()
		for k in pairs(GameLib.Needs) do
			local v2 = GameLib.Missing(k)
			if v2 and v1.Options[k] then
				v1.Compat.Block(k, "غير موجود بعد تحديث اللعبة")
				warn("[Qranft] " .. k .. " off, missing remote " .. v2)
			end
		end
		for _, v3 in ipairs({"PlayerData", "CoinsStarted", "RedeemCode"}) do
			if not GameLib[v3] then
				warn("[Qranft] missing remote " .. v3)
			end
		end
	end

	local function func13()
		v1:Every(Config.StatusRefresh, function()
			func9()
			if tbl2.Role then
				func11()
			end
		end)

		v1:Every(1, tbl1.Coins.Tick)
	end

	local function addColorDropdown(groupbox, name, text, optKey)
		local dropdown = groupbox:AddDropdown(name, {
			Text = text,
			Values = Config.ColorNames,
			Default = Opt[optKey],
			Callback = function(value)
				Opt[optKey] = value or Opt[optKey]
			end,
		})

		dropdown:SetValue(Opt[optKey])
		return dropdown
	end

	local function extraCombat(combatTab)
		local fovGroupbox = combatTab:AddLeftGroupbox("الإطلاق بدائرة الرؤية")

		fovGroupbox:AddToggle("FovShoot", {
			Text = "إطلاق تلقائي ضمن الدائرة",
			Description = "يطلق على القاتل عندما يدخل الدائرة وأنت تحمل المسدس",
			Default = false,
			Risky = true,
			Callback = function(value)
				Opt.FovShoot = value

				if value then
					tbl1.Fov.EnsureCircle()
				end
			end,
		}):AddKeyPicker("FovShootKey", {Default = "None", Mode = "Toggle"})

		local partDropdown = fovGroupbox:AddDropdown("FovPart", {
			Text = "جزء الاستهداف",
			Values = {"Head", "HumanoidRootPart", "Torso"},
			Default = Opt.FovPart,
			Callback = function(value)
				Opt.FovPart = value or "Head"
			end,
		})

		partDropdown:SetValue(Opt.FovPart)

		fovGroupbox:AddSlider("FovRadius", {
			Text = "نصف قطر الدائرة",
			Min = Config.FovMin,
			Max = Config.FovMax,
			Default = Opt.FovRadius,
			Rounding = 0,
			Suffix = "px",
			Callback = function(value)
				Opt.FovRadius = tonumber(value) or Config.FovDefault
			end,
		})

		fovGroupbox:AddSlider("FovPrediction", {
			Text = "التنبؤ بالحركة",
			Min = 0,
			Max = 500,
			Default = Opt.FovPrediction,
			Rounding = 0,
			Suffix = "ms",
			Callback = function(value)
				Opt.FovPrediction = tonumber(value) or Config.FovPredictionDefault
			end,
		})

		fovGroupbox:AddToggle("FovWallCheck", {
			Text = "فحص الجدران",
			Description = "لا يطلق إذا كان هناك جدار بينك وبين القاتل",
			Default = Opt.FovWallCheck,
			Callback = function(value)
				Opt.FovWallCheck = value
			end,
		})

		fovGroupbox:AddToggle("FovCircle", {
			Text = "إظهار الدائرة",
			Default = Opt.FovCircle,
			Callback = function(value)
				Opt.FovCircle = value
			end,
		})

		addColorDropdown(fovGroupbox, "FovColor", "لون الدائرة", "FovColor")

		local shotGroupbox = combatTab:AddLeftGroupbox("أزرار سريعة")

		shotGroupbox:AddButton({
			Text = "التقط المسدس واطلق على القاتل",
			Style = "Primary",
			Func = function()
				local shot, info = tbl1.Sheriff.GrabAndShoot()
				v1:Notify(
					"قرانفت",
					shot and ("تم الإطلاق " .. tostring(info)) or tostring(info or "تعذّر الإطلاق"),
					5,
					shot and "Success" or "Warning"
				)
			end,
		})

		shotGroupbox:AddToggle("ShotButton", {
			Text = "زر إطلاق عائم",
			Description = "زر على الشاشة يطلق على القاتل (مناسب للجوال)",
			Default = false,
			Callback = function(value)
				Opt.ShotButton = value
				tbl1.ShotButton.Set(value)
			end,
		})

		shotGroupbox:AddSlider("ShotButtonSize", {
			Text = "حجم الزر",
			Min = 40,
			Max = 120,
			Default = Opt.ShotButtonSize,
			Rounding = 0,
			Suffix = "px",
			Callback = function(value)
				Opt.ShotButtonSize = tonumber(value) or Config.ShotButtonSize
				tbl1.ShotButton.Resize()
			end,
		})

		local dodgeGroupbox = combatTab:AddRightGroupbox("تفادي الرصاص")

		dodgeGroupbox:AddToggle("GunDodge", {
			Text = "تفادي رصاصة الشريف",
			Description = "عندما تكون القاتل: يتحرك جانبًا إذا وجّه الشريف مسدسه نحوك",
			Default = false,
			Callback = function(value)
				Opt.GunDodge = value
			end,
		}):AddKeyPicker("GunDodgeKey", {Default = "None", Mode = "Toggle"})
	end

	local function extraTroll(trollTab)
		local quickGroupbox = trollTab:AddRightGroupbox("مشاهدة سريعة")

		quickGroupbox:AddButton({
			Text = "القاتل",
			Func = function()
				local player = tbl1.Round.FindByRole("Murderer")

				if player then
					tbl1.Troll.Spectate(player)
				end
			end,
		}):AddButton({
			Text = "الشريف",
			Func = function()
				local player = tbl1.Round.FindByRole("Sheriff") or tbl1.Round.FindByRole("Hero")

				if player then
					tbl1.Troll.Spectate(player)
				end
			end,
		})

		quickGroupbox:AddButton({
			Text = "إيقاف المشاهدة",
			Func = function()
				tbl1.Troll.Spectate(nil)
			end,
		})
	end

	local function extraVisuals(visualsTab)
		local drawGroupbox = visualsTab:AddLeftGroupbox("رسم على الشاشة")

		drawGroupbox:AddToggle("BoxEsp", {
			Text = "مربعات اللاعبين",
			Default = false,
			Callback = function(value)
				Opt.BoxEsp = value
			end,
		})

		v1.Compat.NeedCap("BoxEsp", {"Drawing"})

		drawGroupbox:AddToggle("TracerEsp", {
			Text = "خطوط التتبع",
			Default = false,
			Callback = function(value)
				Opt.TracerEsp = value
			end,
		})

		v1.Compat.NeedCap("TracerEsp", {"Drawing"})

		drawGroupbox:AddToggle("GunNotify", {
			Text = "إشعار سقوط المسدس",
			Default = false,
			Callback = function(value)
				Opt.GunNotify = value
			end,
		})

		local hitboxGroupbox = visualsTab:AddRightGroupbox("الهيتبوكس")

		hitboxGroupbox:AddToggle("Hitbox", {
			Text = "عرض مربع الهيتبوكس",
			Description = "عرض مرئي فقط، لا يكبّر الهيتبوكس الحقيقي",
			Default = false,
			Callback = function(value)
				Opt.Hitbox = value
			end,
		})

		hitboxGroupbox:AddSlider("HitboxSize", {
			Text = "الحجم",
			Min = 1,
			Max = 20,
			Default = Opt.HitboxSize,
			Rounding = 0,
			Callback = function(value)
				Opt.HitboxSize = tonumber(value) or Config.HitboxDefault
			end,
		})

		addColorDropdown(hitboxGroupbox, "HitboxColor", "اللون", "HitboxColor")
	end

	local function extraFarm(farmTab)
		local eventGroupbox = farmTab:AddLeftGroupbox("بيض الحدث")

		eventGroupbox:AddToggle("EggFarm", {
			Text = "جمع بيض الحدث تلقائيًا",
			Description = "ينتقل إلى أقرب بيضة ثم يعود لمكانه، ويعمل فقط عند وجود بيض في العالم",
			Default = false,
			Callback = function(value)
				Opt.EggFarm = value
			end,
		}):AddKeyPicker("EggFarmKey", {Default = "None", Mode = "Toggle"})

		v1.Compat.NeedCap("EggFarm", {"Touch"})
	end

	local function extraMisc(miscTab)
		local serverGroupbox = miscTab:AddLeftGroupbox("السيرفر")
		tbl2.Server = serverGroupbox:AddLabel("اللاعبون: ? | الاستجابة: ?")

		serverGroupbox:AddButton({
			Text = "سيرفر أقل ازدحامًا",
			DoubleClick = true,
			Func = function()
				if not tbl1.Server.JoinLow() then
					v1:Notify("قرانفت", "تعذّر العثور على سيرفر مناسب", 5, "Warning")
				end
			end,
		})
	end

	local function coinsTab(window)
		local tab = window:AddTab("كشف العملات", "coins", "تقارير الجلسة والويب هوك")
		local watchGroupbox = tab:AddLeftGroupbox("كشف العملات")

		watchGroupbox:AddToggle("CoinWatch", {
			Text = "كشف العملات وإعادة الظهور عند الامتلاء",
			Description = "يحسب عملات الجلسة، وعند امتلاء الحقيبة يعيد ظهورك",
			Default = false,
			Callback = function(value)
				Opt.CoinWatch = value

				if value then
					tbl1.Coins.Reset()
				end

				v1:Notify("كشف العملات", value and "تم التفعيل" or "تم الإيقاف", 3, value and "Success" or "Warning")
			end,
		})

		watchGroupbox:AddToggle("FlingMurdererAtMax", {
			Text = "قذف القاتل عند امتلاء الحقيبة",
			Description = "يقذف القاتل مرة واحدة في كل جولة قبل إعادة الظهور",
			Default = false,
			Risky = true,
			Callback = function(value)
				Opt.FlingMurdererAtMax = value
			end,
		})

		tbl2.Session = watchGroupbox:AddLabel(tbl1.Coins.StatusText())

		local reportGroupbox = tab:AddRightGroupbox("تقارير الجلسة")

		reportGroupbox:AddDropdown("ReportInterval", {
			Text = "الفاصل بين التقارير (دقائق)",
			Values = Config.ReportIntervals,
			Default = Opt.ReportInterval,
			Callback = function(value)
				Opt.ReportInterval = value or Config.ReportIntervals[1]
			end,
		})

		reportGroupbox:AddButton({
			Text = "أرسل تقريرًا الآن",
			Func = function()
				tbl1.Coins.SendReport()
			end,
		})

		local webhookGroupbox = tab:AddRightGroupbox("ويب هوك ديسكورد")

		webhookGroupbox:AddInput("WebhookUrl", {
			Text = "رابط الويب هوك",
			Default = "",
			Placeholder = "https://discord.com/api/webhooks/...",
			Callback = function(text)
				Opt.WebhookUrl = text:match("^%s*(.-)%s*$")
			end,
		})

		webhookGroupbox:AddToggle("WebhookEnabled", {
			Text = "إرسال التقارير إلى الويب هوك",
			Default = false,
			Callback = function(value)
				if value and not tbl1.Coins.WebhookValid(Opt.WebhookUrl) then
					Opt.WebhookEnabled = false
					v1:Notify("ويب هوك", "أدخل رابط ويب هوك صالحًا أولًا", 4, "Warning")

					task.defer(function()
						v1.Toggles.WebhookEnabled:SetValue(false)
					end)

					return
				end

				Opt.WebhookEnabled = value
			end,
		})

		webhookGroupbox:AddButton({
			Text = "اختبار الويب هوك",
			Func = function()
				task.spawn(function()
					local ok, message = tbl1.Coins.SendTest()
					v1:Notify("ويب هوك", ok and "تم إرسال رسالة الاختبار" or tostring(message), 4, ok and "Success" or "Warning")
				end)
			end,
		})

		return tab
	end

	local function eventTab(window)
		local tab = window:AddTab("الحدث", "gift", "عملات الحدث وأداة الأسلحة")
		local displayGroupbox = tab:AddLeftGroupbox("عملات الحدث (عرض محلي)")

		displayGroupbox:AddParagraph({
			Title = "تنبيه",
			Content = "هذا الخيار (منقول من Trav Hub) يعدّل الرقم الظاهر في واجهتك فقط، ولا يغيّر شيئًا في حسابك على السيرفر.",
		})

		displayGroupbox:AddDropdown("EventMultiplier", {
			Text = "المضاعف",
			Values = Config.EventMultipliers,
			Default = tostring(Opt.EventMultiplier),
			Callback = function(value)
				Opt.EventMultiplier = tonumber(value) or 2
			end,
		})

		displayGroupbox:AddButton({
			Text = "تطبيق المضاعف على العرض",
			Style = "Primary",
			Func = function()
				local ok, info = tbl1.Event.MultiplyDisplay(Opt.EventMultiplier)
				v1:Notify("الحدث", ok and ("الرقم المعروض الآن: " .. tostring(info)) or tostring(info), 4, ok and "Success" or "Warning")
			end,
		})

		local spawnerGroupbox = tab:AddRightGroupbox("أداة الأسلحة")

		spawnerGroupbox:AddParagraph({
			Title = "أداة خارجية",
			Content = "تحمّل سكربت خارجيًا من الرابط المحفوظ في Config.SpawnerUrl (من Trav Hub). لم أطّلع على محتواه.",
		})

		spawnerGroupbox:AddButton({
			Text = "فتح أداة الأسلحة",
			DoubleClick = true,
			Func = function()
				task.spawn(function()
					local ok, message = tbl1.Event.OpenSpawner()
					v1:Notify("أداة الأسلحة", ok and "تم التحميل" or tostring(message), 4, ok and "Success" or "Warning")
				end)
			end,
		})

		return tab
	end

	local function themeTab(window)
		local tab = window:AddTab("المظهر", "palette", "تغيير سمة الواجهة")
		local themeGroupbox = tab:AddLeftGroupbox("سمة الواجهة")

		themeGroupbox:AddDropdown("UiTheme", {
			Text = "السمة",
			Values = Config.ThemeNames,
			Default = Config.DefaultTheme,
			Callback = function(value)
				if value then
					v1:SetTheme(value)
				end
			end,
		})

		return tab
	end

	local function aboutTab(window)
		local tab = window:AddTab("حول", "info", "السجل والشكر")
		local logGroupbox = tab:AddLeftGroupbox("سجل التحديثات")

		for _, entry in ipairs(Config.UpdateLog) do
			logGroupbox:AddParagraph({Title = entry[1], Content = entry[2]})
		end

		local creditsGroupbox = tab:AddRightGroupbox("الشكر")
		creditsGroupbox:AddParagraph({Title = "Trav Hub", Content = "الأصل: xYSF. الميزات المنقولة: كشف العملات، التقارير، الويب هوك، عرض الحدث، أداة الأسلحة."})
		creditsGroupbox:AddParagraph({Title = "WindUI", Content = "مكتبة الواجهة: Footagesus/WindUI"})

		return tab
	end

	local function buildTab(builder, extra, window)
		local ok, tab = tbl1.Util.Try(builder, window)

		if ok and tab and extra then
			tbl1.Util.Try(extra, tab)
		end
	end

	local function func14()
		local Window = v1.Window
		Window:AddTabSection("اللعبة")
		buildTab(func7, extraFarm, Window)
		tbl1.Util.Try(coinsTab, Window)
		buildTab(func2, extraCombat, Window)
		tbl1.Util.Try(func3, Window)
		buildTab(func4, extraTroll, Window)
		Window:AddTabSection("أخرى")
		tbl1.Util.Try(func5, Window)
		buildTab(func6, extraVisuals, Window)
		tbl1.Util.Try(eventTab, Window)
		buildTab(func8, extraMisc, Window)
		tbl1.Util.Try(themeTab, Window)
		tbl1.Util.Try(aboutTab, Window)
		tbl1.Util.Try(Window.AddSettingsTab, Window)
		tbl1.Util.Try(func12)
		tbl1.Util.Try(func13)
	end

	v1:OnUnload(tbl1.Scheduler.Stop)

	getgenv().MurderMystery2Unload = function()
		v1:Unload()
	end

	v1:CreateWindow({
		Title = "قرانفت 2",
		SubTitle = "Murder Mystery 2",
		MenuKey = Enum.KeyCode.RightShift,
		ConfigFolder = Config.SaveFolder,
		OnUnlocked = function()
			func14()
			tbl1.Util.Try(tbl1.Coins.Init)
			tbl1.Util.Try(tbl1.Scheduler.Boot, func)
			v1:Notify("قرانفت", "أهلاً بك في قرانفت 2", 5, "Success")
			tbl1.Util.Try(v1.LoadAutoloadConfig, v1)
		end,
	})

	return true
end

if getgenv().MurderMystery2Unload then
	pcall(getgenv().MurderMystery2Unload)
end

pcall(tbl.Step, "Systems")

if func() then
	pcall(tbl.Step, "Interface")
	pcall(tbl.Ready)
end
