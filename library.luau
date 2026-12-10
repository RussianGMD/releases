local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")
local CoreGui = game:GetService("CoreGui")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")

if _G.__HuiGuiInstance and type(_G.__HuiGuiInstance.Unload) == "function" then
	pcall(_G.__HuiGuiInstance.Unload, _G.__HuiGuiInstance)
end

local Library = {
	Name = "Hui-Gui",
	Version = "2.0.0",
	Flags = {},
	Options = {},
	Themes = {},
	Icons = {},
	ConfigFolder = "HuiGui",
	CurrentConfig = "default",
	Unloaded = false,
	_connections = {},
	_themeBindings = {},
	_keybinds = {},
	_features = {},
	_activePopup = nil,
	_memFiles = {},
	_memFolders = {},
}

_G.__HuiGuiInstance = Library

-- default lucide asset ids can be overridden via registericon or loadiconpack
Library.Icons = {
	logo = "rbxassetid://10734950309",
	crosshair = "rbxassetid://10709818534",
	eye = "rbxassetid://10723346959",
	users = "rbxassetid://10747374131",
	sliders = "rbxassetid://10734963400",
	folder = "rbxassetid://10723387563",
	search = "rbxassetid://10734943674",
	zap = "rbxassetid://10747384394",
	shield = "rbxassetid://10734951847",
	key = "rbxassetid://10723416652",
	bell = "rbxassetid://10709775704",
	check = "rbxassetid://10709790644",
	x = "rbxassetid://10747384394",
	chevron_down = "rbxassetid://10709790948",
	settings = "rbxassetid://10734950309",
	globe = "rbxassetid://10723404337",
	lock = "rbxassetid://10723434711",
	sparkles = "rbxassetid://10734966248",
	terminal = "rbxassetid://10734982144",
	palette = "rbxassetid://10734910430",
	save = "rbxassetid://10734941499",
	download = "rbxassetid://10723344270",
	upload = "rbxassetid://10747366434",
	copy = "rbxassetid://10709812159",
	trash = "rbxassetid://10747362393",
	info = "rbxassetid://10723415903",
	alert = "rbxassetid://10709753149",
	cpu = "rbxassetid://10709813383",
	wind = "rbxassetid://10747376930",
	compass = "rbxassetid://10709811445",
	flame = "rbxassetid://10723376114",
}

Library.Themes = {
	CobaltBlue = {
		Background = Color3.fromRGB(11, 14, 21),
		TopBar = Color3.fromRGB(14, 18, 28),
		Surface = Color3.fromRGB(17, 22, 33),
		SurfaceAlt = Color3.fromRGB(22, 29, 43),
		Control = Color3.fromRGB(26, 34, 51),
		ControlHover = Color3.fromRGB(34, 45, 68),
		Border = Color3.fromRGB(36, 47, 70),
		Accent = Color3.fromRGB(59, 130, 246),
		AccentHover = Color3.fromRGB(96, 165, 250),
		AccentDark = Color3.fromRGB(37, 99, 235),
		Text = Color3.fromRGB(238, 242, 255),
		SubText = Color3.fromRGB(148, 163, 184),
		Muted = Color3.fromRGB(100, 116, 139),
		Success = Color3.fromRGB(34, 197, 94),
		Warning = Color3.fromRGB(245, 158, 11),
		Danger = Color3.fromRGB(239, 68, 68),
	},
	MidnightCyan = {
		Background = Color3.fromRGB(10, 16, 22),
		TopBar = Color3.fromRGB(13, 21, 29),
		Surface = Color3.fromRGB(16, 25, 35),
		SurfaceAlt = Color3.fromRGB(22, 34, 47),
		Control = Color3.fromRGB(25, 40, 56),
		ControlHover = Color3.fromRGB(33, 52, 72),
		Border = Color3.fromRGB(35, 55, 74),
		Accent = Color3.fromRGB(14, 165, 233),
		AccentHover = Color3.fromRGB(56, 189, 248),
		AccentDark = Color3.fromRGB(2, 132, 199),
		Text = Color3.fromRGB(240, 249, 255),
		SubText = Color3.fromRGB(148, 163, 184),
		Muted = Color3.fromRGB(100, 116, 139),
		Success = Color3.fromRGB(34, 197, 94),
		Warning = Color3.fromRGB(245, 158, 11),
		Danger = Color3.fromRGB(239, 68, 68),
	},
	RoyalIndigo = {
		Background = Color3.fromRGB(14, 14, 24),
		TopBar = Color3.fromRGB(18, 18, 31),
		Surface = Color3.fromRGB(22, 22, 38),
		SurfaceAlt = Color3.fromRGB(28, 29, 48),
		Control = Color3.fromRGB(33, 35, 58),
		ControlHover = Color3.fromRGB(43, 46, 76),
		Border = Color3.fromRGB(46, 48, 79),
		Accent = Color3.fromRGB(99, 102, 241),
		AccentHover = Color3.fromRGB(129, 140, 248),
		AccentDark = Color3.fromRGB(79, 70, 229),
		Text = Color3.fromRGB(238, 242, 255),
		SubText = Color3.fromRGB(156, 163, 189),
		Muted = Color3.fromRGB(107, 114, 142),
		Success = Color3.fromRGB(34, 197, 94),
		Warning = Color3.fromRGB(245, 158, 11),
		Danger = Color3.fromRGB(239, 68, 68),
	},
	ArcticSlate = {
		Background = Color3.fromRGB(12, 16, 23),
		TopBar = Color3.fromRGB(16, 22, 31),
		Surface = Color3.fromRGB(20, 27, 38),
		SurfaceAlt = Color3.fromRGB(27, 36, 50),
		Control = Color3.fromRGB(32, 43, 60),
		ControlHover = Color3.fromRGB(41, 55, 76),
		Border = Color3.fromRGB(47, 63, 86),
		Accent = Color3.fromRGB(56, 189, 248),
		AccentHover = Color3.fromRGB(125, 211, 252),
		AccentDark = Color3.fromRGB(2, 132, 199),
		Text = Color3.fromRGB(241, 245, 249),
		SubText = Color3.fromRGB(148, 163, 184),
		Muted = Color3.fromRGB(100, 116, 139),
		Success = Color3.fromRGB(34, 197, 94),
		Warning = Color3.fromRGB(245, 158, 11),
		Danger = Color3.fromRGB(239, 68, 68),
	},
}

Library.Theme = {}
for k, v in pairs(Library.Themes.CobaltBlue) do
	Library.Theme[k] = v
end

local function trackConnection(conn)
	table.insert(Library._connections, conn)
	return conn
end

local function createInstance(className, props, children)
	local inst = Instance.new(className)
	if props then
		for k, v in pairs(props) do
			if k ~= "Parent" then
				inst[k] = v
			end
		end
	end
	if children then
		for _, child in ipairs(children) do
			child.Parent = inst
		end
	end
	if props and props.Parent then
		inst.Parent = props.Parent
	end
	return inst
end

local function tween(inst, duration, props, style, direction)
	if not inst or not inst.Parent then
		return nil
	end
	local info = TweenInfo.new(
		duration or 0.2,
		style or Enum.EasingStyle.Quint,
		direction or Enum.EasingDirection.Out
	)
	local tw = TweenService:Create(inst, info, props)
	tw:Play()
	return tw
end

local function bindTheme(inst, prop, key)
	if Library.Theme[key] ~= nil then
		inst[prop] = Library.Theme[key]
	end
	table.insert(Library._themeBindings, {
		Object = inst,
		Property = prop,
		Key = key,
	})
	return inst
end

local function resolveIcon(icon)
	if type(icon) ~= "string" or icon == "" then
		return ""
	end
	if string.sub(icon, 1, 13) == "rbxassetid://" or string.sub(icon, 1, 12) == "rbxthumb://" then
		return icon
	end
	return Library.Icons[string.lower(icon)] or ""
end

local function getGuiParent()
	local ok, hui = pcall(function()
		if type(gethui) == "function" then
			return gethui()
		end
		return nil
	end)
	if ok and hui then
		return hui
	end
	local coreOk = pcall(function()
		return CoreGui.Name
	end)
	if coreOk then
		return CoreGui
	end
	local lp = Players.LocalPlayer
	return lp and lp:WaitForChild("PlayerGui") or CoreGui
end

local function protectGui(gui)
	pcall(function()
		if syn and type(syn.protect_gui) == "function" then
			syn.protect_gui(gui)
		end
	end)
end

-- resolve executor http implementation across common environments
local function getRequestFunction()
	if type(request) == "function" then
		return request
	end
	if type(http_request) == "function" then
		return http_request
	end
	if syn and type(syn.request) == "function" then
		return syn.request
	end
	if fluxus and type(fluxus.request) == "function" then
		return fluxus.request
	end
	if http and type(http.request) == "function" then
		return http.request
	end
	return nil
end

local function copyToClipboard(text)
	local fn = setclipboard or toclipboard or (syn and syn.write_clipboard)
	if type(fn) == "function" then
		pcall(fn, tostring(text))
		return true
	end
	return false
end

local function getClientHwid()
	local ok, id = pcall(function()
		if type(gethwid) == "function" then
			return gethwid()
		end
		if syn and type(syn.get_hwid) == "function" then
			return syn.get_hwid()
		end
		return RbxAnalyticsService:GetClientId()
	end)
	if ok and type(id) == "string" and id ~= "" then
		return id
	end
	return "unknown"
end

-- filesystem wrapper with memory fallback when executor file api is absent
local FS = {}

function FS.HasNative()
	return type(writefile) == "function" and type(readfile) == "function" and type(isfile) == "function"
end

function FS.EnsureFolder(path)
	if type(isfolder) == "function" and type(makefolder) == "function" then
		if not isfolder(path) then
			pcall(makefolder, path)
		end
	else
		Library._memFolders[path] = true
	end
end

function FS.WriteFile(path, content)
	if FS.HasNative() then
		local ok, err = pcall(writefile, path, content)
		return ok, err
	end
	Library._memFiles[path] = content
	return true
end

function FS.ReadFile(path)
	if FS.HasNative() then
		if not isfile(path) then
			return nil
		end
		local ok, data = pcall(readfile, path)
		return ok and data or nil
	end
	return Library._memFiles[path]
end

function FS.IsFile(path)
	if FS.HasNative() then
		local ok, exists = pcall(isfile, path)
		return ok and exists or false
	end
	return Library._memFiles[path] ~= nil
end

function FS.DeleteFile(path)
	if type(delfile) == "function" and FS.IsFile(path) then
		pcall(delfile, path)
		return true
	end
	if Library._memFiles[path] ~= nil then
		Library._memFiles[path] = nil
		return true
	end
	return false
end

function FS.ListFiles(folder)
	if type(listfiles) == "function" and type(isfolder) == "function" and isfolder(folder) then
		local ok, list = pcall(listfiles, folder)
		if ok and type(list) == "table" then
			return list
		end
	end
	local prefix = folder .. "/"
	local out = {}
	for path in pairs(Library._memFiles) do
		if string.sub(path, 1, #prefix) == prefix then
			table.insert(out, path)
		end
	end
	return out
end

function Library:HttpRequest(options)
	local reqFn = getRequestFunction()
	if not reqFn then
		if options.Method == nil or options.Method == "GET" then
			local ok, body = pcall(function()
				return game:HttpGet(options.Url)
			end)
			if ok then
				return true, { StatusCode = 200, Body = body, Success = true }
			end
		end
		return false, { StatusCode = 0, Body = "http api unavailable", Success = false }
	end
	local ok, res = pcall(reqFn, {
		Url = options.Url,
		Method = options.Method or "GET",
		Headers = options.Headers or {},
		Body = options.Body,
	})
	if not ok or type(res) ~= "table" then
		return false, { StatusCode = 0, Body = tostring(res), Success = false }
	end
	local code = res.StatusCode or 0
	return (code >= 200 and code < 300), res
end

function Library:HttpGet(url, headers)
	local ok, res = self:HttpRequest({
		Url = url,
		Method = "GET",
		Headers = headers,
	})
	return ok, res and res.Body or nil, res
end

function Library:HttpPost(url, payload, headers)
	local hdrs = {}
	if headers then
		for k, v in pairs(headers) do
			hdrs[k] = v
		end
	end
	local body = payload
	if type(payload) == "table" then
		hdrs["Content-Type"] = hdrs["Content-Type"] or "application/json"
		body = HttpService:JSONEncode(payload)
	end
	return self:HttpRequest({
		Url = url,
		Method = "POST",
		Headers = hdrs,
		Body = body,
	})
end

function Library:LoadRemoteModule(url)
	local ok, source = self:HttpGet(url)
	if not ok or type(source) ~= "string" or source == "" then
		return nil, "failed to fetch remote module"
	end
	local chunk, compileErr = loadstring(source)
	if not chunk then
		return nil, compileErr
	end
	local runOk, result = pcall(chunk)
	if not runOk then
		return nil, result
	end
	return result, nil
end

function Library:RegisterIcon(name, assetId)
	if type(name) == "string" and type(assetId) == "string" then
		self.Icons[string.lower(name)] = assetId
	end
end

function Library:LoadIconPack(url)
	local ok, body = self:HttpGet(url)
	if not ok or type(body) ~= "string" then
		return false, "failed to fetch icon pack"
	end
	local decOk, data = pcall(HttpService.JSONDecode, HttpService, body)
	if not decOk or type(data) ~= "table" then
		return false, "invalid icon pack json"
	end
	for k, v in pairs(data) do
		if type(k) == "string" and type(v) == "string" then
			self.Icons[string.lower(k)] = v
		end
	end
	return true
end

function Library:SendDiscordWebhook(webhookUrl, options)
	if type(webhookUrl) ~= "string" or webhookUrl == "" then
		return false, "missing webhook url"
	end
	options = options or {}
	local payload = {}
	if options.Content then
		payload.content = tostring(options.Content)
	end
	if options.Username then
		payload.username = tostring(options.Username)
	end
	if options.AvatarUrl then
		payload.avatar_url = tostring(options.AvatarUrl)
	end
	if options.Embeds then
		payload.embeds = options.Embeds
	elseif options.Title or options.Description or options.Fields then
		local colorInt = 3899894
		if typeof(options.Color) == "Color3" then
			colorInt = math.floor(options.Color.R * 255) * 65536
				+ math.floor(options.Color.G * 255) * 256
				+ math.floor(options.Color.B * 255)
		elseif type(options.Color) == "number" then
			colorInt = options.Color
		end
		local embed = {
			title = options.Title,
			description = options.Description,
			color = colorInt,
			fields = options.Fields,
		}
		if options.Footer then
			embed.footer = { text = tostring(options.Footer) }
		end
		if options.Timestamp ~= false then
			embed.timestamp = os.date("!%Y-%m-%dT%H:%M:%SZ")
		end
		payload.embeds = { embed }
	end
	return self:HttpPost(webhookUrl, payload)
end

function Library:SendTelegramMessage(botToken, chatId, text, parseMode)
	if type(botToken) ~= "string" or botToken == "" then
		return false, "missing bot token"
	end
	if chatId == nil or tostring(chatId) == "" then
		return false, "missing chat id"
	end
	local url = "https://api.telegram.org/bot" .. botToken .. "/sendMessage"
	local payload = {
		chat_id = tostring(chatId),
		text = tostring(text or ""),
	}
	if parseMode then
		payload.parse_mode = parseMode
	end
	return self:HttpPost(url, payload)
end

-- feature binder links ui flags to live runtime loops with auto cleanup
local function createFeatureContext(flagName)
	return {
		Flag = flagName,
		Library = Library,
		Flags = Library.Flags,
		State = {},
		GetFlag = function(_, name)
			return Library.Flags[name]
		end,
	}
end

local function updateFeatureEntry(entry, value)
	if Library.Unloaded then
		return
	end
	if type(entry.OnChanged) == "function" then
		pcall(entry.OnChanged, value, entry.Context)
	end
	local isBool = (type(value) == "boolean")
	if not isBool then
		return
	end
	if value and not entry.Active then
		entry.Active = true
		if type(entry.OnEnable) == "function" then
			pcall(entry.OnEnable, entry.Context)
		end
		if type(entry.OnStep) == "function" and not entry.StepConn then
			local signal = entry.RenderStep and RunService.RenderStepped or RunService.Heartbeat
			entry.StepConn = signal:Connect(function(dt)
				if Library.Unloaded or not entry.Active then
					return
				end
				pcall(entry.OnStep, dt, entry.Context)
			end)
		end
		if type(entry.OnCharacter) == "function" and not entry.CharConn and Players.LocalPlayer then
			entry.CharConn = Players.LocalPlayer.CharacterAdded:Connect(function(char)
				if Library.Unloaded or not entry.Active then
					return
				end
				task.defer(function()
					if entry.Active and not Library.Unloaded then
						pcall(entry.OnCharacter, char, entry.Context)
					end
				end)
			end)
		end
	elseif (not value) and entry.Active then
		entry.Active = false
		if entry.StepConn then
			entry.StepConn:Disconnect()
			entry.StepConn = nil
		end
		if entry.CharConn then
			entry.CharConn:Disconnect()
			entry.CharConn = nil
		end
		if type(entry.OnDisable) == "function" then
			pcall(entry.OnDisable, entry.Context)
		end
	end
end

local function notifyFeatureBindings(flagName, value)
	if not flagName then
		return
	end
	local list = Library._features[flagName]
	if not list then
		return
	end
	for _, entry in ipairs(list) do
		updateFeatureEntry(entry, value)
	end
end

function Library:BindFeature(flagName, definition)
	assert(type(flagName) == "string" and flagName ~= "", "BindFeature requires a valid flag name")
	assert(type(definition) == "table", "BindFeature requires a handler table")

	local entry = {
		Flag = flagName,
		OnEnable = definition.OnEnable,
		OnDisable = definition.OnDisable,
		OnStep = definition.OnStep,
		OnChanged = definition.OnChanged,
		OnCharacter = definition.OnCharacter,
		RenderStep = definition.RenderStep == true,
		Active = false,
		StepConn = nil,
		CharConn = nil,
		Context = createFeatureContext(flagName),
	}

	self._features[flagName] = self._features[flagName] or {}
	table.insert(self._features[flagName], entry)

	local currentVal = self.Flags[flagName]
	if currentVal ~= nil then
		updateFeatureEntry(entry, currentVal)
	end

	return {
		Unbind = function()
			if entry.Active then
				updateFeatureEntry(entry, false)
			end
			local bucket = self._features[flagName]
			if bucket then
				for i, item in ipairs(bucket) do
					if item == entry then
						table.remove(bucket, i)
						break
					end
				end
			end
		end,
		Context = entry.Context,
	}
end

-- auth provider registry with independent adapters for external key backends
local Auth = {
	Providers = {},
}
Library.Auth = Auth

function Auth:RegisterProvider(name, handler)
	if type(name) == "string" and type(handler) == "function" then
		self.Providers[string.lower(name)] = handler
	end
end

Auth:RegisterProvider("static", function(key, opts)
	if type(opts.Keys) ~= "table" then
		return false, "No static keys configured"
	end
	for _, validKey in ipairs(opts.Keys) do
		if key == validKey then
			return true, "Key accepted"
		end
	end
	return false, "Invalid key"
end)

Auth:RegisterProvider("callback", function(key, opts)
	if type(opts.Validator) ~= "function" then
		return false, "No validator callback configured"
	end
	local ok, valid, msg = pcall(opts.Validator, key, getClientHwid())
	if not ok then
		return false, "Validator failed"
	end
	return valid == true, msg or (valid and "Verified" or "Invalid key")
end)

Auth:RegisterProvider("http", function(key, opts)
	local url = opts.Endpoint or opts.VerifyUrl
	if type(url) ~= "string" or url == "" then
		return false, "Missing verification endpoint"
	end
	local method = string.upper(opts.Method or opts.VerifyMethod or "POST")
	local hwid = getClientHwid()
	local ok, res
	if method == "GET" then
		local sep = string.find(url, "?", 1, true) and "&" or "?"
		local fullUrl = url .. sep .. "key=" .. HttpService:UrlEncode(key) .. "&hwid=" .. HttpService:UrlEncode(hwid)
		ok, _, res = Library:HttpGet(fullUrl, opts.Headers)
	else
		local body = type(opts.BodyBuilder) == "function"
			and opts.BodyBuilder(key, hwid)
			or {
				key = key,
				hwid = hwid,
				userId = Players.LocalPlayer and Players.LocalPlayer.UserId or 0,
			}
		ok, res = Library:HttpPost(url, body, opts.Headers)
	end
	if not ok or not res then
		return false, "Verification server unreachable"
	end
	if type(opts.ResponseParser) == "function" then
		local pOk, valid, msg = pcall(opts.ResponseParser, res.Body, res.StatusCode)
		if pOk then
			return valid == true, msg
		end
	end
	local decOk, data = pcall(HttpService.JSONDecode, HttpService, res.Body or "")
	if decOk and type(data) == "table" then
		local valid = data.valid == true or data.success == true or data.authenticated == true or data.status == "valid"
		return valid, data.message or (valid and "Verified" or "Invalid key")
	end
	local trimmed = string.lower(string.match(res.Body or "", "^%s*(.-)%s*$") or "")
	if trimmed == "valid" or trimmed == "true" or trimmed == "ok" then
		return true, "Verified"
	end
	return false, "Invalid key"
end)

Auth:RegisterProvider("luarmor", function(key, opts)
	local sdkUrl = opts.SdkUrl or "https://sdkapi-public.luarmor.net/library.lua"
	local api, loadErr = Library:LoadRemoteModule(sdkUrl)
	if not api or type(api) ~= "table" then
		return false, "Luarmor SDK load failed: " .. tostring(loadErr)
	end
	if not opts.ScriptId or opts.ScriptId == "" then
		return false, "Missing Luarmor ScriptId"
	end
	api.script_id = tostring(opts.ScriptId)
	local ok, status = pcall(api.check_key, key)
	if not ok or type(status) ~= "table" then
		return false, "Luarmor check_key failed"
	end
	if status.code == "KEY_VALID" then
		if opts.AutoLoad and type(api.load_script) == "function" then
			local env = (type(getgenv) == "function" and getgenv()) or _G
			env.script_key = key
			task.spawn(api.load_script)
		end
		return true, status.message or "Luarmor key verified"
	end
	return false, status.message or tostring(status.code or "Invalid Luarmor key")
end)

Auth:RegisterProvider("pandaauth", function(key, opts)
	local service = opts.Service or opts.ServiceId
	if not service or service == "" then
		return false, "Missing Panda Auth Service"
	end
	local hwid = getClientHwid()
	if type(opts.SdkUrl) == "string" and opts.SdkUrl ~= "" then
		local sdk, err = Library:LoadRemoteModule(opts.SdkUrl)
		if sdk and type(sdk.ValidateKey) == "function" then
			local ok, valid = pcall(sdk.ValidateKey, service, key)
			if ok then
				return valid == true, valid and "Panda key verified" or "Invalid Panda key"
			end
		else
			return false, "Panda SDK load failed: " .. tostring(err)
		end
	end
	local endpoint = opts.Endpoint or "https://pandadevelopment.net/v2_validation"
	local sep = string.find(endpoint, "?", 1, true) and "&" or "?"
	local url = endpoint
		.. sep
		.. "service=" .. HttpService:UrlEncode(tostring(service))
		.. "&key=" .. HttpService:UrlEncode(key)
		.. "&hwid=" .. HttpService:UrlEncode(hwid)
	local ok, body = Library:HttpGet(url, opts.Headers)
	if not ok or type(body) ~= "string" then
		return false, "Panda Auth server unreachable"
	end
	local decOk, data = pcall(HttpService.JSONDecode, HttpService, body)
	if decOk and type(data) == "table" then
		local valid = data.V2_Authentication == "success"
			or data.Authenticated == true
			or data.key_valid == true
			or data.success == true
		return valid, data.message or (valid and "Panda key verified" or "Invalid Panda key")
	end
	return false, "Unexpected Panda Auth response"
end)

Auth:RegisterProvider("arcticauth", function(key, opts)
	local endpoint = opts.Endpoint or "https://arcticauth.xyz/api/verify"
	local hwid = getClientHwid()
	local headers = {}
	if opts.Headers then
		for k, v in pairs(opts.Headers) do
			headers[k] = v
		end
	end
	if opts.ApiKey and opts.ApiKey ~= "" then
		headers["Authorization"] = headers["Authorization"] or ("Bearer " .. tostring(opts.ApiKey))
	end
	local ok, res = Library:HttpPost(endpoint, {
		key = key,
		hwid = hwid,
		service = opts.Service or opts.ServiceId or opts.AppId,
		userId = Players.LocalPlayer and Players.LocalPlayer.UserId or 0,
	}, headers)
	if not ok or not res then
		return false, "ArcticAuth server unreachable"
	end
	local decOk, data = pcall(HttpService.JSONDecode, HttpService, res.Body or "")
	if decOk and type(data) == "table" then
		local valid = data.valid == true or data.success == true or data.authenticated == true
		return valid, data.message or (valid and "ArcticAuth verified" or "Invalid ArcticAuth key")
	end
	return false, "Invalid ArcticAuth response"
end)

Auth:RegisterProvider("platoboost", function(key, opts)
	local serviceId = opts.ServiceId or opts.Service
	if not serviceId or tostring(serviceId) == "" then
		return false, "Missing Platoboost ServiceId"
	end
	local hwid = getClientHwid()
	local endpoint = opts.Endpoint or ("https://api.platoboost.com/public/whitelist/" .. tostring(serviceId))
	local sep = string.find(endpoint, "?", 1, true) and "&" or "?"
	local url = endpoint
		.. sep
		.. "identifier=" .. HttpService:UrlEncode(hwid)
		.. "&key=" .. HttpService:UrlEncode(key)
	local ok, body = Library:HttpGet(url, opts.Headers)
	if not ok or type(body) ~= "string" then
		return false, "Platoboost server unreachable"
	end
	local decOk, data = pcall(HttpService.JSONDecode, HttpService, body)
	if decOk and type(data) == "table" then
		local valid = (type(data.data) == "table" and data.data.valid == true) or data.valid == true
		return valid, data.message or (valid and "Platoboost verified" or "Invalid Platoboost key")
	end
	return false, "Invalid Platoboost response"
end)

Auth:RegisterProvider("keyauth", function(key, opts)
	if not opts.Name or not opts.OwnerId then
		return false, "KeyAuth requires Name and OwnerId"
	end
	local endpoint = opts.Endpoint or "https://keyauth.win/api/1.2/"
	local version = tostring(opts.Version or "1.0")
	local initUrl = endpoint
		.. "?type=init&ver=" .. HttpService:UrlEncode(version)
		.. "&name=" .. HttpService:UrlEncode(tostring(opts.Name))
		.. "&ownerid=" .. HttpService:UrlEncode(tostring(opts.OwnerId))
	local initOk, initBody = Library:HttpGet(initUrl)
	if not initOk or type(initBody) ~= "string" then
		return false, "KeyAuth init unreachable"
	end
	local decInitOk, initData = pcall(HttpService.JSONDecode, HttpService, initBody)
	if not decInitOk or type(initData) ~= "table" or not initData.success or not initData.sessionid then
		return false, (type(initData) == "table" and initData.message) or "KeyAuth init failed"
	end
	local licUrl = endpoint
		.. "?type=license&key=" .. HttpService:UrlEncode(key)
		.. "&hwid=" .. HttpService:UrlEncode(getClientHwid())
		.. "&sessionid=" .. HttpService:UrlEncode(tostring(initData.sessionid))
		.. "&name=" .. HttpService:UrlEncode(tostring(opts.Name))
		.. "&ownerid=" .. HttpService:UrlEncode(tostring(opts.OwnerId))
	local licOk, licBody = Library:HttpGet(licUrl)
	if not licOk or type(licBody) ~= "string" then
		return false, "KeyAuth license check unreachable"
	end
	local decLicOk, licData = pcall(HttpService.JSONDecode, HttpService, licBody)
	if decLicOk and type(licData) == "table" then
		return licData.success == true, licData.message or (licData.success and "KeyAuth verified" or "Invalid KeyAuth key")
	end
	return false, "Invalid KeyAuth response"
end)

Auth:RegisterProvider("keyrblx", function(key, opts)
	local endpoint = opts.Endpoint or "https://api.keyrblx.com/api/application/verify"
	local ok, res = Library:HttpPost(endpoint, {
		key = key,
		hwid = getClientHwid(),
		name = opts.AppName or opts.Service,
	}, opts.Headers)
	if not ok or not res then
		return false, "Keyrblx server unreachable"
	end
	local decOk, data = pcall(HttpService.JSONDecode, HttpService, res.Body or "")
	if decOk and type(data) == "table" then
		local valid = data.valid == true or data.success == true
		return valid, data.message or (valid and "Keyrblx verified" or "Invalid Keyrblx key")
	end
	return false, "Invalid Keyrblx response"
end)

function Auth:Verify(providerName, key, opts)
	opts = opts or {}
	local trimmed = string.match(tostring(key or ""), "^%s*(.-)%s*$") or ""
	if trimmed == "" then
		return false, "Please enter a key"
	end
	local name = string.lower(tostring(providerName or ""))
	if name == "" then
		if type(opts.Validator) == "function" then
			name = "callback"
		elseif opts.Endpoint or opts.VerifyUrl then
			name = "http"
		elseif type(opts.Keys) == "table" then
			name = "static"
		end
	end
	local handler = self.Providers[name]
	if not handler then
		return false, "Unknown auth provider: " .. tostring(providerName)
	end
	return handler(trimmed, opts)
end

-- serialize roblox datatypes so json configs preserve color3 and enum values
local function serializeValue(val)
	local t = typeof(val)
	if t == "Color3" then
		return {
			__huigui_type = "Color3",
			r = math.floor(val.R * 255 + 0.5),
			g = math.floor(val.G * 255 + 0.5),
			b = math.floor(val.B * 255 + 0.5),
		}
	elseif t == "EnumItem" then
		return {
			__huigui_type = "Enum",
			enum = tostring(val.EnumType),
			name = val.Name,
		}
	elseif type(val) == "table" then
		local out = {}
		for k, v in pairs(val) do
			out[k] = serializeValue(v)
		end
		return out
	end
	return val
end

local function deserializeValue(val)
	if type(val) == "table" then
		if val.__huigui_type == "Color3" then
			return Color3.fromRGB(val.r or 255, val.g or 255, val.b or 255)
		elseif val.__huigui_type == "Enum" then
			local ok, enumItem = pcall(function()
				return Enum[val.enum][val.name]
			end)
			if ok then
				return enumItem
			end
			return nil
		end
		local out = {}
		for k, v in pairs(val) do
			out[k] = deserializeValue(v)
		end
		return out
	end
	return val
end

function Library:SetConfigFolder(folderName)
	if type(folderName) == "string" and folderName ~= "" then
		self.ConfigFolder = folderName
		FS.EnsureFolder(folderName)
		FS.EnsureFolder(folderName .. "/configs")
		FS.EnsureFolder(folderName .. "/themes")
	end
end

function Library:ExportConfigJSON()
	local data = {
		meta = {
			library = self.Name,
			version = self.Version,
			savedAt = os.time(),
		},
		flags = {},
	}
	for flag, opt in pairs(self.Options) do
		if type(opt.GetValue) == "function" then
			data.flags[flag] = serializeValue(opt:GetValue())
		end
	end
	return HttpService:JSONEncode(data)
end

function Library:ImportConfigJSON(jsonStr, silent)
	if type(jsonStr) ~= "string" or jsonStr == "" then
		return false, "empty config json"
	end
	local ok, decoded = pcall(HttpService.JSONDecode, HttpService, jsonStr)
	if not ok or type(decoded) ~= "table" then
		return false, "invalid json format"
	end
	local flags = type(decoded.flags) == "table" and decoded.flags or decoded
	for flag, rawVal in pairs(flags) do
		local opt = self.Options[flag]
		if opt and type(opt.SetValue) == "function" then
			local parsed = deserializeValue(rawVal)
			pcall(opt.SetValue, opt, parsed, silent == true)
		end
	end
	return true
end

function Library:SaveConfig(name)
	name = (type(name) == "string" and name ~= "") and name or self.CurrentConfig
	self:SetConfigFolder(self.ConfigFolder)
	local path = self.ConfigFolder .. "/configs/" .. name .. ".json"
	local ok, err = FS.WriteFile(path, self:ExportConfigJSON())
	if ok then
		self.CurrentConfig = name
	end
	return ok, err
end

function Library:LoadConfig(name)
	if type(name) ~= "string" or name == "" then
		return false, "invalid config name"
	end
	local path = self.ConfigFolder .. "/configs/" .. name .. ".json"
	local content = FS.ReadFile(path)
	if not content then
		return false, "config not found"
	end
	local ok, err = self:ImportConfigJSON(content, false)
	if ok then
		self.CurrentConfig = name
	end
	return ok, err
end

function Library:LoadConfigFromURL(url)
	local ok, body = self:HttpGet(url)
	if not ok or type(body) ~= "string" then
		return false, "failed to download config"
	end
	return self:ImportConfigJSON(body, false)
end

function Library:DeleteConfig(name)
	local path = self.ConfigFolder .. "/configs/" .. name .. ".json"
	return FS.DeleteFile(path)
end

function Library:ListConfigs()
	self:SetConfigFolder(self.ConfigFolder)
	local files = FS.ListFiles(self.ConfigFolder .. "/configs")
	local names = {}
	for _, fullPath in ipairs(files) do
		local fileName = string.match(fullPath, "([^/\\]+)%.json$")
		if fileName then
			table.insert(names, fileName)
		end
	end
	table.sort(names)
	return names
end

function Library:ExportThemeJSON()
	local out = {}
	for k, color in pairs(self.Theme) do
		out[k] = {
			math.floor(color.R * 255 + 0.5),
			math.floor(color.G * 255 + 0.5),
			math.floor(color.B * 255 + 0.5),
		}
	end
	return HttpService:JSONEncode(out)
end

function Library:SetTheme(themeInput)
	local source = themeInput
	if type(themeInput) == "string" then
		source = self.Themes[themeInput]
	end
	if type(source) ~= "table" then
		return false
	end
	for k, v in pairs(source) do
		if typeof(v) == "Color3" then
			self.Theme[k] = v
		elseif type(v) == "table" and #v >= 3 then
			self.Theme[k] = Color3.fromRGB(v[1], v[2], v[3])
		elseif type(v) == "string" and string.sub(v, 1, 1) == "#" and #v == 7 then
			local r = tonumber(string.sub(v, 2, 3), 16)
			local g = tonumber(string.sub(v, 4, 5), 16)
			local b = tonumber(string.sub(v, 6, 7), 16)
			if r and g and b then
				self.Theme[k] = Color3.fromRGB(r, g, b)
			end
		end
	end
	local alive = {}
	for _, binding in ipairs(self._themeBindings) do
		if binding.Object and binding.Object.Parent then
			table.insert(alive, binding)
			local targetColor = self.Theme[binding.Key]
			if targetColor then
				tween(binding.Object, 0.24, { [binding.Property] = targetColor })
			end
		end
	end
	self._themeBindings = alive
	return true
end

function Library:LoadThemeFromJSON(jsonStr)
	local ok, decoded = pcall(HttpService.JSONDecode, HttpService, jsonStr)
	if not ok or type(decoded) ~= "table" then
		return false, "invalid theme json"
	end
	return self:SetTheme(decoded), nil
end

function Library:LoadThemeFromURL(url)
	local ok, body = self:HttpGet(url)
	if not ok or type(body) ~= "string" then
		return false, "failed to download theme"
	end
	return self:LoadThemeFromJSON(body)
end

local ScreenGui = createInstance("ScreenGui", {
	Name = "HuiGui_" .. HttpService:GenerateGUID(false),
	ResetOnSpawn = false,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	DisplayOrder = 100,
})
protectGui(ScreenGui)
ScreenGui.Parent = getGuiParent()
Library.ScreenGui = ScreenGui

-- overlay layer hosts dropdowns and color pickers above scrolling containers
local OverlayLayer = createInstance("Frame", {
	Name = "OverlayLayer",
	Size = UDim2.fromScale(1, 1),
	BackgroundTransparency = 1,
	ZIndex = 200,
	Parent = ScreenGui,
})

local NotifyHolder = createInstance("Frame", {
	Name = "Notifications",
	AnchorPoint = Vector2.new(1, 1),
	Position = UDim2.new(1, -20, 1, -20),
	Size = UDim2.new(0, 316, 1, -40),
	BackgroundTransparency = 1,
	ZIndex = 250,
	Parent = ScreenGui,
}, {
	createInstance("UIListLayout", {
		SortOrder = Enum.SortOrder.LayoutOrder,
		VerticalAlignment = Enum.VerticalAlignment.Bottom,
		HorizontalAlignment = Enum.HorizontalAlignment.Right,
		Padding = UDim.new(0, 8),
	}),
})

local function closeActivePopup()
	if Library._activePopup then
		local popup = Library._activePopup
		Library._activePopup = nil
		if type(popup.Close) == "function" then
			popup.Close()
		end
	end
end

trackConnection(UserInputService.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.MouseButton2 then
		if Library._activePopup and Library._activePopup.Frame then
			local frame = Library._activePopup.Frame
			local mouse = UserInputService:GetMouseLocation()
			local inset = GuiService:GetGuiInset()
			local mx, my = mouse.X, mouse.Y - inset.Y
			local pos = frame.AbsolutePosition
			local size = frame.AbsoluteSize
			local insidePopup = mx >= pos.X and mx <= pos.X + size.X and my >= pos.Y and my <= pos.Y + size.Y
			local insideAnchor = false
			if Library._activePopup.Anchor then
				local apos = Library._activePopup.Anchor.AbsolutePosition
				local asize = Library._activePopup.Anchor.AbsoluteSize
				insideAnchor = mx >= apos.X and mx <= apos.X + asize.X and my >= apos.Y and my <= apos.Y + asize.Y
			end
			if not insidePopup and not insideAnchor then
				closeActivePopup()
			end
		end
	end
end))

function Library:Notify(options)
	if self.Unloaded then
		return
	end
	options = options or {}
	local title = options.Title or "Notification"
	local desc = options.Description or options.Content or ""
	local duration = options.Duration or 4
	local nType = options.Type or "Info"
	local accentKey = "Accent"
	local defaultIcon = "info"
	if nType == "Success" then
		accentKey = "Success"
		defaultIcon = "check"
	elseif nType == "Warning" then
		accentKey = "Warning"
		defaultIcon = "alert"
	elseif nType == "Error" then
		accentKey = "Danger"
		defaultIcon = "alert"
	end

	local wrapper = createInstance("Frame", {
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = 1,
		Parent = NotifyHolder,
	})

	local card = createInstance("CanvasGroup", {
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		Position = UDim2.fromOffset(36, 0),
		GroupTransparency = 1,
		Parent = wrapper,
	}, {
		createInstance("UICorner", { CornerRadius = UDim.new(0, 9) }),
	})
	bindTheme(card, "BackgroundColor3", "Surface")

	local stroke = createInstance("UIStroke", {
		Thickness = 1,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		Parent = card,
	})
	bindTheme(stroke, "Color", "Border")

	local accentBar = createInstance("Frame", {
		Size = UDim2.new(0, 3, 1, 0),
		BorderSizePixel = 0,
		Parent = card,
	})
	bindTheme(accentBar, "BackgroundColor3", accentKey)

	local hitBtn = createInstance("TextButton", {
		Text = "",
		AutoButtonColor = false,
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		ZIndex = 5,
		Parent = card,
	})

	local body = createInstance("Frame", {
		Position = UDim2.fromOffset(12, 0),
		Size = UDim2.new(1, -20, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = 1,
		Parent = card,
	}, {
		createInstance("UIPadding", {
			PaddingTop = UDim.new(0, 10),
			PaddingBottom = UDim.new(0, 12),
		}),
	})

	local iconId = resolveIcon(options.Icon or defaultIcon)
	local textOffset = 0
	if iconId ~= "" then
		textOffset = 24
		local iconImg = createInstance("ImageLabel", {
			Size = UDim2.fromOffset(16, 16),
			Position = UDim2.fromOffset(0, 1),
			BackgroundTransparency = 1,
			Image = iconId,
			Parent = body,
		})
		bindTheme(iconImg, "ImageColor3", accentKey)
	end

	local titleLbl = createInstance("TextLabel", {
		Position = UDim2.fromOffset(textOffset, 0),
		Size = UDim2.new(1, -textOffset, 0, 18),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamBold,
		TextSize = 13,
		TextXAlignment = Enum.TextXAlignment.Left,
		Text = title,
		Parent = body,
	})
	bindTheme(titleLbl, "TextColor3", "Text")

	if desc ~= "" then
		local descLbl = createInstance("TextLabel", {
			Position = UDim2.fromOffset(textOffset, 20),
			Size = UDim2.new(1, -textOffset, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			Font = Enum.Font.Gotham,
			TextSize = 12,
			TextWrapped = true,
			TextXAlignment = Enum.TextXAlignment.Left,
			Text = desc,
			Parent = body,
		})
		bindTheme(descLbl, "TextColor3", "SubText")
	end

	local progressTrack = createInstance("Frame", {
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.new(0, 3, 1, 0),
		Size = UDim2.new(1, -3, 0, 2),
		BorderSizePixel = 0,
		Parent = card,
	})
	bindTheme(progressTrack, "BackgroundColor3", accentKey)

	tween(card, 0.3, { Position = UDim2.fromOffset(0, 0), GroupTransparency = 0 })
	tween(progressTrack, duration, { Size = UDim2.new(0, 0, 0, 2) }, Enum.EasingStyle.Linear)

	local dismissed = false
	local function dismiss()
		if dismissed then
			return
		end
		dismissed = true
		tween(card, 0.22, { Position = UDim2.fromOffset(28, 0), GroupTransparency = 1 })
		task.delay(0.24, function()
			if wrapper and wrapper.Parent then
				wrapper:Destroy()
			end
		end)
	end

	hitBtn.MouseButton1Click:Connect(dismiss)
	task.delay(duration, dismiss)
end

local WatermarkFrame = createInstance("CanvasGroup", {
	Name = "Watermark",
	Position = UDim2.fromOffset(18, 18),
	Size = UDim2.fromOffset(0, 30),
	AutomaticSize = Enum.AutomaticSize.X,
	GroupTransparency = 1,
	Visible = false,
	ZIndex = 180,
	Parent = ScreenGui,
}, {
	createInstance("UICorner", { CornerRadius = UDim.new(0, 8) }),
	createInstance("UIPadding", {
		PaddingLeft = UDim.new(0, 12),
		PaddingRight = UDim.new(0, 12),
	}),
})
bindTheme(WatermarkFrame, "BackgroundColor3", "Surface")
local wmStroke = createInstance("UIStroke", {
	Thickness = 1,
	ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
	Parent = WatermarkFrame,
})
bindTheme(wmStroke, "Color", "Border")

local wmDot = createInstance("Frame", {
	AnchorPoint = Vector2.new(0, 0.5),
	Position = UDim2.new(0, 0, 0.5, 0),
	Size = UDim2.fromOffset(7, 7),
	Parent = WatermarkFrame,
}, {
	createInstance("UICorner", { CornerRadius = UDim.new(1, 0) }),
})
bindTheme(wmDot, "BackgroundColor3", "Accent")

local wmLabel = createInstance("TextLabel", {
	Position = UDim2.fromOffset(14, 0),
	Size = UDim2.new(0, 0, 1, 0),
	AutomaticSize = Enum.AutomaticSize.X,
	BackgroundTransparency = 1,
	Font = Enum.Font.GothamMedium,
	TextSize = 12,
	Text = "Hui-Gui",
	Parent = WatermarkFrame,
})
bindTheme(wmLabel, "TextColor3", "Text")

function Library:SetWatermark(text, visible)
	if text ~= nil then
		wmLabel.Text = tostring(text)
	end
	if visible ~= nil then
		if visible then
			WatermarkFrame.Visible = true
			tween(WatermarkFrame, 0.22, { GroupTransparency = 0 })
		else
			tween(WatermarkFrame, 0.18, { GroupTransparency = 1 })
			task.delay(0.2, function()
				if WatermarkFrame and WatermarkFrame.GroupTransparency > 0.95 then
					WatermarkFrame.Visible = false
				end
			end)
		end
	end
end

local KeybindListFrame = createInstance("CanvasGroup", {
	Name = "KeybindList",
	Position = UDim2.new(0, 18, 0.5, -80),
	Size = UDim2.fromOffset(204, 0),
	AutomaticSize = Enum.AutomaticSize.Y,
	GroupTransparency = 1,
	Visible = false,
	ZIndex = 175,
	Parent = ScreenGui,
}, {
	createInstance("UICorner", { CornerRadius = UDim.new(0, 8) }),
	createInstance("UIPadding", {
		PaddingTop = UDim.new(0, 8),
		PaddingBottom = UDim.new(0, 8),
		PaddingLeft = UDim.new(0, 10),
		PaddingRight = UDim.new(0, 10),
	}),
})
bindTheme(KeybindListFrame, "BackgroundColor3", "Surface")
local kbListStroke = createInstance("UIStroke", {
	Thickness = 1,
	ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
	Parent = KeybindListFrame,
})
bindTheme(kbListStroke, "Color", "Border")

createInstance("UIListLayout", {
	SortOrder = Enum.SortOrder.LayoutOrder,
	Padding = UDim.new(0, 5),
	Parent = KeybindListFrame,
})

local kbHeader = createInstance("TextLabel", {
	Size = UDim2.new(1, 0, 0, 16),
	BackgroundTransparency = 1,
	Font = Enum.Font.GothamBold,
	TextSize = 12,
	TextXAlignment = Enum.TextXAlignment.Left,
	Text = "Active Keybinds",
	LayoutOrder = 0,
	Parent = KeybindListFrame,
})
bindTheme(kbHeader, "TextColor3", "Accent")

local function refreshKeybindList()
	for _, child in ipairs(KeybindListFrame:GetChildren()) do
		if child:IsA("Frame") then
			child:Destroy()
		end
	end
	for idx, kb in ipairs(Library._keybinds) do
		if kb.Active and kb.Key ~= nil then
			local row = createInstance("Frame", {
				Size = UDim2.new(1, 0, 0, 16),
				BackgroundTransparency = 1,
				LayoutOrder = idx,
				Parent = KeybindListFrame,
			})
			local left = createInstance("TextLabel", {
				Size = UDim2.new(0.65, 0, 1, 0),
				BackgroundTransparency = 1,
				Font = Enum.Font.Gotham,
				TextSize = 11,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextTruncate = Enum.TextTruncate.AtEnd,
				Text = kb.Title,
				Parent = row,
			})
			bindTheme(left, "TextColor3", "Text")
			local right = createInstance("TextLabel", {
				Size = UDim2.new(0.35, 0, 1, 0),
				Position = UDim2.new(0.65, 0, 0, 0),
				BackgroundTransparency = 1,
				Font = Enum.Font.GothamMedium,
				TextSize = 11,
				TextXAlignment = Enum.TextXAlignment.Right,
				Text = "[" .. kb.KeyName .. "]",
				Parent = row,
			})
			bindTheme(right, "TextColor3", "SubText")
		end
	end
end

function Library:SetKeybindListVisible(visible)
	if visible then
		refreshKeybindList()
		KeybindListFrame.Visible = true
		tween(KeybindListFrame, 0.22, { GroupTransparency = 0 })
	else
		tween(KeybindListFrame, 0.18, { GroupTransparency = 1 })
		task.delay(0.2, function()
			if KeybindListFrame and KeybindListFrame.GroupTransparency > 0.95 then
				KeybindListFrame.Visible = false
			end
		end)
	end
end

function Library:CreateKeySystem(options)
	options = options or {}
	local title = options.Title or "Authentication"
	local subtitle = options.Subtitle or "Enter your license key to continue"
	local keyFile = options.KeyFile or (self.ConfigFolder .. "/license.key")
	local saveKey = options.SaveKey ~= false
	local provider = options.Provider

	local function sendAuthHooks(usedKey, passed)
		local playerName = Players.LocalPlayer and Players.LocalPlayer.Name or "Unknown"
		if options.DiscordWebhook then
			task.spawn(function()
				self:SendDiscordWebhook(options.DiscordWebhook, {
					Title = passed and "Key Verified" or "Key Rejected",
					Description = "User: " .. playerName .. "\nHWID: " .. getClientHwid(),
					Color = passed and self.Theme.Success or self.Theme.Danger,
					Footer = title,
				})
			end)
		end
		if options.Telegram and options.Telegram.BotToken and options.Telegram.ChatId then
			task.spawn(function()
				local statusText = passed and "Verified" or "Rejected"
				self:SendTelegramMessage(
					options.Telegram.BotToken,
					options.Telegram.ChatId,
					title .. " " .. statusText .. "\nUser: " .. playerName .. "\nKey: " .. tostring(usedKey)
				)
			end)
		end
	end

	if saveKey and FS.IsFile(keyFile) then
		local cached = FS.ReadFile(keyFile)
		if cached and cached ~= "" then
			local valid = Auth:Verify(provider, cached, options)
			if valid then
				if type(options.OnSuccess) == "function" then
					task.spawn(options.OnSuccess, cached)
				end
				return true, cached
			end
		end
	end

	local doneEvent = Instance.new("BindableEvent")
	local resolved = false
	local resultOk = false
	local resultKey = nil

	local backdrop = createInstance("Frame", {
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = Color3.fromRGB(4, 6, 12),
		BackgroundTransparency = 1,
		ZIndex = 300,
		Parent = ScreenGui,
	})

	local modalShell = createInstance("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(400, 240),
		BackgroundTransparency = 1,
		ZIndex = 301,
		Parent = backdrop,
	})

	local modalScale = createInstance("UIScale", {
		Scale = 0.93,
		Parent = modalShell,
	})

	local modal = createInstance("CanvasGroup", {
		Size = UDim2.fromScale(1, 1),
		Position = UDim2.fromOffset(0, 12),
		GroupTransparency = 1,
		ZIndex = 301,
		Parent = modalShell,
	}, {
		createInstance("UICorner", { CornerRadius = UDim.new(0, 12) }),
	})
	bindTheme(modal, "BackgroundColor3", "Background")

	local modalStrokeFrame = createInstance("Frame", {
		Size = UDim2.fromScale(1, 1),
		Position = UDim2.fromOffset(0, 12),
		BackgroundTransparency = 1,
		ZIndex = 302,
		Parent = modalShell,
	}, {
		createInstance("UICorner", { CornerRadius = UDim.new(0, 12) }),
	})
	local modalStroke = createInstance("UIStroke", {
		Thickness = 1,
		Transparency = 1,
		Parent = modalStrokeFrame,
	})
	bindTheme(modalStroke, "Color", "Border")

	local topAccent = createInstance("Frame", {
		Size = UDim2.new(1, 0, 0, 2),
		BorderSizePixel = 0,
		Parent = modal,
	})
	bindTheme(topAccent, "BackgroundColor3", "Accent")
	createInstance("UIGradient", {
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0.85),
			NumberSequenceKeypoint.new(0.2, 0),
			NumberSequenceKeypoint.new(0.8, 0),
			NumberSequenceKeypoint.new(1, 0.85),
		}),
		Parent = topAccent,
	})

	local content = createInstance("Frame", {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Parent = modal,
	}, {
		createInstance("UIPadding", {
			PaddingTop = UDim.new(0, 20),
			PaddingBottom = UDim.new(0, 20),
			PaddingLeft = UDim.new(0, 22),
			PaddingRight = UDim.new(0, 22),
		}),
	})

	local headerRow = createInstance("Frame", {
		Size = UDim2.new(1, 0, 0, 38),
		BackgroundTransparency = 1,
		Parent = content,
	})

	local iconBox = createInstance("Frame", {
		Size = UDim2.fromOffset(36, 36),
		Parent = headerRow,
	}, {
		createInstance("UICorner", { CornerRadius = UDim.new(0, 9) }),
	})
	bindTheme(iconBox, "BackgroundColor3", "SurfaceAlt")
	local keyIcon = createInstance("ImageLabel", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(18, 18),
		BackgroundTransparency = 1,
		Image = resolveIcon(options.Icon or "key"),
		Parent = iconBox,
	})
	bindTheme(keyIcon, "ImageColor3", "Accent")

	local titleLbl = createInstance("TextLabel", {
		Position = UDim2.fromOffset(48, 0),
		Size = UDim2.new(1, -78, 0, 20),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamBold,
		TextSize = 15,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		Text = title,
		Parent = headerRow,
	})
	bindTheme(titleLbl, "TextColor3", "Text")

	local subLbl = createInstance("TextLabel", {
		Position = UDim2.fromOffset(48, 20),
		Size = UDim2.new(1, -78, 0, 16),
		BackgroundTransparency = 1,
		Font = Enum.Font.Gotham,
		TextSize = 12,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		Text = subtitle,
		Parent = headerRow,
	})
	bindTheme(subLbl, "TextColor3", "SubText")

	local closeBtn = createInstance("TextButton", {
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, 0, 0, 4),
		Size = UDim2.fromOffset(26, 26),
		Font = Enum.Font.GothamBold,
		TextSize = 12,
		Text = "X",
		AutoButtonColor = false,
		Parent = headerRow,
	}, {
		createInstance("UICorner", { CornerRadius = UDim.new(0, 6) }),
	})
	bindTheme(closeBtn, "BackgroundColor3", "SurfaceAlt")
	bindTheme(closeBtn, "TextColor3", "SubText")

	local inputBox = createInstance("TextBox", {
		Position = UDim2.fromOffset(0, 58),
		Size = UDim2.new(1, 0, 0, 38),
		PlaceholderText = options.Placeholder or "Paste your license key...",
		Text = "",
		ClearTextOnFocus = false,
		Font = Enum.Font.GothamMedium,
		TextSize = 13,
		TextXAlignment = Enum.TextXAlignment.Left,
		Parent = content,
	}, {
		createInstance("UICorner", { CornerRadius = UDim.new(0, 8) }),
		createInstance("UIPadding", { PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12) }),
	})
	bindTheme(inputBox, "BackgroundColor3", "Surface")
	bindTheme(inputBox, "TextColor3", "Text")
	bindTheme(inputBox, "PlaceholderColor3", "Muted")
	local inputStroke = createInstance("UIStroke", {
		Thickness = 1,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		Parent = inputBox,
	})
	bindTheme(inputStroke, "Color", "Border")

	inputBox.Focused:Connect(function()
		tween(inputStroke, 0.18, { Color = self.Theme.Accent })
	end)
	inputBox.FocusLost:Connect(function()
		tween(inputStroke, 0.18, { Color = self.Theme.Border })
	end)

	local statusLbl = createInstance("TextLabel", {
		Position = UDim2.fromOffset(0, 104),
		Size = UDim2.new(1, 0, 0, 18),
		BackgroundTransparency = 1,
		Font = Enum.Font.Gotham,
		TextSize = 12,
		TextXAlignment = Enum.TextXAlignment.Left,
		Text = provider and ("Provider: " .. tostring(provider)) or "",
		Parent = content,
	})
	bindTheme(statusLbl, "TextColor3", "SubText")

	local btnRow = createInstance("Frame", {
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.fromScale(0, 1),
		Size = UDim2.new(1, 0, 0, 38),
		BackgroundTransparency = 1,
		Parent = content,
	})

	local hasGetKey = (type(options.GetKeyUrl) == "string" and options.GetKeyUrl ~= "") or type(options.GetKeyCallback) == "function"
	local verifyBtn = createInstance("TextButton", {
		Size = hasGetKey and UDim2.new(0.56, -4, 1, 0) or UDim2.fromScale(1, 1),
		Font = Enum.Font.GothamBold,
		TextSize = 13,
		Text = "Verify Key",
		AutoButtonColor = false,
		Parent = btnRow,
	}, {
		createInstance("UICorner", { CornerRadius = UDim.new(0, 8) }),
	})
	bindTheme(verifyBtn, "BackgroundColor3", "Accent")
	bindTheme(verifyBtn, "TextColor3", "Text")

	if hasGetKey then
		local getKeyBtn = createInstance("TextButton", {
			AnchorPoint = Vector2.new(1, 0),
			Position = UDim2.fromScale(1, 0),
			Size = UDim2.new(0.44, -4, 1, 0),
			Font = Enum.Font.GothamMedium,
			TextSize = 13,
			Text = "Get Key",
			AutoButtonColor = false,
			Parent = btnRow,
		}, {
			createInstance("UICorner", { CornerRadius = UDim.new(0, 8) }),
		})
		bindTheme(getKeyBtn, "BackgroundColor3", "Control")
		bindTheme(getKeyBtn, "TextColor3", "Text")
		local gkStroke = createInstance("UIStroke", {
			Thickness = 1,
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
			Parent = getKeyBtn,
		})
		bindTheme(gkStroke, "Color", "Border")

		getKeyBtn.MouseButton1Click:Connect(function()
			if type(options.GetKeyCallback) == "function" then
				task.spawn(options.GetKeyCallback)
			elseif type(options.GetKeyUrl) == "string" and options.GetKeyUrl ~= "" then
				copyToClipboard(options.GetKeyUrl)
				statusLbl.Text = "Key link copied to clipboard"
				statusLbl.TextColor3 = self.Theme.AccentHover
				self:Notify({
					Title = "Key Link Copied",
					Description = "Open the copied URL in your browser.",
					Type = "Info",
					Duration = 3,
				})
			end
		end)
	end

	tween(backdrop, 0.26, { BackgroundTransparency = 0.45 })
	tween(modalScale, 0.28, { Scale = 1 })
	tween(modal, 0.26, { GroupTransparency = 0, Position = UDim2.fromOffset(0, 0) })
	tween(modalStrokeFrame, 0.26, { Position = UDim2.fromOffset(0, 0) })
	tween(modalStroke, 0.26, { Transparency = 0 })

	local function closeModal(ok, key)
		if resolved then
			return
		end
		resolved = true
		resultOk = ok
		resultKey = key
		tween(backdrop, 0.2, { BackgroundTransparency = 1 })
		tween(modalScale, 0.2, { Scale = 0.94 })
		tween(modal, 0.2, { GroupTransparency = 1, Position = UDim2.fromOffset(0, 10) })
		tween(modalStrokeFrame, 0.2, { Position = UDim2.fromOffset(0, 10) })
		tween(modalStroke, 0.2, { Transparency = 1 })
		task.delay(0.22, function()
			if backdrop and backdrop.Parent then
				backdrop:Destroy()
			end
			doneEvent:Fire()
		end)
	end

	local function shakeModal()
		local base = UDim2.fromScale(0.5, 0.5)
		for _, offset in ipairs({ -8, 8, -5, 5, 0 }) do
			tween(modalShell, 0.04, { Position = base + UDim2.fromOffset(offset, 0) }, Enum.EasingStyle.Sine)
			task.wait(0.04)
		end
	end

	closeBtn.MouseButton1Click:Connect(function()
		closeModal(false, nil)
	end)

	local checking = false
	verifyBtn.MouseButton1Click:Connect(function()
		if checking then
			return
		end
		checking = true
		verifyBtn.Text = "Checking..."
		statusLbl.Text = "Verifying license key..."
		statusLbl.TextColor3 = self.Theme.SubText

		task.spawn(function()
			local candidate = inputBox.Text
			local valid, msg = Auth:Verify(provider, candidate, options)
			sendAuthHooks(candidate, valid)
			if valid then
				if saveKey then
					self:SetConfigFolder(self.ConfigFolder)
					FS.WriteFile(keyFile, candidate)
				end
				statusLbl.Text = msg or "Access granted"
				statusLbl.TextColor3 = self.Theme.Success
				verifyBtn.Text = "Verified"
				tween(verifyBtn, 0.2, { BackgroundColor3 = self.Theme.Success })
				task.wait(0.32)
				closeModal(true, candidate)
				if type(options.OnSuccess) == "function" then
					task.spawn(options.OnSuccess, candidate)
				end
			else
				statusLbl.Text = msg or "Invalid license key"
				statusLbl.TextColor3 = self.Theme.Danger
				verifyBtn.Text = "Verify Key"
				checking = false
				shakeModal()
			end
		end)
	end)

	if options.NonBlocking then
		return doneEvent
	end
	doneEvent.Event:Wait()
	doneEvent:Destroy()
	return resultOk, resultKey
end

local function formatKeyName(input)
	if not input then
		return "None"
	end
	if input == Enum.UserInputType.MouseButton1 then
		return "MB1"
	elseif input == Enum.UserInputType.MouseButton2 then
		return "MB2"
	elseif input == Enum.UserInputType.MouseButton3 then
		return "MB3"
	end
	local name = input.Name
	local short = {
		RightShift = "RShift",
		LeftShift = "LShift",
		RightControl = "RCtrl",
		LeftControl = "LCtrl",
		RightAlt = "RAlt",
		LeftAlt = "LAlt",
		Return = "Enter",
		Backspace = "Back",
	}
	return short[name] or name
end

local function openColorPickerPopup(anchorBtn, currentColor, onChanged)
	closeActivePopup()

	local h, s, v = Color3.toHSV(currentColor)
	local overlayPos = OverlayLayer.AbsolutePosition
	local anchorPos = anchorBtn.AbsolutePosition
	local anchorSize = anchorBtn.AbsoluteSize

	local popupW, popupH = 224, 212
	local screenSize = OverlayLayer.AbsoluteSize
	local px = math.clamp(anchorPos.X - overlayPos.X - popupW + anchorSize.X, 8, math.max(8, screenSize.X - popupW - 8))
	local py = math.clamp(anchorPos.Y - overlayPos.Y + anchorSize.Y + 6, 8, math.max(8, screenSize.Y - popupH - 8))

	local frame = createInstance("CanvasGroup", {
		Position = UDim2.fromOffset(px, py),
		Size = UDim2.fromOffset(popupW, popupH),
		GroupTransparency = 1,
		ZIndex = 220,
		Parent = OverlayLayer,
	}, {
		createInstance("UICorner", { CornerRadius = UDim.new(0, 9) }),
		createInstance("UIPadding", {
			PaddingTop = UDim.new(0, 10),
			PaddingBottom = UDim.new(0, 10),
			PaddingLeft = UDim.new(0, 10),
			PaddingRight = UDim.new(0, 10),
		}),
	})
	bindTheme(frame, "BackgroundColor3", "Surface")
	local stroke = createInstance("UIStroke", {
		Thickness = 1,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		Parent = frame,
	})
	bindTheme(stroke, "Color", "Border")

	local scale = createInstance("UIScale", { Scale = 0.94, Parent = frame })
	tween(scale, 0.18, { Scale = 1 })
	tween(frame, 0.18, { GroupTransparency = 0 })

	local svBox = createInstance("TextButton", {
		Text = "",
		AutoButtonColor = false,
		Size = UDim2.new(1, -24, 0, 140),
		BackgroundColor3 = Color3.fromHSV(h, 1, 1),
		ZIndex = 221,
		Parent = frame,
	}, {
		createInstance("UICorner", { CornerRadius = UDim.new(0, 6) }),
	})

	local whiteLayer = createInstance("Frame", {
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = Color3.new(1, 1, 1),
		ZIndex = 222,
		Parent = svBox,
	}, {
		createInstance("UICorner", { CornerRadius = UDim.new(0, 6) }),
		createInstance("UIGradient", {
			Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 0),
				NumberSequenceKeypoint.new(1, 1),
			}),
		}),
	})

	createInstance("Frame", {
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = Color3.new(0, 0, 0),
		ZIndex = 223,
		Parent = whiteLayer,
	}, {
		createInstance("UICorner", { CornerRadius = UDim.new(0, 6) }),
		createInstance("UIGradient", {
			Rotation = 90,
			Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 1),
				NumberSequenceKeypoint.new(1, 0),
			}),
		}),
	})

	local svCursor = createInstance("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(s, 1 - v),
		Size = UDim2.fromOffset(10, 10),
		BackgroundColor3 = Color3.new(1, 1, 1),
		ZIndex = 225,
		Parent = svBox,
	}, {
		createInstance("UICorner", { CornerRadius = UDim.new(1, 0) }),
		createInstance("UIStroke", { Color = Color3.new(0, 0, 0), Thickness = 1.5 }),
	})

	local hueBar = createInstance("TextButton", {
		Text = "",
		AutoButtonColor = false,
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, 0, 0, 0),
		Size = UDim2.new(0, 16, 0, 140),
		BackgroundColor3 = Color3.new(1, 1, 1),
		ZIndex = 221,
		Parent = frame,
	}, {
		createInstance("UICorner", { CornerRadius = UDim.new(0, 6) }),
		createInstance("UIGradient", {
			Rotation = 90,
			Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 0)),
				ColorSequenceKeypoint.new(0.17, Color3.fromRGB(255, 255, 0)),
				ColorSequenceKeypoint.new(0.33, Color3.fromRGB(0, 255, 0)),
				ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0, 255, 255)),
				ColorSequenceKeypoint.new(0.67, Color3.fromRGB(0, 0, 255)),
				ColorSequenceKeypoint.new(0.83, Color3.fromRGB(255, 0, 255)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 0, 0)),
			}),
		}),
	})

	local hueCursor = createInstance("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, h, 0),
		Size = UDim2.new(1, 4, 0, 4),
		BackgroundColor3 = Color3.new(1, 1, 1),
		ZIndex = 225,
		Parent = hueBar,
	}, {
		createInstance("UICorner", { CornerRadius = UDim.new(1, 0) }),
		createInstance("UIStroke", { Color = Color3.new(0, 0, 0), Thickness = 1 }),
	})

	local hexInput = createInstance("TextBox", {
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.fromScale(0, 1),
		Size = UDim2.new(1, 0, 0, 28),
		Font = Enum.Font.GothamMedium,
		TextSize = 12,
		ClearTextOnFocus = false,
		Text = "#" .. string.upper(currentColor:ToHex()),
		ZIndex = 222,
		Parent = frame,
	}, {
		createInstance("UICorner", { CornerRadius = UDim.new(0, 6) }),
	})
	bindTheme(hexInput, "BackgroundColor3", "Control")
	bindTheme(hexInput, "TextColor3", "Text")

	local draggingSV = false
	local draggingHue = false

	local function updateColor(fromHex)
		local col = Color3.fromHSV(h, s, v)
		svBox.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
		svCursor.Position = UDim2.fromScale(s, 1 - v)
		hueCursor.Position = UDim2.new(0.5, 0, h, 0)
		if not fromHex then
			hexInput.Text = "#" .. string.upper(col:ToHex())
		end
		onChanged(col)
	end

	local function sampleSV(inputPos)
		local relX = math.clamp((inputPos.X - svBox.AbsolutePosition.X) / math.max(1, svBox.AbsoluteSize.X), 0, 1)
		local relY = math.clamp((inputPos.Y - svBox.AbsolutePosition.Y) / math.max(1, svBox.AbsoluteSize.Y), 0, 1)
		s = relX
		v = 1 - relY
		updateColor(false)
	end

	local function sampleHue(inputPos)
		local relY = math.clamp((inputPos.Y - hueBar.AbsolutePosition.Y) / math.max(1, hueBar.AbsoluteSize.Y), 0, 1)
		h = relY
		updateColor(false)
	end

	svBox.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			draggingSV = true
			sampleSV(input.Position)
		end
	end)
	hueBar.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			draggingHue = true
			sampleHue(input.Position)
		end
	end)

	local moveConn = UserInputService.InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement then
			if draggingSV then
				sampleSV(input.Position)
			elseif draggingHue then
				sampleHue(input.Position)
			end
		end
	end)
	local endConn = UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			draggingSV = false
			draggingHue = false
		end
	end)

	hexInput.FocusLost:Connect(function()
		local raw = string.gsub(hexInput.Text, "#", "")
		if #raw == 6 then
			local r = tonumber(string.sub(raw, 1, 2), 16)
			local g = tonumber(string.sub(raw, 3, 4), 16)
			local b = tonumber(string.sub(raw, 5, 6), 16)
			if r and g and b then
				h, s, v = Color3.toHSV(Color3.fromRGB(r, g, b))
				updateColor(true)
			end
		end
	end)

	Library._activePopup = {
		Frame = frame,
		Anchor = anchorBtn,
		Close = function()
			if moveConn then
				moveConn:Disconnect()
			end
			if endConn then
				endConn:Disconnect()
			end
			if frame and frame.Parent then
				tween(frame, 0.14, { GroupTransparency = 1 })
				task.delay(0.15, function()
					if frame and frame.Parent then
						frame:Destroy()
					end
				end)
			end
		end,
	}
end

function Library:CreateWindow(config)
	config = config or {}
	if config.ConfigFolder then
		self:SetConfigFolder(config.ConfigFolder)
	end
	if config.Theme then
		self:SetTheme(config.Theme)
	end

	local winTitle = config.Title or "Hui-Gui"
	local winSubtitle = config.Subtitle or ("v" .. self.Version)
	local winSize = config.Size or UDim2.fromOffset(750, 505)
	local minSize = config.MinSize or Vector2.new(600, 390)
	local toggleKey = config.ToggleKey or Enum.KeyCode.RightShift

	local Window = {
		Tabs = {},
		ActiveTab = nil,
		Visible = true,
		ToggleKey = toggleKey,
		_visToken = 0,
		_tabToken = 0,
	}

	-- outer shell handles dragging while inner canvasgroup clips corners and fades
	local mainShell = createInstance("Frame", {
		Name = "MainWindowShell",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = winSize,
		BackgroundTransparency = 1,
		ZIndex = 10,
		Parent = ScreenGui,
	})

	local mainScale = createInstance("UIScale", {
		Scale = 0.94,
		Parent = mainShell,
	})

	local mainFrame = createInstance("CanvasGroup", {
		Name = "MainWindow",
		Size = UDim2.fromScale(1, 1),
		Position = UDim2.fromOffset(0, 14),
		GroupTransparency = 1,
		ZIndex = 10,
		Parent = mainShell,
	}, {
		createInstance("UICorner", { CornerRadius = UDim.new(0, 12) }),
	})
	bindTheme(mainFrame, "BackgroundColor3", "Background")

	local strokeFrame = createInstance("Frame", {
		Name = "WindowBorder",
		Size = UDim2.fromScale(1, 1),
		Position = UDim2.fromOffset(0, 14),
		BackgroundTransparency = 1,
		ZIndex = 30,
		Parent = mainShell,
	}, {
		createInstance("UICorner", { CornerRadius = UDim.new(0, 12) }),
	})
	local outerStroke = createInstance("UIStroke", {
		Thickness = 1,
		Transparency = 1,
		Parent = strokeFrame,
	})
	bindTheme(outerStroke, "Color", "Border")

	tween(mainScale, 0.3, { Scale = 1 })
	tween(mainFrame, 0.28, { GroupTransparency = 0, Position = UDim2.fromOffset(0, 0) })
	tween(strokeFrame, 0.28, { Position = UDim2.fromOffset(0, 0) })
	tween(outerStroke, 0.28, { Transparency = 0 })

	local topBar = createInstance("Frame", {
		Name = "TopBar",
		Size = UDim2.new(1, 0, 0, 50),
		BorderSizePixel = 0,
		ZIndex = 15,
		Parent = mainFrame,
	})
	bindTheme(topBar, "BackgroundColor3", "TopBar")

	local topGlow = createInstance("Frame", {
		Size = UDim2.new(1, 0, 0, 2),
		BorderSizePixel = 0,
		ZIndex = 22,
		Parent = topBar,
	})
	bindTheme(topGlow, "BackgroundColor3", "Accent")
	createInstance("UIGradient", {
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0.9),
			NumberSequenceKeypoint.new(0.18, 0),
			NumberSequenceKeypoint.new(0.82, 0),
			NumberSequenceKeypoint.new(1, 0.9),
		}),
		Parent = topGlow,
	})

	local topDivider = createInstance("Frame", {
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.fromScale(0, 1),
		Size = UDim2.new(1, 0, 0, 1),
		BorderSizePixel = 0,
		ZIndex = 16,
		Parent = topBar,
	})
	bindTheme(topDivider, "BackgroundColor3", "Border")

	local brandHolder = createInstance("Frame", {
		Name = "BrandHolder",
		Position = UDim2.fromOffset(14, 0),
		Size = UDim2.new(0, 0, 1, 0),
		AutomaticSize = Enum.AutomaticSize.X,
		BackgroundTransparency = 1,
		ZIndex = 18,
		Parent = topBar,
	}, {
		createInstance("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, 8),
		}),
	})

	local brandIconBg = createInstance("Frame", {
		Size = UDim2.fromOffset(26, 26),
		LayoutOrder = 1,
		Parent = brandHolder,
	}, {
		createInstance("UICorner", { CornerRadius = UDim.new(0, 7) }),
	})
	bindTheme(brandIconBg, "BackgroundColor3", "Accent")

	local brandIcon = createInstance("ImageLabel", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(15, 15),
		BackgroundTransparency = 1,
		ImageColor3 = Color3.new(1, 1, 1),
		Parent = brandIconBg,
	})

	local brandLabel = createInstance("TextLabel", {
		Size = UDim2.new(0, 0, 1, 0),
		AutomaticSize = Enum.AutomaticSize.X,
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamBold,
		TextSize = 15,
		TextXAlignment = Enum.TextXAlignment.Left,
		Text = winTitle,
		LayoutOrder = 2,
		Parent = brandHolder,
	})
	bindTheme(brandLabel, "TextColor3", "Text")

	local brandBadge = createInstance("TextLabel", {
		Size = UDim2.new(0, 0, 0, 18),
		AutomaticSize = Enum.AutomaticSize.X,
		Font = Enum.Font.GothamBold,
		TextSize = 10,
		Text = "",
		Visible = false,
		LayoutOrder = 3,
		Parent = brandHolder,
	}, {
		createInstance("UICorner", { CornerRadius = UDim.new(0, 5) }),
		createInstance("UIPadding", { PaddingLeft = UDim.new(0, 6), PaddingRight = UDim.new(0, 6) }),
	})
	bindTheme(brandBadge, "BackgroundColor3", "SurfaceAlt")
	bindTheme(brandBadge, "TextColor3", "AccentHover")
	local badgeStroke = createInstance("UIStroke", {
		Thickness = 1,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		Parent = brandBadge,
	})
	bindTheme(badgeStroke, "Color", "Border")

	local tabStrip = createInstance("ScrollingFrame", {
		Name = "TabStrip",
		Position = UDim2.fromOffset(146, 0),
		Size = UDim2.new(1, -206, 1, 0),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ScrollBarThickness = 0,
		CanvasSize = UDim2.fromOffset(0, 0),
		AutomaticCanvasSize = Enum.AutomaticSize.X,
		ScrollingDirection = Enum.ScrollingDirection.X,
		ClipsDescendants = true,
		ZIndex = 17,
		Parent = topBar,
	}, {
		createInstance("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, 6),
		}),
	})

	local tabIndicator = createInstance("Frame", {
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.new(0, 146, 1, -1),
		Size = UDim2.fromOffset(0, 2),
		BorderSizePixel = 0,
		ZIndex = 19,
		Parent = topBar,
	}, {
		createInstance("UICorner", { CornerRadius = UDim.new(1, 0) }),
	})
	bindTheme(tabIndicator, "BackgroundColor3", "Accent")

	local searchBoxHolder = createInstance("Frame", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -14, 0.5, 0),
		Size = UDim2.fromOffset(32, 30),
		ClipsDescendants = true,
		ZIndex = 20,
		Parent = topBar,
	}, {
		createInstance("UICorner", { CornerRadius = UDim.new(0, 7) }),
	})
	bindTheme(searchBoxHolder, "BackgroundColor3", "SurfaceAlt")
	local searchStroke = createInstance("UIStroke", {
		Thickness = 1,
		Transparency = 0.45,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		Parent = searchBoxHolder,
	})
	bindTheme(searchStroke, "Color", "Border")

	local searchToggleBtn = createInstance("TextButton", {
		Text = "",
		AutoButtonColor = false,
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, 0, 0.5, 0),
		Size = UDim2.fromOffset(32, 30),
		BackgroundTransparency = 1,
		ZIndex = 21,
		Parent = searchBoxHolder,
	})
	local searchIconImg = createInstance("ImageLabel", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(15, 15),
		BackgroundTransparency = 1,
		Image = resolveIcon("search"),
		ZIndex = 21,
		Parent = searchToggleBtn,
	})
	bindTheme(searchIconImg, "ImageColor3", "SubText")

	local searchInput = createInstance("TextBox", {
		Position = UDim2.fromOffset(10, 0),
		Size = UDim2.new(1, -40, 1, 0),
		BackgroundTransparency = 1,
		Font = Enum.Font.Gotham,
		TextSize = 12,
		TextXAlignment = Enum.TextXAlignment.Left,
		PlaceholderText = "Search features...",
		Text = "",
		ClearTextOnFocus = false,
		Visible = false,
		ZIndex = 21,
		Parent = searchBoxHolder,
	})
	bindTheme(searchInput, "TextColor3", "Text")
	bindTheme(searchInput, "PlaceholderColor3", "Muted")

	local searchOpen = false

	local function updateTabIndicator(tabBtn, instant)
		if not tabBtn or not tabBtn.Parent then
			return
		end
		local relX = tabBtn.AbsolutePosition.X - topBar.AbsolutePosition.X
		local width = tabBtn.AbsoluteSize.X
		local stripLeft = tabStrip.AbsolutePosition.X - topBar.AbsolutePosition.X
		local stripRight = stripLeft + tabStrip.AbsoluteSize.X
		local leftEdge = math.max(stripLeft, relX + 6)
		local rightEdge = math.min(stripRight, relX + width - 6)
		local clampedW = math.max(0, rightEdge - leftEdge)
		if instant then
			tabIndicator.Position = UDim2.new(0, leftEdge, 1, -1)
			tabIndicator.Size = UDim2.fromOffset(clampedW, 2)
		else
			tween(tabIndicator, 0.26, {
				Position = UDim2.new(0, leftEdge, 1, -1),
				Size = UDim2.fromOffset(clampedW, 2),
			})
		end
	end

	-- recalculate tab strip bounds whenever brand text or search width changes
	local function syncTopBarLayout(animated)
		local brandRight = 14 + brandHolder.AbsoluteSize.X + 16
		local searchSpace = (searchOpen and 190 or 32) + 26
		local targetPos = UDim2.fromOffset(brandRight, 0)
		local targetSize = UDim2.new(1, -(brandRight + searchSpace), 1, 0)
		if animated then
			tween(tabStrip, 0.22, { Position = targetPos, Size = targetSize })
		else
			tabStrip.Position = targetPos
			tabStrip.Size = targetSize
		end
		if Window.ActiveTab then
			task.defer(function()
				updateTabIndicator(Window.ActiveTab.Button, not animated)
			end)
		end
	end

	function Window:SetBrand(brandOpts)
		brandOpts = brandOpts or {}
		if brandOpts.Title ~= nil then
			brandLabel.Text = tostring(brandOpts.Title)
		end
		if brandOpts.Badge ~= nil then
			local txt = tostring(brandOpts.Badge)
			brandBadge.Text = txt
			brandBadge.Visible = (txt ~= "")
		end
		if brandOpts.Icon ~= nil then
			local resolved = resolveIcon(brandOpts.Icon)
			brandIcon.Image = resolved
			brandIconBg.Visible = (resolved ~= "")
		end
		if brandOpts.IconStyle == "Plain" then
			brandIconBg.BackgroundTransparency = 1
			brandIcon.Size = UDim2.fromOffset(20, 20)
			brandIcon.ImageColor3 = brandOpts.IconColor or Library.Theme.Accent
		elseif brandOpts.IconStyle == "Badge" then
			brandIconBg.BackgroundTransparency = 0
			brandIcon.Size = UDim2.fromOffset(15, 15)
			brandIcon.ImageColor3 = brandOpts.IconColor or Color3.new(1, 1, 1)
		elseif brandOpts.IconColor then
			brandIcon.ImageColor3 = brandOpts.IconColor
		end
		task.defer(function()
			syncTopBarLayout(false)
		end)
	end

	Window:SetBrand({
		Title = winTitle,
		Icon = config.Icon ~= nil and config.Icon or "sparkles",
		IconStyle = config.IconStyle or "Badge",
		IconColor = config.IconColor,
		Badge = config.Badge or "",
	})

	brandHolder:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
		syncTopBarLayout(false)
	end)
	topBar:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
		syncTopBarLayout(false)
	end)
	tabStrip:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
		if Window.ActiveTab then
			updateTabIndicator(Window.ActiveTab.Button, true)
		end
	end)

	local function setSearchOpen(state)
		searchOpen = state
		if state then
			searchInput.Visible = true
			tween(searchBoxHolder, 0.24, { Size = UDim2.fromOffset(190, 30) })
			tween(searchStroke, 0.24, { Color = self.Theme.Accent, Transparency = 0 })
			tween(searchIconImg, 0.2, { ImageColor3 = self.Theme.Accent })
			syncTopBarLayout(true)
			searchInput:CaptureFocus()
		else
			searchInput.Text = ""
			tween(searchBoxHolder, 0.22, { Size = UDim2.fromOffset(32, 30) })
			tween(searchStroke, 0.22, { Color = self.Theme.Border, Transparency = 0.45 })
			tween(searchIconImg, 0.2, { ImageColor3 = self.Theme.SubText })
			syncTopBarLayout(true)
			task.delay(0.2, function()
				if not searchOpen then
					searchInput.Visible = false
				end
			end)
		end
	end

	searchToggleBtn.MouseButton1Click:Connect(function()
		setSearchOpen(not searchOpen)
	end)

	local bodyArea = createInstance("Frame", {
		Name = "BodyArea",
		Position = UDim2.fromOffset(0, 50),
		Size = UDim2.new(1, 0, 1, -76),
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		Parent = mainFrame,
	})

	local footer = createInstance("Frame", {
		Name = "Footer",
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.fromScale(0, 1),
		Size = UDim2.new(1, 0, 0, 26),
		BorderSizePixel = 0,
		ZIndex = 15,
		Parent = mainFrame,
	})
	bindTheme(footer, "BackgroundColor3", "TopBar")

	local footerLine = createInstance("Frame", {
		Size = UDim2.new(1, 0, 0, 1),
		BorderSizePixel = 0,
		Parent = footer,
	})
	bindTheme(footerLine, "BackgroundColor3", "Border")

	local footerLeft = createInstance("TextLabel", {
		Position = UDim2.fromOffset(14, 0),
		Size = UDim2.new(0.5, -14, 1, 0),
		BackgroundTransparency = 1,
		Font = Enum.Font.Gotham,
		TextSize = 11,
		TextXAlignment = Enum.TextXAlignment.Left,
		Text = winSubtitle,
		Parent = footer,
	})
	bindTheme(footerLeft, "TextColor3", "Muted")

	local footerRight = createInstance("TextLabel", {
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -24, 0, 0),
		Size = UDim2.new(0.5, -24, 1, 0),
		BackgroundTransparency = 1,
		Font = Enum.Font.Gotham,
		TextSize = 11,
		TextXAlignment = Enum.TextXAlignment.Right,
		Text = "Toggle: " .. formatKeyName(toggleKey),
		Parent = footer,
	})
	bindTheme(footerRight, "TextColor3", "Muted")

	local resizeHandle = createInstance("TextButton", {
		Text = "",
		AutoButtonColor = false,
		AnchorPoint = Vector2.new(1, 1),
		Position = UDim2.fromScale(1, 1),
		Size = UDim2.fromOffset(18, 18),
		BackgroundTransparency = 1,
		ZIndex = 20,
		Parent = footer,
	})
	local resizeDot = createInstance("Frame", {
		AnchorPoint = Vector2.new(1, 1),
		Position = UDim2.new(1, -6, 1, -6),
		Size = UDim2.fromOffset(6, 6),
		Parent = resizeHandle,
	}, {
		createInstance("UICorner", { CornerRadius = UDim.new(0, 2) }),
	})
	bindTheme(resizeDot, "BackgroundColor3", "Border")

	local dragging = false
	local dragStart = nil
	local startPos = nil
	local resizing = false
	local resizeStart = nil
	local startSize = nil

	topBar.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			dragging = true
			dragStart = input.Position
			startPos = mainShell.Position
			closeActivePopup()
		end
	end)

	resizeHandle.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			resizing = true
			resizeStart = input.Position
			startSize = mainShell.AbsoluteSize
			closeActivePopup()
		end
	end)

	trackConnection(UserInputService.InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement then
			if dragging and dragStart then
				local delta = input.Position - dragStart
				mainShell.Position = UDim2.new(
					startPos.X.Scale,
					startPos.X.Offset + delta.X,
					startPos.Y.Scale,
					startPos.Y.Offset + delta.Y
				)
			elseif resizing and resizeStart then
				local delta = input.Position - resizeStart
				local newW = math.max(minSize.X, startSize.X + delta.X)
				local newH = math.max(minSize.Y, startSize.Y + delta.Y)
				mainShell.Size = UDim2.fromOffset(newW, newH)
			end
		end
	end))

	trackConnection(UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			dragging = false
			resizing = false
		end
	end))

	function Window:SetVisible(state)
		self.Visible = state and true or false
		self._visToken += 1
		local token = self._visToken
		closeActivePopup()
		if self.Visible then
			mainShell.Visible = true
			tween(mainScale, 0.28, { Scale = 1 })
			tween(mainFrame, 0.26, { GroupTransparency = 0, Position = UDim2.fromOffset(0, 0) })
			tween(strokeFrame, 0.26, { Position = UDim2.fromOffset(0, 0) })
			tween(outerStroke, 0.26, { Transparency = 0 })
		else
			tween(mainScale, 0.2, { Scale = 0.95 })
			tween(mainFrame, 0.2, { GroupTransparency = 1, Position = UDim2.fromOffset(0, 10) })
			tween(strokeFrame, 0.2, { Position = UDim2.fromOffset(0, 10) })
			tween(outerStroke, 0.2, { Transparency = 1 })
			task.delay(0.21, function()
				if self._visToken == token and not self.Visible and mainShell and mainShell.Parent then
					mainShell.Visible = false
				end
			end)
		end
	end

	function Window:SetFooterText(text)
		footerLeft.Text = tostring(text)
	end

	function Window:SetToggleKey(keyCode)
		self.ToggleKey = keyCode
		footerRight.Text = "Toggle: " .. formatKeyName(keyCode)
	end

	trackConnection(UserInputService.InputBegan:Connect(function(input, gameProcessed)
		if gameProcessed then
			return
		end
		if input.KeyCode == Window.ToggleKey then
			Window:SetVisible(not Window.Visible)
		end
	end))

	local function applySearchFilter(query)
		local q = string.lower(string.match(query or "", "^%s*(.-)%s*$") or "")
		local active = Window.ActiveTab
		if not active then
			return
		end
		for _, section in ipairs(active._sections) do
			if q == "" then
				section.Card.Visible = true
				for _, item in ipairs(section._items) do
					item.Container.Visible = true
				end
			else
				local secMatch = string.find(string.lower(section.Title), q, 1, true) ~= nil
				local anyItemVisible = false
				for _, item in ipairs(section._items) do
					local matched = secMatch or string.find(string.lower(item.SearchText), q, 1, true) ~= nil
					item.Container.Visible = matched
					if matched then
						anyItemVisible = true
					end
				end
				section.Card.Visible = anyItemVisible or secMatch
			end
		end
	end

	searchInput:GetPropertyChangedSignal("Text"):Connect(function()
		applySearchFilter(searchInput.Text)
	end)

	-- directional slide and crossfade guarded by token against rapid tab clicks
	function Window:SelectTab(targetTab)
		if self.ActiveTab == targetTab then
			return
		end
		closeActivePopup()
		self._tabToken += 1
		local token = self._tabToken
		local previous = self.ActiveTab
		local dir = 1
		if previous and previous.Index and targetTab.Index then
			dir = targetTab.Index >= previous.Index and 1 or -1
		end

		self.ActiveTab = targetTab

		for _, tab in ipairs(self.Tabs) do
			if tab == targetTab then
				tween(tab.Label, 0.2, { TextColor3 = Library.Theme.Text })
				if tab.IconImg then
					tween(tab.IconImg, 0.2, { ImageColor3 = Library.Theme.Accent })
				end
				tween(tab.Button, 0.2, { BackgroundTransparency = 0.65 })
			else
				tween(tab.Label, 0.2, { TextColor3 = Library.Theme.SubText })
				if tab.IconImg then
					tween(tab.IconImg, 0.2, { ImageColor3 = Library.Theme.SubText })
				end
				tween(tab.Button, 0.2, { BackgroundTransparency = 1 })
				if tab ~= previous then
					tab.PageWrap.Visible = false
					tab.PageWrap.GroupTransparency = 1
				end
			end
		end

		if previous then
			tween(previous.PageWrap, 0.16, {
				GroupTransparency = 1,
				Position = UDim2.fromOffset(-18 * dir, 0),
			})
			task.delay(0.17, function()
				if self.ActiveTab ~= previous and previous.PageWrap and previous.PageWrap.Parent then
					previous.PageWrap.Visible = false
				end
			end)
		end

		targetTab.PageWrap.Visible = true
		targetTab.PageWrap.GroupTransparency = 1
		targetTab.PageWrap.Position = UDim2.fromOffset(previous and (18 * dir) or 0, previous and 0 or 8)
		tween(targetTab.PageWrap, 0.24, {
			GroupTransparency = 0,
			Position = UDim2.fromOffset(0, 0),
		})

		task.defer(function()
			if self._tabToken == token then
				updateTabIndicator(targetTab.Button, previous == nil)
			end
		end)
		if searchInput.Text ~= "" then
			applySearchFilter(searchInput.Text)
		end
	end

	function Window:AddTab(tabOptions)
		if type(tabOptions) == "string" then
			tabOptions = { Title = tabOptions }
		end
		tabOptions = tabOptions or {}
		local tabTitle = tabOptions.Title or "Tab"
		local iconId = resolveIcon(tabOptions.Icon)
		local tabIndex = #self.Tabs + 1

		local Tab = {
			Title = tabTitle,
			Index = tabIndex,
			_sections = {},
		}

		local tabBtn = createInstance("TextButton", {
			Text = "",
			AutoButtonColor = false,
			Size = UDim2.new(0, 0, 0, 32),
			AutomaticSize = Enum.AutomaticSize.X,
			BackgroundTransparency = 1,
			LayoutOrder = tabIndex,
			Parent = tabStrip,
		}, {
			createInstance("UICorner", { CornerRadius = UDim.new(0, 7) }),
			createInstance("UIPadding", {
				PaddingLeft = UDim.new(0, 10),
				PaddingRight = UDim.new(0, 10),
			}),
			createInstance("UIListLayout", {
				FillDirection = Enum.FillDirection.Horizontal,
				VerticalAlignment = Enum.VerticalAlignment.Center,
				Padding = UDim.new(0, 6),
			}),
		})
		bindTheme(tabBtn, "BackgroundColor3", "SurfaceAlt")

		local iconImg = nil
		if iconId ~= "" then
			iconImg = createInstance("ImageLabel", {
				Size = UDim2.fromOffset(14, 14),
				BackgroundTransparency = 1,
				Image = iconId,
				Parent = tabBtn,
			})
			bindTheme(iconImg, "ImageColor3", "SubText")
		end

		local tabLbl = createInstance("TextLabel", {
			Size = UDim2.new(0, 0, 1, 0),
			AutomaticSize = Enum.AutomaticSize.X,
			BackgroundTransparency = 1,
			Font = Enum.Font.GothamMedium,
			TextSize = 13,
			Text = tabTitle,
			Parent = tabBtn,
		})
		bindTheme(tabLbl, "TextColor3", "SubText")

		local pageWrap = createInstance("CanvasGroup", {
			Name = "TabWrap_" .. tabTitle,
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			GroupTransparency = 1,
			Visible = false,
			Parent = bodyArea,
		})

		local page = createInstance("ScrollingFrame", {
			Name = "Tab_" .. tabTitle,
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ScrollBarThickness = 3,
			ScrollBarImageTransparency = 0.35,
			CanvasSize = UDim2.fromOffset(0, 0),
			Parent = pageWrap,
		}, {
			createInstance("UIPadding", {
				PaddingTop = UDim.new(0, 14),
				PaddingBottom = UDim.new(0, 14),
				PaddingLeft = UDim.new(0, 14),
				PaddingRight = UDim.new(0, 14),
			}),
		})
		bindTheme(page, "ScrollBarImageColor3", "Accent")

		local leftCol = createInstance("Frame", {
			Name = "LeftColumn",
			Size = UDim2.new(0.5, -7, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			Parent = page,
		})
		local leftLayout = createInstance("UIListLayout", {
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, 12),
			Parent = leftCol,
		})

		local rightCol = createInstance("Frame", {
			Name = "RightColumn",
			AnchorPoint = Vector2.new(1, 0),
			Position = UDim2.fromScale(1, 0),
			Size = UDim2.new(0.5, -7, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			Parent = page,
		})
		local rightLayout = createInstance("UIListLayout", {
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, 12),
			Parent = rightCol,
		})

		local function syncCanvas()
			local maxH = math.max(leftLayout.AbsoluteContentSize.Y, rightLayout.AbsoluteContentSize.Y)
			page.CanvasSize = UDim2.fromOffset(0, maxH + 28)
		end
		leftLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(syncCanvas)
		rightLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(syncCanvas)
		page:GetPropertyChangedSignal("CanvasPosition"):Connect(closeActivePopup)

		Tab.Button = tabBtn
		Tab.Label = tabLbl
		Tab.IconImg = iconImg
		Tab.PageWrap = pageWrap
		Tab.Page = page
		Tab.Left = leftCol
		Tab.Right = rightCol

		tabBtn.MouseEnter:Connect(function()
			if self.ActiveTab ~= Tab then
				tween(tabLbl, 0.15, { TextColor3 = Library.Theme.Text })
				tween(tabBtn, 0.15, { BackgroundTransparency = 0.85 })
			end
		end)
		tabBtn.MouseLeave:Connect(function()
			if self.ActiveTab ~= Tab then
				tween(tabLbl, 0.15, { TextColor3 = Library.Theme.SubText })
				tween(tabBtn, 0.15, { BackgroundTransparency = 1 })
			end
		end)
		tabBtn.MouseButton1Click:Connect(function()
			self:SelectTab(Tab)
		end)

		table.insert(self.Tabs, Tab)
		if #self.Tabs == 1 then
			self:SelectTab(Tab)
		end

		function Tab:AddSection(secOptions)
			if type(secOptions) == "string" then
				secOptions = { Title = secOptions }
			end
			secOptions = secOptions or {}
			local secTitle = secOptions.Title or "Section"
			local side = secOptions.Side or "Left"
			local toggleable = secOptions.Toggleable == true
			local secEnabled = secOptions.Default ~= false
			local secFlag = secOptions.Flag
			local targetCol = (string.lower(side) == "right") and self.Right or self.Left

			local Section = {
				Title = secTitle,
				Enabled = secEnabled,
				Flag = secFlag,
				_items = {},
			}

			local card = createInstance("Frame", {
				Name = "Section_" .. secTitle,
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				Parent = targetCol,
			}, {
				createInstance("UICorner", { CornerRadius = UDim.new(0, 10) }),
			})
			bindTheme(card, "BackgroundColor3", "Surface")
			local cardStroke = createInstance("UIStroke", {
				Thickness = 1,
				ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
				Parent = card,
			})
			bindTheme(cardStroke, "Color", "Border")

			local cardHeader = createInstance("Frame", {
				Size = UDim2.new(1, 0, 0, 42),
				BackgroundTransparency = 1,
				Parent = card,
			})

			local headerSep = createInstance("Frame", {
				AnchorPoint = Vector2.new(0, 1),
				Position = UDim2.new(0, 12, 1, 0),
				Size = UDim2.new(1, -24, 0, 1),
				BorderSizePixel = 0,
				Parent = cardHeader,
			})
			bindTheme(headerSep, "BackgroundColor3", "Border")

			local secIconId = resolveIcon(secOptions.Icon)
			local titleOffset = 14
			local secIconImg = nil
			if secIconId ~= "" then
				titleOffset = 38
				secIconImg = createInstance("ImageLabel", {
					AnchorPoint = Vector2.new(0, 0.5),
					Position = UDim2.new(0, 14, 0.5, 0),
					Size = UDim2.fromOffset(16, 16),
					BackgroundTransparency = 1,
					Image = secIconId,
					Parent = cardHeader,
				})
				bindTheme(secIconImg, "ImageColor3", secEnabled and "Accent" or "Muted")
			end

			local secTitleLbl = createInstance("TextLabel", {
				Position = UDim2.fromOffset(titleOffset, 0),
				Size = UDim2.new(1, -(titleOffset + (toggleable and 56 or 14)), 1, 0),
				BackgroundTransparency = 1,
				Font = Enum.Font.GothamBold,
				TextSize = 14,
				TextXAlignment = Enum.TextXAlignment.Left,
				Text = secTitle,
				Parent = cardHeader,
			})
			bindTheme(secTitleLbl, "TextColor3", secEnabled and "Text" or "Muted")

			local contentHolder = createInstance("Frame", {
				Position = UDim2.fromOffset(0, 42),
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				BackgroundTransparency = 1,
				Parent = card,
			}, {
				createInstance("UIPadding", {
					PaddingTop = UDim.new(0, 10),
					PaddingBottom = UDim.new(0, 12),
					PaddingLeft = UDim.new(0, 14),
					PaddingRight = UDim.new(0, 14),
				}),
				createInstance("UIListLayout", {
					SortOrder = Enum.SortOrder.LayoutOrder,
					Padding = UDim.new(0, 10),
				}),
			})

			local dimOverlay = createInstance("TextButton", {
				Text = "",
				AutoButtonColor = false,
				Active = true,
				Position = UDim2.fromOffset(0, 42),
				Size = UDim2.new(1, 0, 1, -42),
				BackgroundTransparency = secEnabled and 1 or 0.48,
				Visible = not secEnabled,
				ZIndex = 30,
				Parent = card,
			}, {
				createInstance("UICorner", { CornerRadius = UDim.new(0, 10) }),
			})
			bindTheme(dimOverlay, "BackgroundColor3", "Background")

			if toggleable then
				local pill = createInstance("TextButton", {
					Text = "",
					AutoButtonColor = false,
					AnchorPoint = Vector2.new(1, 0.5),
					Position = UDim2.new(1, -14, 0.5, 0),
					Size = UDim2.fromOffset(38, 20),
					Parent = cardHeader,
				}, {
					createInstance("UICorner", { CornerRadius = UDim.new(1, 0) }),
				})
				bindTheme(pill, "BackgroundColor3", secEnabled and "Accent" or "Control")

				local knob = createInstance("Frame", {
					AnchorPoint = Vector2.new(0, 0.5),
					Position = secEnabled and UDim2.new(1, -18, 0.5, 0) or UDim2.new(0, 2, 0.5, 0),
					Size = UDim2.fromOffset(16, 16),
					BackgroundColor3 = Color3.new(1, 1, 1),
					Parent = pill,
				}, {
					createInstance("UICorner", { CornerRadius = UDim.new(1, 0) }),
				})

				function Section:SetValue(state, silent)
					self.Enabled = state and true or false
					if secFlag then
						Library.Flags[secFlag] = self.Enabled
						notifyFeatureBindings(secFlag, self.Enabled)
					end
					tween(pill, 0.2, {
						BackgroundColor3 = self.Enabled and Library.Theme.Accent or Library.Theme.Control,
					})
					tween(knob, 0.2, {
						Position = self.Enabled and UDim2.new(1, -18, 0.5, 0) or UDim2.new(0, 2, 0.5, 0),
					})
					tween(secTitleLbl, 0.2, {
						TextColor3 = self.Enabled and Library.Theme.Text or Library.Theme.Muted,
					})
					if secIconImg then
						tween(secIconImg, 0.2, {
							ImageColor3 = self.Enabled and Library.Theme.Accent or Library.Theme.Muted,
						})
					end
					if self.Enabled then
						tween(dimOverlay, 0.2, { BackgroundTransparency = 1 })
						task.delay(0.2, function()
							if self.Enabled then
								dimOverlay.Visible = false
							end
						end)
					else
						dimOverlay.Visible = true
						tween(dimOverlay, 0.2, { BackgroundTransparency = 0.48 })
					end
					if not silent and type(secOptions.Callback) == "function" then
						task.spawn(secOptions.Callback, self.Enabled)
					end
				end

				function Section:GetValue()
					return self.Enabled
				end

				function Section:BindFeature(def)
					assert(secFlag, "Section requires a Flag to use BindFeature")
					return Library:BindFeature(secFlag, def)
				end

				pill.MouseButton1Click:Connect(function()
					Section:SetValue(not Section.Enabled)
				end)

				if secFlag then
					Library.Flags[secFlag] = secEnabled
					Library.Options[secFlag] = Section
				end
			end

			Section.Card = card
			Section.Content = contentHolder
			table.insert(self._sections, Section)

			local function registerItem(container, searchText)
				table.insert(Section._items, {
					Container = container,
					SearchText = searchText or "",
				})
			end

			function Section:AddToggle(opts)
				opts = opts or {}
				local title = opts.Title or "Toggle"
				local style = opts.Style or "Checkbox"
				local value = opts.Default == true
				local flag = opts.Flag

				local row = createInstance("Frame", {
					Size = UDim2.new(1, 0, 0, 24),
					BackgroundTransparency = 1,
					Parent = contentHolder,
				})
				registerItem(row, title)

				local lbl = createInstance("TextButton", {
					Size = UDim2.new(1, -54, 1, 0),
					BackgroundTransparency = 1,
					Font = Enum.Font.GothamMedium,
					TextSize = 13,
					TextXAlignment = Enum.TextXAlignment.Left,
					Text = title,
					AutoButtonColor = false,
					Parent = row,
				})
				bindTheme(lbl, "TextColor3", "Text")

				local rightTray = createInstance("Frame", {
					AnchorPoint = Vector2.new(1, 0.5),
					Position = UDim2.new(1, 0, 0.5, 0),
					Size = UDim2.new(0, 0, 1, 0),
					AutomaticSize = Enum.AutomaticSize.X,
					BackgroundTransparency = 1,
					Parent = row,
				}, {
					createInstance("UIListLayout", {
						FillDirection = Enum.FillDirection.Horizontal,
						HorizontalAlignment = Enum.HorizontalAlignment.Right,
						VerticalAlignment = Enum.VerticalAlignment.Center,
						SortOrder = Enum.SortOrder.LayoutOrder,
						Padding = UDim.new(0, 6),
					}),
				})

				local Control = { Value = value, Flag = flag }
				local updateVisual

				if style == "Switch" then
					local switchBg = createInstance("TextButton", {
						Text = "",
						AutoButtonColor = false,
						Size = UDim2.fromOffset(36, 19),
						LayoutOrder = 10,
						Parent = rightTray,
					}, {
						createInstance("UICorner", { CornerRadius = UDim.new(1, 0) }),
					})
					bindTheme(switchBg, "BackgroundColor3", value and "Accent" or "Control")

					local knob = createInstance("Frame", {
						AnchorPoint = Vector2.new(0, 0.5),
						Position = value and UDim2.new(1, -17, 0.5, 0) or UDim2.new(0, 2, 0.5, 0),
						Size = UDim2.fromOffset(15, 15),
						BackgroundColor3 = Color3.new(1, 1, 1),
						Parent = switchBg,
					}, {
						createInstance("UICorner", { CornerRadius = UDim.new(1, 0) }),
					})

					updateVisual = function(state)
						tween(switchBg, 0.18, {
							BackgroundColor3 = state and Library.Theme.Accent or Library.Theme.Control,
						})
						tween(knob, 0.18, {
							Position = state and UDim2.new(1, -17, 0.5, 0) or UDim2.new(0, 2, 0.5, 0),
						})
					end
					switchBg.MouseButton1Click:Connect(function()
						Control:SetValue(not Control.Value)
					end)
				else
					local box = createInstance("TextButton", {
						Text = "",
						AutoButtonColor = false,
						Size = UDim2.fromOffset(18, 18),
						LayoutOrder = 10,
						Parent = rightTray,
					}, {
						createInstance("UICorner", { CornerRadius = UDim.new(0, 5) }),
					})
					bindTheme(box, "BackgroundColor3", value and "Accent" or "Control")

					local boxStroke = createInstance("UIStroke", {
						Thickness = 1,
						ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
						Parent = box,
					})
					bindTheme(boxStroke, "Color", value and "Accent" or "Border")

					local checkImg = createInstance("ImageLabel", {
						AnchorPoint = Vector2.new(0.5, 0.5),
						Position = UDim2.fromScale(0.5, 0.5),
						Size = value and UDim2.fromOffset(12, 12) or UDim2.fromOffset(0, 0),
						BackgroundTransparency = 1,
						Image = resolveIcon("check"),
						ImageColor3 = Color3.new(1, 1, 1),
						Parent = box,
					})

					updateVisual = function(state)
						tween(box, 0.18, {
							BackgroundColor3 = state and Library.Theme.Accent or Library.Theme.Control,
						})
						tween(boxStroke, 0.18, {
							Color = state and Library.Theme.Accent or Library.Theme.Border,
						})
						tween(checkImg, 0.18, {
							Size = state and UDim2.fromOffset(12, 12) or UDim2.fromOffset(0, 0),
						}, Enum.EasingStyle.Back)
					end
					box.MouseButton1Click:Connect(function()
						Control:SetValue(not Control.Value)
					end)
				end

				function Control:SetValue(state, silent)
					self.Value = state and true or false
					if flag then
						Library.Flags[flag] = self.Value
						notifyFeatureBindings(flag, self.Value)
					end
					updateVisual(self.Value)
					if not silent and type(opts.Callback) == "function" then
						task.spawn(opts.Callback, self.Value)
					end
				end

				function Control:GetValue()
					return self.Value
				end

				function Control:BindFeature(def)
					assert(flag, "Toggle requires a Flag to use BindFeature")
					return Library:BindFeature(flag, def)
				end

				lbl.MouseButton1Click:Connect(function()
					Control:SetValue(not Control.Value)
				end)

				if flag then
					Library.Flags[flag] = value
					Library.Options[flag] = Control
				end

				function Control:AddColorPicker(cpOpts)
					cpOpts = cpOpts or {}
					local cpVal = cpOpts.Default or Library.Theme.Accent
					local cpFlag = cpOpts.Flag
					local CP = { Value = cpVal, Flag = cpFlag }

					local swatch = createInstance("TextButton", {
						Text = "",
						AutoButtonColor = false,
						Size = UDim2.fromOffset(18, 18),
						BackgroundColor3 = cpVal,
						LayoutOrder = 5,
						Parent = rightTray,
					}, {
						createInstance("UICorner", { CornerRadius = UDim.new(0, 5) }),
					})
					local swStroke = createInstance("UIStroke", {
						Thickness = 1,
						ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
						Parent = swatch,
					})
					bindTheme(swStroke, "Color", "Border")

					function CP:SetValue(color, silent)
						if typeof(color) ~= "Color3" then
							return
						end
						self.Value = color
						swatch.BackgroundColor3 = color
						if cpFlag then
							Library.Flags[cpFlag] = color
							notifyFeatureBindings(cpFlag, color)
						end
						if not silent and type(cpOpts.Callback) == "function" then
							task.spawn(cpOpts.Callback, color)
						end
					end

					function CP:GetValue()
						return self.Value
					end

					function CP:BindFeature(def)
						assert(cpFlag, "ColorPicker requires a Flag to use BindFeature")
						return Library:BindFeature(cpFlag, def)
					end

					swatch.MouseButton1Click:Connect(function()
						openColorPickerPopup(swatch, CP.Value, function(newCol)
							CP:SetValue(newCol)
						end)
					end)

					if cpFlag then
						Library.Flags[cpFlag] = cpVal
						Library.Options[cpFlag] = CP
					end
					return CP
				end

				function Control:AddKeybind(kbOpts)
					kbOpts = kbOpts or {}
					local kbFlag = kbOpts.Flag
					local currentKey = kbOpts.Default
					local mode = kbOpts.Mode or "Toggle"
					local listening = false

					local KB = {
						Title = kbOpts.Title or title,
						Key = currentKey,
						KeyName = formatKeyName(currentKey),
						Mode = mode,
						Active = (mode == "Always"),
					}
					table.insert(Library._keybinds, KB)

					local pillBtn = createInstance("TextButton", {
						Size = UDim2.new(0, 0, 0, 20),
						AutomaticSize = Enum.AutomaticSize.X,
						Font = Enum.Font.GothamMedium,
						TextSize = 11,
						Text = KB.KeyName,
						AutoButtonColor = false,
						LayoutOrder = 3,
						Parent = rightTray,
					}, {
						createInstance("UICorner", { CornerRadius = UDim.new(0, 5) }),
						createInstance("UIPadding", { PaddingLeft = UDim.new(0, 7), PaddingRight = UDim.new(0, 7) }),
					})
					bindTheme(pillBtn, "BackgroundColor3", "Control")
					bindTheme(pillBtn, "TextColor3", "SubText")
					local kbStroke = createInstance("UIStroke", {
						Thickness = 1,
						ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
						Parent = pillBtn,
					})
					bindTheme(kbStroke, "Color", "Border")

					function KB:SetValue(newKey, silent)
						self.Key = newKey
						self.KeyName = formatKeyName(newKey)
						pillBtn.Text = self.KeyName
						if kbFlag then
							Library.Flags[kbFlag] = newKey
							notifyFeatureBindings(kbFlag, newKey)
						end
						refreshKeybindList()
						if not silent and type(kbOpts.ChangedCallback) == "function" then
							task.spawn(kbOpts.ChangedCallback, newKey)
						end
					end

					function KB:GetValue()
						return self.Key
					end

					function KB:GetState()
						return self.Active
					end

					pillBtn.MouseButton1Click:Connect(function()
						listening = true
						pillBtn.Text = "..."
						tween(kbStroke, 0.15, { Color = Library.Theme.Accent })
					end)

					pillBtn.MouseButton2Click:Connect(function()
						if KB.Mode == "Toggle" then
							KB.Mode = "Hold"
						elseif KB.Mode == "Hold" then
							KB.Mode = "Always"
							KB.Active = true
						else
							KB.Mode = "Toggle"
							KB.Active = false
						end
						refreshKeybindList()
						Library:Notify({
							Title = KB.Title,
							Description = "Keybind mode set to " .. KB.Mode,
							Duration = 2,
						})
					end)

					trackConnection(UserInputService.InputBegan:Connect(function(input, gp)
						if listening then
							if input.KeyCode == Enum.KeyCode.Escape or input.KeyCode == Enum.KeyCode.Backspace then
								listening = false
								KB:SetValue(nil)
								tween(kbStroke, 0.15, { Color = Library.Theme.Border })
								return
							end
							local picked = nil
							if input.UserInputType == Enum.UserInputType.Keyboard then
								picked = input.KeyCode
							elseif input.UserInputType == Enum.UserInputType.MouseButton1
								or input.UserInputType == Enum.UserInputType.MouseButton2
								or input.UserInputType == Enum.UserInputType.MouseButton3 then
								picked = input.UserInputType
							end
							if picked then
								listening = false
								KB:SetValue(picked)
								tween(kbStroke, 0.15, { Color = Library.Theme.Border })
							end
							return
						end
						if gp or not KB.Key then
							return
						end
						if input.KeyCode ~= KB.Key and input.UserInputType ~= KB.Key then
							return
						end
						if KB.Mode == "Toggle" then
							KB.Active = not KB.Active
							refreshKeybindList()
							if kbOpts.SyncToggle ~= false then
								Control:SetValue(KB.Active)
							end
							if type(kbOpts.Callback) == "function" then
								task.spawn(kbOpts.Callback, KB.Active)
							end
						elseif KB.Mode == "Hold" then
							KB.Active = true
							refreshKeybindList()
							if kbOpts.SyncToggle ~= false then
								Control:SetValue(true)
							end
							if type(kbOpts.Callback) == "function" then
								task.spawn(kbOpts.Callback, true)
							end
						end
					end))

					trackConnection(UserInputService.InputEnded:Connect(function(input)
						if KB.Mode == "Hold" and KB.Key and (input.KeyCode == KB.Key or input.UserInputType == KB.Key) then
							KB.Active = false
							refreshKeybindList()
							if kbOpts.SyncToggle ~= false then
								Control:SetValue(false)
							end
							if type(kbOpts.Callback) == "function" then
								task.spawn(kbOpts.Callback, false)
							end
						end
					end))

					if kbFlag then
						Library.Flags[kbFlag] = currentKey
						Library.Options[kbFlag] = KB
					end
					return KB
				end

				return Control
			end

			function Section:AddSlider(opts)
				opts = opts or {}
				local title = opts.Title or "Slider"
				local minVal = opts.Min or 0
				local maxVal = opts.Max or 100
				local step = opts.Step or 1
				local suffix = opts.Suffix or ""
				local flag = opts.Flag
				local value = math.clamp(opts.Default or minVal, minVal, maxVal)

				local decimals = 0
				local dotPos = string.find(tostring(step), ".", 1, true)
				if dotPos then
					decimals = #tostring(step) - dotPos
				end

				local function formatVal(v)
					if decimals > 0 then
						return string.format("%." .. decimals .. "f", v) .. suffix
					end
					return tostring(math.floor(v + 0.5)) .. suffix
				end

				local holder = createInstance("Frame", {
					Size = UDim2.new(1, 0, 0, 38),
					BackgroundTransparency = 1,
					Parent = contentHolder,
				})
				registerItem(holder, title)

				local topRow = createInstance("Frame", {
					Size = UDim2.new(1, 0, 0, 18),
					BackgroundTransparency = 1,
					Parent = holder,
				})

				local lbl = createInstance("TextLabel", {
					Size = UDim2.new(0.7, 0, 1, 0),
					BackgroundTransparency = 1,
					Font = Enum.Font.GothamMedium,
					TextSize = 13,
					TextXAlignment = Enum.TextXAlignment.Left,
					Text = title,
					Parent = topRow,
				})
				bindTheme(lbl, "TextColor3", "Text")

				local valLbl = createInstance("TextLabel", {
					Size = UDim2.new(0.3, 0, 1, 0),
					Position = UDim2.new(0.7, 0, 0, 0),
					BackgroundTransparency = 1,
					Font = Enum.Font.GothamMedium,
					TextSize = 12,
					TextXAlignment = Enum.TextXAlignment.Right,
					Text = formatVal(value),
					Parent = topRow,
				})
				bindTheme(valLbl, "TextColor3", "SubText")

				local trackBtn = createInstance("TextButton", {
					Text = "",
					AutoButtonColor = false,
					Position = UDim2.fromOffset(0, 22),
					Size = UDim2.new(1, 0, 0, 14),
					BackgroundTransparency = 1,
					Parent = holder,
				}, {
					createInstance("UIPadding", { PaddingLeft = UDim.new(0, 5), PaddingRight = UDim.new(0, 5) }),
				})

				local trackBg = createInstance("Frame", {
					AnchorPoint = Vector2.new(0, 0.5),
					Position = UDim2.fromScale(0, 0.5),
					Size = UDim2.new(1, 0, 0, 5),
					Parent = trackBtn,
				}, {
					createInstance("UICorner", { CornerRadius = UDim.new(1, 0) }),
				})
				bindTheme(trackBg, "BackgroundColor3", "Control")

				local initAlpha = (maxVal > minVal) and ((value - minVal) / (maxVal - minVal)) or 0
				local fill = createInstance("Frame", {
					Size = UDim2.fromScale(initAlpha, 1),
					Parent = trackBg,
				}, {
					createInstance("UICorner", { CornerRadius = UDim.new(1, 0) }),
				})
				bindTheme(fill, "BackgroundColor3", "Accent")

				local thumb = createInstance("Frame", {
					AnchorPoint = Vector2.new(0.5, 0.5),
					Position = UDim2.fromScale(1, 0.5),
					Size = UDim2.fromOffset(10, 10),
					BackgroundColor3 = Color3.new(1, 1, 1),
					Parent = fill,
				}, {
					createInstance("UICorner", { CornerRadius = UDim.new(1, 0) }),
				})
				local thumbStroke = createInstance("UIStroke", { Thickness = 1.5, Parent = thumb })
				bindTheme(thumbStroke, "Color", "Accent")

				local Control = { Value = value, Flag = flag }

				function Control:SetValue(newVal, silent)
					local snapped = math.floor(((newVal - minVal) / step) + 0.5) * step + minVal
					snapped = math.clamp(snapped, minVal, maxVal)
					if decimals > 0 then
						local mult = 10 ^ decimals
						snapped = math.floor(snapped * mult + 0.5) / mult
					else
						snapped = math.floor(snapped + 0.5)
					end
					self.Value = snapped
					if flag then
						Library.Flags[flag] = snapped
						notifyFeatureBindings(flag, snapped)
					end
					local alpha = (maxVal > minVal) and ((snapped - minVal) / (maxVal - minVal)) or 0
					tween(fill, 0.08, { Size = UDim2.fromScale(alpha, 1) }, Enum.EasingStyle.Quad)
					valLbl.Text = formatVal(snapped)
					if not silent and type(opts.Callback) == "function" then
						task.spawn(opts.Callback, snapped)
					end
				end

				function Control:GetValue()
					return self.Value
				end

				function Control:BindFeature(def)
					assert(flag, "Slider requires a Flag to use BindFeature")
					return Library:BindFeature(flag, def)
				end

				local sliding = false
				local function sampleMouse(mouseX)
					local rel = math.clamp((mouseX - trackBg.AbsolutePosition.X) / math.max(1, trackBg.AbsoluteSize.X), 0, 1)
					Control:SetValue(minVal + (maxVal - minVal) * rel)
				end

				trackBtn.InputBegan:Connect(function(input)
					if input.UserInputType == Enum.UserInputType.MouseButton1 then
						sliding = true
						tween(thumb, 0.12, { Size = UDim2.fromOffset(13, 13) })
						sampleMouse(input.Position.X)
					end
				end)
				trackConnection(UserInputService.InputChanged:Connect(function(input)
					if sliding and input.UserInputType == Enum.UserInputType.MouseMovement then
						sampleMouse(input.Position.X)
					end
				end))
				trackConnection(UserInputService.InputEnded:Connect(function(input)
					if sliding and input.UserInputType == Enum.UserInputType.MouseButton1 then
						sliding = false
						tween(thumb, 0.14, { Size = UDim2.fromOffset(10, 10) })
					end
				end))

				if flag then
					Library.Flags[flag] = value
					Library.Options[flag] = Control
				end
				return Control
			end

			function Section:AddDropdown(opts)
				opts = opts or {}
				local title = opts.Title or "Dropdown"
				local values = opts.Values or {}
				local multi = opts.Multi == true
				local flag = opts.Flag

				local selected
				if multi then
					selected = {}
					if type(opts.Default) == "table" then
						for k, v in pairs(opts.Default) do
							if type(k) == "number" then
								selected[v] = true
							elseif v == true then
								selected[k] = true
							end
						end
					end
				else
					selected = opts.Default or values[1]
				end

				local row = createInstance("Frame", {
					Size = UDim2.new(1, 0, 0, 30),
					BackgroundTransparency = 1,
					Parent = contentHolder,
				})
				registerItem(row, title)

				local lbl = createInstance("TextLabel", {
					Size = UDim2.new(0.46, 0, 1, 0),
					BackgroundTransparency = 1,
					Font = Enum.Font.GothamMedium,
					TextSize = 13,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextTruncate = Enum.TextTruncate.AtEnd,
					Text = title,
					Parent = row,
				})
				bindTheme(lbl, "TextColor3", "Text")

				local trigger = createInstance("TextButton", {
					Text = "",
					AutoButtonColor = false,
					AnchorPoint = Vector2.new(1, 0.5),
					Position = UDim2.new(1, 0, 0.5, 0),
					Size = UDim2.new(0.54, 0, 0, 28),
					Parent = row,
				}, {
					createInstance("UICorner", { CornerRadius = UDim.new(0, 7) }),
				})
				bindTheme(trigger, "BackgroundColor3", "Control")
				local trigStroke = createInstance("UIStroke", {
					Thickness = 1,
					ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
					Parent = trigger,
				})
				bindTheme(trigStroke, "Color", "Border")

				local displayLbl = createInstance("TextLabel", {
					Position = UDim2.fromOffset(10, 0),
					Size = UDim2.new(1, -30, 1, 0),
					BackgroundTransparency = 1,
					Font = Enum.Font.GothamMedium,
					TextSize = 12,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextTruncate = Enum.TextTruncate.AtEnd,
					Parent = trigger,
				})
				bindTheme(displayLbl, "TextColor3", "Text")

				local arrow = createInstance("ImageLabel", {
					AnchorPoint = Vector2.new(1, 0.5),
					Position = UDim2.new(1, -8, 0.5, 0),
					Size = UDim2.fromOffset(13, 13),
					BackgroundTransparency = 1,
					Image = resolveIcon("chevron_down"),
					Parent = trigger,
				})
				bindTheme(arrow, "ImageColor3", "SubText")

				local Control = { Value = selected, Values = values, Flag = flag }

				local function getSummaryText()
					if multi then
						local picked = {}
						for _, item in ipairs(Control.Values) do
							if Control.Value[item] then
								table.insert(picked, tostring(item))
							end
						end
						if #picked == 0 then
							return "None"
						end
						return table.concat(picked, ", ")
					end
					return Control.Value ~= nil and tostring(Control.Value) or "Select..."
				end

				displayLbl.Text = getSummaryText()

				function Control:SetValue(newVal, silent)
					if multi then
						local clean = {}
						if type(newVal) == "table" then
							for k, v in pairs(newVal) do
								if type(k) == "number" then
									clean[v] = true
								elseif v == true then
									clean[k] = true
								end
							end
						end
						self.Value = clean
					else
						self.Value = newVal
					end
					displayLbl.Text = getSummaryText()
					if flag then
						Library.Flags[flag] = self.Value
						notifyFeatureBindings(flag, self.Value)
					end
					if not silent and type(opts.Callback) == "function" then
						task.spawn(opts.Callback, self.Value)
					end
				end

				function Control:GetValue()
					return self.Value
				end

				function Control:SetValues(newList)
					self.Values = newList or {}
					displayLbl.Text = getSummaryText()
				end

				function Control:BindFeature(def)
					assert(flag, "Dropdown requires a Flag to use BindFeature")
					return Library:BindFeature(flag, def)
				end

				trigger.MouseButton1Click:Connect(function()
					if Library._activePopup and Library._activePopup.Anchor == trigger then
						closeActivePopup()
						return
					end
					closeActivePopup()

					local overlayPos = OverlayLayer.AbsolutePosition
					local trigPos = trigger.AbsolutePosition
					local trigSize = trigger.AbsoluteSize
					local maxH = math.min(#Control.Values * 30 + 12, 180)
					local px = trigPos.X - overlayPos.X
					local py = trigPos.Y - overlayPos.Y + trigSize.Y + 5
					if py + maxH > OverlayLayer.AbsoluteSize.Y - 8 then
						py = math.max(8, trigPos.Y - overlayPos.Y - maxH - 5)
					end

					local menu = createInstance("CanvasGroup", {
						Position = UDim2.fromOffset(px, py),
						Size = UDim2.fromOffset(trigSize.X, 0),
						GroupTransparency = 1,
						ZIndex = 220,
						Parent = OverlayLayer,
					}, {
						createInstance("UICorner", { CornerRadius = UDim.new(0, 8) }),
					})
					bindTheme(menu, "BackgroundColor3", "Surface")
					local menuStroke = createInstance("UIStroke", {
						Thickness = 1,
						ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
						Parent = menu,
					})
					bindTheme(menuStroke, "Color", "Border")

					local scroll = createInstance("ScrollingFrame", {
						Size = UDim2.fromScale(1, 1),
						BackgroundTransparency = 1,
						BorderSizePixel = 0,
						ScrollBarThickness = 2,
						CanvasSize = UDim2.fromOffset(0, #Control.Values * 30 + 8),
						ZIndex = 221,
						Parent = menu,
					}, {
						createInstance("UIPadding", {
							PaddingTop = UDim.new(0, 4),
							PaddingBottom = UDim.new(0, 4),
							PaddingLeft = UDim.new(0, 4),
							PaddingRight = UDim.new(0, 4),
						}),
						createInstance("UIListLayout", {
							SortOrder = Enum.SortOrder.LayoutOrder,
							Padding = UDim.new(0, 2),
						}),
					})
					bindTheme(scroll, "ScrollBarImageColor3", "Accent")

					for _, optVal in ipairs(Control.Values) do
						local isSelected = multi and (Control.Value[optVal] == true) or (Control.Value == optVal)
						local itemBtn = createInstance("TextButton", {
							Size = UDim2.new(1, 0, 0, 28),
							BackgroundTransparency = isSelected and 0.35 or 1,
							Font = Enum.Font.GothamMedium,
							TextSize = 12,
							TextXAlignment = Enum.TextXAlignment.Left,
							Text = tostring(optVal),
							AutoButtonColor = false,
							ZIndex = 222,
							Parent = scroll,
						}, {
							createInstance("UICorner", { CornerRadius = UDim.new(0, 6) }),
							createInstance("UIPadding", { PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10) }),
						})
						bindTheme(itemBtn, "BackgroundColor3", "SurfaceAlt")
						itemBtn.TextColor3 = isSelected and Library.Theme.AccentHover or Library.Theme.Text

						itemBtn.MouseEnter:Connect(function()
							tween(itemBtn, 0.12, { BackgroundTransparency = 0.2 })
						end)
						itemBtn.MouseLeave:Connect(function()
							local sel = multi and (Control.Value[optVal] == true) or (Control.Value == optVal)
							tween(itemBtn, 0.12, { BackgroundTransparency = sel and 0.35 or 1 })
						end)

						itemBtn.MouseButton1Click:Connect(function()
							if multi then
								local nextMap = {}
								for k, v in pairs(Control.Value) do
									nextMap[k] = v
								end
								nextMap[optVal] = not nextMap[optVal]
								Control:SetValue(nextMap)
								local nowSel = nextMap[optVal] == true
								tween(itemBtn, 0.12, {
									TextColor3 = nowSel and Library.Theme.AccentHover or Library.Theme.Text,
									BackgroundTransparency = nowSel and 0.35 or 1,
								})
							else
								Control:SetValue(optVal)
								closeActivePopup()
							end
						end)
					end

					tween(trigStroke, 0.16, { Color = Library.Theme.Accent })
					tween(arrow, 0.2, { Rotation = 180 })
					tween(menu, 0.22, { Size = UDim2.fromOffset(trigSize.X, maxH), GroupTransparency = 0 })

					Library._activePopup = {
						Frame = menu,
						Anchor = trigger,
						Close = function()
							tween(trigStroke, 0.16, { Color = Library.Theme.Border })
							tween(arrow, 0.2, { Rotation = 0 })
							if menu and menu.Parent then
								tween(menu, 0.15, { Size = UDim2.fromOffset(trigSize.X, 0), GroupTransparency = 1 })
								task.delay(0.16, function()
									if menu and menu.Parent then
										menu:Destroy()
									end
								end)
							end
						end,
					}
				end)

				if flag then
					Library.Flags[flag] = selected
					Library.Options[flag] = Control
				end
				return Control
			end

			function Section:AddButton(opts)
				if type(opts) == "string" then
					opts = { Title = opts }
				end
				opts = opts or {}
				local variant = opts.Variant or "Primary"
				local bgKey = (variant == "Primary" and "Accent") or (variant == "Danger" and "Danger") or "Control"

				local btn = createInstance("TextButton", {
					Size = UDim2.new(1, 0, 0, 32),
					Font = Enum.Font.GothamBold,
					TextSize = 13,
					Text = opts.Title or "Button",
					AutoButtonColor = false,
					Parent = contentHolder,
				}, {
					createInstance("UICorner", { CornerRadius = UDim.new(0, 7) }),
				})
				bindTheme(btn, "BackgroundColor3", bgKey)
				bindTheme(btn, "TextColor3", "Text")
				registerItem(btn, opts.Title or "Button")

				if variant == "Secondary" then
					local st = createInstance("UIStroke", {
						Thickness = 1,
						ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
						Parent = btn,
					})
					bindTheme(st, "Color", "Border")
				end

				btn.MouseEnter:Connect(function()
					local hoverKey = (variant == "Primary" and "AccentHover") or (variant == "Danger" and "Danger") or "ControlHover"
					tween(btn, 0.15, { BackgroundColor3 = Library.Theme[hoverKey] })
				end)
				btn.MouseLeave:Connect(function()
					tween(btn, 0.15, { BackgroundColor3 = Library.Theme[bgKey] })
				end)
				btn.MouseButton1Click:Connect(function()
					if type(opts.Callback) == "function" then
						task.spawn(opts.Callback)
					end
				end)
				return {
					SetTitle = function(_, txt)
						btn.Text = tostring(txt)
					end,
				}
			end

			function Section:AddButtonRow(buttons)
				buttons = buttons or {}
				local count = math.max(1, #buttons)
				local row = createInstance("Frame", {
					Size = UDim2.new(1, 0, 0, 32),
					BackgroundTransparency = 1,
					Parent = contentHolder,
				}, {
					createInstance("UIListLayout", {
						FillDirection = Enum.FillDirection.Horizontal,
						Padding = UDim.new(0, 8),
					}),
				})

				local searchNames = {}
				for _, bOpts in ipairs(buttons) do
					table.insert(searchNames, bOpts.Title or "")
					local variant = bOpts.Variant or "Secondary"
					local bgKey = (variant == "Primary" and "Accent") or (variant == "Danger" and "Danger") or "Control"
					local btn = createInstance("TextButton", {
						Size = UDim2.new(1 / count, -(8 * (count - 1)) / count, 1, 0),
						Font = Enum.Font.GothamBold,
						TextSize = 13,
						Text = bOpts.Title or "Action",
						AutoButtonColor = false,
						Parent = row,
					}, {
						createInstance("UICorner", { CornerRadius = UDim.new(0, 7) }),
					})
					bindTheme(btn, "BackgroundColor3", bgKey)
					bindTheme(btn, "TextColor3", "Text")

					if variant == "Secondary" then
						local st = createInstance("UIStroke", {
							Thickness = 1,
							ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
							Parent = btn,
						})
						bindTheme(st, "Color", "Border")
					end

					btn.MouseEnter:Connect(function()
						local hoverKey = (variant == "Primary" and "AccentHover") or (variant == "Danger" and "Danger") or "ControlHover"
						tween(btn, 0.15, { BackgroundColor3 = Library.Theme[hoverKey] })
					end)
					btn.MouseLeave:Connect(function()
						tween(btn, 0.15, { BackgroundColor3 = Library.Theme[bgKey] })
					end)
					btn.MouseButton1Click:Connect(function()
						if type(bOpts.Callback) == "function" then
							task.spawn(bOpts.Callback)
						end
					end)
				end
				registerItem(row, table.concat(searchNames, " "))
				return row
			end

			function Section:AddInput(opts)
				opts = opts or {}
				local title = opts.Title or "Input"
				local flag = opts.Flag
				local value = tostring(opts.Default or "")

				local holder = createInstance("Frame", {
					Size = UDim2.new(1, 0, 0, 52),
					BackgroundTransparency = 1,
					Parent = contentHolder,
				})
				registerItem(holder, title)

				local lbl = createInstance("TextLabel", {
					Size = UDim2.new(1, 0, 0, 18),
					BackgroundTransparency = 1,
					Font = Enum.Font.GothamMedium,
					TextSize = 13,
					TextXAlignment = Enum.TextXAlignment.Left,
					Text = title,
					Parent = holder,
				})
				bindTheme(lbl, "TextColor3", "Text")

				local box = createInstance("TextBox", {
					Position = UDim2.fromOffset(0, 22),
					Size = UDim2.new(1, 0, 0, 30),
					Font = Enum.Font.Gotham,
					TextSize = 12,
					TextXAlignment = Enum.TextXAlignment.Left,
					PlaceholderText = opts.Placeholder or "Enter text...",
					Text = value,
					ClearTextOnFocus = false,
					Parent = holder,
				}, {
					createInstance("UICorner", { CornerRadius = UDim.new(0, 7) }),
					createInstance("UIPadding", { PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10) }),
				})
				bindTheme(box, "BackgroundColor3", "Control")
				bindTheme(box, "TextColor3", "Text")
				bindTheme(box, "PlaceholderColor3", "Muted")
				local stroke = createInstance("UIStroke", {
					Thickness = 1,
					ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
					Parent = box,
				})
				bindTheme(stroke, "Color", "Border")

				local Control = { Value = value, Flag = flag }

				function Control:SetValue(txt, silent)
					local str = tostring(txt or "")
					if opts.Numeric then
						str = string.gsub(str, "[^%d%.%-]", "")
					end
					self.Value = str
					box.Text = str
					if flag then
						Library.Flags[flag] = str
						notifyFeatureBindings(flag, str)
					end
					if not silent and type(opts.Callback) == "function" then
						task.spawn(opts.Callback, str)
					end
				end

				function Control:GetValue()
					return self.Value
				end

				box.Focused:Connect(function()
					tween(stroke, 0.16, { Color = Library.Theme.Accent })
				end)
				box.FocusLost:Connect(function()
					tween(stroke, 0.16, { Color = Library.Theme.Border })
					Control:SetValue(box.Text)
				end)

				if flag then
					Library.Flags[flag] = value
					Library.Options[flag] = Control
				end
				return Control
			end

			function Section:AddColorPicker(opts)
				opts = opts or {}
				local title = opts.Title or "Color"
				local flag = opts.Flag
				local value = opts.Default or Library.Theme.Accent

				local row = createInstance("Frame", {
					Size = UDim2.new(1, 0, 0, 24),
					BackgroundTransparency = 1,
					Parent = contentHolder,
				})
				registerItem(row, title)

				local lbl = createInstance("TextLabel", {
					Size = UDim2.new(1, -34, 1, 0),
					BackgroundTransparency = 1,
					Font = Enum.Font.GothamMedium,
					TextSize = 13,
					TextXAlignment = Enum.TextXAlignment.Left,
					Text = title,
					Parent = row,
				})
				bindTheme(lbl, "TextColor3", "Text")

				local swatch = createInstance("TextButton", {
					Text = "",
					AutoButtonColor = false,
					AnchorPoint = Vector2.new(1, 0.5),
					Position = UDim2.new(1, 0, 0.5, 0),
					Size = UDim2.fromOffset(26, 18),
					BackgroundColor3 = value,
					Parent = row,
				}, {
					createInstance("UICorner", { CornerRadius = UDim.new(0, 5) }),
				})
				local st = createInstance("UIStroke", {
					Thickness = 1,
					ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
					Parent = swatch,
				})
				bindTheme(st, "Color", "Border")

				local Control = { Value = value, Flag = flag }

				function Control:SetValue(col, silent)
					if typeof(col) ~= "Color3" then
						return
					end
					self.Value = col
					swatch.BackgroundColor3 = col
					if flag then
						Library.Flags[flag] = col
						notifyFeatureBindings(flag, col)
					end
					if not silent and type(opts.Callback) == "function" then
						task.spawn(opts.Callback, col)
					end
				end

				function Control:GetValue()
					return self.Value
				end

				function Control:BindFeature(def)
					assert(flag, "ColorPicker requires a Flag to use BindFeature")
					return Library:BindFeature(flag, def)
				end

				swatch.MouseButton1Click:Connect(function()
					openColorPickerPopup(swatch, Control.Value, function(newCol)
						Control:SetValue(newCol)
					end)
				end)

				if flag then
					Library.Flags[flag] = value
					Library.Options[flag] = Control
				end
				return Control
			end

			function Section:AddKeybind(opts)
				opts = opts or {}
				local title = opts.Title or "Keybind"
				local flag = opts.Flag
				local currentKey = opts.Default
				local mode = opts.Mode or "Toggle"
				local listening = false

				local row = createInstance("Frame", {
					Size = UDim2.new(1, 0, 0, 24),
					BackgroundTransparency = 1,
					Parent = contentHolder,
				})
				registerItem(row, title)

				local lbl = createInstance("TextLabel", {
					Size = UDim2.new(1, -80, 1, 0),
					BackgroundTransparency = 1,
					Font = Enum.Font.GothamMedium,
					TextSize = 13,
					TextXAlignment = Enum.TextXAlignment.Left,
					Text = title,
					Parent = row,
				})
				bindTheme(lbl, "TextColor3", "Text")

				local KB = {
					Title = title,
					Key = currentKey,
					KeyName = formatKeyName(currentKey),
					Mode = mode,
					Active = (mode == "Always"),
				}
				table.insert(Library._keybinds, KB)

				local btn = createInstance("TextButton", {
					AnchorPoint = Vector2.new(1, 0.5),
					Position = UDim2.new(1, 0, 0.5, 0),
					Size = UDim2.new(0, 0, 0, 22),
					AutomaticSize = Enum.AutomaticSize.X,
					Font = Enum.Font.GothamMedium,
					TextSize = 11,
					Text = KB.KeyName,
					AutoButtonColor = false,
					Parent = row,
				}, {
					createInstance("UICorner", { CornerRadius = UDim.new(0, 5) }),
					createInstance("UIPadding", { PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8) }),
				})
				bindTheme(btn, "BackgroundColor3", "Control")
				bindTheme(btn, "TextColor3", "SubText")
				local st = createInstance("UIStroke", {
					Thickness = 1,
					ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
					Parent = btn,
				})
				bindTheme(st, "Color", "Border")

				function KB:SetValue(newKey, silent)
					self.Key = newKey
					self.KeyName = formatKeyName(newKey)
					btn.Text = self.KeyName
					if flag then
						Library.Flags[flag] = newKey
						notifyFeatureBindings(flag, newKey)
					end
					refreshKeybindList()
					if not silent and type(opts.ChangedCallback) == "function" then
						task.spawn(opts.ChangedCallback, newKey)
					end
				end

				function KB:GetValue()
					return self.Key
				end

				function KB:GetState()
					return self.Active
				end

				btn.MouseButton1Click:Connect(function()
					listening = true
					btn.Text = "..."
					tween(st, 0.15, { Color = Library.Theme.Accent })
				end)

				btn.MouseButton2Click:Connect(function()
					if KB.Mode == "Toggle" then
						KB.Mode = "Hold"
					elseif KB.Mode == "Hold" then
						KB.Mode = "Always"
						KB.Active = true
					else
						KB.Mode = "Toggle"
						KB.Active = false
					end
					refreshKeybindList()
					Library:Notify({ Title = KB.Title, Description = "Mode: " .. KB.Mode, Duration = 2 })
				end)

				trackConnection(UserInputService.InputBegan:Connect(function(input, gp)
					if listening then
						if input.KeyCode == Enum.KeyCode.Escape or input.KeyCode == Enum.KeyCode.Backspace then
							listening = false
							KB:SetValue(nil)
							tween(st, 0.15, { Color = Library.Theme.Border })
							return
						end
						local picked = nil
						if input.UserInputType == Enum.UserInputType.Keyboard then
							picked = input.KeyCode
						elseif input.UserInputType == Enum.UserInputType.MouseButton1
							or input.UserInputType == Enum.UserInputType.MouseButton2
							or input.UserInputType == Enum.UserInputType.MouseButton3 then
							picked = input.UserInputType
						end
						if picked then
							listening = false
							KB:SetValue(picked)
							tween(st, 0.15, { Color = Library.Theme.Border })
						end
						return
					end
					if gp or not KB.Key then
						return
					end
					if input.KeyCode == KB.Key or input.UserInputType == KB.Key then
						if KB.Mode == "Toggle" then
							KB.Active = not KB.Active
							refreshKeybindList()
							if type(opts.Callback) == "function" then
								task.spawn(opts.Callback, KB.Active)
							end
						elseif KB.Mode == "Hold" then
							KB.Active = true
							refreshKeybindList()
							if type(opts.Callback) == "function" then
								task.spawn(opts.Callback, true)
							end
						end
					end
				end))

				trackConnection(UserInputService.InputEnded:Connect(function(input)
					if KB.Mode == "Hold" and KB.Key and (input.KeyCode == KB.Key or input.UserInputType == KB.Key) then
						KB.Active = false
						refreshKeybindList()
						if type(opts.Callback) == "function" then
							task.spawn(opts.Callback, false)
						end
					end
				end))

				if flag then
					Library.Flags[flag] = currentKey
					Library.Options[flag] = KB
				end
				return KB
			end

			function Section:AddLabel(opts)
				if type(opts) == "string" then
					opts = { Title = opts }
				end
				opts = opts or {}
				local row = createInstance("Frame", {
					Size = UDim2.new(1, 0, 0, 20),
					BackgroundTransparency = 1,
					Parent = contentHolder,
				})
				registerItem(row, (opts.Title or "") .. " " .. tostring(opts.Value or ""))

				local leftLbl = createInstance("TextLabel", {
					Size = UDim2.new(opts.Value ~= nil and 0.55 or 1, 0, 1, 0),
					BackgroundTransparency = 1,
					Font = Enum.Font.GothamMedium,
					TextSize = 13,
					TextXAlignment = Enum.TextXAlignment.Left,
					Text = opts.Title or "",
					Parent = row,
				})
				bindTheme(leftLbl, "TextColor3", "Text")

				local rightLbl = createInstance("TextLabel", {
					Position = UDim2.new(0.55, 0, 0, 0),
					Size = UDim2.new(0.45, 0, 1, 0),
					BackgroundTransparency = 1,
					Font = Enum.Font.Gotham,
					TextSize = 12,
					TextXAlignment = Enum.TextXAlignment.Right,
					Text = tostring(opts.Value or ""),
					Visible = opts.Value ~= nil,
					Parent = row,
				})
				bindTheme(rightLbl, "TextColor3", "SubText")

				return {
					SetTitle = function(_, txt)
						leftLbl.Text = tostring(txt)
					end,
					SetValue = function(_, txt)
						rightLbl.Visible = true
						rightLbl.Text = tostring(txt)
					end,
				}
			end

			function Section:AddDivider()
				local line = createInstance("Frame", {
					Size = UDim2.new(1, 0, 0, 1),
					BorderSizePixel = 0,
					Parent = contentHolder,
				})
				bindTheme(line, "BackgroundColor3", "Border")
				return line
			end

			return Section
		end

		return Tab
	end

	return Window
end

function Library:Unload()
	if self.Unloaded then
		return
	end
	self.Unloaded = true
	closeActivePopup()
	for _, bucket in pairs(self._features) do
		for _, entry in ipairs(bucket) do
			if entry.StepConn then
				entry.StepConn:Disconnect()
				entry.StepConn = nil
			end
			if entry.CharConn then
				entry.CharConn:Disconnect()
				entry.CharConn = nil
			end
			if entry.Active then
				entry.Active = false
				if type(entry.OnDisable) == "function" then
					pcall(entry.OnDisable, entry.Context)
				end
			end
		end
	end
	table.clear(self._features)
	for _, conn in ipairs(self._connections) do
		pcall(function()
			conn:Disconnect()
		end)
	end
	table.clear(self._connections)
	table.clear(self._themeBindings)
	table.clear(self._keybinds)
	if ScreenGui and ScreenGui.Parent then
		ScreenGui:Destroy()
	end
	if _G.__HuiGuiInstance == self then
		_G.__HuiGuiInstance = nil
	end
end

return Library
