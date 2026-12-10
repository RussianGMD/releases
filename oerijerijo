local Services = {
	Players = game:GetService("Players"),
	TweenService = game:GetService("TweenService"),
	UserInputService = game:GetService("UserInputService"),
	GuiService = game:GetService("GuiService"),
	RunService = game:GetService("RunService"),
	HttpService = game:GetService("HttpService"),
	CoreGui = game:GetService("CoreGui"),
	Stats = game:GetService("Stats"),
	RbxAnalyticsService = game:GetService("RbxAnalyticsService"),
}

if _G.__HuiGuiInstance and type(_G.__HuiGuiInstance.Unload) == "function" then
	pcall(_G.__HuiGuiInstance.Unload, _G.__HuiGuiInstance)
end

local Library = {
	Name = "Hui-Gui",
	Version = "3.0.1",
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
	_widgets = {},
	_tierLocks = {},
	_assetCache = {},
	_activePopup = nil,
	_memFiles = {},
	_memFolders = {},
}

_G.__HuiGuiInstance = Library

-- shared internal table keeps local count low across part 1 and part 2
local _I = {
	_autoBindId = 0,
}

function _I.nextBindKey()
	_I._autoBindId += 1
	return "__huigui_bind_" .. tostring(_I._autoBindId)
end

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
	crown = "rbxassetid://10709818626",
	activity = "rbxassetid://10709752035",
	radar = "rbxassetid://10734934585",
	user = "rbxassetid://10747373176",
	image = "rbxassetid://10723415040",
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

function _I.trackConnection(conn)
	table.insert(Library._connections, conn)
	return conn
end

function _I.createInstance(className, props, children)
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

function _I.tween(inst, duration, props, style, direction)
	if not inst or not inst.Parent then
		return nil
	end
	local info = TweenInfo.new(
		duration or 0.2,
		style or Enum.EasingStyle.Quint,
		direction or Enum.EasingDirection.Out
	)
	local tw = Services.TweenService:Create(inst, info, props)
	tw:Play()
	return tw
end

function _I.bindTheme(inst, prop, key)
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

function _I.getGuiParent()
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
		return Services.CoreGui.Name
	end)
	if coreOk then
		return Services.CoreGui
	end
	local lp = Services.Players.LocalPlayer
	return lp and lp:WaitForChild("PlayerGui") or Services.CoreGui
end

function _I.protectGui(gui)
	pcall(function()
		if syn and type(syn.protect_gui) == "function" then
			syn.protect_gui(gui)
		end
	end)
end

-- resolve executor http function across environments
function _I.getRequestFunction()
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

function _I.getCustomAssetFunction()
	if type(getcustomasset) == "function" then
		return getcustomasset
	end
	if type(getsynasset) == "function" then
		return getsynasset
	end
	if type(customasset) == "function" then
		return customasset
	end
	return nil
end

function _I.copyToClipboard(text)
	local fn = setclipboard or toclipboard or (syn and syn.write_clipboard)
	if type(fn) == "function" then
		pcall(fn, tostring(text))
		return true
	end
	return false
end

function _I.getClientHwid()
	local ok, id = pcall(function()
		if type(gethwid) == "function" then
			return gethwid()
		end
		if syn and type(syn.get_hwid) == "function" then
			return syn.get_hwid()
		end
		return Services.RbxAnalyticsService:GetClientId()
	end)
	if ok and type(id) == "string" and id ~= "" then
		return id
	end
	return "unknown"
end

-- filesystem wrapper with memory fallback when executor file api is absent
local FS = {}
_I.FS = FS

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
	local reqFn = _I.getRequestFunction()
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
		body = Services.HttpService:JSONEncode(payload)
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

-- hash url into safe local filename for customasset cache
local function makeAssetFileName(url, customName)
	if type(customName) == "string" and customName ~= "" then
		return customName
	end
	local ext = string.match(url, "%.([a-zA-Z0-9]+)%??[^/]*$") or "png"
	local sum = 5381
	for i = 1, #url do
		sum = (sum * 33 + string.byte(url, i)) % 2147483647
	end
	return "asset_" .. tostring(sum) .. "." .. string.lower(ext)
end

-- resolves lucide names, rbxassetid, local files via getcustomasset, and remote urls
function Library:LoadCustomAsset(source, fileName)
	if type(source) ~= "string" or source == "" then
		return ""
	end
	if self._assetCache[source] then
		return self._assetCache[source]
	end
	if string.sub(source, 1, 13) == "rbxassetid://"
		or string.sub(source, 1, 12) == "rbxthumb://"
		or string.sub(source, 1, 12) == "rbxasset://" then
		return source
	end
	local customFn = _I.getCustomAssetFunction()
	if not customFn then
		return ""
	end
	if string.sub(source, 1, 7) == "http://" or string.sub(source, 1, 8) == "https://" then
		if not FS.HasNative() then
			return ""
		end
		self:SetConfigFolder(self.ConfigFolder)
		local targetPath = self.ConfigFolder .. "/assets/" .. makeAssetFileName(source, fileName)
		if not FS.IsFile(targetPath) then
			local ok, bytes = self:HttpGet(source)
			if not ok or type(bytes) ~= "string" or #bytes == 0 then
				return ""
			end
			FS.WriteFile(targetPath, bytes)
		end
		local ok, assetUri = pcall(customFn, targetPath)
		if ok and type(assetUri) == "string" and assetUri ~= "" then
			self._assetCache[source] = assetUri
			return assetUri
		end
		return ""
	end
	local cleanPath = string.gsub(source, "^customasset://", "")
	cleanPath = string.gsub(cleanPath, "^file://", "")
	local candidate = cleanPath
	if not FS.IsFile(candidate) then
		local inAssets = self.ConfigFolder .. "/assets/" .. cleanPath
		if FS.IsFile(inAssets) then
			candidate = inAssets
		end
	end
	local ok, assetUri = pcall(customFn, candidate)
	if ok and type(assetUri) == "string" and assetUri ~= "" then
		self._assetCache[source] = assetUri
		return assetUri
	end
	return ""
end

function Library:RegisterIcon(name, assetSource)
	if type(name) == "string" and type(assetSource) == "string" then
		self.Icons[string.lower(name)] = assetSource
	end
end

function Library:RegisterCustomAsset(name, pathOrUrl, fileName)
	if type(name) ~= "string" or type(pathOrUrl) ~= "string" then
		return ""
	end
	local uri = self:LoadCustomAsset(pathOrUrl, fileName)
	if uri ~= "" then
		self.Icons[string.lower(name)] = uri
	else
		self.Icons[string.lower(name)] = pathOrUrl
	end
	return uri
end

function Library:LoadIconPack(url)
	local ok, body = self:HttpGet(url)
	if not ok or type(body) ~= "string" then
		return false, "failed to fetch icon pack"
	end
	local decOk, data = pcall(Services.HttpService.JSONDecode, Services.HttpService, body)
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

function _I.resolveIconSync(icon)
	if type(icon) ~= "string" or icon == "" then
		return "", false
	end
	local mapped = Library.Icons[string.lower(icon)] or icon
	if string.sub(mapped, 1, 13) == "rbxassetid://"
		or string.sub(mapped, 1, 12) == "rbxthumb://"
		or string.sub(mapped, 1, 12) == "rbxasset://" then
		return mapped, false
	end
	if Library._assetCache[mapped] then
		return Library._assetCache[mapped], false
	end
	if string.sub(mapped, 1, 7) == "http://" or string.sub(mapped, 1, 8) == "https://" then
		return "", true
	end
	if string.find(mapped, "[%./\\]") or string.sub(mapped, 1, 14) == "customasset://" or string.sub(mapped, 1, 7) == "file://" then
		return Library:LoadCustomAsset(mapped), false
	end
	return "", false
end

-- applies icons asynchronously when fetching remote customasset files
function _I.applyIcon(imageObj, iconInput)
	if not imageObj then
		return false
	end
	if type(iconInput) ~= "string" or iconInput == "" then
		imageObj.Image = ""
		return false
	end
	local mapped = Library.Icons[string.lower(iconInput)] or iconInput
	local syncUri, needsAsync = _I.resolveIconSync(iconInput)
	if syncUri ~= "" then
		imageObj.Image = syncUri
		return true
	end
	if needsAsync then
		imageObj.Image = ""
		task.spawn(function()
			local resolved = Library:LoadCustomAsset(mapped)
			if resolved ~= "" and imageObj and imageObj.Parent then
				imageObj.Image = resolved
			end
		end)
		return true
	end
	imageObj.Image = ""
	return false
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

Library.Access = {
	Mode = "Free",
	CurrentTier = "Free",
	TierOrder = {
		free = 0,
		basic = 1,
		pro = 2,
		vip = 3,
		lifetime = 4,
	},
	PriceText = "",
	PurchaseUrl = "",
	SupportUrl = "",
	Perks = {},
	AuthOptions = nil,
	OnUpgradeClick = nil,
	OnTierChanged = nil,
	Meta = {},
}

function Library:ConfigureAccess(options)
	options = options or {}
	if options.Mode ~= nil then
		self.Access.Mode = tostring(options.Mode)
	end
	if type(options.TierOrder) == "table" then
		local normalized = {}
		for k, v in pairs(options.TierOrder) do
			normalized[string.lower(tostring(k))] = tonumber(v) or 0
		end
		self.Access.TierOrder = normalized
	end
	if options.CurrentTier ~= nil then
		self.Access.CurrentTier = tostring(options.CurrentTier)
	end
	if options.PriceText ~= nil then
		self.Access.PriceText = tostring(options.PriceText)
	end
	if options.PurchaseUrl ~= nil then
		self.Access.PurchaseUrl = tostring(options.PurchaseUrl)
	end
	if options.SupportUrl ~= nil then
		self.Access.SupportUrl = tostring(options.SupportUrl)
	end
	if type(options.Perks) == "table" then
		self.Access.Perks = options.Perks
	end
	if options.AuthOptions ~= nil then
		self.Access.AuthOptions = options.AuthOptions
	end
	if options.OnUpgradeClick ~= nil then
		self.Access.OnUpgradeClick = options.OnUpgradeClick
	end
	if options.OnTierChanged ~= nil then
		self.Access.OnTierChanged = options.OnTierChanged
	end
	if type(options.Meta) == "table" then
		self.Access.Meta = options.Meta
	end
	_I.refreshTierLocks()
	return self.Access
end

function Library:GetTierRank(tierName)
	if type(tierName) == "number" then
		return tierName
	end
	if type(tierName) ~= "string" or tierName == "" then
		return 0
	end
	return self.Access.TierOrder[string.lower(tierName)] or 0
end

function Library:HasAccess(requiredTier)
	if requiredTier == nil or requiredTier == false or requiredTier == "" then
		return true
	end
	local currentRank = self:GetTierRank(self.Access.CurrentTier)
	if requiredTier == true then
		return currentRank > 0
	end
	return currentRank >= self:GetTierRank(requiredTier)
end

function _I.refreshTierLocks()
	local alive = {}
	for _, lockEntry in ipairs(Library._tierLocks) do
		if lockEntry.Overlay and lockEntry.Overlay.Parent then
			table.insert(alive, lockEntry)
			local unlocked = Library:HasAccess(lockEntry.RequiredTier)
			lockEntry.Overlay.Visible = not unlocked
		end
	end
	Library._tierLocks = alive
end

function Library:SetAccessTier(tierName, meta)
	local prev = self.Access.CurrentTier
	self.Access.CurrentTier = tostring(tierName or "Free")
	if type(meta) == "table" then
		self.Access.Meta = meta
	end
	_I.refreshTierLocks()
	if prev ~= self.Access.CurrentTier and type(self.Access.OnTierChanged) == "function" then
		task.spawn(self.Access.OnTierChanged, self.Access.CurrentTier, prev, self.Access.Meta)
	end
end

function Library:GetAccessInfo()
	return {
		Mode = self.Access.Mode,
		Tier = self.Access.CurrentTier,
		Rank = self:GetTierRank(self.Access.CurrentTier),
		HWID = _I.getClientHwid(),
		Meta = self.Access.Meta,
	}
end

-- feature binder links ui controls to runtime loops with or without flags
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

local function updateFeatureEntry(entry, value, isInitial)
	if Library.Unloaded then
		return
	end
	if (not isInitial or entry.Immediate) and type(entry.OnChanged) == "function" then
		pcall(entry.OnChanged, value, entry.Context)
	end
	if type(value) ~= "boolean" then
		return
	end
	if value and not entry.Active then
		entry.Active = true
		if type(entry.OnEnable) == "function" then
			pcall(entry.OnEnable, entry.Context)
		end
		if type(entry.OnStep) == "function" and not entry.StepConn then
			local signal = entry.RenderStep and Services.RunService.RenderStepped or Services.RunService.Heartbeat
			entry.StepConn = signal:Connect(function(dt)
				if Library.Unloaded or not entry.Active then
					return
				end
				pcall(entry.OnStep, dt, entry.Context)
			end)
		end
		if type(entry.OnCharacter) == "function" and not entry.CharConn and Services.Players.LocalPlayer then
			entry.CharConn = Services.Players.LocalPlayer.CharacterAdded:Connect(function(char)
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

function _I.notifyFeatureBindings(bindKey, value)
	if not bindKey then
		return
	end
	local list = Library._features[bindKey]
	if not list then
		return
	end
	for _, entry in ipairs(list) do
		updateFeatureEntry(entry, value, false)
	end
end

function Library:BindFeature(bindKey, definition, initialValue)
	assert(type(bindKey) == "string" and bindKey ~= "", "BindFeature requires a valid key")
	assert(type(definition) == "table", "BindFeature requires a handler table")

	local entry = {
		Flag = bindKey,
		OnEnable = definition.OnEnable,
		OnDisable = definition.OnDisable,
		OnStep = definition.OnStep,
		OnChanged = definition.OnChanged,
		OnCharacter = definition.OnCharacter,
		RenderStep = definition.RenderStep == true,
		Immediate = definition.Immediate == true,
		Active = false,
		StepConn = nil,
		CharConn = nil,
		Context = createFeatureContext(bindKey),
	}

	self._features[bindKey] = self._features[bindKey] or {}
	table.insert(self._features[bindKey], entry)

	local currentVal = initialValue
	if currentVal == nil then
		currentVal = self.Flags[bindKey]
	end
	if currentVal ~= nil then
		updateFeatureEntry(entry, currentVal, true)
	end

	return {
		Unbind = function()
			if entry.Active then
				updateFeatureEntry(entry, false, false)
			end
			local bucket = self._features[bindKey]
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

-- independent auth provider registry for external key backends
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
	for k, v in pairs(opts.Keys) do
		if type(k) == "number" and v == key then
			return true, "Key accepted", opts.GrantTier
		elseif type(k) == "string" and k == key then
			return true, "Key accepted", (type(v) == "string" and v or opts.GrantTier)
		end
	end
	return false, "Invalid key"
end)

Auth:RegisterProvider("callback", function(key, opts)
	if type(opts.Validator) ~= "function" then
		return false, "No validator callback configured"
	end
	local ok, valid, msg, tier = pcall(opts.Validator, key, _I.getClientHwid())
	if not ok then
		return false, "Validator failed"
	end
	return valid == true, msg or (valid and "Verified" or "Invalid key"), tier or opts.GrantTier
end)

Auth:RegisterProvider("http", function(key, opts)
	local url = opts.Endpoint or opts.VerifyUrl
	if type(url) ~= "string" or url == "" then
		return false, "Missing verification endpoint"
	end
	local method = string.upper(opts.Method or opts.VerifyMethod or "POST")
	local hwid = _I.getClientHwid()
	local ok, res
	if method == "GET" then
		local sep = string.find(url, "?", 1, true) and "&" or "?"
		local fullUrl = url
			.. sep
			.. "key=" .. Services.HttpService:UrlEncode(key)
			.. "&hwid=" .. Services.HttpService:UrlEncode(hwid)
		ok, _, res = Library:HttpGet(fullUrl, opts.Headers)
	else
		local body = type(opts.BodyBuilder) == "function"
			and opts.BodyBuilder(key, hwid)
			or {
				key = key,
				hwid = hwid,
				userId = Services.Players.LocalPlayer and Services.Players.LocalPlayer.UserId or 0,
			}
		ok, res = Library:HttpPost(url, body, opts.Headers)
	end
	if not ok or not res then
		return false, "Verification server unreachable"
	end
	if type(opts.ResponseParser) == "function" then
		local pOk, valid, msg, tier = pcall(opts.ResponseParser, res.Body, res.StatusCode)
		if pOk then
			return valid == true, msg, tier or opts.GrantTier
		end
	end
	local decOk, data = pcall(Services.HttpService.JSONDecode, Services.HttpService, res.Body or "")
	if decOk and type(data) == "table" then
		local valid = data.valid == true or data.success == true or data.authenticated == true or data.status == "valid"
		return valid, data.message or (valid and "Verified" or "Invalid key"), data.tier or data.plan or opts.GrantTier
	end
	local trimmed = string.lower(string.match(res.Body or "", "^%s*(.-)%s*$") or "")
	if trimmed == "valid" or trimmed == "true" or trimmed == "ok" then
		return true, "Verified", opts.GrantTier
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
		return true, status.message or "Luarmor key verified", opts.GrantTier
	end
	return false, status.message or tostring(status.code or "Invalid Luarmor key")
end)

Auth:RegisterProvider("pandaauth", function(key, opts)
	local service = opts.Service or opts.ServiceId
	if not service or service == "" then
		return false, "Missing Panda Auth Service"
	end
	local hwid = _I.getClientHwid()
	if type(opts.SdkUrl) == "string" and opts.SdkUrl ~= "" then
		local sdk, err = Library:LoadRemoteModule(opts.SdkUrl)
		if sdk and type(sdk.ValidateKey) == "function" then
			local ok, valid = pcall(sdk.ValidateKey, service, key)
			if ok then
				return valid == true, valid and "Panda key verified" or "Invalid Panda key", opts.GrantTier
			end
		else
			return false, "Panda SDK load failed: " .. tostring(err)
		end
	end
	local endpoint = opts.Endpoint or "https://pandadevelopment.net/v2_validation"
	local sep = string.find(endpoint, "?", 1, true) and "&" or "?"
	local url = endpoint
		.. sep
		.. "service=" .. Services.HttpService:UrlEncode(tostring(service))
		.. "&key=" .. Services.HttpService:UrlEncode(key)
		.. "&hwid=" .. Services.HttpService:UrlEncode(hwid)
	local ok, body = Library:HttpGet(url, opts.Headers)
	if not ok or type(body) ~= "string" then
		return false, "Panda Auth server unreachable"
	end
	local decOk, data = pcall(Services.HttpService.JSONDecode, Services.HttpService, body)
	if decOk and type(data) == "table" then
		local valid = data.V2_Authentication == "success"
			or data.Authenticated == true
			or data.key_valid == true
			or data.success == true
		local tier = (data.isPremium == true and "Pro") or opts.GrantTier
		return valid, data.message or (valid and "Panda key verified" or "Invalid Panda key"), tier
	end
	return false, "Unexpected Panda Auth response"
end)

Auth:RegisterProvider("arcticauth", function(key, opts)
	local endpoint = opts.Endpoint or "https://arcticauth.xyz/api/verify"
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
		hwid = _I.getClientHwid(),
		service = opts.Service or opts.ServiceId or opts.AppId,
		userId = Services.Players.LocalPlayer and Services.Players.LocalPlayer.UserId or 0,
	}, headers)
	if not ok or not res then
		return false, "ArcticAuth server unreachable"
	end
	local decOk, data = pcall(Services.HttpService.JSONDecode, Services.HttpService, res.Body or "")
	if decOk and type(data) == "table" then
		local valid = data.valid == true or data.success == true or data.authenticated == true
		return valid, data.message or (valid and "ArcticAuth verified" or "Invalid ArcticAuth key"), data.tier or opts.GrantTier
	end
	return false, "Invalid ArcticAuth response"
end)

Auth:RegisterProvider("platoboost", function(key, opts)
	local serviceId = opts.ServiceId or opts.Service
	if not serviceId or tostring(serviceId) == "" then
		return false, "Missing Platoboost ServiceId"
	end
	local endpoint = opts.Endpoint or ("https://api.platoboost.com/public/whitelist/" .. tostring(serviceId))
	local sep = string.find(endpoint, "?", 1, true) and "&" or "?"
	local url = endpoint
		.. sep
		.. "identifier=" .. Services.HttpService:UrlEncode(_I.getClientHwid())
		.. "&key=" .. Services.HttpService:UrlEncode(key)
	local ok, body = Library:HttpGet(url, opts.Headers)
	if not ok or type(body) ~= "string" then
		return false, "Platoboost server unreachable"
	end
	local decOk, data = pcall(Services.HttpService.JSONDecode, Services.HttpService, body)
	if decOk and type(data) == "table" then
		local valid = (type(data.data) == "table" and data.data.valid == true) or data.valid == true
		return valid, data.message or (valid and "Platoboost verified" or "Invalid Platoboost key"), opts.GrantTier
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
		.. "?type=init&ver=" .. Services.HttpService:UrlEncode(version)
		.. "&name=" .. Services.HttpService:UrlEncode(tostring(opts.Name))
		.. "&ownerid=" .. Services.HttpService:UrlEncode(tostring(opts.OwnerId))
	local initOk, initBody = Library:HttpGet(initUrl)
	if not initOk or type(initBody) ~= "string" then
		return false, "KeyAuth init unreachable"
	end
	local decInitOk, initData = pcall(Services.HttpService.JSONDecode, Services.HttpService, initBody)
	if not decInitOk or type(initData) ~= "table" or not initData.success or not initData.sessionid then
		return false, (type(initData) == "table" and initData.message) or "KeyAuth init failed"
	end
	local licUrl = endpoint
		.. "?type=license&key=" .. Services.HttpService:UrlEncode(key)
		.. "&hwid=" .. Services.HttpService:UrlEncode(_I.getClientHwid())
		.. "&sessionid=" .. Services.HttpService:UrlEncode(tostring(initData.sessionid))
		.. "&name=" .. Services.HttpService:UrlEncode(tostring(opts.Name))
		.. "&ownerid=" .. Services.HttpService:UrlEncode(tostring(opts.OwnerId))
	local licOk, licBody = Library:HttpGet(licUrl)
	if not licOk or type(licBody) ~= "string" then
		return false, "KeyAuth license check unreachable"
	end
	local decLicOk, licData = pcall(Services.HttpService.JSONDecode, Services.HttpService, licBody)
	if decLicOk and type(licData) == "table" then
		local subName = opts.GrantTier
		if type(licData.info) == "table" and type(licData.info.subscriptions) == "table" and licData.info.subscriptions[1] then
			subName = licData.info.subscriptions[1].subscription or subName
		end
		return licData.success == true, licData.message or (licData.success and "KeyAuth verified" or "Invalid KeyAuth key"), subName
	end
	return false, "Invalid KeyAuth response"
end)

Auth:RegisterProvider("keyrblx", function(key, opts)
	local endpoint = opts.Endpoint or "https://api.keyrblx.com/api/application/verify"
	local ok, res = Library:HttpPost(endpoint, {
		key = key,
		hwid = _I.getClientHwid(),
		name = opts.AppName or opts.Service,
	}, opts.Headers)
	if not ok or not res then
		return false, "Keyrblx server unreachable"
	end
	local decOk, data = pcall(Services.HttpService.JSONDecode, Services.HttpService, res.Body or "")
	if decOk and type(data) == "table" then
		local valid = data.valid == true or data.success == true
		return valid, data.message or (valid and "Keyrblx verified" or "Invalid Keyrblx key"), data.tier or opts.GrantTier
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
		FS.EnsureFolder(folderName .. "/assets")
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
	return Services.HttpService:JSONEncode(data)
end

function Library:ImportConfigJSON(jsonStr, silent)
	if type(jsonStr) ~= "string" or jsonStr == "" then
		return false, "empty config json"
	end
	local ok, decoded = pcall(Services.HttpService.JSONDecode, Services.HttpService, jsonStr)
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
	return Services.HttpService:JSONEncode(out)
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
				_I.tween(binding.Object, 0.24, { [binding.Property] = targetColor })
			end
		end
	end
	self._themeBindings = alive
	return true
end

function Library:LoadThemeFromJSON(jsonStr)
	local ok, decoded = pcall(Services.HttpService.JSONDecode, Services.HttpService, jsonStr)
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

local ScreenGui = _I.createInstance("ScreenGui", {
	Name = "HuiGui_" .. Services.HttpService:GenerateGUID(false),
	ResetOnSpawn = false,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	DisplayOrder = 100,
})
_I.protectGui(ScreenGui)
ScreenGui.Parent = _I.getGuiParent()
Library.ScreenGui = ScreenGui
_I.ScreenGui = ScreenGui

local OverlayLayer = _I.createInstance("Frame", {
	Name = "OverlayLayer",
	Size = UDim2.fromScale(1, 1),
	BackgroundTransparency = 1,
	ZIndex = 200,
	Parent = ScreenGui,
})
_I.OverlayLayer = OverlayLayer

local WidgetLayer = _I.createInstance("Frame", {
	Name = "WidgetLayer",
	Size = UDim2.fromScale(1, 1),
	BackgroundTransparency = 1,
	ZIndex = 160,
	Parent = ScreenGui,
})
_I.WidgetLayer = WidgetLayer

local NotifyHolder = _I.createInstance("Frame", {
	Name = "Notifications",
	AnchorPoint = Vector2.new(1, 1),
	Position = UDim2.new(1, -20, 1, -20),
	Size = UDim2.new(0, 316, 1, -40),
	BackgroundTransparency = 1,
	ZIndex = 250,
	Parent = ScreenGui,
}, {
	_I.createInstance("UIListLayout", {
		SortOrder = Enum.SortOrder.LayoutOrder,
		VerticalAlignment = Enum.VerticalAlignment.Bottom,
		HorizontalAlignment = Enum.HorizontalAlignment.Right,
		Padding = UDim.new(0, 8),
	}),
})

function _I.closeActivePopup()
	if Library._activePopup then
		local popup = Library._activePopup
		Library._activePopup = nil
		if type(popup.Close) == "function" then
			popup.Close()
		end
	end
end

_I.trackConnection(Services.UserInputService.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.MouseButton2 then
		if Library._activePopup and Library._activePopup.Frame then
			local frame = Library._activePopup.Frame
			local mouse = Services.UserInputService:GetMouseLocation()
			local inset = Services.GuiService:GetGuiInset()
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
				_I.closeActivePopup()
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

	local wrapper = _I.createInstance("Frame", {
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = 1,
		Parent = NotifyHolder,
	})

	local card = _I.createInstance("CanvasGroup", {
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		Position = UDim2.fromOffset(36, 0),
		GroupTransparency = 1,
		Parent = wrapper,
	}, {
		_I.createInstance("UICorner", { CornerRadius = UDim.new(0, 9) }),
	})
	_I.bindTheme(card, "BackgroundColor3", "Surface")

	local stroke = _I.createInstance("UIStroke", {
		Thickness = 1,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		Parent = card,
	})
	_I.bindTheme(stroke, "Color", "Border")

	local accentBar = _I.createInstance("Frame", {
		Size = UDim2.new(0, 3, 1, 0),
		BorderSizePixel = 0,
		Parent = card,
	})
	_I.bindTheme(accentBar, "BackgroundColor3", accentKey)

	local hitBtn = _I.createInstance("TextButton", {
		Text = "",
		AutoButtonColor = false,
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		ZIndex = 5,
		Parent = card,
	})

	local body = _I.createInstance("Frame", {
		Position = UDim2.fromOffset(12, 0),
		Size = UDim2.new(1, -20, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = 1,
		Parent = card,
	}, {
		_I.createInstance("UIPadding", {
			PaddingTop = UDim.new(0, 10),
			PaddingBottom = UDim.new(0, 12),
		}),
	})

	local iconImg = _I.createInstance("ImageLabel", {
		Size = UDim2.fromOffset(16, 16),
		Position = UDim2.fromOffset(0, 1),
		BackgroundTransparency = 1,
		Parent = body,
	})
	_I.bindTheme(iconImg, "ImageColor3", accentKey)
	local hasIcon = _I.applyIcon(iconImg, options.Icon or defaultIcon)
	iconImg.Visible = hasIcon
	local textOffset = hasIcon and 24 or 0

	local titleLbl = _I.createInstance("TextLabel", {
		Position = UDim2.fromOffset(textOffset, 0),
		Size = UDim2.new(1, -textOffset, 0, 18),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamBold,
		TextSize = 13,
		TextXAlignment = Enum.TextXAlignment.Left,
		Text = title,
		Parent = body,
	})
	_I.bindTheme(titleLbl, "TextColor3", "Text")

	if desc ~= "" then
		local descLbl = _I.createInstance("TextLabel", {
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
		_I.bindTheme(descLbl, "TextColor3", "SubText")
	end

	local progressTrack = _I.createInstance("Frame", {
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.new(0, 3, 1, 0),
		Size = UDim2.new(1, -3, 0, 2),
		BorderSizePixel = 0,
		Parent = card,
	})
	_I.bindTheme(progressTrack, "BackgroundColor3", accentKey)

	_I.tween(card, 0.3, { Position = UDim2.fromOffset(0, 0), GroupTransparency = 0 })
	_I.tween(progressTrack, duration, { Size = UDim2.new(0, 0, 0, 2) }, Enum.EasingStyle.Linear)

	local dismissed = false
	local function dismiss()
		if dismissed then
			return
		end
		dismissed = true
		_I.tween(card, 0.22, { Position = UDim2.fromOffset(28, 0), GroupTransparency = 1 })
		task.delay(0.24, function()
			if wrapper and wrapper.Parent then
				wrapper:Destroy()
			end
		end)
	end

	hitBtn.MouseButton1Click:Connect(dismiss)
	task.delay(duration, dismiss)
end

function Library:CreateConfirmModal(options)
	options = options or {}
	local title = options.Title or "Confirm Action"
	local message = options.Message or "Are you sure you want to continue?"
	local confirmText = options.ConfirmText or "Confirm"
	local cancelText = options.CancelText or "Cancel"
	local danger = options.Danger ~= false

	local backdrop = _I.createInstance("Frame", {
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = Color3.fromRGB(4, 6, 12),
		BackgroundTransparency = 1,
		ZIndex = 340,
		Parent = ScreenGui,
	})

	local shell = _I.createInstance("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(370, 176),
		BackgroundTransparency = 1,
		ZIndex = 341,
		Parent = backdrop,
	})

	local scale = _I.createInstance("UIScale", { Scale = 0.93, Parent = shell })

	local modal = _I.createInstance("CanvasGroup", {
		Size = UDim2.fromScale(1, 1),
		Position = UDim2.fromOffset(0, 10),
		GroupTransparency = 1,
		ZIndex = 341,
		Parent = shell,
	}, {
		_I.createInstance("UICorner", { CornerRadius = UDim.new(0, 12) }),
	})
	_I.bindTheme(modal, "BackgroundColor3", "Background")

	local strokeFrame = _I.createInstance("Frame", {
		Size = UDim2.fromScale(1, 1),
		Position = UDim2.fromOffset(0, 10),
		BackgroundTransparency = 1,
		ZIndex = 342,
		Parent = shell,
	}, {
		_I.createInstance("UICorner", { CornerRadius = UDim.new(0, 12) }),
	})
	local mStroke = _I.createInstance("UIStroke", { Thickness = 1, Transparency = 1, Parent = strokeFrame })
	_I.bindTheme(mStroke, "Color", "Border")

	local topLine = _I.createInstance("Frame", {
		Size = UDim2.new(1, 0, 0, 2),
		BorderSizePixel = 0,
		Parent = modal,
	})
	_I.bindTheme(topLine, "BackgroundColor3", danger and "Danger" or "Accent")

	local pad = _I.createInstance("Frame", {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Parent = modal,
	}, {
		_I.createInstance("UIPadding", {
			PaddingTop = UDim.new(0, 18),
			PaddingBottom = UDim.new(0, 18),
			PaddingLeft = UDim.new(0, 20),
			PaddingRight = UDim.new(0, 20),
		}),
	})

	local iconBadge = _I.createInstance("Frame", {
		Size = UDim2.fromOffset(34, 34),
		Parent = pad,
	}, {
		_I.createInstance("UICorner", { CornerRadius = UDim.new(0, 8) }),
	})
	_I.bindTheme(iconBadge, "BackgroundColor3", "SurfaceAlt")
	local warnImg = _I.createInstance("ImageLabel", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(17, 17),
		BackgroundTransparency = 1,
		Parent = iconBadge,
	})
	_I.bindTheme(warnImg, "ImageColor3", danger and "Danger" or "Accent")
	_I.applyIcon(warnImg, options.Icon or "alert")

	local titleLbl = _I.createInstance("TextLabel", {
		Position = UDim2.fromOffset(44, 0),
		Size = UDim2.new(1, -44, 0, 20),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamBold,
		TextSize = 15,
		TextXAlignment = Enum.TextXAlignment.Left,
		Text = title,
		Parent = pad,
	})
	_I.bindTheme(titleLbl, "TextColor3", "Text")

	local msgLbl = _I.createInstance("TextLabel", {
		Position = UDim2.fromOffset(44, 24),
		Size = UDim2.new(1, -44, 0, 56),
		BackgroundTransparency = 1,
		Font = Enum.Font.Gotham,
		TextSize = 12,
		TextWrapped = true,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Top,
		Text = message,
		Parent = pad,
	})
	_I.bindTheme(msgLbl, "TextColor3", "SubText")

	local btnRow = _I.createInstance("Frame", {
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.fromScale(0, 1),
		Size = UDim2.new(1, 0, 0, 34),
		BackgroundTransparency = 1,
		Parent = pad,
	})

	local cancelBtn = _I.createInstance("TextButton", {
		Size = UDim2.new(0.48, -4, 1, 0),
		Font = Enum.Font.GothamMedium,
		TextSize = 13,
		Text = cancelText,
		AutoButtonColor = false,
		Parent = btnRow,
	}, {
		_I.createInstance("UICorner", { CornerRadius = UDim.new(0, 7) }),
	})
	_I.bindTheme(cancelBtn, "BackgroundColor3", "Control")
	_I.bindTheme(cancelBtn, "TextColor3", "Text")
	local cStroke = _I.createInstance("UIStroke", {
		Thickness = 1,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		Parent = cancelBtn,
	})
	_I.bindTheme(cStroke, "Color", "Border")

	local okBtn = _I.createInstance("TextButton", {
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.fromScale(1, 0),
		Size = UDim2.new(0.52, -4, 1, 0),
		Font = Enum.Font.GothamBold,
		TextSize = 13,
		Text = confirmText,
		AutoButtonColor = false,
		Parent = btnRow,
	}, {
		_I.createInstance("UICorner", { CornerRadius = UDim.new(0, 7) }),
	})
	_I.bindTheme(okBtn, "BackgroundColor3", danger and "Danger" or "Accent")
	_I.bindTheme(okBtn, "TextColor3", "Text")

	_I.tween(backdrop, 0.22, { BackgroundTransparency = 0.45 })
	_I.tween(scale, 0.24, { Scale = 1 })
	_I.tween(modal, 0.22, { GroupTransparency = 0, Position = UDim2.fromOffset(0, 0) })
	_I.tween(strokeFrame, 0.22, { Position = UDim2.fromOffset(0, 0) })
	_I.tween(mStroke, 0.22, { Transparency = 0 })

	local closed = false
	local function dismiss(accepted)
		if closed then
			return
		end
		closed = true
		_I.tween(backdrop, 0.18, { BackgroundTransparency = 1 })
		_I.tween(scale, 0.18, { Scale = 0.94 })
		_I.tween(modal, 0.18, { GroupTransparency = 1, Position = UDim2.fromOffset(0, 8) })
		_I.tween(strokeFrame, 0.18, { Position = UDim2.fromOffset(0, 8) })
		_I.tween(mStroke, 0.18, { Transparency = 1 })
		task.delay(0.2, function()
			if backdrop and backdrop.Parent then
				backdrop:Destroy()
			end
			if accepted and type(options.OnConfirm) == "function" then
				task.spawn(options.OnConfirm)
			elseif (not accepted) and type(options.OnCancel) == "function" then
				task.spawn(options.OnCancel)
			end
		end)
	end

	cancelBtn.MouseButton1Click:Connect(function()
		dismiss(false)
	end)
	okBtn.MouseButton1Click:Connect(function()
		dismiss(true)
	end)
end

function Library:OpenUpgradeModal(requiredTier, featureName)
	local tierText = (requiredTier == true and "Paid") or tostring(requiredTier or "Pro")
	local perks = self.Access.Perks or {}
	local bodyLines = {
		"Feature: " .. tostring(featureName or "Premium Feature"),
		"Required Plan: " .. tierText .. " (Current: " .. tostring(self.Access.CurrentTier) .. ")",
	}
	if self.Access.PriceText ~= "" then
		table.insert(bodyLines, "Price: " .. self.Access.PriceText)
	end
	for _, perk in ipairs(perks) do
		table.insert(bodyLines, "+ " .. tostring(perk))
	end

	self:CreateConfirmModal({
		Title = tierText .. " Plan Required",
		Message = table.concat(bodyLines, "\n"),
		ConfirmText = self.Access.AuthOptions and "Redeem Key" or "Upgrade",
		CancelText = "Later",
		Icon = "crown",
		Danger = false,
		OnConfirm = function()
			if type(self.Access.OnUpgradeClick) == "function" then
				self.Access.OnUpgradeClick(tierText, featureName)
			elseif self.Access.AuthOptions then
				local opts = {}
				for k, v in pairs(self.Access.AuthOptions) do
					opts[k] = v
				end
				opts.NonBlocking = true
				local origSuccess = opts.OnSuccess
				opts.OnSuccess = function(usedKey, grantedTier)
					self:SetAccessTier(grantedTier or tierText, { Key = usedKey })
					self:Notify({
						Title = "Plan Upgraded",
						Description = "Unlocked " .. tostring(grantedTier or tierText) .. " access.",
						Type = "Success",
					})
					if type(origSuccess) == "function" then
						origSuccess(usedKey, grantedTier)
					end
				end
				self:CreateKeySystem(opts)
			elseif self.Access.PurchaseUrl ~= "" then
				_I.copyToClipboard(self.Access.PurchaseUrl)
				self:Notify({
					Title = "Purchase Link Copied",
					Description = "Open the link in your browser to upgrade.",
					Type = "Info",
				})
			end
		end,
	})
end

function Library:CreateKeySystem(options)
	options = options or {}
	local title = options.Title or "Authentication"
	local subtitle = options.Subtitle or "Enter your license key to continue"
	local keyFile = options.KeyFile or (self.ConfigFolder .. "/license.key")
	local saveKey = options.SaveKey ~= false
	local provider = options.Provider

	local function sendAuthHooks(usedKey, passed)
		local playerName = Services.Players.LocalPlayer and Services.Players.LocalPlayer.Name or "Unknown"
		if options.DiscordWebhook then
			task.spawn(function()
				self:SendDiscordWebhook(options.DiscordWebhook, {
					Title = passed and "Key Verified" or "Key Rejected",
					Description = "User: " .. playerName .. "\nHWID: " .. _I.getClientHwid(),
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
			local valid, _, grantedTier = Auth:Verify(provider, cached, options)
			if valid then
				if grantedTier then
					self:SetAccessTier(grantedTier, { Key = cached })
				end
				if type(options.OnSuccess) == "function" then
					task.spawn(options.OnSuccess, cached, grantedTier)
				end
				return true, cached, grantedTier
			end
		end
	end

	local doneEvent = Instance.new("BindableEvent")
	local resolved = false
	local resultOk = false
	local resultKey = nil
	local resultTier = nil

	local backdrop = _I.createInstance("Frame", {
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = Color3.fromRGB(4, 6, 12),
		BackgroundTransparency = 1,
		ZIndex = 300,
		Parent = ScreenGui,
	})

	local modalShell = _I.createInstance("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(400, 240),
		BackgroundTransparency = 1,
		ZIndex = 301,
		Parent = backdrop,
	})

	local modalScale = _I.createInstance("UIScale", { Scale = 0.93, Parent = modalShell })

	local modal = _I.createInstance("CanvasGroup", {
		Size = UDim2.fromScale(1, 1),
		Position = UDim2.fromOffset(0, 12),
		GroupTransparency = 1,
		ZIndex = 301,
		Parent = modalShell,
	}, {
		_I.createInstance("UICorner", { CornerRadius = UDim.new(0, 12) }),
	})
	_I.bindTheme(modal, "BackgroundColor3", "Background")

	local modalStrokeFrame = _I.createInstance("Frame", {
		Size = UDim2.fromScale(1, 1),
		Position = UDim2.fromOffset(0, 12),
		BackgroundTransparency = 1,
		ZIndex = 302,
		Parent = modalShell,
	}, {
		_I.createInstance("UICorner", { CornerRadius = UDim.new(0, 12) }),
	})
	local modalStroke = _I.createInstance("UIStroke", { Thickness = 1, Transparency = 1, Parent = modalStrokeFrame })
	_I.bindTheme(modalStroke, "Color", "Border")

	local topAccent = _I.createInstance("Frame", {
		Size = UDim2.new(1, 0, 0, 2),
		BorderSizePixel = 0,
		Parent = modal,
	})
	_I.bindTheme(topAccent, "BackgroundColor3", "Accent")
	_I.createInstance("UIGradient", {
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0.85),
			NumberSequenceKeypoint.new(0.2, 0),
			NumberSequenceKeypoint.new(0.8, 0),
			NumberSequenceKeypoint.new(1, 0.85),
		}),
		Parent = topAccent,
	})

	local content = _I.createInstance("Frame", {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Parent = modal,
	}, {
		_I.createInstance("UIPadding", {
			PaddingTop = UDim.new(0, 20),
			PaddingBottom = UDim.new(0, 20),
			PaddingLeft = UDim.new(0, 22),
			PaddingRight = UDim.new(0, 22),
		}),
	})

	local headerRow = _I.createInstance("Frame", {
		Size = UDim2.new(1, 0, 0, 38),
		BackgroundTransparency = 1,
		Parent = content,
	})

	local iconBox = _I.createInstance("Frame", {
		Size = UDim2.fromOffset(36, 36),
		Parent = headerRow,
	}, {
		_I.createInstance("UICorner", { CornerRadius = UDim.new(0, 9) }),
	})
	_I.bindTheme(iconBox, "BackgroundColor3", "SurfaceAlt")
	local keyIcon = _I.createInstance("ImageLabel", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(18, 18),
		BackgroundTransparency = 1,
		Parent = iconBox,
	})
	_I.bindTheme(keyIcon, "ImageColor3", "Accent")
	_I.applyIcon(keyIcon, options.Icon or "key")

	local titleLbl = _I.createInstance("TextLabel", {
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
	_I.bindTheme(titleLbl, "TextColor3", "Text")

	local subLbl = _I.createInstance("TextLabel", {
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
	_I.bindTheme(subLbl, "TextColor3", "SubText")

	local closeBtn = _I.createInstance("TextButton", {
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, 0, 0, 4),
		Size = UDim2.fromOffset(26, 26),
		Font = Enum.Font.GothamBold,
		TextSize = 12,
		Text = "X",
		AutoButtonColor = false,
		Parent = headerRow,
	}, {
		_I.createInstance("UICorner", { CornerRadius = UDim.new(0, 6) }),
	})
	_I.bindTheme(closeBtn, "BackgroundColor3", "SurfaceAlt")
	_I.bindTheme(closeBtn, "TextColor3", "SubText")

	local inputBox = _I.createInstance("TextBox", {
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
		_I.createInstance("UICorner", { CornerRadius = UDim.new(0, 8) }),
		_I.createInstance("UIPadding", { PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12) }),
	})
	_I.bindTheme(inputBox, "BackgroundColor3", "Surface")
	_I.bindTheme(inputBox, "TextColor3", "Text")
	_I.bindTheme(inputBox, "PlaceholderColor3", "Muted")
	local inputStroke = _I.createInstance("UIStroke", {
		Thickness = 1,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		Parent = inputBox,
	})
	_I.bindTheme(inputStroke, "Color", "Border")

	inputBox.Focused:Connect(function()
		_I.tween(inputStroke, 0.18, { Color = self.Theme.Accent })
	end)
	inputBox.FocusLost:Connect(function()
		_I.tween(inputStroke, 0.18, { Color = self.Theme.Border })
	end)

	local statusLbl = _I.createInstance("TextLabel", {
		Position = UDim2.fromOffset(0, 104),
		Size = UDim2.new(1, 0, 0, 18),
		BackgroundTransparency = 1,
		Font = Enum.Font.Gotham,
		TextSize = 12,
		TextXAlignment = Enum.TextXAlignment.Left,
		Text = provider and ("Provider: " .. tostring(provider)) or "",
		Parent = content,
	})
	_I.bindTheme(statusLbl, "TextColor3", "SubText")

	local btnRow = _I.createInstance("Frame", {
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.fromScale(0, 1),
		Size = UDim2.new(1, 0, 0, 38),
		BackgroundTransparency = 1,
		Parent = content,
	})

	local hasGetKey = (type(options.GetKeyUrl) == "string" and options.GetKeyUrl ~= "") or type(options.GetKeyCallback) == "function"
	local verifyBtn = _I.createInstance("TextButton", {
		Size = hasGetKey and UDim2.new(0.56, -4, 1, 0) or UDim2.fromScale(1, 1),
		Font = Enum.Font.GothamBold,
		TextSize = 13,
		Text = "Verify Key",
		AutoButtonColor = false,
		Parent = btnRow,
	}, {
		_I.createInstance("UICorner", { CornerRadius = UDim.new(0, 8) }),
	})
	_I.bindTheme(verifyBtn, "BackgroundColor3", "Accent")
	_I.bindTheme(verifyBtn, "TextColor3", "Text")

	if hasGetKey then
		local getKeyBtn = _I.createInstance("TextButton", {
			AnchorPoint = Vector2.new(1, 0),
			Position = UDim2.fromScale(1, 0),
			Size = UDim2.new(0.44, -4, 1, 0),
			Font = Enum.Font.GothamMedium,
			TextSize = 13,
			Text = options.GetKeyText or "Get Key",
			AutoButtonColor = false,
			Parent = btnRow,
		}, {
			_I.createInstance("UICorner", { CornerRadius = UDim.new(0, 8) }),
		})
		_I.bindTheme(getKeyBtn, "BackgroundColor3", "Control")
		_I.bindTheme(getKeyBtn, "TextColor3", "Text")
		local gkStroke = _I.createInstance("UIStroke", {
			Thickness = 1,
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
			Parent = getKeyBtn,
		})
		_I.bindTheme(gkStroke, "Color", "Border")

		getKeyBtn.MouseButton1Click:Connect(function()
			if type(options.GetKeyCallback) == "function" then
				task.spawn(options.GetKeyCallback)
			elseif type(options.GetKeyUrl) == "string" and options.GetKeyUrl ~= "" then
				_I.copyToClipboard(options.GetKeyUrl)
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

	_I.tween(backdrop, 0.26, { BackgroundTransparency = 0.45 })
	_I.tween(modalScale, 0.28, { Scale = 1 })
	_I.tween(modal, 0.26, { GroupTransparency = 0, Position = UDim2.fromOffset(0, 0) })
	_I.tween(modalStrokeFrame, 0.26, { Position = UDim2.fromOffset(0, 0) })
	_I.tween(modalStroke, 0.26, { Transparency = 0 })

	local function closeModal(ok, key, tier)
		if resolved then
			return
		end
		resolved = true
		resultOk = ok
		resultKey = key
		resultTier = tier
		_I.tween(backdrop, 0.2, { BackgroundTransparency = 1 })
		_I.tween(modalScale, 0.2, { Scale = 0.94 })
		_I.tween(modal, 0.2, { GroupTransparency = 1, Position = UDim2.fromOffset(0, 10) })
		_I.tween(modalStrokeFrame, 0.2, { Position = UDim2.fromOffset(0, 10) })
		_I.tween(modalStroke, 0.2, { Transparency = 1 })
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
			_I.tween(modalShell, 0.04, { Position = base + UDim2.fromOffset(offset, 0) }, Enum.EasingStyle.Sine)
			task.wait(0.04)
		end
	end

	closeBtn.MouseButton1Click:Connect(function()
		closeModal(false, nil, nil)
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
			local valid, msg, grantedTier = Auth:Verify(provider, candidate, options)
			sendAuthHooks(candidate, valid)
			if valid then
				if saveKey then
					self:SetConfigFolder(self.ConfigFolder)
					FS.WriteFile(keyFile, candidate)
				end
				if grantedTier then
					self:SetAccessTier(grantedTier, { Key = candidate })
				end
				statusLbl.Text = msg or "Access granted"
				statusLbl.TextColor3 = self.Theme.Success
				verifyBtn.Text = "Verified"
				_I.tween(verifyBtn, 0.2, { BackgroundColor3 = self.Theme.Success })
				task.wait(0.32)
				closeModal(true, candidate, grantedTier)
				if type(options.OnSuccess) == "function" then
					task.spawn(options.OnSuccess, candidate, grantedTier)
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
	return resultOk, resultKey, resultTier
end

-- draggable floating hud widget framework
function Library:CreateWidget(options)
	options = options or {}
	local width = options.Width or 220
	local visible = options.Visible ~= false
	local draggable = options.Draggable ~= false

	local Widget = {
		Visible = visible,
		Destroyed = false,
		_rows = {},
		_conns = {},
	}

	local shell = _I.createInstance("Frame", {
		Name = "Widget_" .. tostring(options.Title or "HUD"),
		Position = options.Position or UDim2.fromOffset(18, 60),
		Size = UDim2.fromOffset(width, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = 1,
		Visible = visible,
		ZIndex = 165,
		Parent = WidgetLayer,
	})

	local card = _I.createInstance("CanvasGroup", {
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		GroupTransparency = visible and 0 or 1,
		Parent = shell,
	}, {
		_I.createInstance("UICorner", { CornerRadius = UDim.new(0, 9) }),
	})
	_I.bindTheme(card, "BackgroundColor3", "Surface")

	local stroke = _I.createInstance("UIStroke", {
		Thickness = 1,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		Parent = card,
	})
	_I.bindTheme(stroke, "Color", "Border")

	local topAccent = _I.createInstance("Frame", {
		Size = UDim2.new(1, 0, 0, 2),
		BorderSizePixel = 0,
		Parent = card,
	})
	_I.bindTheme(topAccent, "BackgroundColor3", "Accent")

	local header = _I.createInstance("Frame", {
		Position = UDim2.fromOffset(0, 2),
		Size = UDim2.new(1, 0, 0, 28),
		BackgroundTransparency = 1,
		Parent = card,
	})

	local iconImg = _I.createInstance("ImageLabel", {
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 10, 0.5, 0),
		Size = UDim2.fromOffset(14, 14),
		BackgroundTransparency = 1,
		Parent = header,
	})
	_I.bindTheme(iconImg, "ImageColor3", "Accent")
	local hasIcon = _I.applyIcon(iconImg, options.Icon or "activity")
	iconImg.Visible = hasIcon

	local titleLbl = _I.createInstance("TextLabel", {
		Position = UDim2.fromOffset(hasIcon and 30 or 10, 0),
		Size = UDim2.new(1, -(hasIcon and 40 or 20), 1, 0),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamBold,
		TextSize = 12,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		Text = options.Title or "Widget",
		Parent = header,
	})
	_I.bindTheme(titleLbl, "TextColor3", "Text")

	local sep = _I.createInstance("Frame", {
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.new(0, 10, 1, 0),
		Size = UDim2.new(1, -20, 0, 1),
		BorderSizePixel = 0,
		Parent = header,
	})
	_I.bindTheme(sep, "BackgroundColor3", "Border")

	local body = _I.createInstance("Frame", {
		Position = UDim2.fromOffset(0, 30),
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = 1,
		Parent = card,
	}, {
		_I.createInstance("UIPadding", {
			PaddingTop = UDim.new(0, 7),
			PaddingBottom = UDim.new(0, 9),
			PaddingLeft = UDim.new(0, 10),
			PaddingRight = UDim.new(0, 10),
		}),
		_I.createInstance("UIListLayout", {
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, 5),
		}),
	})

	if draggable then
		local dragging = false
		local dragStart = nil
		local startPos = nil
		header.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 then
				dragging = true
				dragStart = input.Position
				startPos = shell.Position
			end
		end)
		table.insert(Widget._conns, Services.UserInputService.InputChanged:Connect(function(input)
			if dragging and input.UserInputType == Enum.UserInputType.MouseMovement and dragStart then
				local delta = input.Position - dragStart
				shell.Position = UDim2.new(
					startPos.X.Scale,
					startPos.X.Offset + delta.X,
					startPos.Y.Scale,
					startPos.Y.Offset + delta.Y
				)
			end
		end))
		table.insert(Widget._conns, Services.UserInputService.InputEnded:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 then
				dragging = false
			end
		end))
	end

	Widget.Frame = shell
	Widget.Body = body

	function Widget:SetTitle(txt)
		titleLbl.Text = tostring(txt)
	end

	function Widget:SetPosition(pos)
		shell.Position = pos
	end

	function Widget:SetVisible(state)
		self.Visible = state and true or false
		if self.Visible then
			shell.Visible = true
			_I.tween(card, 0.2, { GroupTransparency = 0 })
		else
			_I.tween(card, 0.18, { GroupTransparency = 1 })
			task.delay(0.2, function()
				if not self.Visible and shell and shell.Parent then
					shell.Visible = false
				end
			end)
		end
	end

	function Widget:SetRow(key, label, value, colorKey)
		local row = self._rows[key]
		if not row then
			local rowFrame = _I.createInstance("Frame", {
				Size = UDim2.new(1, 0, 0, 16),
				BackgroundTransparency = 1,
				Parent = body,
			})
			local leftLbl = _I.createInstance("TextLabel", {
				Size = UDim2.new(0.58, 0, 1, 0),
				BackgroundTransparency = 1,
				Font = Enum.Font.Gotham,
				TextSize = 11,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextTruncate = Enum.TextTruncate.AtEnd,
				Parent = rowFrame,
			})
			_I.bindTheme(leftLbl, "TextColor3", "SubText")
			local rightLbl = _I.createInstance("TextLabel", {
				Position = UDim2.new(0.58, 0, 0, 0),
				Size = UDim2.new(0.42, 0, 1, 0),
				BackgroundTransparency = 1,
				Font = Enum.Font.GothamMedium,
				TextSize = 11,
				TextXAlignment = Enum.TextXAlignment.Right,
				TextTruncate = Enum.TextTruncate.AtEnd,
				Parent = rowFrame,
			})
			_I.bindTheme(rightLbl, "TextColor3", "Text")
			row = { Frame = rowFrame, Left = leftLbl, Right = rightLbl }
			self._rows[key] = row
		end
		row.Left.Text = tostring(label or key)
		row.Right.Text = tostring(value or "")
		if colorKey and Library.Theme[colorKey] then
			row.Right.TextColor3 = Library.Theme[colorKey]
		elseif typeof(colorKey) == "Color3" then
			row.Right.TextColor3 = colorKey
		else
			row.Right.TextColor3 = Library.Theme.Text
		end
		return row
	end

	function Widget:RemoveRow(key)
		local row = self._rows[key]
		if row then
			if row.Frame and row.Frame.Parent then
				row.Frame:Destroy()
			end
			self._rows[key] = nil
		end
	end

	function Widget:ClearRows()
		for k, row in pairs(self._rows) do
			if row.Frame and row.Frame.Parent then
				row.Frame:Destroy()
			end
			self._rows[k] = nil
		end
	end

	if type(options.OnUpdate) == "function" then
		local interval = options.UpdateInterval or 0.25
		local elapsed = interval
		table.insert(Widget._conns, Services.RunService.Heartbeat:Connect(function(dt)
			if Widget.Destroyed or Library.Unloaded or not Widget.Visible then
				return
			end
			elapsed += dt
			if elapsed >= interval then
				local step = elapsed
				elapsed = 0
				pcall(options.OnUpdate, step, Widget)
			end
		end))
	end

	function Widget:Destroy()
		if self.Destroyed then
			return
		end
		self.Destroyed = true
		for _, c in ipairs(self._conns) do
			pcall(function()
				c:Disconnect()
			end)
		end
		table.clear(self._conns)
		if shell and shell.Parent then
			shell:Destroy()
		end
	end

	table.insert(self._widgets, Widget)
	return Widget
end

function Library:CreateStatsWidget(options)
	options = options or {}
	local metrics = options.Metrics or { "FPS", "Ping", "Players", "Memory" }
	local startClock = os.clock()
	local frames = 0
	local lastFpsTick = os.clock()
	local currentFps = 60

	local widget = self:CreateWidget({
		Title = options.Title or "Performance",
		Icon = options.Icon or "activity",
		Position = options.Position or UDim2.fromOffset(18, 56),
		Width = options.Width or 210,
		Visible = options.Visible,
		UpdateInterval = options.UpdateInterval or 0.4,
		OnUpdate = function(_, w)
			for _, m in ipairs(metrics) do
				if m == "FPS" then
					local col = currentFps >= 50 and "Success" or (currentFps >= 30 and "Warning" or "Danger")
					w:SetRow("fps", "FPS", tostring(currentFps), col)
				elseif m == "Ping" then
					local ping = 0
					pcall(function()
						ping = math.floor(Services.Stats.Network.ServerStatsItem["Data Ping"]:GetValue() + 0.5)
					end)
					local col = ping <= 80 and "Success" or (ping <= 150 and "Warning" or "Danger")
					w:SetRow("ping", "Ping", tostring(ping) .. " ms", col)
				elseif m == "Players" then
					w:SetRow("players", "Players", tostring(#Services.Players:GetPlayers()) .. "/" .. tostring(Services.Players.MaxPlayers))
				elseif m == "Memory" then
					local mem = 0
					pcall(function()
						mem = math.floor(Services.Stats:GetTotalMemoryUsageMb() + 0.5)
					end)
					w:SetRow("mem", "Memory", tostring(mem) .. " MB")
				elseif m == "Time" then
					local sec = math.floor(os.clock() - startClock)
					w:SetRow("time", "Session", string.format("%02d:%02d", math.floor(sec / 60), sec % 60))
				end
			end
		end,
	})

	table.insert(widget._conns, Services.RunService.Heartbeat:Connect(function()
		frames += 1
		local now = os.clock()
		if now - lastFpsTick >= 0.5 then
			currentFps = math.floor(frames / (now - lastFpsTick) + 0.5)
			frames = 0
			lastFpsTick = now
		end
	end))

	return widget
end

function Library:CreateProximityWidget(options)
	options = options or {}
	local maxPlayers = options.MaxPlayers or 4
	local alertDist = options.AlertDistance or 45
	local unit = options.Unit or "m"
	local scaleFactor = (unit == "m") and 0.28 or 1

	return self:CreateWidget({
		Title = options.Title or "Nearby Players",
		Icon = options.Icon or "radar",
		Position = options.Position or UDim2.fromOffset(18, 195),
		Width = options.Width or 230,
		Visible = options.Visible,
		UpdateInterval = options.UpdateInterval or 0.25,
		OnUpdate = function(_, w)
			local lp = Services.Players.LocalPlayer
			local myChar = lp and lp.Character
			local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
			if not myRoot then
				w:ClearRows()
				w:SetRow("status", "Status", "No Character", "Muted")
				return
			end
			local list = {}
			for _, plr in ipairs(Services.Players:GetPlayers()) do
				if plr ~= lp and plr.Character then
					local root = plr.Character:FindFirstChild("HumanoidRootPart")
					if root then
						local studs = (root.Position - myRoot.Position).Magnitude
						table.insert(list, { Player = plr, Distance = studs * scaleFactor })
					end
				end
			end
			table.sort(list, function(a, b)
				return a.Distance < b.Distance
			end)
			w:ClearRows()
			if #list == 0 then
				w:SetRow("empty", "Radar", "No Players", "Muted")
				return
			end
			local count = math.min(maxPlayers, #list)
			for i = 1, count do
				local item = list[i]
				local col = item.Distance <= alertDist and "Danger" or (item.Distance <= alertDist * 2 and "Warning" or "Success")
				w:SetRow("p_" .. tostring(i), item.Player.DisplayName, string.format("%.1f %s", item.Distance, unit), col)
			end
		end,
	})
end

function Library:CreatePlayerCardWidget(options)
	options = options or {}
	local widget = self:CreateWidget({
		Title = options.Title or "Player Card",
		Icon = options.Icon or "user",
		Position = options.Position or UDim2.fromOffset(18, 345),
		Width = options.Width or 230,
		Visible = options.Visible,
	})

	local profileRow = _I.createInstance("Frame", {
		Size = UDim2.new(1, 0, 0, 44),
		BackgroundTransparency = 1,
		LayoutOrder = -10,
		Parent = widget.Body,
	})

	local avatarImg = _I.createInstance("ImageLabel", {
		Size = UDim2.fromOffset(40, 40),
		Position = UDim2.fromOffset(0, 2),
		BackgroundTransparency = 0,
		Parent = profileRow,
	}, {
		_I.createInstance("UICorner", { CornerRadius = UDim.new(1, 0) }),
	})
	_I.bindTheme(avatarImg, "BackgroundColor3", "Control")
	local avStroke = _I.createInstance("UIStroke", { Thickness = 1.5, Parent = avatarImg })
	_I.bindTheme(avStroke, "Color", "Accent")

	local nameLbl = _I.createInstance("TextLabel", {
		Position = UDim2.fromOffset(48, 4),
		Size = UDim2.new(1, -48, 0, 18),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamBold,
		TextSize = 12,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		Text = "Unknown",
		Parent = profileRow,
	})
	_I.bindTheme(nameLbl, "TextColor3", "Text")

	local subLbl = _I.createInstance("TextLabel", {
		Position = UDim2.fromOffset(48, 22),
		Size = UDim2.new(1, -48, 0, 15),
		BackgroundTransparency = 1,
		Font = Enum.Font.Gotham,
		TextSize = 11,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		Text = "@player",
		Parent = profileRow,
	})
	_I.bindTheme(subLbl, "TextColor3", "SubText")

	function widget:SetPlayer(target)
		local userId = nil
		local display = "Unknown"
		local handle = ""
		if typeof(target) == "Instance" and target:IsA("Player") then
			userId = target.UserId
			display = target.DisplayName
			handle = "@" .. target.Name
		elseif type(target) == "number" then
			userId = target
			display = "User " .. tostring(target)
			handle = "ID " .. tostring(target)
		elseif type(target) == "string" and target ~= "" then
			local found = Services.Players:FindFirstChild(target)
			if found and found:IsA("Player") then
				userId = found.UserId
				display = found.DisplayName
				handle = "@" .. found.Name
			else
				display = target
				handle = "@" .. target
				task.spawn(function()
					local ok, uid = pcall(Services.Players.GetUserIdFromNameAsync, Services.Players, target)
					if ok and uid then
						widget:SetPlayer(uid)
					end
				end)
			end
		end
		nameLbl.Text = display
		subLbl.Text = handle
		if userId and userId > 0 then
			task.spawn(function()
				local ok, content = pcall(
					Services.Players.GetUserThumbnailAsync,
					Services.Players,
					userId,
					Enum.ThumbnailType.HeadShot,
					Enum.ThumbnailSize.Size150x150
				)
				if ok and content and avatarImg and avatarImg.Parent then
					avatarImg.Image = content
				end
			end)
		end
	end

	if options.Player or Services.Players.LocalPlayer then
		widget:SetPlayer(options.Player or Services.Players.LocalPlayer)
	end
	return widget
end

local WatermarkFrame = _I.createInstance("CanvasGroup", {
	Name = "Watermark",
	Position = UDim2.fromOffset(18, 18),
	Size = UDim2.fromOffset(0, 30),
	AutomaticSize = Enum.AutomaticSize.X,
	GroupTransparency = 1,
	Visible = false,
	ZIndex = 180,
	Parent = ScreenGui,
}, {
	_I.createInstance("UICorner", { CornerRadius = UDim.new(0, 8) }),
	_I.createInstance("UIPadding", {
		PaddingLeft = UDim.new(0, 12),
		PaddingRight = UDim.new(0, 12),
	}),
})
_I.bindTheme(WatermarkFrame, "BackgroundColor3", "Surface")
local wmStroke = _I.createInstance("UIStroke", {
	Thickness = 1,
	ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
	Parent = WatermarkFrame,
})
_I.bindTheme(wmStroke, "Color", "Border")

local wmDot = _I.createInstance("Frame", {
	AnchorPoint = Vector2.new(0, 0.5),
	Position = UDim2.new(0, 0, 0.5, 0),
	Size = UDim2.fromOffset(7, 7),
	Parent = WatermarkFrame,
}, {
	_I.createInstance("UICorner", { CornerRadius = UDim.new(1, 0) }),
})
_I.bindTheme(wmDot, "BackgroundColor3", "Accent")

local wmLabel = _I.createInstance("TextLabel", {
	Position = UDim2.fromOffset(14, 0),
	Size = UDim2.new(0, 0, 1, 0),
	AutomaticSize = Enum.AutomaticSize.X,
	BackgroundTransparency = 1,
	Font = Enum.Font.GothamMedium,
	TextSize = 12,
	Text = "Hui-Gui",
	Parent = WatermarkFrame,
})
_I.bindTheme(wmLabel, "TextColor3", "Text")

function Library:SetWatermark(text, visible)
	if text ~= nil then
		wmLabel.Text = tostring(text)
	end
	if visible ~= nil then
		if visible then
			WatermarkFrame.Visible = true
			_I.tween(WatermarkFrame, 0.22, { GroupTransparency = 0 })
		else
			_I.tween(WatermarkFrame, 0.18, { GroupTransparency = 1 })
			task.delay(0.2, function()
				if WatermarkFrame and WatermarkFrame.GroupTransparency > 0.95 then
					WatermarkFrame.Visible = false
				end
			end)
		end
	end
end

local KeybindListFrame = _I.createInstance("CanvasGroup", {
	Name = "KeybindList",
	Position = UDim2.new(1, -222, 0.5, -80),
	Size = UDim2.fromOffset(204, 0),
	AutomaticSize = Enum.AutomaticSize.Y,
	GroupTransparency = 1,
	Visible = false,
	ZIndex = 175,
	Parent = ScreenGui,
}, {
	_I.createInstance("UICorner", { CornerRadius = UDim.new(0, 8) }),
	_I.createInstance("UIPadding", {
		PaddingTop = UDim.new(0, 8),
		PaddingBottom = UDim.new(0, 8),
		PaddingLeft = UDim.new(0, 10),
		PaddingRight = UDim.new(0, 10),
	}),
})
_I.bindTheme(KeybindListFrame, "BackgroundColor3", "Surface")
local kbListStroke = _I.createInstance("UIStroke", {
	Thickness = 1,
	ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
	Parent = KeybindListFrame,
})
_I.bindTheme(kbListStroke, "Color", "Border")

_I.createInstance("UIListLayout", {
	SortOrder = Enum.SortOrder.LayoutOrder,
	Padding = UDim.new(0, 5),
	Parent = KeybindListFrame,
})

local kbHeader = _I.createInstance("TextLabel", {
	Size = UDim2.new(1, 0, 0, 16),
	BackgroundTransparency = 1,
	Font = Enum.Font.GothamBold,
	TextSize = 12,
	TextXAlignment = Enum.TextXAlignment.Left,
	Text = "Active Keybinds",
	LayoutOrder = 0,
	Parent = KeybindListFrame,
})
_I.bindTheme(kbHeader, "TextColor3", "Accent")

function _I.refreshKeybindList()
	for _, child in ipairs(KeybindListFrame:GetChildren()) do
		if child:IsA("Frame") then
			child:Destroy()
		end
	end
	for idx, kb in ipairs(Library._keybinds) do
		if kb.Active and kb.Key ~= nil then
			local row = _I.createInstance("Frame", {
				Size = UDim2.new(1, 0, 0, 16),
				BackgroundTransparency = 1,
				LayoutOrder = idx,
				Parent = KeybindListFrame,
			})
			local left = _I.createInstance("TextLabel", {
				Size = UDim2.new(0.65, 0, 1, 0),
				BackgroundTransparency = 1,
				Font = Enum.Font.Gotham,
				TextSize = 11,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextTruncate = Enum.TextTruncate.AtEnd,
				Text = kb.Title,
				Parent = row,
			})
			_I.bindTheme(left, "TextColor3", "Text")
			local right = _I.createInstance("TextLabel", {
				Size = UDim2.new(0.35, 0, 1, 0),
				Position = UDim2.new(0.65, 0, 0, 0),
				BackgroundTransparency = 1,
				Font = Enum.Font.GothamMedium,
				TextSize = 11,
				TextXAlignment = Enum.TextXAlignment.Right,
				Text = "[" .. kb.KeyName .. "]",
				Parent = row,
			})
			_I.bindTheme(right, "TextColor3", "SubText")
		end
	end
end

function Library:SetKeybindListVisible(visible)
	if visible then
		_I.refreshKeybindList()
		KeybindListFrame.Visible = true
		_I.tween(KeybindListFrame, 0.22, { GroupTransparency = 0 })
	else
		_I.tween(KeybindListFrame, 0.18, { GroupTransparency = 1 })
		task.delay(0.2, function()
			if KeybindListFrame and KeybindListFrame.GroupTransparency > 0.95 then
				KeybindListFrame.Visible = false
			end
		end)
	end
end

function _I.formatKeyName(input)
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

function _I.openColorPickerPopup(anchorBtn, currentColor, onChanged)
	_I.closeActivePopup()

	local h, s, v = Color3.toHSV(currentColor)
	local overlayPos = OverlayLayer.AbsolutePosition
	local anchorPos = anchorBtn.AbsolutePosition
	local anchorSize = anchorBtn.AbsoluteSize

	local popupW, popupH = 224, 212
	local screenSize = OverlayLayer.AbsoluteSize
	local px = math.clamp(anchorPos.X - overlayPos.X - popupW + anchorSize.X, 8, math.max(8, screenSize.X - popupW - 8))
	local py = math.clamp(anchorPos.Y - overlayPos.Y + anchorSize.Y + 6, 8, math.max(8, screenSize.Y - popupH - 8))

	local frame = _I.createInstance("CanvasGroup", {
		Position = UDim2.fromOffset(px, py),
		Size = UDim2.fromOffset(popupW, popupH),
		GroupTransparency = 1,
		ZIndex = 220,
		Parent = OverlayLayer,
	}, {
		_I.createInstance("UICorner", { CornerRadius = UDim.new(0, 9) }),
		_I.createInstance("UIPadding", {
			PaddingTop = UDim.new(0, 10),
			PaddingBottom = UDim.new(0, 10),
			PaddingLeft = UDim.new(0, 10),
			PaddingRight = UDim.new(0, 10),
		}),
	})
	_I.bindTheme(frame, "BackgroundColor3", "Surface")
	local stroke = _I.createInstance("UIStroke", {
		Thickness = 1,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		Parent = frame,
	})
	_I.bindTheme(stroke, "Color", "Border")

	local scale = _I.createInstance("UIScale", { Scale = 0.94, Parent = frame })
	_I.tween(scale, 0.18, { Scale = 1 })
	_I.tween(frame, 0.18, { GroupTransparency = 0 })

	local svBox = _I.createInstance("TextButton", {
		Text = "",
		AutoButtonColor = false,
		Size = UDim2.new(1, -24, 0, 140),
		BackgroundColor3 = Color3.fromHSV(h, 1, 1),
		ZIndex = 221,
		Parent = frame,
	}, {
		_I.createInstance("UICorner", { CornerRadius = UDim.new(0, 6) }),
	})

	local whiteLayer = _I.createInstance("Frame", {
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = Color3.new(1, 1, 1),
		ZIndex = 222,
		Parent = svBox,
	}, {
		_I.createInstance("UICorner", { CornerRadius = UDim.new(0, 6) }),
		_I.createInstance("UIGradient", {
			Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 0),
				NumberSequenceKeypoint.new(1, 1),
			}),
		}),
	})

	_I.createInstance("Frame", {
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = Color3.new(0, 0, 0),
		ZIndex = 223,
		Parent = whiteLayer,
	}, {
		_I.createInstance("UICorner", { CornerRadius = UDim.new(0, 6) }),
		_I.createInstance("UIGradient", {
			Rotation = 90,
			Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 1),
				NumberSequenceKeypoint.new(1, 0),
			}),
		}),
	})

	local svCursor = _I.createInstance("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(s, 1 - v),
		Size = UDim2.fromOffset(10, 10),
		BackgroundColor3 = Color3.new(1, 1, 1),
		ZIndex = 225,
		Parent = svBox,
	}, {
		_I.createInstance("UICorner", { CornerRadius = UDim.new(1, 0) }),
		_I.createInstance("UIStroke", { Color = Color3.new(0, 0, 0), Thickness = 1.5 }),
	})

	local hueBar = _I.createInstance("TextButton", {
		Text = "",
		AutoButtonColor = false,
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, 0, 0, 0),
		Size = UDim2.new(0, 16, 0, 140),
		BackgroundColor3 = Color3.new(1, 1, 1),
		ZIndex = 221,
		Parent = frame,
	}, {
		_I.createInstance("UICorner", { CornerRadius = UDim.new(0, 6) }),
		_I.createInstance("UIGradient", {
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

	local hueCursor = _I.createInstance("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, h, 0),
		Size = UDim2.new(1, 4, 0, 4),
		BackgroundColor3 = Color3.new(1, 1, 1),
		ZIndex = 225,
		Parent = hueBar,
	}, {
		_I.createInstance("UICorner", { CornerRadius = UDim.new(1, 0) }),
		_I.createInstance("UIStroke", { Color = Color3.new(0, 0, 0), Thickness = 1 }),
	})

	local hexInput = _I.createInstance("TextBox", {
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
		_I.createInstance("UICorner", { CornerRadius = UDim.new(0, 6) }),
	})
	_I.bindTheme(hexInput, "BackgroundColor3", "Control")
	_I.bindTheme(hexInput, "TextColor3", "Text")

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

	local moveConn = Services.UserInputService.InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement then
			if draggingSV then
				sampleSV(input.Position)
			elseif draggingHue then
				sampleHue(input.Position)
			end
		end
	end)
	local endConn = Services.UserInputService.InputEnded:Connect(function(input)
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
				_I.tween(frame, 0.14, { GroupTransparency = 1 })
				task.delay(0.15, function()
					if frame and frame.Parent then
						frame:Destroy()
					end
				end)
			end
		end,
	}
end

_I._tierCallbacks = {}
_I._viewports = {}

local baseRefreshTierLocks = _I.refreshTierLocks
function _I.refreshTierLocks()
	baseRefreshTierLocks()
	for _, fn in ipairs(_I._tierCallbacks) do
		pcall(fn)
	end
end

-- overlay intercepts input on paid features until active tier meets requirement
function _I.applyTierLock(container, requiredTier, featureName, cornerRadius)
	if requiredTier == nil or requiredTier == false or requiredTier == "" then
		return nil
	end
	local tierText = (requiredTier == true and "PAID") or string.upper(tostring(requiredTier))
	local overlay = _I.createInstance("TextButton", {
		Name = "TierLockOverlay",
		Text = "",
		AutoButtonColor = false,
		Active = true,
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 0.34,
		Visible = not Library:HasAccess(requiredTier),
		ZIndex = 45,
		Parent = container,
	}, {
		_I.createInstance("UICorner", { CornerRadius = UDim.new(0, cornerRadius or 8) }),
	})
	_I.bindTheme(overlay, "BackgroundColor3", "Background")

	local pill = _I.createInstance("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.new(0, 0, 0, 22),
		AutomaticSize = Enum.AutomaticSize.X,
		ZIndex = 46,
		Parent = overlay,
	}, {
		_I.createInstance("UICorner", { CornerRadius = UDim.new(0, 6) }),
		_I.createInstance("UIPadding", { PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8) }),
		_I.createInstance("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			Padding = UDim.new(0, 5),
		}),
	})
	_I.bindTheme(pill, "BackgroundColor3", "SurfaceAlt")
	local pillStroke = _I.createInstance("UIStroke", {
		Thickness = 1,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		Parent = pill,
	})
	_I.bindTheme(pillStroke, "Color", "Accent")

	local lockImg = _I.createInstance("ImageLabel", {
		Size = UDim2.fromOffset(12, 12),
		BackgroundTransparency = 1,
		ZIndex = 47,
		Parent = pill,
	})
	_I.bindTheme(lockImg, "ImageColor3", "AccentHover")
	_I.applyIcon(lockImg, "lock")

	local lockLbl = _I.createInstance("TextLabel", {
		Size = UDim2.new(0, 0, 1, 0),
		AutomaticSize = Enum.AutomaticSize.X,
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamBold,
		TextSize = 10,
		Text = tierText,
		ZIndex = 47,
		Parent = pill,
	})
	_I.bindTheme(lockLbl, "TextColor3", "Text")

	overlay.MouseButton1Click:Connect(function()
		Library:OpenUpgradeModal(requiredTier, featureName)
	end)

	table.insert(Library._tierLocks, {
		Overlay = overlay,
		RequiredTier = requiredTier,
	})
	return overlay
end

local function resolveTargetPlayer(target)
	if typeof(target) == "Instance" and target:IsA("Player") then
		return target, target.UserId, target.DisplayName, "@" .. target.Name
	elseif type(target) == "number" then
		local found = Services.Players:GetPlayerByUserId(target)
		if found then
			return found, found.UserId, found.DisplayName, "@" .. found.Name
		end
		return nil, target, "User " .. tostring(target), "ID " .. tostring(target)
	elseif type(target) == "string" and target ~= "" then
		local found = Services.Players:FindFirstChild(target)
		if found and found:IsA("Player") then
			return found, found.UserId, found.DisplayName, "@" .. found.Name
		end
		local ok, uid = pcall(Services.Players.GetUserIdFromNameAsync, Services.Players, target)
		if ok and uid then
			return nil, uid, target, "@" .. target
		end
	end
	local lp = Services.Players.LocalPlayer
	if lp then
		return lp, lp.UserId, lp.DisplayName, "@" .. lp.Name
	end
	return nil, 1, "Guest", "@guest"
end

-- solves motor6d joints and accessory attachments so hair and hats sit on the head inside viewportframe
local function solveModelRig(model)
	local root = model:FindFirstChild("HumanoidRootPart")
		or model.PrimaryPart
		or model:FindFirstChild("UpperTorso")
		or model:FindFirstChild("Torso")
		or model:FindFirstChildWhichIsA("BasePart")
	if not root or not root:IsA("BasePart") then
		return
	end

	model.PrimaryPart = root
	root.CFrame = CFrame.new(0, 0, 0)

	local adj = {}
	for _, desc in ipairs(model:GetDescendants()) do
		if desc:IsA("JointInstance") and desc.Part0 and desc.Part1 then
			adj[desc.Part0] = adj[desc.Part0] or {}
			adj[desc.Part1] = adj[desc.Part1] or {}
			table.insert(adj[desc.Part0], { joint = desc, other = desc.Part1, forward = true })
			table.insert(adj[desc.Part1], { joint = desc, other = desc.Part0, forward = false })
		end
	end

	local visited = { [root] = true }
	local queue = { root }
	local qHead = 1
	while qHead <= #queue do
		local part = queue[qHead]
		qHead += 1
		local edges = adj[part]
		if edges then
			for _, edge in ipairs(edges) do
				local other = edge.other
				if not visited[other] then
					visited[other] = true
					if edge.forward then
						other.CFrame = part.CFrame * edge.joint.C0 * edge.joint.C1:Inverse()
					else
						other.CFrame = part.CFrame * edge.joint.C1 * edge.joint.C0:Inverse()
					end
					table.insert(queue, other)
				end
			end
		end
	end

	local bodyAttachments = {}
	for _, desc in ipairs(model:GetDescendants()) do
		if desc:IsA("Attachment") and desc.Parent and desc.Parent:IsA("BasePart") then
			if not desc:FindFirstAncestorOfClass("Accessory") then
				bodyAttachments[desc.Name] = desc
			end
		end
	end

	for _, desc in ipairs(model:GetDescendants()) do
		if desc:IsA("Accessory") then
			local handle = desc:FindFirstChild("Handle") or desc:FindFirstChildWhichIsA("BasePart")
			if handle and handle:IsA("BasePart") then
				local placed = false
				local rigid = desc:FindFirstChildWhichIsA("RigidConstraint", true)
				if rigid and rigid.Attachment0 and rigid.Attachment1 then
					local a0, a1 = rigid.Attachment0, rigid.Attachment1
					local p0, p1 = a0.Parent, a1.Parent
					if p0 == handle and p1 and p1:IsA("BasePart") then
						handle.CFrame = p1.CFrame * a1.CFrame * a0.CFrame:Inverse()
						placed = true
					elseif p1 == handle and p0 and p0:IsA("BasePart") then
						handle.CFrame = p0.CFrame * a0.CFrame * a1.CFrame:Inverse()
						placed = true
					end
				end

				if not placed then
					for _, child in ipairs(handle:GetChildren()) do
						if child:IsA("Attachment") then
							local targetAtt = bodyAttachments[child.Name]
							if targetAtt and targetAtt.Parent and targetAtt.Parent:IsA("BasePart") then
								handle.CFrame = targetAtt.Parent.CFrame * targetAtt.CFrame * child.CFrame:Inverse()
								placed = true
								break
							end
						end
					end
				end

				if not placed and not visited[handle] then
					local headPart = model:FindFirstChild("Head")
					if headPart and headPart:IsA("BasePart") then
						handle.CFrame = headPart.CFrame * CFrame.new(0, 0.5, 0) * desc.AttachmentPoint:Inverse()
					end
				end
			end
		end
	end
end

function _I.buildAvatar2D(parent, opts)
	opts = opts or {}
	local sizePx = opts.Size or 54
	local shape = opts.Shape or "Circle"
	local thumbType = opts.Type or Enum.ThumbnailType.HeadShot
	if type(thumbType) == "string" then
		local low = string.lower(thumbType)
		if low == "bust" or low == "avatarbust" then
			thumbType = Enum.ThumbnailType.AvatarBust
		elseif low == "full" or low == "body" or low == "avatar" then
			thumbType = Enum.ThumbnailType.AvatarThumbnail
		else
			thumbType = Enum.ThumbnailType.HeadShot
		end
	end
	local thumbSize = opts.ThumbnailSize or Enum.ThumbnailSize.Size180x180
	local showInfo = opts.ShowInfo ~= false

	local card = _I.createInstance("Frame", {
		Size = UDim2.new(1, 0, 0, math.max(sizePx + 14, 62)),
		Parent = parent,
	}, {
		_I.createInstance("UICorner", { CornerRadius = UDim.new(0, 8) }),
		_I.createInstance("UIPadding", {
			PaddingTop = UDim.new(0, 7),
			PaddingBottom = UDim.new(0, 7),
			PaddingLeft = UDim.new(0, 9),
			PaddingRight = UDim.new(0, 9),
		}),
	})
	_I.bindTheme(card, "BackgroundColor3", "SurfaceAlt")
	local st = _I.createInstance("UIStroke", {
		Thickness = 1,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		Parent = card,
	})
	_I.bindTheme(st, "Color", "Border")

	local img = _I.createInstance("ImageLabel", {
		AnchorPoint = showInfo and Vector2.new(0, 0.5) or Vector2.new(0.5, 0.5),
		Position = showInfo and UDim2.new(0, 0, 0.5, 0) or UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(sizePx, sizePx),
		ScaleType = Enum.ScaleType.Fit,
		Parent = card,
	}, {
		_I.createInstance("UICorner", { CornerRadius = shape == "Circle" and UDim.new(1, 0) or UDim.new(0, 8) }),
	})
	_I.bindTheme(img, "BackgroundColor3", "Control")
	local imgStroke = _I.createInstance("UIStroke", { Thickness = 1.5, Parent = img })
	_I.bindTheme(imgStroke, "Color", "Accent")

	local nameLbl, subLbl, metaLbl
	if showInfo then
		local textX = sizePx + 12
		nameLbl = _I.createInstance("TextLabel", {
			Position = UDim2.fromOffset(textX, 4),
			Size = UDim2.new(1, -textX, 0, 18),
			BackgroundTransparency = 1,
			Font = Enum.Font.GothamBold,
			TextSize = 13,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			Text = "Loading...",
			Parent = card,
		})
		_I.bindTheme(nameLbl, "TextColor3", "Text")

		subLbl = _I.createInstance("TextLabel", {
			Position = UDim2.fromOffset(textX, 22),
			Size = UDim2.new(1, -textX, 0, 15),
			BackgroundTransparency = 1,
			Font = Enum.Font.Gotham,
			TextSize = 11,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			Text = "",
			Parent = card,
		})
		_I.bindTheme(subLbl, "TextColor3", "SubText")

		metaLbl = _I.createInstance("TextLabel", {
			Position = UDim2.fromOffset(textX, 38),
			Size = UDim2.new(1, -textX, 0, 14),
			BackgroundTransparency = 1,
			Font = Enum.Font.GothamMedium,
			TextSize = 10,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			Text = opts.Status or "",
			Parent = card,
		})
		_I.bindTheme(metaLbl, "TextColor3", "AccentHover")
	end

	local Control = { Container = card }
	local loadToken = 0

	function Control:SetPlayer(target, customStatus)
		loadToken += 1
		local token = loadToken
		task.spawn(function()
			local plr, uid, display, handle = resolveTargetPlayer(target)
			if token ~= loadToken or not card.Parent then
				return
			end
			if nameLbl then
				nameLbl.Text = display
				subLbl.Text = handle .. " | ID " .. tostring(uid)
				if customStatus ~= nil then
					metaLbl.Text = tostring(customStatus)
				elseif opts.Status == nil and plr then
					metaLbl.Text = "Age: " .. tostring(plr.AccountAge) .. "d"
				end
			end
			if uid and uid > 0 then
				local ok, uri = pcall(Services.Players.GetUserThumbnailAsync, Services.Players, uid, thumbType, thumbSize)
				if ok and uri and token == loadToken and img and img.Parent then
					img.Image = uri
				end
			end
		end)
	end

	function Control:SetStatus(txt)
		if metaLbl then
			metaLbl.Text = tostring(txt or "")
		end
	end

	Control:SetPlayer(opts.Player or opts.UserId)
	return Control
end

function _I.buildAvatar3D(parent, opts)
	opts = opts or {}
	local height = opts.Height or 200
	local autoRotate = opts.AutoRotate ~= false
	local spinSpeed = opts.SpinSpeed or 42
	local interactive = opts.Interactive ~= false

	local card = _I.createInstance("Frame", {
		Size = UDim2.new(1, 0, 0, height),
		ClipsDescendants = true,
		Parent = parent,
	}, {
		_I.createInstance("UICorner", { CornerRadius = UDim.new(0, 9) }),
	})
	_I.bindTheme(card, "BackgroundColor3", "SurfaceAlt")
	local st = _I.createInstance("UIStroke", {
		Thickness = 1,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		Parent = card,
	})
	_I.bindTheme(st, "Color", "Border")

	local viewport = _I.createInstance("ViewportFrame", {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Ambient = Color3.fromRGB(185, 195, 215),
		LightColor = Color3.fromRGB(255, 255, 255),
		LightDirection = Vector3.new(-1, -1, -1),
		Parent = card,
	})

	local world = _I.createInstance("WorldModel", {
		Parent = viewport,
	})

	local cam = _I.createInstance("Camera", {
		FieldOfView = opts.FOV or 38,
		Parent = viewport,
	})
	viewport.CurrentCamera = cam

	local badgeLbl = _I.createInstance("TextLabel", {
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.new(0, 8, 1, -7),
		Size = UDim2.new(1, -16, 0, 16),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamMedium,
		TextSize = 11,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		Text = opts.Title or "3D Avatar",
		ZIndex = 5,
		Parent = card,
	})
	_I.bindTheme(badgeLbl, "TextColor3", "SubText")

	local hintLbl = _I.createInstance("TextLabel", {
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -8, 0, 6),
		Size = UDim2.fromOffset(90, 14),
		BackgroundTransparency = 1,
		Font = Enum.Font.Gotham,
		TextSize = 10,
		TextXAlignment = Enum.TextXAlignment.Right,
		Text = interactive and "Drag to rotate" or "",
		ZIndex = 5,
		Parent = card,
	})
	_I.bindTheme(hintLbl, "TextColor3", "Muted")

	local yaw = opts.StartAngle or 0
	local pitch = opts.Pitch or 8
	local camDist = 6.5
	local dragging = false
	local lastMouse = nil
	local activeModel = nil
	local loadToken = 0
	local conns = {}

	local function updateCamera()
		local rot = CFrame.Angles(0, math.rad(yaw), 0) * CFrame.Angles(math.rad(pitch), 0, 0)
		local pos = rot:VectorToWorldSpace(Vector3.new(0, 0, -camDist))
		cam.CFrame = CFrame.lookAt(pos, Vector3.zero)
	end
	updateCamera()

	local function mountModel(model)
		if activeModel and activeModel.Parent then
			activeModel:Destroy()
		end
		activeModel = model
		if not model then
			return
		end
		for _, desc in ipairs(model:GetDescendants()) do
			if desc:IsA("LuaSourceContainer")
				or desc:IsA("Sound")
				or desc:IsA("ForceField")
				or desc:IsA("ParticleEmitter")
				or desc:IsA("Trail")
				or desc:IsA("Beam") then
				desc:Destroy()
			elseif desc:IsA("Humanoid") then
				desc.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
				desc.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff
			end
		end

		model.Parent = world
		solveModelRig(model)

		for _, desc in ipairs(model:GetDescendants()) do
			if desc:IsA("BasePart") then
				desc.Anchored = true
				desc.CanCollide = false
			end
		end

		local bbCf, bbSize = model:GetBoundingBox()
		local pivot = model:GetPivot()
		model:PivotTo(pivot + (-bbCf.Position))

		local fovRad = math.rad(cam.FieldOfView)
		camDist = math.clamp((bbSize.Y * 0.62) / math.tan(fovRad * 0.5) + math.max(bbSize.X, bbSize.Z) * 0.42, 3.5, 18)
		updateCamera()
	end

	local function cloneLiveCharacter(plr)
		if not plr or not plr.Character then
			return nil
		end
		local char = plr.Character
		local prevArch = char.Archivable
		char.Archivable = true
		local clone = char:Clone()
		char.Archivable = prevArch
		return clone
	end

	if interactive then
		viewport.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 then
				dragging = true
				lastMouse = input.Position
			end
		end)
		table.insert(conns, Services.UserInputService.InputChanged:Connect(function(input)
			if dragging and input.UserInputType == Enum.UserInputType.MouseMovement and lastMouse then
				local delta = input.Position - lastMouse
				lastMouse = input.Position
				yaw = (yaw - delta.X * 0.65) % 360
				pitch = math.clamp(pitch + delta.Y * 0.35, -38, 38)
				updateCamera()
			end
		end))
		table.insert(conns, Services.UserInputService.InputEnded:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 then
				dragging = false
			end
		end))
	end

	table.insert(conns, Services.RunService.RenderStepped:Connect(function(dt)
		if Library.Unloaded or not card.Parent then
			return
		end
		if autoRotate and not dragging and activeModel and viewport.Visible then
			yaw = (yaw + dt * spinSpeed) % 360
			updateCamera()
		end
	end))

	local Control = { Container = card }

	function Control:SetPlayer(target)
		loadToken += 1
		local token = loadToken
		badgeLbl.Text = "Loading avatar..."
		task.spawn(function()
			local plr, uid, display = resolveTargetPlayer(target)
			if token ~= loadToken or not card.Parent then
				return
			end
			local model = nil
			if uid and uid > 0 then
				local ok, built = pcall(Services.Players.CreateHumanoidModelFromUserId, Services.Players, uid)
				if ok and built then
					model = built
				end
			end
			if not model and plr then
				model = cloneLiveCharacter(plr)
			end
			if token ~= loadToken or not card.Parent then
				if model then
					model:Destroy()
				end
				return
			end
			if model then
				mountModel(model)
				badgeLbl.Text = display
			else
				badgeLbl.Text = "Avatar unavailable"
			end
		end)
	end

	function Control:SetAutoRotate(state)
		autoRotate = state and true or false
	end

	function Control:SetSpinSpeed(degPerSec)
		spinSpeed = tonumber(degPerSec) or 42
	end

	function Control:ResetAngle()
		yaw = opts.StartAngle or 0
		pitch = opts.Pitch or 8
		updateCamera()
	end

	function Control:Destroy()
		for _, c in ipairs(conns) do
			pcall(function()
				c:Disconnect()
			end)
		end
		table.clear(conns)
		if activeModel and activeModel.Parent then
			activeModel:Destroy()
		end
	end

	table.insert(_I._viewports, Control)
	Control:SetPlayer(opts.Player or opts.UserId)
	return Control
end

function _I.buildImageControl(parent, opts)
	opts = opts or {}
	local height = opts.Height or 120
	local hasCaption = type(opts.Caption) == "string" and opts.Caption ~= ""

	local holder = _I.createInstance("Frame", {
		Size = UDim2.new(1, 0, 0, height + (hasCaption and 20 or 0)),
		BackgroundTransparency = 1,
		Parent = parent,
	})

	local frame = _I.createInstance("Frame", {
		Size = UDim2.new(1, 0, 0, height),
		ClipsDescendants = true,
		Parent = holder,
	}, {
		_I.createInstance("UICorner", { CornerRadius = UDim.new(0, 8) }),
	})
	_I.bindTheme(frame, "BackgroundColor3", "SurfaceAlt")
	local st = _I.createInstance("UIStroke", {
		Thickness = 1,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		Parent = frame,
	})
	_I.bindTheme(st, "Color", "Border")

	local img = _I.createInstance("ImageLabel", {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		ScaleType = opts.ScaleType or Enum.ScaleType.Crop,
		Parent = frame,
	}, {
		_I.createInstance("UICorner", { CornerRadius = UDim.new(0, 8) }),
	})

	local capLbl
	if hasCaption then
		capLbl = _I.createInstance("TextLabel", {
			Position = UDim2.fromOffset(2, height + 4),
			Size = UDim2.new(1, -4, 0, 16),
			BackgroundTransparency = 1,
			Font = Enum.Font.Gotham,
			TextSize = 11,
			TextXAlignment = Enum.TextXAlignment.Left,
			Text = opts.Caption,
			Parent = holder,
		})
		_I.bindTheme(capLbl, "TextColor3", "SubText")
	end

	local Control = { Container = holder, ImageLabel = img }
	function Control:SetImage(source)
		_I.applyIcon(img, source)
	end
	function Control:SetCaption(txt)
		if capLbl then
			capLbl.Text = tostring(txt or "")
		end
	end

	if opts.Image or opts.Asset then
		Control:SetImage(opts.Image or opts.Asset)
	end
	return Control
end

function _I.buildPlanCard(parent, opts)
	opts = opts or {}
	local targetTier = opts.UpgradeTier or "Pro"

	local card = _I.createInstance("Frame", {
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		Parent = parent,
	}, {
		_I.createInstance("UICorner", { CornerRadius = UDim.new(0, 8) }),
		_I.createInstance("UIPadding", {
			PaddingTop = UDim.new(0, 10),
			PaddingBottom = UDim.new(0, 10),
			PaddingLeft = UDim.new(0, 10),
			PaddingRight = UDim.new(0, 10),
		}),
		_I.createInstance("UIListLayout", {
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, 8),
		}),
	})
	_I.bindTheme(card, "BackgroundColor3", "SurfaceAlt")
	local st = _I.createInstance("UIStroke", {
		Thickness = 1,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		Parent = card,
	})
	_I.bindTheme(st, "Color", "Border")

	local topRow = _I.createInstance("Frame", {
		Size = UDim2.new(1, 0, 0, 20),
		BackgroundTransparency = 1,
		LayoutOrder = 1,
		Parent = card,
	})

	local planLbl = _I.createInstance("TextLabel", {
		Size = UDim2.new(0.65, 0, 1, 0),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamBold,
		TextSize = 13,
		TextXAlignment = Enum.TextXAlignment.Left,
		Text = "Plan: " .. tostring(Library.Access.CurrentTier),
		Parent = topRow,
	})
	_I.bindTheme(planLbl, "TextColor3", "Text")

	local modeBadge = _I.createInstance("TextLabel", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, 0, 0.5, 0),
		Size = UDim2.new(0, 0, 0, 18),
		AutomaticSize = Enum.AutomaticSize.X,
		Font = Enum.Font.GothamBold,
		TextSize = 10,
		Text = string.upper(tostring(Library.Access.Mode)),
		Parent = topRow,
	}, {
		_I.createInstance("UICorner", { CornerRadius = UDim.new(0, 5) }),
		_I.createInstance("UIPadding", { PaddingLeft = UDim.new(0, 6), PaddingRight = UDim.new(0, 6) }),
	})
	_I.bindTheme(modeBadge, "BackgroundColor3", "Control")
	_I.bindTheme(modeBadge, "TextColor3", "AccentHover")

	local descLbl = _I.createInstance("TextLabel", {
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = 1,
		Font = Enum.Font.Gotham,
		TextSize = 11,
		TextWrapped = true,
		TextXAlignment = Enum.TextXAlignment.Left,
		Text = opts.Description or (Library.Access.PriceText ~= "" and ("Upgrade available: " .. Library.Access.PriceText) or "Manage your hub access plan."),
		LayoutOrder = 2,
		Parent = card,
	})
	_I.bindTheme(descLbl, "TextColor3", "SubText")

	local actionBtn = _I.createInstance("TextButton", {
		Size = UDim2.new(1, 0, 0, 28),
		Font = Enum.Font.GothamBold,
		TextSize = 12,
		Text = opts.ButtonText or ("Upgrade to " .. targetTier),
		AutoButtonColor = false,
		LayoutOrder = 3,
		Parent = card,
	}, {
		_I.createInstance("UICorner", { CornerRadius = UDim.new(0, 7) }),
	})
	_I.bindTheme(actionBtn, "BackgroundColor3", "Accent")
	_I.bindTheme(actionBtn, "TextColor3", "Text")

	local function refreshCard()
		if not card.Parent then
			return
		end
		planLbl.Text = "Plan: " .. tostring(Library.Access.CurrentTier)
		modeBadge.Text = string.upper(tostring(Library.Access.Mode))
		local unlocked = Library:HasAccess(targetTier)
		actionBtn.Visible = not unlocked
		if unlocked then
			descLbl.Text = "All " .. tostring(Library.Access.CurrentTier) .. " features are unlocked."
		end
	end

	actionBtn.MouseButton1Click:Connect(function()
		if type(opts.Callback) == "function" then
			task.spawn(opts.Callback)
		else
			Library:OpenUpgradeModal(targetTier, opts.Title or (targetTier .. " Access"))
		end
	end)

	table.insert(_I._tierCallbacks, refreshCard)
	refreshCard()
	return { Container = card, Refresh = refreshCard }
end

function _I.createMinimizeDock(title, iconSource, onRestore)
	local dock = _I.createInstance("CanvasGroup", {
		Name = "MinimizedDock",
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0, 16),
		Size = UDim2.fromOffset(0, 34),
		AutomaticSize = Enum.AutomaticSize.X,
		GroupTransparency = 1,
		Visible = false,
		ZIndex = 190,
		Parent = _I.ScreenGui,
	}, {
		_I.createInstance("UICorner", { CornerRadius = UDim.new(0, 9) }),
	})
	_I.bindTheme(dock, "BackgroundColor3", "Surface")
	local dStroke = _I.createInstance("UIStroke", {
		Thickness = 1,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		Parent = dock,
	})
	_I.bindTheme(dStroke, "Color", "Accent")

	local btn = _I.createInstance("TextButton", {
		Text = "",
		AutoButtonColor = false,
		Size = UDim2.new(0, 0, 1, 0),
		AutomaticSize = Enum.AutomaticSize.X,
		BackgroundTransparency = 1,
		Parent = dock,
	}, {
		_I.createInstance("UIPadding", { PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 12) }),
		_I.createInstance("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			Padding = UDim.new(0, 8),
		}),
	})

	local iconImg = _I.createInstance("ImageLabel", {
		Size = UDim2.fromOffset(15, 15),
		BackgroundTransparency = 1,
		Parent = btn,
	})
	_I.bindTheme(iconImg, "ImageColor3", "AccentHover")
	iconImg.Visible = _I.applyIcon(iconImg, iconSource or "sparkles")

	local lbl = _I.createInstance("TextLabel", {
		Size = UDim2.new(0, 0, 1, 0),
		AutomaticSize = Enum.AutomaticSize.X,
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamBold,
		TextSize = 12,
		Text = tostring(title or "Hui-Gui") .. "  |  Click to restore",
		Parent = btn,
	})
	_I.bindTheme(lbl, "TextColor3", "Text")

	btn.MouseButton1Click:Connect(function()
		if type(onRestore) == "function" then
			onRestore()
		end
	end)

	return {
		Group = dock,
		SetBrand = function(_, newTitle, newIcon)
			if newTitle ~= nil then
				lbl.Text = tostring(newTitle) .. "  |  Click to restore"
			end
			if newIcon ~= nil then
				iconImg.Visible = _I.applyIcon(iconImg, newIcon)
			end
		end,
		SetVisible = function(_, state)
			if state then
				dock.Visible = true
				dock.Position = UDim2.new(0.5, 0, 0, 6)
				_I.tween(dock, 0.24, { GroupTransparency = 0, Position = UDim2.new(0.5, 0, 0, 16) })
			else
				_I.tween(dock, 0.18, { GroupTransparency = 1, Position = UDim2.new(0.5, 0, 0, 6) })
				task.delay(0.19, function()
					if dock and dock.GroupTransparency > 0.95 then
						dock.Visible = false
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
	local winSize = config.Size or UDim2.fromOffset(760, 515)
	local minSize = config.MinSize or Vector2.new(610, 400)
	local toggleKey = config.ToggleKey or Enum.KeyCode.RightShift
	local showWindowControls = config.ShowWindowControls ~= false
	local confirmClose = config.ConfirmClose ~= false

	local Window = {
		Tabs = {},
		ActiveTab = nil,
		Visible = true,
		Minimized = false,
		ToggleKey = toggleKey,
		_visToken = 0,
		_tabToken = 0,
	}

	local mainShell = _I.createInstance("Frame", {
		Name = "MainWindowShell",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = winSize,
		BackgroundTransparency = 1,
		ZIndex = 10,
		Parent = _I.ScreenGui,
	})

	local mainScale = _I.createInstance("UIScale", { Scale = 0.94, Parent = mainShell })

	local mainFrame = _I.createInstance("CanvasGroup", {
		Name = "MainWindow",
		Size = UDim2.fromScale(1, 1),
		Position = UDim2.fromOffset(0, 14),
		GroupTransparency = 1,
		ZIndex = 10,
		Parent = mainShell,
	}, {
		_I.createInstance("UICorner", { CornerRadius = UDim.new(0, 12) }),
	})
	_I.bindTheme(mainFrame, "BackgroundColor3", "Background")

	local strokeFrame = _I.createInstance("Frame", {
		Name = "WindowBorder",
		Size = UDim2.fromScale(1, 1),
		Position = UDim2.fromOffset(0, 14),
		BackgroundTransparency = 1,
		ZIndex = 30,
		Parent = mainShell,
	}, {
		_I.createInstance("UICorner", { CornerRadius = UDim.new(0, 12) }),
	})
	local outerStroke = _I.createInstance("UIStroke", { Thickness = 1, Transparency = 1, Parent = strokeFrame })
	_I.bindTheme(outerStroke, "Color", "Border")

	_I.tween(mainScale, 0.3, { Scale = 1 })
	_I.tween(mainFrame, 0.28, { GroupTransparency = 0, Position = UDim2.fromOffset(0, 0) })
	_I.tween(strokeFrame, 0.28, { Position = UDim2.fromOffset(0, 0) })
	_I.tween(outerStroke, 0.28, { Transparency = 0 })

	local dock = _I.createMinimizeDock(winTitle, config.Icon or "sparkles", function()
		Window:SetMinimized(false)
	end)

	local topBar = _I.createInstance("Frame", {
		Name = "TopBar",
		Size = UDim2.new(1, 0, 0, 50),
		BorderSizePixel = 0,
		ZIndex = 15,
		Parent = mainFrame,
	})
	_I.bindTheme(topBar, "BackgroundColor3", "TopBar")

	local topGlow = _I.createInstance("Frame", {
		Size = UDim2.new(1, 0, 0, 2),
		BorderSizePixel = 0,
		ZIndex = 22,
		Parent = topBar,
	})
	_I.bindTheme(topGlow, "BackgroundColor3", "Accent")
	_I.createInstance("UIGradient", {
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0.9),
			NumberSequenceKeypoint.new(0.18, 0),
			NumberSequenceKeypoint.new(0.82, 0),
			NumberSequenceKeypoint.new(1, 0.9),
		}),
		Parent = topGlow,
	})

	local topDivider = _I.createInstance("Frame", {
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.fromScale(0, 1),
		Size = UDim2.new(1, 0, 0, 1),
		BorderSizePixel = 0,
		ZIndex = 16,
		Parent = topBar,
	})
	_I.bindTheme(topDivider, "BackgroundColor3", "Border")

	local brandHolder = _I.createInstance("Frame", {
		Name = "BrandHolder",
		Position = UDim2.fromOffset(14, 0),
		Size = UDim2.new(0, 0, 1, 0),
		AutomaticSize = Enum.AutomaticSize.X,
		BackgroundTransparency = 1,
		ZIndex = 18,
		Parent = topBar,
	}, {
		_I.createInstance("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, 8),
		}),
	})

	local brandIconBg = _I.createInstance("Frame", {
		Size = UDim2.fromOffset(26, 26),
		LayoutOrder = 1,
		Parent = brandHolder,
	}, {
		_I.createInstance("UICorner", { CornerRadius = UDim.new(0, 7) }),
	})
	_I.bindTheme(brandIconBg, "BackgroundColor3", "Accent")

	local brandIcon = _I.createInstance("ImageLabel", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(15, 15),
		BackgroundTransparency = 1,
		ImageColor3 = Color3.new(1, 1, 1),
		Parent = brandIconBg,
	})

	local brandLabel = _I.createInstance("TextLabel", {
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
	_I.bindTheme(brandLabel, "TextColor3", "Text")

	local brandBadge = _I.createInstance("TextLabel", {
		Size = UDim2.new(0, 0, 0, 18),
		AutomaticSize = Enum.AutomaticSize.X,
		Font = Enum.Font.GothamBold,
		TextSize = 10,
		Text = "",
		Visible = false,
		LayoutOrder = 3,
		Parent = brandHolder,
	}, {
		_I.createInstance("UICorner", { CornerRadius = UDim.new(0, 5) }),
		_I.createInstance("UIPadding", { PaddingLeft = UDim.new(0, 6), PaddingRight = UDim.new(0, 6) }),
	})
	_I.bindTheme(brandBadge, "BackgroundColor3", "SurfaceAlt")
	_I.bindTheme(brandBadge, "TextColor3", "AccentHover")
	local badgeStroke = _I.createInstance("UIStroke", {
		Thickness = 1,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		Parent = brandBadge,
	})
	_I.bindTheme(badgeStroke, "Color", "Border")

	local controlsWidth = showWindowControls and 68 or 0
	if showWindowControls then
		local winControls = _I.createInstance("Frame", {
			Name = "WindowControls",
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -12, 0.5, 0),
			Size = UDim2.fromOffset(62, 28),
			BackgroundTransparency = 1,
			ZIndex = 21,
			Parent = topBar,
		})

		local minBtn = _I.createInstance("TextButton", {
			Text = "",
			AutoButtonColor = false,
			Size = UDim2.fromOffset(28, 28),
			Position = UDim2.fromOffset(0, 0),
			Parent = winControls,
		}, {
			_I.createInstance("UICorner", { CornerRadius = UDim.new(0, 7) }),
		})
		_I.bindTheme(minBtn, "BackgroundColor3", "SurfaceAlt")
		local minStroke = _I.createInstance("UIStroke", {
			Thickness = 1,
			Transparency = 0.5,
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
			Parent = minBtn,
		})
		_I.bindTheme(minStroke, "Color", "Border")

		local minBar = _I.createInstance("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(0.5, 0, 0.5, 2),
			Size = UDim2.fromOffset(10, 2),
			BorderSizePixel = 0,
			Parent = minBtn,
		}, {
			_I.createInstance("UICorner", { CornerRadius = UDim.new(1, 0) }),
		})
		_I.bindTheme(minBar, "BackgroundColor3", "SubText")

		minBtn.MouseEnter:Connect(function()
			_I.tween(minBtn, 0.14, { BackgroundColor3 = Library.Theme.ControlHover })
			_I.tween(minBar, 0.14, { BackgroundColor3 = Library.Theme.Text })
		end)
		minBtn.MouseLeave:Connect(function()
			_I.tween(minBtn, 0.14, { BackgroundColor3 = Library.Theme.SurfaceAlt })
			_I.tween(minBar, 0.14, { BackgroundColor3 = Library.Theme.SubText })
		end)
		minBtn.MouseButton1Click:Connect(function()
			Window:SetMinimized(true)
		end)

		local closeBtn = _I.createInstance("TextButton", {
			Text = "",
			AutoButtonColor = false,
			Size = UDim2.fromOffset(28, 28),
			Position = UDim2.fromOffset(34, 0),
			Parent = winControls,
		}, {
			_I.createInstance("UICorner", { CornerRadius = UDim.new(0, 7) }),
		})
		_I.bindTheme(closeBtn, "BackgroundColor3", "SurfaceAlt")
		local closeStroke = _I.createInstance("UIStroke", {
			Thickness = 1,
			Transparency = 0.5,
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
			Parent = closeBtn,
		})
		_I.bindTheme(closeStroke, "Color", "Border")

		local xLine1 = _I.createInstance("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(11, 2),
			Rotation = 45,
			BorderSizePixel = 0,
			Parent = closeBtn,
		}, {
			_I.createInstance("UICorner", { CornerRadius = UDim.new(1, 0) }),
		})
		_I.bindTheme(xLine1, "BackgroundColor3", "SubText")

		local xLine2 = _I.createInstance("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(11, 2),
			Rotation = -45,
			BorderSizePixel = 0,
			Parent = closeBtn,
		}, {
			_I.createInstance("UICorner", { CornerRadius = UDim.new(1, 0) }),
		})
		_I.bindTheme(xLine2, "BackgroundColor3", "SubText")

		closeBtn.MouseEnter:Connect(function()
			_I.tween(closeBtn, 0.14, { BackgroundColor3 = Library.Theme.Danger })
			_I.tween(closeStroke, 0.14, { Color = Library.Theme.Danger, Transparency = 0 })
			_I.tween(xLine1, 0.14, { BackgroundColor3 = Color3.new(1, 1, 1) })
			_I.tween(xLine2, 0.14, { BackgroundColor3 = Color3.new(1, 1, 1) })
		end)
		closeBtn.MouseLeave:Connect(function()
			_I.tween(closeBtn, 0.14, { BackgroundColor3 = Library.Theme.SurfaceAlt })
			_I.tween(closeStroke, 0.14, { Color = Library.Theme.Border, Transparency = 0.5 })
			_I.tween(xLine1, 0.14, { BackgroundColor3 = Library.Theme.SubText })
			_I.tween(xLine2, 0.14, { BackgroundColor3 = Library.Theme.SubText })
		end)
		closeBtn.MouseButton1Click:Connect(function()
			Window:RequestClose()
		end)
	end

	local searchBoxHolder = _I.createInstance("Frame", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -(controlsWidth + 14), 0.5, 0),
		Size = UDim2.fromOffset(30, 28),
		ClipsDescendants = true,
		ZIndex = 20,
		Parent = topBar,
	}, {
		_I.createInstance("UICorner", { CornerRadius = UDim.new(0, 7) }),
	})
	_I.bindTheme(searchBoxHolder, "BackgroundColor3", "SurfaceAlt")
	local searchStroke = _I.createInstance("UIStroke", {
		Thickness = 1,
		Transparency = 0.45,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		Parent = searchBoxHolder,
	})
	_I.bindTheme(searchStroke, "Color", "Border")

	local searchToggleBtn = _I.createInstance("TextButton", {
		Text = "",
		AutoButtonColor = false,
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, 0, 0.5, 0),
		Size = UDim2.fromOffset(30, 28),
		BackgroundTransparency = 1,
		ZIndex = 21,
		Parent = searchBoxHolder,
	})
	local searchIconImg = _I.createInstance("ImageLabel", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(14, 14),
		BackgroundTransparency = 1,
		ZIndex = 21,
		Parent = searchToggleBtn,
	})
	_I.bindTheme(searchIconImg, "ImageColor3", "SubText")
	_I.applyIcon(searchIconImg, "search")

	local searchInput = _I.createInstance("TextBox", {
		Position = UDim2.fromOffset(10, 0),
		Size = UDim2.new(1, -38, 1, 0),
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
	_I.bindTheme(searchInput, "TextColor3", "Text")
	_I.bindTheme(searchInput, "PlaceholderColor3", "Muted")

	local tabStrip = _I.createInstance("ScrollingFrame", {
		Name = "TabStrip",
		Position = UDim2.fromOffset(146, 0),
		Size = UDim2.new(1, -260, 1, 0),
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
		_I.createInstance("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, 4),
		}),
	})

	-- allow scrolling overflowing tabs horizontally with mouse wheel
	tabStrip.InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseWheel then
			local maxX = math.max(0, tabStrip.AbsoluteCanvasSize.X - tabStrip.AbsoluteSize.X)
			local nextX = math.clamp(tabStrip.CanvasPosition.X - input.Position.Z * 36, 0, maxX)
			tabStrip.CanvasPosition = Vector2.new(nextX, 0)
		end
	end)

	local tabIndicator = _I.createInstance("Frame", {
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.new(0, 146, 1, -1),
		Size = UDim2.fromOffset(0, 2),
		BorderSizePixel = 0,
		ZIndex = 19,
		Parent = topBar,
	}, {
		_I.createInstance("UICorner", { CornerRadius = UDim.new(1, 0) }),
	})
	_I.bindTheme(tabIndicator, "BackgroundColor3", "Accent")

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
			_I.tween(tabIndicator, 0.26, {
				Position = UDim2.new(0, leftEdge, 1, -1),
				Size = UDim2.fromOffset(clampedW, 2),
			})
		end
	end

	local function syncTopBarLayout(animated)
		local brandRight = 14 + brandHolder.AbsoluteSize.X + 12
		local rightReserve = controlsWidth + (searchOpen and 180 or 30) + 24
		local targetPos = UDim2.fromOffset(brandRight, 0)
		local targetSize = UDim2.new(1, -(brandRight + rightReserve), 1, 0)
		if animated then
			_I.tween(tabStrip, 0.22, { Position = targetPos, Size = targetSize })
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
			brandIconBg.Visible = _I.applyIcon(brandIcon, brandOpts.Icon)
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
		dock:SetBrand(brandOpts.Title, brandOpts.Icon)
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
			_I.tween(searchBoxHolder, 0.24, { Size = UDim2.fromOffset(180, 28) })
			_I.tween(searchStroke, 0.24, { Color = self.Theme.Accent, Transparency = 0 })
			_I.tween(searchIconImg, 0.2, { ImageColor3 = self.Theme.Accent })
			syncTopBarLayout(true)
			searchInput:CaptureFocus()
		else
			searchInput.Text = ""
			_I.tween(searchBoxHolder, 0.22, { Size = UDim2.fromOffset(30, 28) })
			_I.tween(searchStroke, 0.22, { Color = self.Theme.Border, Transparency = 0.45 })
			_I.tween(searchIconImg, 0.2, { ImageColor3 = self.Theme.SubText })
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

	local bodyArea = _I.createInstance("Frame", {
		Name = "BodyArea",
		Position = UDim2.fromOffset(0, 50),
		Size = UDim2.new(1, 0, 1, -76),
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		Parent = mainFrame,
	})

	local footer = _I.createInstance("Frame", {
		Name = "Footer",
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.fromScale(0, 1),
		Size = UDim2.new(1, 0, 0, 26),
		BorderSizePixel = 0,
		ZIndex = 15,
		Parent = mainFrame,
	})
	_I.bindTheme(footer, "BackgroundColor3", "TopBar")

	local footerLine = _I.createInstance("Frame", {
		Size = UDim2.new(1, 0, 0, 1),
		BorderSizePixel = 0,
		Parent = footer,
	})
	_I.bindTheme(footerLine, "BackgroundColor3", "Border")

	local footerLeft = _I.createInstance("TextLabel", {
		Position = UDim2.fromOffset(14, 0),
		Size = UDim2.new(0.55, -14, 1, 0),
		BackgroundTransparency = 1,
		Font = Enum.Font.Gotham,
		TextSize = 11,
		TextXAlignment = Enum.TextXAlignment.Left,
		Text = winSubtitle,
		Parent = footer,
	})
	_I.bindTheme(footerLeft, "TextColor3", "Muted")

	local footerRight = _I.createInstance("TextLabel", {
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -24, 0, 0),
		Size = UDim2.new(0.45, -24, 1, 0),
		BackgroundTransparency = 1,
		Font = Enum.Font.Gotham,
		TextSize = 11,
		TextXAlignment = Enum.TextXAlignment.Right,
		Text = "Toggle: " .. _I.formatKeyName(toggleKey),
		Parent = footer,
	})
	_I.bindTheme(footerRight, "TextColor3", "Muted")

	local resizeHandle = _I.createInstance("TextButton", {
		Text = "",
		AutoButtonColor = false,
		AnchorPoint = Vector2.new(1, 1),
		Position = UDim2.fromScale(1, 1),
		Size = UDim2.fromOffset(18, 18),
		BackgroundTransparency = 1,
		ZIndex = 20,
		Parent = footer,
	})
	local resizeDot = _I.createInstance("Frame", {
		AnchorPoint = Vector2.new(1, 1),
		Position = UDim2.new(1, -6, 1, -6),
		Size = UDim2.fromOffset(6, 6),
		Parent = resizeHandle,
	}, {
		_I.createInstance("UICorner", { CornerRadius = UDim.new(0, 2) }),
	})
	_I.bindTheme(resizeDot, "BackgroundColor3", "Border")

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
			_I.closeActivePopup()
		end
	end)

	resizeHandle.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			resizing = true
			resizeStart = input.Position
			startSize = mainShell.AbsoluteSize
			_I.closeActivePopup()
		end
	end)

	_I.trackConnection(Services.UserInputService.InputChanged:Connect(function(input)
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

	_I.trackConnection(Services.UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			dragging = false
			resizing = false
		end
	end))

	function Window:SetVisible(state)
		self.Visible = state and true or false
		if self.Visible then
			self.Minimized = false
			dock:SetVisible(false)
		end
		self._visToken += 1
		local token = self._visToken
		_I.closeActivePopup()
		if self.Visible then
			mainShell.Visible = true
			_I.tween(mainScale, 0.28, { Scale = 1 })
			_I.tween(mainFrame, 0.26, { GroupTransparency = 0, Position = UDim2.fromOffset(0, 0) })
			_I.tween(strokeFrame, 0.26, { Position = UDim2.fromOffset(0, 0) })
			_I.tween(outerStroke, 0.26, { Transparency = 0 })
		else
			_I.tween(mainScale, 0.2, { Scale = 0.95 })
			_I.tween(mainFrame, 0.2, { GroupTransparency = 1, Position = UDim2.fromOffset(0, 10) })
			_I.tween(strokeFrame, 0.2, { Position = UDim2.fromOffset(0, 10) })
			_I.tween(outerStroke, 0.2, { Transparency = 1 })
			task.delay(0.21, function()
				if self._visToken == token and not self.Visible and mainShell and mainShell.Parent then
					mainShell.Visible = false
				end
			end)
		end
	end

	function Window:SetMinimized(state)
		local shouldMin = state and true or false
		self.Minimized = shouldMin
		if shouldMin then
			self:SetVisible(false)
			if config.ShowMinimizeDock ~= false then
				dock:SetVisible(true)
			end
		else
			dock:SetVisible(false)
			self:SetVisible(true)
		end
	end

	function Window:RequestClose()
		if not confirmClose then
			if type(config.OnClose) == "function" then
				pcall(config.OnClose)
			end
			Library:Unload()
			return
		end
		Library:CreateConfirmModal({
			Title = config.CloseTitle or ("Close " .. brandLabel.Text .. "?"),
			Message = config.CloseMessage or "Closing will completely unload the interface and stop all active bound features.",
			ConfirmText = "Close & Unload",
			CancelText = "Keep Open",
			Icon = "alert",
			Danger = true,
			OnConfirm = function()
				if type(config.OnClose) == "function" then
					pcall(config.OnClose)
				end
				Library:Unload()
			end,
		})
	end

	function Window:SetFooterText(text)
		footerLeft.Text = tostring(text)
	end

	function Window:SetToggleKey(keyCode)
		self.ToggleKey = keyCode
		footerRight.Text = "Toggle: " .. _I.formatKeyName(keyCode)
	end

	_I.trackConnection(Services.UserInputService.InputBegan:Connect(function(input, gameProcessed)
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

	function Window:SelectTab(targetTab)
		if self.ActiveTab == targetTab then
			return
		end
		_I.closeActivePopup()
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
				_I.tween(tab.Label, 0.2, { TextColor3 = Library.Theme.Text })
				if tab.IconImg then
					_I.tween(tab.IconImg, 0.2, { ImageColor3 = Library.Theme.Accent })
				end
				_I.tween(tab.Button, 0.2, { BackgroundTransparency = 0.65 })
			else
				_I.tween(tab.Label, 0.2, { TextColor3 = Library.Theme.SubText })
				if tab.IconImg then
					_I.tween(tab.IconImg, 0.2, { ImageColor3 = Library.Theme.SubText })
				end
				_I.tween(tab.Button, 0.2, { BackgroundTransparency = 1 })
				if tab ~= previous then
					tab.PageWrap.Visible = false
					tab.PageWrap.GroupTransparency = 1
				end
			end
		end

		if previous then
			_I.tween(previous.PageWrap, 0.16, {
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
		_I.tween(targetTab.PageWrap, 0.24, {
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
		local tabIndex = #self.Tabs + 1

		local Tab = {
			Title = tabTitle,
			Index = tabIndex,
			_sections = {},
		}

		local tabBtn = _I.createInstance("TextButton", {
			Text = "",
			AutoButtonColor = false,
			Size = UDim2.new(0, 0, 0, 32),
			AutomaticSize = Enum.AutomaticSize.X,
			BackgroundTransparency = 1,
			LayoutOrder = tabIndex,
			Parent = tabStrip,
		}, {
			_I.createInstance("UICorner", { CornerRadius = UDim.new(0, 7) }),
			_I.createInstance("UIPadding", { PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8) }),
			_I.createInstance("UIListLayout", {
				FillDirection = Enum.FillDirection.Horizontal,
				VerticalAlignment = Enum.VerticalAlignment.Center,
				Padding = UDim.new(0, 5),
			}),
		})
		_I.bindTheme(tabBtn, "BackgroundColor3", "SurfaceAlt")

		local iconImg = nil
		if tabOptions.Icon and tabOptions.Icon ~= "" then
			iconImg = _I.createInstance("ImageLabel", {
				Size = UDim2.fromOffset(14, 14),
				BackgroundTransparency = 1,
				Parent = tabBtn,
			})
			_I.bindTheme(iconImg, "ImageColor3", "SubText")
			iconImg.Visible = _I.applyIcon(iconImg, tabOptions.Icon)
		end

		local tabLbl = _I.createInstance("TextLabel", {
			Size = UDim2.new(0, 0, 1, 0),
			AutomaticSize = Enum.AutomaticSize.X,
			BackgroundTransparency = 1,
			Font = Enum.Font.GothamMedium,
			TextSize = 12,
			Text = tabTitle,
			Parent = tabBtn,
		})
		_I.bindTheme(tabLbl, "TextColor3", "SubText")

		local pageWrap = _I.createInstance("CanvasGroup", {
			Name = "TabWrap_" .. tabTitle,
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			GroupTransparency = 1,
			Visible = false,
			Parent = bodyArea,
		})

		local page = _I.createInstance("ScrollingFrame", {
			Name = "Tab_" .. tabTitle,
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ScrollBarThickness = 3,
			ScrollBarImageTransparency = 0.35,
			CanvasSize = UDim2.fromOffset(0, 0),
			Parent = pageWrap,
		}, {
			_I.createInstance("UIPadding", {
				PaddingTop = UDim.new(0, 14),
				PaddingBottom = UDim.new(0, 14),
				PaddingLeft = UDim.new(0, 14),
				PaddingRight = UDim.new(0, 14),
			}),
		})
		_I.bindTheme(page, "ScrollBarImageColor3", "Accent")

		local leftCol = _I.createInstance("Frame", {
			Name = "LeftColumn",
			Size = UDim2.new(0.5, -7, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			Parent = page,
		})
		local leftLayout = _I.createInstance("UIListLayout", {
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, 12),
			Parent = leftCol,
		})

		local rightCol = _I.createInstance("Frame", {
			Name = "RightColumn",
			AnchorPoint = Vector2.new(1, 0),
			Position = UDim2.fromScale(1, 0),
			Size = UDim2.new(0.5, -7, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			Parent = page,
		})
		local rightLayout = _I.createInstance("UIListLayout", {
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
		page:GetPropertyChangedSignal("CanvasPosition"):Connect(_I.closeActivePopup)

		Tab.Button = tabBtn
		Tab.Label = tabLbl
		Tab.IconImg = iconImg
		Tab.PageWrap = pageWrap
		Tab.Page = page
		Tab.Left = leftCol
		Tab.Right = rightCol

		tabBtn.MouseEnter:Connect(function()
			if self.ActiveTab ~= Tab then
				_I.tween(tabLbl, 0.15, { TextColor3 = Library.Theme.Text })
				_I.tween(tabBtn, 0.15, { BackgroundTransparency = 0.85 })
			end
		end)
		tabBtn.MouseLeave:Connect(function()
			if self.ActiveTab ~= Tab then
				_I.tween(tabLbl, 0.15, { TextColor3 = Library.Theme.SubText })
				_I.tween(tabBtn, 0.15, { BackgroundTransparency = 1 })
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
			local secBindKey = secFlag or _I.nextBindKey()
			local targetCol = (string.lower(side) == "right") and self.Right or self.Left

			local Section = {
				Title = secTitle,
				Enabled = secEnabled,
				Flag = secFlag,
				_items = {},
			}

			local card = _I.createInstance("Frame", {
				Name = "Section_" .. secTitle,
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				Parent = targetCol,
			}, {
				_I.createInstance("UICorner", { CornerRadius = UDim.new(0, 10) }),
			})
			_I.bindTheme(card, "BackgroundColor3", "Surface")
			local cardStroke = _I.createInstance("UIStroke", {
				Thickness = 1,
				ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
				Parent = card,
			})
			_I.bindTheme(cardStroke, "Color", "Border")

			local cardHeader = _I.createInstance("Frame", {
				Size = UDim2.new(1, 0, 0, 42),
				BackgroundTransparency = 1,
				Parent = card,
			})

			local headerSep = _I.createInstance("Frame", {
				AnchorPoint = Vector2.new(0, 1),
				Position = UDim2.new(0, 12, 1, 0),
				Size = UDim2.new(1, -24, 0, 1),
				BorderSizePixel = 0,
				Parent = cardHeader,
			})
			_I.bindTheme(headerSep, "BackgroundColor3", "Border")

			local titleOffset = 14
			local secIconImg = nil
			if secOptions.Icon and secOptions.Icon ~= "" then
				secIconImg = _I.createInstance("ImageLabel", {
					AnchorPoint = Vector2.new(0, 0.5),
					Position = UDim2.new(0, 14, 0.5, 0),
					Size = UDim2.fromOffset(16, 16),
					BackgroundTransparency = 1,
					Parent = cardHeader,
				})
				_I.bindTheme(secIconImg, "ImageColor3", secEnabled and "Accent" or "Muted")
				local okIcon = _I.applyIcon(secIconImg, secOptions.Icon)
				secIconImg.Visible = okIcon
				if okIcon then
					titleOffset = 38
				end
			end

			local secTitleLbl = _I.createInstance("TextLabel", {
				Position = UDim2.fromOffset(titleOffset, 0),
				Size = UDim2.new(1, -(titleOffset + (toggleable and 56 or 14)), 1, 0),
				BackgroundTransparency = 1,
				Font = Enum.Font.GothamBold,
				TextSize = 14,
				TextXAlignment = Enum.TextXAlignment.Left,
				Text = secTitle,
				Parent = cardHeader,
			})
			_I.bindTheme(secTitleLbl, "TextColor3", secEnabled and "Text" or "Muted")

			local contentHolder = _I.createInstance("Frame", {
				Position = UDim2.fromOffset(0, 42),
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				BackgroundTransparency = 1,
				Parent = card,
			}, {
				_I.createInstance("UIPadding", {
					PaddingTop = UDim.new(0, 10),
					PaddingBottom = UDim.new(0, 12),
					PaddingLeft = UDim.new(0, 14),
					PaddingRight = UDim.new(0, 14),
				}),
				_I.createInstance("UIListLayout", {
					SortOrder = Enum.SortOrder.LayoutOrder,
					Padding = UDim.new(0, 10),
				}),
			})

			local dimOverlay = _I.createInstance("TextButton", {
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
				_I.createInstance("UICorner", { CornerRadius = UDim.new(0, 10) }),
			})
			_I.bindTheme(dimOverlay, "BackgroundColor3", "Background")

			if secOptions.RequiredTier then
				_I.applyTierLock(card, secOptions.RequiredTier, secTitle, 10)
			end

			if toggleable then
				local pill = _I.createInstance("TextButton", {
					Text = "",
					AutoButtonColor = false,
					AnchorPoint = Vector2.new(1, 0.5),
					Position = UDim2.new(1, -14, 0.5, 0),
					Size = UDim2.fromOffset(38, 20),
					Parent = cardHeader,
				}, {
					_I.createInstance("UICorner", { CornerRadius = UDim.new(1, 0) }),
				})
				_I.bindTheme(pill, "BackgroundColor3", secEnabled and "Accent" or "Control")

				local knob = _I.createInstance("Frame", {
					AnchorPoint = Vector2.new(0, 0.5),
					Position = secEnabled and UDim2.new(1, -18, 0.5, 0) or UDim2.new(0, 2, 0.5, 0),
					Size = UDim2.fromOffset(16, 16),
					BackgroundColor3 = Color3.new(1, 1, 1),
					Parent = pill,
				}, {
					_I.createInstance("UICorner", { CornerRadius = UDim.new(1, 0) }),
				})

				function Section:SetValue(state, silent)
					self.Enabled = state and true or false
					if secFlag then
						Library.Flags[secFlag] = self.Enabled
					end
					_I.notifyFeatureBindings(secBindKey, self.Enabled)
					_I.tween(pill, 0.2, {
						BackgroundColor3 = self.Enabled and Library.Theme.Accent or Library.Theme.Control,
					})
					_I.tween(knob, 0.2, {
						Position = self.Enabled and UDim2.new(1, -18, 0.5, 0) or UDim2.new(0, 2, 0.5, 0),
					})
					_I.tween(secTitleLbl, 0.2, {
						TextColor3 = self.Enabled and Library.Theme.Text or Library.Theme.Muted,
					})
					if secIconImg then
						_I.tween(secIconImg, 0.2, {
							ImageColor3 = self.Enabled and Library.Theme.Accent or Library.Theme.Muted,
						})
					end
					if self.Enabled then
						_I.tween(dimOverlay, 0.2, { BackgroundTransparency = 1 })
						task.delay(0.2, function()
							if self.Enabled then
								dimOverlay.Visible = false
							end
						end)
					else
						dimOverlay.Visible = true
						_I.tween(dimOverlay, 0.2, { BackgroundTransparency = 0.48 })
					end
					if not silent and type(secOptions.Callback) == "function" then
						task.spawn(secOptions.Callback, self.Enabled)
					end
				end

				function Section:GetValue()
					return self.Enabled
				end

				function Section:BindFeature(def)
					return Library:BindFeature(secBindKey, def, self.Enabled)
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
				local bindKey = flag or _I.nextBindKey()

				local row = _I.createInstance("Frame", {
					Size = UDim2.new(1, 0, 0, 26),
					BackgroundTransparency = 1,
					Parent = contentHolder,
				})
				registerItem(row, title)
				_I.applyTierLock(row, opts.RequiredTier, title, 6)

				local lbl = _I.createInstance("TextButton", {
					Size = UDim2.new(1, -54, 1, 0),
					BackgroundTransparency = 1,
					Font = Enum.Font.GothamMedium,
					TextSize = 13,
					TextXAlignment = Enum.TextXAlignment.Left,
					Text = title,
					AutoButtonColor = false,
					Parent = row,
				})
				_I.bindTheme(lbl, "TextColor3", "Text")

				local rightTray = _I.createInstance("Frame", {
					AnchorPoint = Vector2.new(1, 0.5),
					Position = UDim2.new(1, 0, 0.5, 0),
					Size = UDim2.new(0, 0, 1, 0),
					AutomaticSize = Enum.AutomaticSize.X,
					BackgroundTransparency = 1,
					Parent = row,
				}, {
					_I.createInstance("UIListLayout", {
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
					local switchBg = _I.createInstance("TextButton", {
						Text = "",
						AutoButtonColor = false,
						Size = UDim2.fromOffset(36, 19),
						LayoutOrder = 10,
						Parent = rightTray,
					}, {
						_I.createInstance("UICorner", { CornerRadius = UDim.new(1, 0) }),
					})
					_I.bindTheme(switchBg, "BackgroundColor3", value and "Accent" or "Control")

					local knob = _I.createInstance("Frame", {
						AnchorPoint = Vector2.new(0, 0.5),
						Position = value and UDim2.new(1, -17, 0.5, 0) or UDim2.new(0, 2, 0.5, 0),
						Size = UDim2.fromOffset(15, 15),
						BackgroundColor3 = Color3.new(1, 1, 1),
						Parent = switchBg,
					}, {
						_I.createInstance("UICorner", { CornerRadius = UDim.new(1, 0) }),
					})

					updateVisual = function(state)
						_I.tween(switchBg, 0.18, {
							BackgroundColor3 = state and Library.Theme.Accent or Library.Theme.Control,
						})
						_I.tween(knob, 0.18, {
							Position = state and UDim2.new(1, -17, 0.5, 0) or UDim2.new(0, 2, 0.5, 0),
						})
					end
					switchBg.MouseButton1Click:Connect(function()
						Control:SetValue(not Control.Value)
					end)
				else
					local box = _I.createInstance("TextButton", {
						Text = "",
						AutoButtonColor = false,
						Size = UDim2.fromOffset(18, 18),
						LayoutOrder = 10,
						Parent = rightTray,
					}, {
						_I.createInstance("UICorner", { CornerRadius = UDim.new(0, 5) }),
					})
					_I.bindTheme(box, "BackgroundColor3", value and "Accent" or "Control")

					local boxStroke = _I.createInstance("UIStroke", {
						Thickness = 1,
						ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
						Parent = box,
					})
					_I.bindTheme(boxStroke, "Color", value and "Accent" or "Border")

					local checkImg = _I.createInstance("ImageLabel", {
						AnchorPoint = Vector2.new(0.5, 0.5),
						Position = UDim2.fromScale(0.5, 0.5),
						Size = value and UDim2.fromOffset(12, 12) or UDim2.fromOffset(0, 0),
						BackgroundTransparency = 1,
						ImageColor3 = Color3.new(1, 1, 1),
						Parent = box,
					})
					_I.applyIcon(checkImg, "check")

					updateVisual = function(state)
						_I.tween(box, 0.18, {
							BackgroundColor3 = state and Library.Theme.Accent or Library.Theme.Control,
						})
						_I.tween(boxStroke, 0.18, {
							Color = state and Library.Theme.Accent or Library.Theme.Border,
						})
						_I.tween(checkImg, 0.18, {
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
					end
					_I.notifyFeatureBindings(bindKey, self.Value)
					updateVisual(self.Value)
					if not silent and type(opts.Callback) == "function" then
						task.spawn(opts.Callback, self.Value)
					end
				end

				function Control:GetValue()
					return self.Value
				end

				function Control:BindFeature(def)
					return Library:BindFeature(bindKey, def, self.Value)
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
					local cpBindKey = cpFlag or _I.nextBindKey()
					local CP = { Value = cpVal, Flag = cpFlag }

					local swatch = _I.createInstance("TextButton", {
						Text = "",
						AutoButtonColor = false,
						Size = UDim2.fromOffset(18, 18),
						BackgroundColor3 = cpVal,
						LayoutOrder = 5,
						Parent = rightTray,
					}, {
						_I.createInstance("UICorner", { CornerRadius = UDim.new(0, 5) }),
					})
					local swStroke = _I.createInstance("UIStroke", {
						Thickness = 1,
						ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
						Parent = swatch,
					})
					_I.bindTheme(swStroke, "Color", "Border")

					function CP:SetValue(color, silent)
						if typeof(color) ~= "Color3" then
							return
						end
						self.Value = color
						swatch.BackgroundColor3 = color
						if cpFlag then
							Library.Flags[cpFlag] = color
						end
						_I.notifyFeatureBindings(cpBindKey, color)
						if not silent and type(cpOpts.Callback) == "function" then
							task.spawn(cpOpts.Callback, color)
						end
					end

					function CP:GetValue()
						return self.Value
					end

					function CP:BindFeature(def)
						return Library:BindFeature(cpBindKey, def, self.Value)
					end

					swatch.MouseButton1Click:Connect(function()
						_I.openColorPickerPopup(swatch, CP.Value, function(newCol)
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
					local kbBindKey = kbFlag or _I.nextBindKey()
					local currentKey = kbOpts.Default
					local mode = kbOpts.Mode or "Toggle"
					local listening = false

					local KB = {
						Title = kbOpts.Title or title,
						Key = currentKey,
						KeyName = _I.formatKeyName(currentKey),
						Mode = mode,
						Active = (mode == "Always"),
					}
					table.insert(Library._keybinds, KB)

					local pillBtn = _I.createInstance("TextButton", {
						Size = UDim2.new(0, 0, 0, 20),
						AutomaticSize = Enum.AutomaticSize.X,
						Font = Enum.Font.GothamMedium,
						TextSize = 11,
						Text = KB.KeyName,
						AutoButtonColor = false,
						LayoutOrder = 3,
						Parent = rightTray,
					}, {
						_I.createInstance("UICorner", { CornerRadius = UDim.new(0, 5) }),
						_I.createInstance("UIPadding", { PaddingLeft = UDim.new(0, 7), PaddingRight = UDim.new(0, 7) }),
					})
					_I.bindTheme(pillBtn, "BackgroundColor3", "Control")
					_I.bindTheme(pillBtn, "TextColor3", "SubText")
					local kbStroke = _I.createInstance("UIStroke", {
						Thickness = 1,
						ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
						Parent = pillBtn,
					})
					_I.bindTheme(kbStroke, "Color", "Border")

					function KB:SetValue(newKey, silent)
						self.Key = newKey
						self.KeyName = _I.formatKeyName(newKey)
						pillBtn.Text = self.KeyName
						if kbFlag then
							Library.Flags[kbFlag] = newKey
						end
						_I.notifyFeatureBindings(kbBindKey, newKey)
						_I.refreshKeybindList()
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

					function KB:BindFeature(def)
						return Library:BindFeature(kbBindKey, def, self.Key)
					end

					pillBtn.MouseButton1Click:Connect(function()
						listening = true
						pillBtn.Text = "..."
						_I.tween(kbStroke, 0.15, { Color = Library.Theme.Accent })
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
						_I.refreshKeybindList()
						Library:Notify({
							Title = KB.Title,
							Description = "Keybind mode set to " .. KB.Mode,
							Duration = 2,
						})
					end)

					_I.trackConnection(Services.UserInputService.InputBegan:Connect(function(input, gp)
						if listening then
							if input.KeyCode == Enum.KeyCode.Escape or input.KeyCode == Enum.KeyCode.Backspace then
								listening = false
								KB:SetValue(nil)
								_I.tween(kbStroke, 0.15, { Color = Library.Theme.Border })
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
								_I.tween(kbStroke, 0.15, { Color = Library.Theme.Border })
							end
							return
						end
						if gp or not KB.Key or not Library:HasAccess(opts.RequiredTier) then
							return
						end
						if input.KeyCode ~= KB.Key and input.UserInputType ~= KB.Key then
							return
						end
						if KB.Mode == "Toggle" then
							KB.Active = not KB.Active
							_I.refreshKeybindList()
							if kbOpts.SyncToggle ~= false then
								Control:SetValue(KB.Active)
							end
							if type(kbOpts.Callback) == "function" then
								task.spawn(kbOpts.Callback, KB.Active)
							end
						elseif KB.Mode == "Hold" then
							KB.Active = true
							_I.refreshKeybindList()
							if kbOpts.SyncToggle ~= false then
								Control:SetValue(true)
							end
							if type(kbOpts.Callback) == "function" then
								task.spawn(kbOpts.Callback, true)
							end
						end
					end))

					_I.trackConnection(Services.UserInputService.InputEnded:Connect(function(input)
						if KB.Mode == "Hold" and KB.Key and (input.KeyCode == KB.Key or input.UserInputType == KB.Key) then
							KB.Active = false
							_I.refreshKeybindList()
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
				local bindKey = flag or _I.nextBindKey()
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

				local holder = _I.createInstance("Frame", {
					Size = UDim2.new(1, 0, 0, 38),
					BackgroundTransparency = 1,
					Parent = contentHolder,
				})
				registerItem(holder, title)
				_I.applyTierLock(holder, opts.RequiredTier, title, 6)

				local topRow = _I.createInstance("Frame", {
					Size = UDim2.new(1, 0, 0, 18),
					BackgroundTransparency = 1,
					Parent = holder,
				})

				local lbl = _I.createInstance("TextLabel", {
					Size = UDim2.new(0.7, 0, 1, 0),
					BackgroundTransparency = 1,
					Font = Enum.Font.GothamMedium,
					TextSize = 13,
					TextXAlignment = Enum.TextXAlignment.Left,
					Text = title,
					Parent = topRow,
				})
				_I.bindTheme(lbl, "TextColor3", "Text")

				local valLbl = _I.createInstance("TextLabel", {
					Size = UDim2.new(0.3, 0, 1, 0),
					Position = UDim2.new(0.7, 0, 0, 0),
					BackgroundTransparency = 1,
					Font = Enum.Font.GothamMedium,
					TextSize = 12,
					TextXAlignment = Enum.TextXAlignment.Right,
					Text = formatVal(value),
					Parent = topRow,
				})
				_I.bindTheme(valLbl, "TextColor3", "SubText")

				local trackBtn = _I.createInstance("TextButton", {
					Text = "",
					AutoButtonColor = false,
					Position = UDim2.fromOffset(0, 22),
					Size = UDim2.new(1, 0, 0, 14),
					BackgroundTransparency = 1,
					Parent = holder,
				}, {
					_I.createInstance("UIPadding", { PaddingLeft = UDim.new(0, 5), PaddingRight = UDim.new(0, 5) }),
				})

				local trackBg = _I.createInstance("Frame", {
					AnchorPoint = Vector2.new(0, 0.5),
					Position = UDim2.fromScale(0, 0.5),
					Size = UDim2.new(1, 0, 0, 5),
					Parent = trackBtn,
				}, {
					_I.createInstance("UICorner", { CornerRadius = UDim.new(1, 0) }),
				})
				_I.bindTheme(trackBg, "BackgroundColor3", "Control")

				local initAlpha = (maxVal > minVal) and ((value - minVal) / (maxVal - minVal)) or 0
				local fill = _I.createInstance("Frame", {
					Size = UDim2.fromScale(initAlpha, 1),
					Parent = trackBg,
				}, {
					_I.createInstance("UICorner", { CornerRadius = UDim.new(1, 0) }),
				})
				_I.bindTheme(fill, "BackgroundColor3", "Accent")

				local thumb = _I.createInstance("Frame", {
					AnchorPoint = Vector2.new(0.5, 0.5),
					Position = UDim2.fromScale(1, 0.5),
					Size = UDim2.fromOffset(10, 10),
					BackgroundColor3 = Color3.new(1, 1, 1),
					Parent = fill,
				}, {
					_I.createInstance("UICorner", { CornerRadius = UDim.new(1, 0) }),
				})
				local thumbStroke = _I.createInstance("UIStroke", { Thickness = 1.5, Parent = thumb })
				_I.bindTheme(thumbStroke, "Color", "Accent")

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
					end
					_I.notifyFeatureBindings(bindKey, snapped)
					local alpha = (maxVal > minVal) and ((snapped - minVal) / (maxVal - minVal)) or 0
					_I.tween(fill, 0.08, { Size = UDim2.fromScale(alpha, 1) }, Enum.EasingStyle.Quad)
					valLbl.Text = formatVal(snapped)
					if not silent and type(opts.Callback) == "function" then
						task.spawn(opts.Callback, snapped)
					end
				end

				function Control:GetValue()
					return self.Value
				end

				function Control:BindFeature(def)
					return Library:BindFeature(bindKey, def, self.Value)
				end

				local sliding = false
				local function sampleMouse(mouseX)
					local rel = math.clamp((mouseX - trackBg.AbsolutePosition.X) / math.max(1, trackBg.AbsoluteSize.X), 0, 1)
					Control:SetValue(minVal + (maxVal - minVal) * rel)
				end

				trackBtn.InputBegan:Connect(function(input)
					if input.UserInputType == Enum.UserInputType.MouseButton1 then
						sliding = true
						_I.tween(thumb, 0.12, { Size = UDim2.fromOffset(13, 13) })
						sampleMouse(input.Position.X)
					end
				end)
				_I.trackConnection(Services.UserInputService.InputChanged:Connect(function(input)
					if sliding and input.UserInputType == Enum.UserInputType.MouseMovement then
						sampleMouse(input.Position.X)
					end
				end))
				_I.trackConnection(Services.UserInputService.InputEnded:Connect(function(input)
					if sliding and input.UserInputType == Enum.UserInputType.MouseButton1 then
						sliding = false
						_I.tween(thumb, 0.14, { Size = UDim2.fromOffset(10, 10) })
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
				local bindKey = flag or _I.nextBindKey()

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

				local row = _I.createInstance("Frame", {
					Size = UDim2.new(1, 0, 0, 30),
					BackgroundTransparency = 1,
					Parent = contentHolder,
				})
				registerItem(row, title)
				_I.applyTierLock(row, opts.RequiredTier, title, 7)

				local lbl = _I.createInstance("TextLabel", {
					Size = UDim2.new(0.46, 0, 1, 0),
					BackgroundTransparency = 1,
					Font = Enum.Font.GothamMedium,
					TextSize = 13,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextTruncate = Enum.TextTruncate.AtEnd,
					Text = title,
					Parent = row,
				})
				_I.bindTheme(lbl, "TextColor3", "Text")

				local trigger = _I.createInstance("TextButton", {
					Text = "",
					AutoButtonColor = false,
					AnchorPoint = Vector2.new(1, 0.5),
					Position = UDim2.new(1, 0, 0.5, 0),
					Size = UDim2.new(0.54, 0, 0, 28),
					Parent = row,
				}, {
					_I.createInstance("UICorner", { CornerRadius = UDim.new(0, 7) }),
				})
				_I.bindTheme(trigger, "BackgroundColor3", "Control")
				local trigStroke = _I.createInstance("UIStroke", {
					Thickness = 1,
					ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
					Parent = trigger,
				})
				_I.bindTheme(trigStroke, "Color", "Border")

				local displayLbl = _I.createInstance("TextLabel", {
					Position = UDim2.fromOffset(10, 0),
					Size = UDim2.new(1, -30, 1, 0),
					BackgroundTransparency = 1,
					Font = Enum.Font.GothamMedium,
					TextSize = 12,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextTruncate = Enum.TextTruncate.AtEnd,
					Parent = trigger,
				})
				_I.bindTheme(displayLbl, "TextColor3", "Text")

				local arrow = _I.createInstance("ImageLabel", {
					AnchorPoint = Vector2.new(1, 0.5),
					Position = UDim2.new(1, -8, 0.5, 0),
					Size = UDim2.fromOffset(13, 13),
					BackgroundTransparency = 1,
					Parent = trigger,
				})
				_I.bindTheme(arrow, "ImageColor3", "SubText")
				_I.applyIcon(arrow, "chevron_down")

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
					end
					_I.notifyFeatureBindings(bindKey, self.Value)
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
					return Library:BindFeature(bindKey, def, self.Value)
				end

				trigger.MouseButton1Click:Connect(function()
					if Library._activePopup and Library._activePopup.Anchor == trigger then
						_I.closeActivePopup()
						return
					end
					_I.closeActivePopup()

					local overlayPos = _I.OverlayLayer.AbsolutePosition
					local trigPos = trigger.AbsolutePosition
					local trigSize = trigger.AbsoluteSize
					local maxH = math.min(#Control.Values * 30 + 12, 180)
					local px = trigPos.X - overlayPos.X
					local py = trigPos.Y - overlayPos.Y + trigSize.Y + 5
					if py + maxH > _I.OverlayLayer.AbsoluteSize.Y - 8 then
						py = math.max(8, trigPos.Y - overlayPos.Y - maxH - 5)
					end

					local menu = _I.createInstance("CanvasGroup", {
						Position = UDim2.fromOffset(px, py),
						Size = UDim2.fromOffset(trigSize.X, 0),
						GroupTransparency = 1,
						ZIndex = 220,
						Parent = _I.OverlayLayer,
					}, {
						_I.createInstance("UICorner", { CornerRadius = UDim.new(0, 8) }),
					})
					_I.bindTheme(menu, "BackgroundColor3", "Surface")
					local menuStroke = _I.createInstance("UIStroke", {
						Thickness = 1,
						ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
						Parent = menu,
					})
					_I.bindTheme(menuStroke, "Color", "Border")

					local scroll = _I.createInstance("ScrollingFrame", {
						Size = UDim2.fromScale(1, 1),
						BackgroundTransparency = 1,
						BorderSizePixel = 0,
						ScrollBarThickness = 2,
						CanvasSize = UDim2.fromOffset(0, #Control.Values * 30 + 8),
						ZIndex = 221,
						Parent = menu,
					}, {
						_I.createInstance("UIPadding", {
							PaddingTop = UDim.new(0, 4),
							PaddingBottom = UDim.new(0, 4),
							PaddingLeft = UDim.new(0, 4),
							PaddingRight = UDim.new(0, 4),
						}),
						_I.createInstance("UIListLayout", {
							SortOrder = Enum.SortOrder.LayoutOrder,
							Padding = UDim.new(0, 2),
						}),
					})
					_I.bindTheme(scroll, "ScrollBarImageColor3", "Accent")

					for _, optVal in ipairs(Control.Values) do
						local isSelected = multi and (Control.Value[optVal] == true) or (Control.Value == optVal)
						local itemBtn = _I.createInstance("TextButton", {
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
							_I.createInstance("UICorner", { CornerRadius = UDim.new(0, 6) }),
							_I.createInstance("UIPadding", { PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10) }),
						})
						_I.bindTheme(itemBtn, "BackgroundColor3", "SurfaceAlt")
						itemBtn.TextColor3 = isSelected and Library.Theme.AccentHover or Library.Theme.Text

						itemBtn.MouseEnter:Connect(function()
							_I.tween(itemBtn, 0.12, { BackgroundTransparency = 0.2 })
						end)
						itemBtn.MouseLeave:Connect(function()
							local sel = multi and (Control.Value[optVal] == true) or (Control.Value == optVal)
							_I.tween(itemBtn, 0.12, { BackgroundTransparency = sel and 0.35 or 1 })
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
								_I.tween(itemBtn, 0.12, {
									TextColor3 = nowSel and Library.Theme.AccentHover or Library.Theme.Text,
									BackgroundTransparency = nowSel and 0.35 or 1,
								})
							else
								Control:SetValue(optVal)
								_I.closeActivePopup()
							end
						end)
					end

					_I.tween(trigStroke, 0.16, { Color = Library.Theme.Accent })
					_I.tween(arrow, 0.2, { Rotation = 180 })
					_I.tween(menu, 0.22, { Size = UDim2.fromOffset(trigSize.X, maxH), GroupTransparency = 0 })

					Library._activePopup = {
						Frame = menu,
						Anchor = trigger,
						Close = function()
							_I.tween(trigStroke, 0.16, { Color = Library.Theme.Border })
							_I.tween(arrow, 0.2, { Rotation = 0 })
							if menu and menu.Parent then
								_I.tween(menu, 0.15, { Size = UDim2.fromOffset(trigSize.X, 0), GroupTransparency = 1 })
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

				local btn = _I.createInstance("TextButton", {
					Size = UDim2.new(1, 0, 0, 32),
					Text = "",
					AutoButtonColor = false,
					Parent = contentHolder,
				}, {
					_I.createInstance("UICorner", { CornerRadius = UDim.new(0, 7) }),
				})
				_I.bindTheme(btn, "BackgroundColor3", bgKey)
				registerItem(btn, opts.Title or "Button")
				_I.applyTierLock(btn, opts.RequiredTier, opts.Title or "Button", 7)

				local inner = _I.createInstance("Frame", {
					Size = UDim2.fromScale(1, 1),
					BackgroundTransparency = 1,
					Parent = btn,
				}, {
					_I.createInstance("UIListLayout", {
						FillDirection = Enum.FillDirection.Horizontal,
						HorizontalAlignment = Enum.HorizontalAlignment.Center,
						VerticalAlignment = Enum.VerticalAlignment.Center,
						Padding = UDim.new(0, 6),
					}),
				})

				if opts.Icon and opts.Icon ~= "" then
					local ic = _I.createInstance("ImageLabel", {
						Size = UDim2.fromOffset(14, 14),
						BackgroundTransparency = 1,
						ImageColor3 = Color3.new(1, 1, 1),
						Parent = inner,
					})
					ic.Visible = _I.applyIcon(ic, opts.Icon)
				end

				local btnLbl = _I.createInstance("TextLabel", {
					Size = UDim2.new(0, 0, 1, 0),
					AutomaticSize = Enum.AutomaticSize.X,
					BackgroundTransparency = 1,
					Font = Enum.Font.GothamBold,
					TextSize = 13,
					Text = opts.Title or "Button",
					Parent = inner,
				})
				_I.bindTheme(btnLbl, "TextColor3", "Text")

				if variant == "Secondary" then
					local st = _I.createInstance("UIStroke", {
						Thickness = 1,
						ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
						Parent = btn,
					})
					_I.bindTheme(st, "Color", "Border")
				end

				btn.MouseEnter:Connect(function()
					local hoverKey = (variant == "Primary" and "AccentHover") or (variant == "Danger" and "Danger") or "ControlHover"
					_I.tween(btn, 0.15, { BackgroundColor3 = Library.Theme[hoverKey] })
				end)
				btn.MouseLeave:Connect(function()
					_I.tween(btn, 0.15, { BackgroundColor3 = Library.Theme[bgKey] })
				end)
				btn.MouseButton1Click:Connect(function()
					if type(opts.Callback) == "function" then
						task.spawn(opts.Callback)
					end
				end)
				return {
					SetTitle = function(_, txt)
						btnLbl.Text = tostring(txt)
					end,
				}
			end

			function Section:AddButtonRow(buttons)
				buttons = buttons or {}
				local count = math.max(1, #buttons)
				local row = _I.createInstance("Frame", {
					Size = UDim2.new(1, 0, 0, 32),
					BackgroundTransparency = 1,
					Parent = contentHolder,
				}, {
					_I.createInstance("UIListLayout", {
						FillDirection = Enum.FillDirection.Horizontal,
						Padding = UDim.new(0, 8),
					}),
				})

				local searchNames = {}
				for _, bOpts in ipairs(buttons) do
					table.insert(searchNames, bOpts.Title or "")
					local variant = bOpts.Variant or "Secondary"
					local bgKey = (variant == "Primary" and "Accent") or (variant == "Danger" and "Danger") or "Control"
					local btn = _I.createInstance("TextButton", {
						Size = UDim2.new(1 / count, -(8 * (count - 1)) / count, 1, 0),
						Font = Enum.Font.GothamBold,
						TextSize = 13,
						Text = bOpts.Title or "Action",
						AutoButtonColor = false,
						Parent = row,
					}, {
						_I.createInstance("UICorner", { CornerRadius = UDim.new(0, 7) }),
					})
					_I.bindTheme(btn, "BackgroundColor3", bgKey)
					_I.bindTheme(btn, "TextColor3", "Text")
					_I.applyTierLock(btn, bOpts.RequiredTier, bOpts.Title or "Action", 7)

					if variant == "Secondary" then
						local st = _I.createInstance("UIStroke", {
							Thickness = 1,
							ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
							Parent = btn,
						})
						_I.bindTheme(st, "Color", "Border")
					end

					btn.MouseEnter:Connect(function()
						local hoverKey = (variant == "Primary" and "AccentHover") or (variant == "Danger" and "Danger") or "ControlHover"
						_I.tween(btn, 0.15, { BackgroundColor3 = Library.Theme[hoverKey] })
					end)
					btn.MouseLeave:Connect(function()
						_I.tween(btn, 0.15, { BackgroundColor3 = Library.Theme[bgKey] })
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
				local bindKey = flag or _I.nextBindKey()
				local value = tostring(opts.Default or "")

				local holder = _I.createInstance("Frame", {
					Size = UDim2.new(1, 0, 0, 52),
					BackgroundTransparency = 1,
					Parent = contentHolder,
				})
				registerItem(holder, title)
				_I.applyTierLock(holder, opts.RequiredTier, title, 7)

				local lbl = _I.createInstance("TextLabel", {
					Size = UDim2.new(1, 0, 0, 18),
					BackgroundTransparency = 1,
					Font = Enum.Font.GothamMedium,
					TextSize = 13,
					TextXAlignment = Enum.TextXAlignment.Left,
					Text = title,
					Parent = holder,
				})
				_I.bindTheme(lbl, "TextColor3", "Text")

				local box = _I.createInstance("TextBox", {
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
					_I.createInstance("UICorner", { CornerRadius = UDim.new(0, 7) }),
					_I.createInstance("UIPadding", { PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10) }),
				})
				_I.bindTheme(box, "BackgroundColor3", "Control")
				_I.bindTheme(box, "TextColor3", "Text")
				_I.bindTheme(box, "PlaceholderColor3", "Muted")
				local stroke = _I.createInstance("UIStroke", {
					Thickness = 1,
					ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
					Parent = box,
				})
				_I.bindTheme(stroke, "Color", "Border")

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
					end
					_I.notifyFeatureBindings(bindKey, str)
					if not silent and type(opts.Callback) == "function" then
						task.spawn(opts.Callback, str)
					end
				end

				function Control:GetValue()
					return self.Value
				end

				function Control:BindFeature(def)
					return Library:BindFeature(bindKey, def, self.Value)
				end

				box.Focused:Connect(function()
					_I.tween(stroke, 0.16, { Color = Library.Theme.Accent })
				end)
				box.FocusLost:Connect(function()
					_I.tween(stroke, 0.16, { Color = Library.Theme.Border })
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
				local bindKey = flag or _I.nextBindKey()
				local value = opts.Default or Library.Theme.Accent

				local row = _I.createInstance("Frame", {
					Size = UDim2.new(1, 0, 0, 26),
					BackgroundTransparency = 1,
					Parent = contentHolder,
				})
				registerItem(row, title)
				_I.applyTierLock(row, opts.RequiredTier, title, 6)

				local lbl = _I.createInstance("TextLabel", {
					Size = UDim2.new(1, -34, 1, 0),
					BackgroundTransparency = 1,
					Font = Enum.Font.GothamMedium,
					TextSize = 13,
					TextXAlignment = Enum.TextXAlignment.Left,
					Text = title,
					Parent = row,
				})
				_I.bindTheme(lbl, "TextColor3", "Text")

				local swatch = _I.createInstance("TextButton", {
					Text = "",
					AutoButtonColor = false,
					AnchorPoint = Vector2.new(1, 0.5),
					Position = UDim2.new(1, 0, 0.5, 0),
					Size = UDim2.fromOffset(26, 18),
					BackgroundColor3 = value,
					Parent = row,
				}, {
					_I.createInstance("UICorner", { CornerRadius = UDim.new(0, 5) }),
				})
				local st = _I.createInstance("UIStroke", {
					Thickness = 1,
					ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
					Parent = swatch,
				})
				_I.bindTheme(st, "Color", "Border")

				local Control = { Value = value, Flag = flag }

				function Control:SetValue(col, silent)
					if typeof(col) ~= "Color3" then
						return
					end
					self.Value = col
					swatch.BackgroundColor3 = col
					if flag then
						Library.Flags[flag] = col
					end
					_I.notifyFeatureBindings(bindKey, col)
					if not silent and type(opts.Callback) == "function" then
						task.spawn(opts.Callback, col)
					end
				end

				function Control:GetValue()
					return self.Value
				end

				function Control:BindFeature(def)
					return Library:BindFeature(bindKey, def, self.Value)
				end

				swatch.MouseButton1Click:Connect(function()
					_I.openColorPickerPopup(swatch, Control.Value, function(newCol)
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
				local bindKey = flag or _I.nextBindKey()
				local currentKey = opts.Default
				local mode = opts.Mode or "Toggle"
				local listening = false

				local row = _I.createInstance("Frame", {
					Size = UDim2.new(1, 0, 0, 26),
					BackgroundTransparency = 1,
					Parent = contentHolder,
				})
				registerItem(row, title)
				_I.applyTierLock(row, opts.RequiredTier, title, 6)

				local lbl = _I.createInstance("TextLabel", {
					Size = UDim2.new(1, -80, 1, 0),
					BackgroundTransparency = 1,
					Font = Enum.Font.GothamMedium,
					TextSize = 13,
					TextXAlignment = Enum.TextXAlignment.Left,
					Text = title,
					Parent = row,
				})
				_I.bindTheme(lbl, "TextColor3", "Text")

				local KB = {
					Title = title,
					Key = currentKey,
					KeyName = _I.formatKeyName(currentKey),
					Mode = mode,
					Active = (mode == "Always"),
				}
				table.insert(Library._keybinds, KB)

				local btn = _I.createInstance("TextButton", {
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
					_I.createInstance("UICorner", { CornerRadius = UDim.new(0, 5) }),
					_I.createInstance("UIPadding", { PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8) }),
				})
				_I.bindTheme(btn, "BackgroundColor3", "Control")
				_I.bindTheme(btn, "TextColor3", "SubText")
				local st = _I.createInstance("UIStroke", {
					Thickness = 1,
					ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
					Parent = btn,
				})
				_I.bindTheme(st, "Color", "Border")

				function KB:SetValue(newKey, silent)
					self.Key = newKey
					self.KeyName = _I.formatKeyName(newKey)
					btn.Text = self.KeyName
					if flag then
						Library.Flags[flag] = newKey
					end
					_I.notifyFeatureBindings(bindKey, newKey)
					_I.refreshKeybindList()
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

				function KB:BindFeature(def)
					return Library:BindFeature(bindKey, def, self.Key)
				end

				btn.MouseButton1Click:Connect(function()
					listening = true
					btn.Text = "..."
					_I.tween(st, 0.15, { Color = Library.Theme.Accent })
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
					_I.refreshKeybindList()
					Library:Notify({ Title = KB.Title, Description = "Mode: " .. KB.Mode, Duration = 2 })
				end)

				_I.trackConnection(Services.UserInputService.InputBegan:Connect(function(input, gp)
					if listening then
						if input.KeyCode == Enum.KeyCode.Escape or input.KeyCode == Enum.KeyCode.Backspace then
							listening = false
							KB:SetValue(nil)
							_I.tween(st, 0.15, { Color = Library.Theme.Border })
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
							_I.tween(st, 0.15, { Color = Library.Theme.Border })
						end
						return
					end
					if gp or not KB.Key or not Library:HasAccess(opts.RequiredTier) then
						return
					end
					if input.KeyCode == KB.Key or input.UserInputType == KB.Key then
						if KB.Mode == "Toggle" then
							KB.Active = not KB.Active
							_I.refreshKeybindList()
							if type(opts.Callback) == "function" then
								task.spawn(opts.Callback, KB.Active)
							end
						elseif KB.Mode == "Hold" then
							KB.Active = true
							_I.refreshKeybindList()
							if type(opts.Callback) == "function" then
								task.spawn(opts.Callback, true)
							end
						end
					end
				end))

				_I.trackConnection(Services.UserInputService.InputEnded:Connect(function(input)
					if KB.Mode == "Hold" and KB.Key and (input.KeyCode == KB.Key or input.UserInputType == KB.Key) then
						KB.Active = false
						_I.refreshKeybindList()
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
				local row = _I.createInstance("Frame", {
					Size = UDim2.new(1, 0, 0, 20),
					BackgroundTransparency = 1,
					Parent = contentHolder,
				})
				registerItem(row, (opts.Title or "") .. " " .. tostring(opts.Value or ""))

				local leftLbl = _I.createInstance("TextLabel", {
					Size = UDim2.new(opts.Value ~= nil and 0.55 or 1, 0, 1, 0),
					BackgroundTransparency = 1,
					Font = Enum.Font.GothamMedium,
					TextSize = 13,
					TextXAlignment = Enum.TextXAlignment.Left,
					Text = opts.Title or "",
					Parent = row,
				})
				_I.bindTheme(leftLbl, "TextColor3", "Text")

				local rightLbl = _I.createInstance("TextLabel", {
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
				_I.bindTheme(rightLbl, "TextColor3", "SubText")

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
				local line = _I.createInstance("Frame", {
					Size = UDim2.new(1, 0, 0, 1),
					BorderSizePixel = 0,
					Parent = contentHolder,
				})
				_I.bindTheme(line, "BackgroundColor3", "Border")
				return line
			end

			function Section:AddAvatar(opts)
				opts = opts or {}
				local ctrl = _I.buildAvatar2D(contentHolder, opts)
				registerItem(ctrl.Container, opts.Title or "Avatar")
				_I.applyTierLock(ctrl.Container, opts.RequiredTier, opts.Title or "Avatar", 8)
				return ctrl
			end

			function Section:AddAvatar3D(opts)
				opts = opts or {}
				local ctrl = _I.buildAvatar3D(contentHolder, opts)
				registerItem(ctrl.Container, opts.Title or "3D Avatar")
				_I.applyTierLock(ctrl.Container, opts.RequiredTier, opts.Title or "3D Avatar", 9)
				return ctrl
			end

			function Section:AddImage(opts)
				opts = opts or {}
				local ctrl = _I.buildImageControl(contentHolder, opts)
				registerItem(ctrl.Container, opts.Caption or opts.Title or "Image")
				_I.applyTierLock(ctrl.Container, opts.RequiredTier, opts.Caption or "Image", 8)
				return ctrl
			end

			function Section:AddPlanCard(opts)
				opts = opts or {}
				local ctrl = _I.buildPlanCard(contentHolder, opts)
				registerItem(ctrl.Container, opts.Title or "Plan Access")
				return ctrl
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
	_I.closeActivePopup()
	for _, vp in ipairs(_I._viewports) do
		pcall(vp.Destroy, vp)
	end
	table.clear(_I._viewports)
	for _, w in ipairs(self._widgets) do
		pcall(w.Destroy, w)
	end
	table.clear(self._widgets)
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
	table.clear(self._tierLocks)
	table.clear(_I._tierCallbacks)
	if _I.ScreenGui and _I.ScreenGui.Parent then
		_I.ScreenGui:Destroy()
	end
	if _G.__HuiGuiInstance == self then
		_G.__HuiGuiInstance = nil
	end
end

return Library
