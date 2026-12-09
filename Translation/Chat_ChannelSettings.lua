local CHANNELS = {
    {'SAY', '说话'},
    {'YELL', '大喊'},
    {'PARTY', '小队'},
    {'PARTY_LEADER', '小队队长'},
    {'RAID', '团队'},
    {'RAID_LEADER', '团队队长'},
    {'GUILD', '公会'},
    {'OFFICER', '官员'},
    {'WHISPER', '收到的密语'},
    {'WHISPER_INFORM', '发出的密语'},
    {'CHANNEL', '公共频道总开关'},
    {'EMOTE', '表情'},
    {'BATTLEGROUND', '战场'},
    {'BATTLEGROUND_LEADER', '战场队长'},
    {'RAID_WARNING', '团队警告'},
    {'PUBLIC_GENERAL', '综合频道'},
    {'PUBLIC_TRADE', '交易频道'},
    {'PUBLIC_LFG', '寻求组队频道'},
    {'PUBLIC_WORLD', '世界频道'},
    {'PUBLIC_DEFENSE', '本地防务频道'},
    {'PUBLIC_OTHER', '其他自定义频道'},
}

local panel
local captureFrame
local bindingButtons = {}

local function activeKey(action)
    if type(GetBindingKey) == 'function' then
        return GetBindingKey(action)
    end
    return nil
end

local function updateKeyButtons()
    for action, button in pairs(bindingButtons) do
        button:SetText(activeKey(action) or '点击设置快捷键')
    end
end

local function saveBindings()
    if type(SaveBindings) ~= 'function' then return end
    local set = type(GetCurrentBindingSet) == 'function'
        and GetCurrentBindingSet() or 1
    SaveBindings(set)
end

local function saveBinding(key, action)
    if type(SetBinding) ~= 'function' or not action then return false end
    local old = activeKey(action)
    if not SetBinding(key, action) then
        updateKeyButtons()
        return false
    end
    if old and old ~= key then SetBinding(old) end
    saveBindings()
    updateKeyButtons()
    return true
end

local function clearBinding(action)
    local key = activeKey(action)
    if key and type(SetBinding) == 'function' then
        if SetBinding(key) then saveBindings() end
    end
    updateKeyButtons()
end

local function captureKey(self, key)
    if key == 'ESCAPE' then
        self:Hide()
        updateKeyButtons()
        return
    end
    if key == 'LSHIFT' or key == 'RSHIFT'
        or key == 'LCTRL' or key == 'RCTRL'
        or key == 'LALT' or key == 'RALT' then
        return
    end
    if key == 'UNKNOWN' or not key or key == '' then return end
    local parts = {}
    if IsControlKeyDown and IsControlKeyDown() then
        parts[#parts + 1] = 'CTRL-'
    end
    if IsAltKeyDown and IsAltKeyDown() then
        parts[#parts + 1] = 'ALT-'
    end
    if IsShiftKeyDown and IsShiftKeyDown() then
        parts[#parts + 1] = 'SHIFT-'
    end
    parts[#parts + 1] = key
    local combo = table.concat(parts)
    self:Hide()
    if not saveBinding(combo, self.bindingAction) then
        print('HaideTrans: 按键绑定失败，请在游戏按键设置中修改。')
    end
end

local function createCapture()
    if captureFrame then return captureFrame end
    captureFrame = CreateFrame(
        'Frame', 'HaidetransKeyCaptureFrame', UIParent
    )
    captureFrame:SetFrameStrata('DIALOG')
    captureFrame:SetSize(270, 70)
    captureFrame:SetPoint('CENTER', UIParent, 'CENTER', 0, 0)
    captureFrame:SetBackdrop({
        bgFile = 'Interface\\DialogFrame\\UI-DialogBox-Background',
        edgeFile = 'Interface\\Tooltips\\UI-Tooltip-Border',
        tile = true,
        tileSize = 16,
        edgeSize = 16,
        insets = {left = 4, right = 4, top = 4, bottom = 4},
    })
    captureFrame:EnableMouse(true)
    captureFrame:EnableKeyboard(true)
    local label = captureFrame:CreateFontString(
        nil, 'ARTWORK', 'GameFontNormal'
    )
    label:SetPoint('CENTER', 0, 0)
    label:SetText('请按下要绑定的按键（Esc 取消）')
    captureFrame:SetScript('OnKeyDown', captureKey)
    captureFrame:Hide()
    return captureFrame
end

function Haidetrans_CreateSettings()
    if panel then return end
    panel = CreateFrame(
        'Frame', 'HaidetransSettingsPanel', UIParent
    )
    panel.name = 'HaideTrans'
    local title = panel:CreateFontString(
        nil, 'ARTWORK', 'GameFontNormalLarge'
    )
    title:SetPoint('TOPLEFT', 16, -16)
    title:SetText('HaideTrans 翻译设置')
    local outButton = CreateFrame(
        'Button', 'HaidetransOpenComposeButton',
        panel, 'UIPanelButtonTemplate'
    )
    outButton:SetSize(158, 24)
    outButton:SetPoint('TOPRIGHT', -16, -10)
    outButton:SetText('副本快捷回复')
    outButton:SetScript('OnClick', function()
        if Haidetrans_OpenCompose then
            Haidetrans_OpenCompose()
        end
    end)
    panel.composeButton = outButton
    local note = panel:CreateFontString(
        nil, 'ARTWORK', 'GameFontHighlightSmall'
    )
    note:SetPoint('TOPLEFT', title, 'BOTTOMLEFT', 0, -10)
    note:SetText('聊天翻译与快捷回复可分别设置快捷键。')
    local enabled = CreateFrame(
        'CheckButton', 'HaidetransEnabledCheck',
        panel, 'InterfaceOptionsCheckButtonTemplate'
    )
    enabled:SetPoint('TOPLEFT', note, 'BOTTOMLEFT', 0, -14)
    local enabledText = enabled.Text
        or _G['HaidetransEnabledCheckText']
    if enabledText then enabledText:SetText('启用聊天翻译') end
    enabled:SetScript('OnClick', function(self)
        HaidetransDB.enabled = self:GetChecked() and true or false
    end)
    panel.enabledCheck = enabled
    local function addKeyRow(labelText, action, relative, y)
        local keyLabel = panel:CreateFontString(
            nil, 'ARTWORK', 'GameFontNormal'
        )
        keyLabel:SetPoint('TOPLEFT', relative, 'BOTTOMLEFT', 4, y)
        keyLabel:SetText(labelText)
        keyLabel:SetWidth(142)
        keyLabel:SetJustifyH('LEFT')
        local keyButton = CreateFrame(
            'Button', nil, panel, 'UIPanelButtonTemplate'
        )
        keyButton:SetSize(140, 24)
        keyButton:SetPoint('LEFT', keyLabel, 'RIGHT', 9, 0)
        keyButton:SetScript('OnClick', function()
            local capture = createCapture()
            capture.bindingAction = action
            capture:Show()
        end)
        bindingButtons[action] = keyButton
        local clearButton = CreateFrame(
            'Button', nil, panel, 'UIPanelButtonTemplate'
        )
        clearButton:SetSize(68, 24)
        clearButton:SetPoint('LEFT', keyButton, 'RIGHT', 8, 0)
        clearButton:SetText('清除')
        clearButton:SetScript('OnClick', function()
            clearBinding(action)
        end)
        return keyLabel
    end

    local translationKeyLabel = addKeyRow(
        '聊天翻译快捷键', 'HAIDETRANS_TOGGLE', enabled, -16
    )
    local quickKeyLabel = addKeyRow(
        '快捷回复快捷键', 'HAIDETRANS_QUICK_REPLY', translationKeyLabel, -17
    )
    local header = panel:CreateFontString(
        nil, 'ARTWORK', 'GameFontNormal'
    )
    header:SetPoint('TOPLEFT', quickKeyLabel, 'BOTTOMLEFT', 0, -23)
    header:SetText('需要翻译的频道（每行三个）')
    local checks = {}
    for i, row in ipairs(CHANNELS) do
        local frameName = 'HaidetransChannelCheck_' .. row[1]
        local c = CreateFrame(
            'CheckButton', frameName,
            panel, 'InterfaceOptionsCheckButtonTemplate'
        )
        local col = (i - 1) % 3
        local r = math.floor((i - 1) / 3)
        c:SetPoint(
            'TOPLEFT', header, 'BOTTOMLEFT',
            col * 168, -12 - r * 31
        )
        local label = c.Text or _G[frameName .. 'Text']
        if label then label:SetText(row[2]) end
        c:SetScript('OnClick', function(self)
            HaidetransDB.channels = HaidetransDB.channels or {}
            HaidetransDB.channels[row[1]] =
                self:GetChecked() and true or false
        end)
        checks[#checks + 1] = {key = row[1], widget = c}
    end
    panel.channelChecks = checks
    panel:SetScript('OnShow', function()
        if not HaidetransDB then return end
        enabled:SetChecked(HaidetransDB.enabled ~= false)
        for _, v in ipairs(checks) do
            local channels = HaidetransDB.channels
            v.widget:SetChecked(
                not channels or channels[v.key] ~= false
            )
        end
        updateKeyButtons()
    end)
    InterfaceOptions_AddCategory(panel)
end

function Haidetrans_OpenSettings()
    if not panel then Haidetrans_CreateSettings() end
    InterfaceOptionsFrame_OpenToCategory(panel)
    InterfaceOptionsFrame_OpenToCategory(panel)
end
