-- WotLK 3.3.5 and earlier: playable races and common player shorthand.
-- Keep all display text Chinese; this file only affects incoming translation.
local D = Haidetrans_V12_Data
if D and D.words then
    local WORDS = {
        prefer = '最好', preff = '最好', pref = '最好',
        cool = '酷',
        leveling = '升级',
        -- Player abbreviations: bomi is a balance druid; exp defaults to experience.
        bomi = '鸟德', boomie = '鸟德', exp = '经验',
        dlock = '恶魔术', rpala = '惩戒骑', rpal = '惩戒骑', rpa = '惩戒骑',
        free = '免费',
        -- SW defaults to Stormwind; raid shorthand is disambiguated by Chat_RunAndCities.
        sw = '暴风城', swp = '太阳井高地', sunwell = '太阳井高地',
        semiguide = '半教学团', semiguided = '半教学团',
        trinkfarm = '刷饰品', trinketfarm = '刷饰品',
        monday = '星期一', tuesday = '星期二',
        wednesday = '星期三', thursday = '星期四',
        friday = '星期五', saturday = '星期六', sunday = '星期日',
        fastfly = '快速飞行', fastflying = '快速飞行',
        fastflight = '快速飞行',
        dualtalent = '双天赋', dualtalents = '双天赋',
        dualspec = '双天赋', dualspecs = '双天赋',
        -- Preserve the original server name, appending a Chinese explanation.
        warmane = 'warmane官网',
        human = '人类', humans = '人类',
        dwarf = '矮人', dwarves = '矮人', dwarfs = '矮人',
        gnome = '侏儒', gnomes = '侏儒',
        nightelf = '暗夜精灵', nightelves = '暗夜精灵',
        nelf = '暗夜精灵', nelfs = '暗夜精灵',
        draenei = '德莱尼', draenai = '德莱尼', dranei = '德莱尼',
        orc = '兽人', orcs = '兽人',
        troll = '巨魔', trolls = '巨魔',
        tauren = '牛头人',
        undead = '亡灵', forsaken = '被遗忘者',
        bloodelf = '血精灵', bloodelves = '血精灵',
        belf = '血精灵', belfs = '血精灵',
    }
    for key, value in pairs(WORDS) do
        D.words[key] = value
        if Mytrans_Exact then Mytrans_Exact[key] = value end
    end
    -- The dictionary phrase pass runs before its word pass.
    local PHRASES = {
        {'trink farm', '刷饰品'}, {'trinket farm', '刷饰品'},
        {'trink farming', '刷饰品'}, {'trinket farming', '刷饰品'},
        {'semi-guide', '半教学团'}, {'semi guided', '半教学团'},
        {'semi-guided', '半教学团'},
        {'sunwell plateau', '太阳井高地'},
        {'blood elves', '血精灵'}, {'blood elf', '血精灵'},
        {'night elves', '暗夜精灵'}, {'night elf', '暗夜精灵'},
        {'dual talents', '双天赋'}, {'dual talent', '双天赋'},
        {'dual specs', '双天赋'}, {'dual spec', '双天赋'},
        {'fast flying', '快速飞行'}, {'fast fly', '快速飞行'},
        {'fast flight', '快速飞行'},
    }
    D.phrases = D.phrases or {}
    for _, pair in ipairs(PHRASES) do
        table.insert(D.phrases, 1, pair)
        if Mytrans_PhraseExact then Mytrans_PhraseExact[pair[1]] = pair[2] end
    end
end

-- Keep compact heroic-run counts distinct from item shorthand (1h/2h).
-- Convert these before the older context module can interpret 7h as 7 hours.
Haidetrans_WLKExtraTerms = Haidetrans_WLKExtraTerms or {}
-- Apply multiword and recruitment-only terms before generic word replacement.
function Haidetrans_WLKExtraTerms.PreInline(text, original)
    local raw = (original or text or ''):lower()

    -- Compact trade abbreviation: 3ps = 3 primordial saronite items.
    -- Require a leading number to avoid changing ordinary 'ps' (e.g. Pain Suppression).
    text = text:gsub('%f[%w](%d+)ps%f[%W]', '%1个萨钢')

    -- Compact player counts. In recruitment 1more = one player short;
    -- elsewhere it means one extra item/attempt. Do not touch links or longer words.
    local context = Haidetrans_V19_Context
    local recruit = context and context.IsRecruitment and context.IsRecruitment(raw)
    local roles = {
        dps = '输出', rdps = '远程输出', mdps = '近战输出',
        tank = '坦克', tanks = '坦克',
        heal = '治疗', heals = '治疗', healer = '治疗', healers = '治疗',
    }
    text = text:gsub('%f[%w](%d+)more%s+(%a+)%f[%W]', function(n, role)
        local zh = roles[role]
        if zh then return '还差' .. n .. '名' .. zh end
        return n .. 'more ' .. role
    end)
    text = text:gsub('%f[%w](%d+)more%f[%W]', function(n)
        return (recruit and '还差' .. n .. '人' or '再来' .. n .. '个')
    end)

    text = text:gsub('%f[%w]sunwell%s+plateau%f[%W]', '太阳井高地')
    text = text:gsub('%f[%w]trinket%s+farming%f[%W]', '刷饰品')
    text = text:gsub('%f[%w]trinket%s+farm%f[%W]', '刷饰品')
    text = text:gsub('%f[%w]trink%s+farming%f[%W]', '刷饰品')
    text = text:gsub('%f[%w]trink%s+farm%f[%W]', '刷饰品')
    text = text:gsub('%f[%w]semi[%-%s]+guided?%f[%W]', '半教学团')
    local context = Haidetrans_V19_Context
    if context and context.IsRecruitment and context.IsRecruitment(original) then
        text = text:gsub('%f[%w]boom%f[%W]', '鸟德')
    end
    return text
end
function Haidetrans_WLKExtraTerms.Inline(text, original)
    local raw = (original or text or ''):lower()
    local recruit = Haidetrans_V19_Context and
        Haidetrans_V19_Context.IsRecruitment and
        Haidetrans_V19_Context.IsRecruitment(raw)
    text = text:gsub('%f[%d](%d+)%s*hc%f[%W]', function(n)
        return n .. '个英雄'
    end)
    text = text:gsub('%f[%d](%d+)h%f[%W]', function(n)
        -- 1h/2h normally refer to one-/two-handed equipment.
        if tonumber(n) > 2 or recruit then
            return n .. '个英雄'
        end
        return n .. 'h'
    end)
    return text
end
