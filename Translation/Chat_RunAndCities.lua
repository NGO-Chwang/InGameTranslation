Haidetrans_RunAndCities = Haidetrans_RunAndCities or {}
local M = Haidetrans_RunAndCities
local gsub, find, lower = string.gsub, string.find, string.lower

-- City names as they exist in 3.3.5/WotLK. Ordinary words such as "if"
-- and "darn" must not be globally overwritten by ambiguous city abbreviations.
local D = Haidetrans_V12_Data
if D and D.words and D.phrases then
    local cities = {
        stormwind = '暴风城', sw = '暴风城',
        ironforge = '铁炉堡',
        darnassus = '达纳苏斯',
        exodar = '埃索达', exo = '埃索达',
        orgrimmar = '奥格瑞玛', org = '奥格瑞玛', orgri = '奥格瑞玛',
        thunderbluff = '雷霆崖', tb = '雷霆崖',
        undercity = '幽暗城', uc = '幽暗城',
        silvermoon = '银月城', smc = '银月城',
        shattrath = '沙塔斯城', shatt = '沙塔斯城', shat = '沙塔斯城',
        dalaran = '达拉然', dala = '达拉然', dal = '达拉然',
        sunwell = '太阳井高地', swp = '太阳井高地',
        -- Common travel/trading hubs rather than playable-race capitals.
        gadgetzan = '加基森', ratchet = '棘齿城',
        everlook = '永望镇', goldshire = '闪金镇',
    }
    for key, zh in pairs(cities) do
        D.words[key] = zh
        if Mytrans_Exact then Mytrans_Exact[key] = zh end
    end
    local phrases = {
        {'stormwind city', '暴风城'},
        {'storm wind', '暴风城'},
        {'iron forge', '铁炉堡'},
        {'thunder bluff', '雷霆崖'},
        {'silvermoon city', '银月城'},
        {'silver moon', '银月城'},
        {'the exodar', '埃索达'},
        {'shattrath city', '沙塔斯城'},
        {'booty bay', '藏宝海湾'},
        {'area 52', '52区'},
        {'sunwell plateau', '太阳井高地'},
    }
    for i = #phrases, 1, -1 do
        table.insert(D.phrases, 1, phrases[i])
        if Mytrans_PhraseExact then
            Mytrans_PhraseExact[phrases[i][1]] = phrases[i][2]
        end
    end
end

local function has_word(text, word)
    return find(text, '%f[%w]' .. word .. '%f[%W]') ~= nil
end
local function has_any(text, words)
    for _, word in ipairs(words) do
        if has_word(text, word) then return true end
    end
    return false
end

local city_hints = {
    'portal', 'portals', 'port', 'teleport', 'teleportation', 'tele',
    'tp', 'city', 'capital', 'mage', 'hearth', 'hearthstone',
    'bank', 'auction', 'auctionhouse', 'ah', 'travel', 'traveling',
    'meet', 'meeting', 'flight', 'taxi',
}
local raid_hints = {
    'raid', 'raids', 'raiding', 'boss', 'bosses', 'trash',
    'clear', 'clearing', 'farm', 'farming', 'progress',
    '25m', '10m', '25hc', '10hc', 'sunwell', 'swp',
}

local function is_sunwell_context(raw)
    -- Location-related language wins even in recruitment messages:
    -- "LFM SW portal" asks for a city teleport, not a Sunwell raid.
    if has_any(raw, city_hints)
        or find(raw, '%f[%w]go%s+to%s+sw%f[%W]')
        or find(raw, '%f[%w]to%s+sw%f[%W]')
        or find(raw, '%f[%w]from%s+sw%f[%W]')
        or find(raw, '%f[%w]at%s+sw%f[%W]')
        or find(raw, '%f[%w]in%s+sw%f[%W]') then
        return false
    end
    if has_any(raw, raid_hints)
        or find(raw, '%f[%w]sw%s*%d+%f[%W]')
        or find(raw, '%f[%w]sw%s+run%f[%W]') then
        return true
    end
    local context = Haidetrans_V19_Context
    return context and context.IsRecruitment and context.IsRecruitment(raw) or false
end

local early_city_phrases = {
    {'stormwind%s+city', '暴风城'},
    {'storm%s+wind', '暴风城'},
    {'iron%s+forge', '铁炉堡'},
    {'thunder%s+bluff', '雷霆崖'},
    {'silvermoon%s+city', '银月城'},
    {'silver%s+moon', '银月城'},
    {'the%s+exodar', '埃索达'},
    {'shattrath%s+city', '沙塔斯城'},
    {'booty%s+bay', '藏宝海湾'},
    {'area%s+52', '52区'},
    {'sunwell%s+plateau', '太阳井高地'},
}

-- Before generic translation (which previously turned every SW into Sunwell).
-- Called only on the already URL/link-protected text from the translation engine.
function M.PreInline(text, original)
    local raw = lower(original or text or '')
    -- Handle complete names first, otherwise earlier word rules can produce
    -- redundant results such as "暴风城城市" for "Stormwind City".
    for _, entry in ipairs(early_city_phrases) do
        text = gsub(text, '%f[%w]' .. entry[1] .. '%f[%W]', function()
            return entry[2]
        end)
    end
    local sw = is_sunwell_context(raw) and '太阳井高地' or '暴风城'
    text = gsub(text, '%f[%w]sw%f[%W]', function() return sw end)
    text = gsub(text, '%f[%w]swp%f[%W]', '太阳井高地')

    -- IF is usually the English conditional "if". Only map it when clearly
    -- used as a city destination; do not break e.g. "if you need help".
    local source_case = original or text or ''
    -- Even capitalized IF can start an English conditional sentence.
    local conditional_if = false
    for _, next_word in ipairs({'i', 'you', 'u', 'we', 'they', 'he', 'she',
        'it', 'there', 'anyone', 'someone', 'not', 'only', 'your'}) do
        if find(raw, '%f[%w]if%s+' .. next_word .. '%f[%W]') then
            conditional_if = true
            break
        end
    end
    local ironforge_short = (not conditional_if and
        find(source_case, '%f[%w]IF%f[%W]'))
        or find(raw, '%f[%w]portal%s+if%f[%W]')
        or find(raw, '%f[%w]portal%s+to%s+if%f[%W]')
        or find(raw, '%f[%w]tp%s+if%f[%W]')
        or find(raw, '%f[%w]teleport%s+to%s+if%f[%W]')
        or find(raw, '%f[%w]to%s+if%f[%W]')
        or find(raw, '%f[%w]at%s+if%f[%W]')
        or find(raw, '%f[%w]in%s+if%f[%W]')
        or find(raw, '%f[%w]from%s+if%f[%W]')
    if ironforge_short then
        text = gsub(text, '%f[%w]if%f[%W]', '铁炉堡')
    end
    -- Less universal city abbreviations need a travel/city hint.
    if has_any(raw, city_hints) then
        text = gsub(text, '%f[%w]og%f[%W]', '奥格瑞玛')
        text = gsub(text, '%f[%w]darn%f[%W]', '达纳苏斯')
    end
    return text
end

local function subword(text, word, target)
    return (gsub(text, '%f[%w]' .. word .. '%f[%W]',
        function() return target end))
end

function M.Inline(text, source)

    text = gsub(text, '%f[%w]per%s+run%f[%W]', '每次')
    text = gsub(text, '%f[%w]one%s+run%f[%W]', '一次')
    text = gsub(text, '%f[%w]two%s+runs%f[%W]', '2次')
    text = gsub(text, '%f[%d](%d+)%s+runs?%f[%W]', '%1次')
    text = gsub(text, '%f[%w]run%s+out%s+of%f[%W]', '用完')
    text = gsub(text, '%f[%w]run%s+out%f[%W]', '用完')

    text = subword(text, 'run', '跑')

    text = subword(text, 'runs', '运行')

    text = gsub(text, '%f[%w]ud%s+rogue%f[%W]',
        '亡灵盗贼')
    text = gsub(text, '%f[%w]ud%s+priest%f[%W]',
        '亡灵牧师')
    text = subword(text, 'ud', '幽暗城')

    text = gsub(text, '%f[%w]shattered%s+halls%f[%W]',
        '破碎大厅')
    text = gsub(text, '%f[%w]sethekk%s+halls%f[%W]',
        '塞泰克大厅')
    return text
end
