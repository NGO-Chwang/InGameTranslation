Haidetrans_Out_ZH_EN = Haidetrans_Out_ZH_EN or {Templates = {}}

local function outgoing_table(lang)
    return Haidetrans_Out_ZH_EN
end

function Haidetrans_AddOutTemplate(targetLang, pat, repl, srcFile)
    if targetLang == 'EN' then
        outgoing_table(targetLang).Templates[pat] = repl
    end
end

function Haidetrans_TranslateOutgoing(zh, lang)
    local out = zh or ""
    for pat, repl in pairs(outgoing_table(lang).Templates or {}) do
        out = out:gsub(pat, repl)
    end
    return out
end

local QUICK = {
    {"集合走位", {
        {"集合", "stack pls"},
        {"分散", "spread pls"},
        {"远离", "move away pls"}, {"靠近", "move in pls"},
        {"进圈", "get in pls"}, {"出圈", "get out pls"},
        {"左边", "left"}, {"右边", "right"},
        {"去柱子", "move to the pillar pls"}, {"躲开", "dodge it pls"},
        {"别站正面", "don't stand in front pls"},
        {"去背后", "go behind the boss pls"},
        {"跑开", "run away pls"},
    }},
    {"开怪转阶段", {
        {"准备开", "pulling soon"}, {"开怪", "pull pls"},
        {"开", "go"}, {"停手", "stop dps pls"},
        {"控血", "hold dps pls"},
        {"爆发", "burst pls"},
        {"转火", "switch target pls"}, {"转火小怪", "switch to adds pls"},
        {"转火BOSS", "back to boss pls"},
        {"先骷髅", "skull first pls"}, {"进P2", "phase 2"},
        {"进P3", "phase 3"}, {"等一下", "wait a moment pls"},
    }},
    {"打断驱散", {
        {"打断", "interrupt pls"}, {"打断读条", "interrupt cast pls"},
        {"轮流打断", "interrupt rotation pls"},
        {"我打断", "I'll interrupt"},
        {"你打断", "you interrupt pls"}, {"驱散", "dispel pls"},
        {"驱散魔法", "dispel magic pls"}, {"解诅咒", "decurse pls"},
        {"解毒", "dispel poison pls"}, {"控制", "cc pls"},
        {"变羊", "sheep pls"}, {"闷棍", "sap pls"},
        {"冰冻陷阱", "freezing trap pls"}, {"恐惧", "fear pls"},
        {"沉默", "silence pls"}, {"眩晕", "stun pls"},
        {"打断施法", "interrupt the cast pls"},
        {"我来打断", "I'll interrupt"},
        {"下个我断", "I'll get the next interrupt"},
        {"下个你断", "you interrupt next pls"},
        {"打断治疗", "interrupt the heal pls"},
        {"打断BOSS", "interrupt the boss pls"},
        {"留好打断", "save your interrupt pls"},
        {"打断冷却中", "my interrupt is on cooldown"},
        {"打断失败", "I missed my interrupt"},
        {"沉默法系", "silence the caster pls"},
        {"别打断", "do not interrupt pls"},
    }},
    {"坦克仇恨", {
        {"嘲讽", "taunt pls"}, {"换坦", "tank swap pls"},
        {"主坦", "main tank"}, {"副坦", "off tank"},
        {"拉稳", "hold aggro pls"}, {"我OT了", "I pulled aggro"},
        {"仇恨高了", "threat is high"},
        {"注意仇恨", "watch your threat pls"},
        {"BOSS朝向", "watch boss facing pls"},
        {"不要嘲讽", "don't taunt pls"},
        {"拉住小怪", "pick up the adds pls"},
        {"换目标", "switch target pls"},
    }},
    {"治疗减伤", {
        {"奶我", "heal me pls"}, {"救我", "res me pls"},
        {"开减伤", "use defensives pls"},
        {"全开减伤", "all defensives pls"},
        {"抬血", "heal raid pls"},
        {"空蓝", "OOM"}, {"喝水", "drink pls"},
        {"回蓝", "MB"}, {"战复", "CR pls"},
        {"复活", "res pls"},
        {"别释放", "don't release pls"},
        {"跑尸", "corpse run"},
        {"等治疗", "wait for healers pls"},
        {"治疗跟上", "healers keep up pls"},
    }},
    {"团队增益", {
        {"嗜血", "lust pls"}, {"英勇", "heroism pls"},
        {"P2嗜血", "lust in P2 pls"},
        {"最后嗜血", "lust at the end pls"},
        {"开鼓", "use drums pls"}, {"补BUFF", "rebuff pls"},
        {"交大招", "use cooldowns pls"},
        {"小德爪子", "Mark of the Wild pls"},
        {"群爪", "Gift of the Wild pls"},
        {"萨满图腾", "shaman, totems pls"},
        {"力量图腾", "Strength of Earth Totem pls"},
        {"风怒图腾", "Windfury Totem pls"},
        {"空气之怒", "Wrath of Air Totem pls"},
        {"法力之泉", "Mana Spring Totem pls"},
        {"战栗图腾", "Tremor Totem pls"},
        {"根基图腾", "Grounding Totem pls"},
        {"王者祝福", "Blessing of Kings pls"},
        {"力量祝福", "Blessing of Might pls"},
        {"智慧祝福", "Blessing of Wisdom pls"},
        {"庇护祝福", "Blessing of Sanctuary pls"},
        {"团队王者", "Greater Blessing of Kings pls"},
        {"团队力量", "Greater Blessing of Might pls"},
        {"团队智慧", "Greater Blessing of Wisdom pls"},
        {"虔诚光环", "Devotion Aura pls"},
        {"惩戒光环", "Retribution Aura pls"},
        {"专注光环", "Concentration Aura pls"},
        {"暗抗光环", "Shadow Resistance Aura pls"},
        {"冰抗光环", "Frost Resistance Aura pls"},
        {"火抗光环", "Fire Resistance Aura pls"},
        {"关豹群", "hunter, turn off Aspect of the Pack pls"},
        {"强击光环", "Trueshot Aura pls"},
        {"战士吼血", "Commanding Shout pls"},
        {"战斗怒吼", "Battle Shout pls"},
        {"耐力BUFF", "Power Word: Fortitude pls"},
        {"精神BUFF", "Divine Spirit pls"},
        {"暗影防护", "Shadow Protection pls"},
        {"奥术智慧", "Arcane Intellect pls"},
        {"邪能智力", "Fel Intelligence pls"},
        {"DK寒冬号角", "Horn of Winter pls"},
    }},
    {"机制提醒", {
        {"躲地板", "move out pls"}, {"躲火", "move out of fire pls"},
        {"别踩冰", "don't stand on ice pls"},
        {"分担伤害", "soak pls"}, {"有人被点名", "targeted"},
        {"我被点名", "I'm targeted"},
        {"出人群", "move out pls"}, {"进人群", "stack up pls"},
        {"集合中间", "stack mid pls"},
        {"集合门口", "stack at entrance pls"},
        {"集合标记", "stack on marker pls"},
        {"小心火", "watch the fire pls"},
    }},
    {"进本拉人", {
        {"开团", "let's start the raid"},
        {"正在组团", "forming a raid"},
        {"准备检查", "ready check pls"},
        {"检查BUFF", "check buffs pls"},
        {"拉我", "summon me pls"},
        {"拉人", "summon pls"}, {"我到了", "I'm here"},
        {"我马上到", "I'll be there soon"},
        {"准备好了吗", "ready?"}, {"准备好了", "ready"},
        {"等一下", "wait a moment pls"},
        {"快点", "hurry up pls"}, {"还有位置吗", "any spots left?"},
        {"缺一个人", "need one more"},
        {"我掉线了", "I disconnected"},
        {"我回来了", "I'm back"},
        {"再来一次", "let's try again"},
        {"重置副本", "reset the dungeon pls"},
        {"谢谢", "thanks"}, {"辛苦了", "good job everyone"},
    }},
    {"掉落分配", {
        {"需求", "need"}, {"贪婪", "greed"},
        {"放弃", "pass"}, {"可以需求", "you can roll need"},
        {"不要需求", "don't roll need pls"},
        {"装备预留", "loot reserved"},
        {"装绑预留", "BoE reserved"},
        {"这是我的", "that's mine"},
        {"可以交易吗", "can you trade it pls?"},
        {"给我看看", "show me pls"},
        {"发装备", "link the item pls"},
        {"我不需要", "I don't need it"},
        {"请改拾取", "please change the loot method"},
        {"改队长分配", "please set loot to master looter"},
        {"改队伍分配", "please set loot to group loot"},
        {"改自由拾取", "please set loot to free for all"},
        {"改轮流拾取", "please set loot to round robin"},
        {"改需求优先", "please set loot to need before greed"},
        {"谁负责分配", "who is the master looter?"},
        {"谁是团长", "who is the raid leader?"},
        {"当前拾取方式", "what's the current loot method?"},
        {"改拾取门槛", "please change the loot threshold"},
        {"门槛改精良", "please set the loot threshold to rare"},
        {"门槛改史诗", "please set the loot threshold to epic"},
        {"全部掷点", "everyone roll pls"},
        {"先别拾取", "please don't loot yet"},
        {"先分配装备", "please distribute the loot first"},
    }},
    {"常用交流", {
        {"你好", "hello"}, {"早上好", "good morning"},
        {"晚上好", "good evening"}, {"谢谢", "thank you"},
        {"不用谢", "np"},
        {"抱歉", "sorry"}, {"没关系", "np"},
        {"再见", "bye"}, {"回头见", "see you later"},
        {"我明白了", "got it"},
        {"好的", "okay"}, {"不行", "no"},
        {"加油", "good luck"}, {"干得好", "good job"},
        {"等等", "hold on pls"}, {"小心", "watch out"},
    }},
    {"主天赋更改", {}},
    {"表情", {
        {":)", ":)"}, {":D", ":D"}, {";)", ";)"},
        {":(", ":("}, {":P", ":P"}, {"<3", "<3"},
    }},
}
local CHAT_TYPES = {
    {"AUTO", "自动"},
    {"SAY", "说话"}, {"PARTY", "小队"},
    {"RAID", "团队"}, {"RAID_WARNING", "团队警告"},
    {"YELL", "大喊"}, {"GUILD", "公会"},
    {"OFFICER", "官员"}, {"BATTLEGROUND", "战场"},
    {"WHISPER", "密语"},
}

local compose

local function chat_settings()
    HaidetransDB = HaidetransDB or {}
    HaidetransDB.outgoing = HaidetransDB.outgoing or {}
    local settings = HaidetransDB.outgoing
    if settings.quickLayoutClean ~= true then
        local old = settings.quickCategory
        if old == 12 then settings.quickCategory = 3
        elseif old == 13 then settings.quickCategory = 12
        elseif old == 14 then settings.quickCategory = 13 end
        settings.quickLayoutClean = true
    end
    if not settings.channel then settings.channel = 'AUTO' end
    if not settings.whisper then settings.whisper = '' end
    -- Outgoing quick replies use English only; no target-language selector.
    settings.lang = 'EN'
    return settings
end

local function get_channels()
    if type(GetChannelList) ~= "function" then return {} end
    local values = {GetChannelList()}
    local channels = {}
    for i = 1, #values, 3 do
        local id, name, disabled = values[i], values[i + 1], values[i + 2]
        if type(id) == "number" and type(name) == "string" and not disabled then
            channels[#channels + 1] = {id = id, name = name}
        end
    end
    return channels
end

local function channel_label(channel, number)
    if channel == "CHANNEL" then
        return "公共频道 #" .. tostring(number or "?")
    end
    for _, entry in ipairs(CHAT_TYPES) do
        if entry[1] == channel then return entry[2] end
    end
    return "自动"
end

local function current_channel()
    local settings = chat_settings()
    local channel = settings.channel or "AUTO"
    if channel == "CHANNEL" and settings.channelName then

        for _, joined in ipairs(get_channels()) do
            if joined.name == settings.channelName then
                return "CHANNEL", joined.id
            end
        end
        return "CHANNEL", nil
    end
    if channel ~= "AUTO" then return channel, settings.channelNum end
    if type(GetNumRaidMembers) == "function"
        and GetNumRaidMembers() > 0 then
        return "RAID", nil
    end
    if type(GetNumPartyMembers) == "function"
        and GetNumPartyMembers() > 0 then
        return "PARTY", nil
    end
    return "SAY", nil
end

local function translate_quick(item)
    if item[2] then return item[2] end
    return Haidetrans_TranslateOutgoing(item[1], 'EN')
end

local function print_error(message)
    if type(print) == "function" then
        print("|cffff7777HaideTrans|r: " .. message)
    end
end

local function send_output(out)
    local channel, number = current_channel()
    if type(out) ~= "string" or out == "" then return false end
    if channel == "WHISPER" then
        local target = chat_settings().whisper or ""
        target = target:gsub("^%s+", ""):gsub("%s+$", "")
        if target == "" then
            print_error("请先在密语对象中填写角色名。")
            return false
        end
        SendChatMessage(out, "WHISPER", nil, target)
    elseif channel == "CHANNEL" then
        if type(number) ~= "number" or number <= 0 then
            print_error("请先选择已加入的公共频道。")
            return false
        end
        SendChatMessage(out, "CHANNEL", nil, number)
    else
        SendChatMessage(out, channel)
    end
    return true
end

local function button(parent, width, height, text)
    local b = CreateFrame("Button", nil, parent, "UIPanelButtonTemplate")
    b:SetSize(width, height)
    b:SetText(text)
    return b
end

local function create_dropdown(frame, name, width, point, onMenu)
    local dropdown = CreateFrame("Frame", name, frame, "UIDropDownMenuTemplate")
    dropdown:SetPoint(unpack(point))
    UIDropDownMenu_SetWidth(dropdown, width)
    UIDropDownMenu_Initialize(dropdown, onMenu)
    return dropdown
end

-- Narrow two-column panel, matching the original width.
-- No search box; whisper recipient is only visible in whisper mode.
local PANEL_WIDTH = 188
local PANEL_HEIGHT = 402
local ROW_COUNT = 6
local COLUMN_COUNT = 2
local PAGE_SIZE = ROW_COUNT * COLUMN_COUNT
local BUTTON_WIDTH = 76
local BUTTON_HEIGHT = 23
local BUTTON_STEP = 27

local function short_label(s, max_chars)
    local chars, i = 0, 1
    local bytes = #s
    while i <= bytes and chars < max_chars do
        local b = s:byte(i)
        local step = (b < 128 and 1)
            or (b < 224 and 2)
            or (b < 240 and 3)
            or 4
        i = i + step
        chars = chars + 1
    end
    if i <= bytes then return s:sub(1, i - 1) .. '..' end
    return s
end

local function short_channel_label(channel, number)
    if channel == "AUTO" then return "自动" end
    if channel == "CHANNEL" then
        return "公共 #" .. tostring(number or "?")
    end
    return channel_label(channel, number)
end

local function all_matches(categoryIndex)
    local results = {}
    for groupIndex, group in ipairs(QUICK) do
        if group[1] == '主天赋更改' then
            local specs = Haidetrans_QuickSpec
            group[2] = specs and specs.Choices() or {{'PVP', 'ms pvp'}}
        end
        if categoryIndex == 0 or groupIndex == categoryIndex then
            for _, item in ipairs(group[2]) do
                results[#results + 1] = item
            end
        end
    end
    return results
end

local function ensure_compose_ui()
    if compose then return end
    local frame = CreateFrame("Frame", "HaidetransComposeFrame", UIParent)
    compose = frame
    frame:SetSize(PANEL_WIDTH, PANEL_HEIGHT)
    frame:SetPoint("CENTER")
    frame:SetFrameStrata("DIALOG")
    frame:SetBackdrop({
        bgFile = "Interface\\DialogFrame\\UI-DialogBox-Background",
        edgeFile = "Interface\\DialogFrame\\UI-DialogBox-Border",
        tile = true, tileSize = 32, edgeSize = 32,
        insets = {left = 8, right = 8, top = 8, bottom = 8},
    })
    frame:Hide()
    if frame.SetClampedToScreen then frame:SetClampedToScreen(true) end
    frame:SetMovable(true)
    frame:EnableMouse(true)
    frame:RegisterForDrag("LeftButton")
    frame:SetScript("OnDragStart", function(self) self:StartMoving() end)
    frame:SetScript("OnDragStop", function(self) self:StopMovingOrSizing() end)

    local function add_label(value, x, y, width)
        local label = frame:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
        label:SetPoint("TOPLEFT", x, y)
        if width then
            label:SetWidth(width)
            label:SetJustifyH("LEFT")
        end
        label:SetText(value)
        return label
    end

    local title = frame:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    title:SetPoint("TOPLEFT", 13, -14)
    title:SetText("副本快捷回复")
    local close = CreateFrame("Button", nil, frame, "UIPanelCloseButton")
    close:SetPoint("TOPRIGHT", -2, -2)
    add_label("左键发送 / 右键预览", 15, -39, 159)

    add_label("频道", 15, -70)
    add_label("分类", 15, -137)
    local classInfo = add_label("当前职业：读取中", 15, -102, 160)
    frame.classInfo = classInfo

    local whisperLabel = add_label("密语给", 15, -102)
    local whisper = CreateFrame("EditBox", nil, frame, "InputBoxTemplate")
    whisper:SetSize(96, 19)
    whisper:SetPoint("TOPRIGHT", -18, -95)
    whisper:SetAutoFocus(false)
    whisper:SetMaxLetters(50)
    whisper:SetScript("OnTextChanged", function(self)
        chat_settings().whisper = self:GetText() or ""
    end)
    whisper:SetScript("OnEscapePressed", function(self) self:ClearFocus() end)
    frame.whisperBox = whisper

    local function display_channel()
        local settings = chat_settings()
        UIDropDownMenu_SetText(
            frame.channelDropDown,
            short_channel_label(settings.channel, settings.channelNum)
        )
        if settings.channel == "WHISPER" then
            classInfo:Hide()
            whisper:Show()
            whisperLabel:Show()
        else
            whisper:Hide()
            whisperLabel:Hide()
            classInfo:Show()
        end
    end

    local channelDD = create_dropdown(
        frame, "HaidetransOutgoingChannelDD", 111,
        {"TOPLEFT", 35, -55},
        function(self, level)
            local function add(channel, name, number, stableName)
                local info = UIDropDownMenu_CreateInfo()
                info.text = name
                info.func = function()
                    local settings = chat_settings()
                    settings.channel = channel
                    settings.channelNum = number
                    settings.channelName = stableName
                    display_channel()
                end
                UIDropDownMenu_AddButton(info, level)
            end
            for _, entry in ipairs(CHAT_TYPES) do
                add(entry[1], entry[2])
            end
            for _, joined in ipairs(get_channels()) do
                add("CHANNEL", "#" .. joined.id .. " " .. joined.name,
                    joined.id, joined.name)
            end
        end
    )
    frame.channelDropDown = channelDD

    local categoryDD = create_dropdown(
        frame, "HaidetransOutgoingCategoryDD", 111,
        {"TOPLEFT", 35, -122},
        function(self, level)
            local function add(index, value)
                local info = UIDropDownMenu_CreateInfo()
                info.text = value
                info.func = function() frame.ShowCategory(index) end
                UIDropDownMenu_AddButton(info, level)
            end
            add(0, "全部分类")
            for i, group in ipairs(QUICK) do add(i, group[1]) end
        end
    )
    frame.categoryDropdown = categoryDD

    local counter = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    counter:SetPoint("TOPLEFT", 16, -165)
    counter:SetWidth(156)
    counter:SetJustifyH("LEFT")
    frame.countLabel = counter

    local status = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    status:SetPoint("BOTTOMLEFT", 16, 40)
    status:SetWidth(156)
    status:SetJustifyH("LEFT")
    status:SetText("点击短句直接发送")
    frame.statusText = status

    local prev = button(frame, 72, 22, "上一页")
    prev:SetPoint("BOTTOMLEFT", 15, 13)
    local nextButton = button(frame, 72, 22, "下一页")
    nextButton:SetPoint("BOTTOMRIGHT", -15, 13)
    frame.prevButton = prev
    frame.nextButton = nextButton

    frame.quickGroups = QUICK
    frame.categoryIndex = 1
    frame.pageOffset = 1
    frame.matches = {}
    local quickButtons = {}

    local function send_quick(entry)
        local out = translate_quick(entry)
        if send_output(out) then
            local channel = short_channel_label(
                chat_settings().channel,
                chat_settings().channelNum
            )
            status:SetText("已发送到" .. channel)
        else
            status:SetText("未发送：检查频道/密语")
        end
    end

    local function show_tip(owner, entry)
        if not GameTooltip then return end
        GameTooltip:SetOwner(owner, "ANCHOR_LEFT")
        GameTooltip:AddLine(entry[1] or "快捷回复")
        GameTooltip:AddLine("发送：" .. translate_quick(entry), 1, 1, 1, true)
        GameTooltip:Show()
    end

    for i = 1, PAGE_SIZE do
        local b = button(frame, BUTTON_WIDTH, BUTTON_HEIGHT, "")
        local column = (i - 1) % COLUMN_COUNT
        local row = math.floor((i - 1) / COLUMN_COUNT)
        b:SetPoint("TOPLEFT", 15 + column * 81,
            -184 - row * BUTTON_STEP)
        if b.RegisterForClicks then
            b:RegisterForClicks("LeftButtonUp", "RightButtonUp")
        end
        quickButtons[i] = b
    end
    frame.quickButtons = quickButtons

    local function render()
        local entries = frame.matches
        local total = #entries
        local first = frame.pageOffset
        if total == 0 then
            counter:SetText("该分类暂无快捷回复")
        else
            local last = math.min(first + PAGE_SIZE - 1, total)
            counter:SetText(first .. "-" .. last .. " / " .. total)
        end
        for i, b in ipairs(quickButtons) do
            local entry = entries[first + i - 1]
            if entry then
                b:SetText(short_label(entry[1], 4))
                b:Show()
                b:SetScript("OnClick", function(self, mouse)
                    if mouse == "RightButton" then
                        status:SetText("预览：" .. short_label(translate_quick(entry), 15))
                    else
                        send_quick(entry)
                    end
                end)
                b:SetScript("OnEnter", function(self) show_tip(self, entry) end)
                b:SetScript("OnLeave", function()
                    if GameTooltip then GameTooltip:Hide() end
                end)
            else
                b:Hide()
            end
        end
        if prev.SetEnabled then prev:SetEnabled(first > 1) end
        if nextButton.SetEnabled then
            nextButton:SetEnabled(first + PAGE_SIZE <= total)
        end
    end

    local function shift_page(steps)
        local total = #frame.matches
        local lastStart = math.max(1,
            math.floor(math.max(total - 1, 0) / PAGE_SIZE) * PAGE_SIZE + 1)
        frame.pageOffset = math.max(1,
            math.min(lastStart, frame.pageOffset + steps * PAGE_SIZE))
        render()
    end
    frame.ShiftPage = shift_page

    function frame.ShowCategory(index)
        if type(index) ~= 'number' or index < 0 or index > #QUICK then
            index = 1
        end
        frame.categoryIndex = index
        chat_settings().quickCategory = index
        UIDropDownMenu_SetText(categoryDD,
            index == 0 and "全部分类" or QUICK[index][1])
        frame.matches = all_matches(index)
        frame.pageOffset = 1
        render()
    end

    prev:SetScript("OnClick", function() shift_page(-1) end)
    nextButton:SetScript("OnClick", function() shift_page(1) end)
    frame:EnableMouseWheel(true)
    frame:SetScript("OnMouseWheel", function(self, delta)
        shift_page(delta > 0 and -1 or 1)
    end)
    for _, b in ipairs(quickButtons) do
        b:EnableMouseWheel(true)
        b:SetScript("OnMouseWheel", function(self, delta)
            shift_page(delta > 0 and -1 or 1)
        end)
    end

    frame:SetScript("OnShow", function()
        local settings = chat_settings()
        whisper:SetText(settings.whisper or "")
        local className
        if type(UnitClass) == "function" then
            className = UnitClass("player")
        end
        classInfo:SetText("当前职业：" .. (className or "未知"))
        display_channel()
        frame.ShowCategory(settings.quickCategory or 1)
    end)
end

function Haidetrans_OpenCompose()
    ensure_compose_ui()
    compose:Show()
end

function Haidetrans_ToggleCompose()
    ensure_compose_ui()
    if compose:IsShown() then compose:Hide()
    else Haidetrans_OpenCompose() end
end
