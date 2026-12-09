Haidetrans_V19_Context = Haidetrans_V19_Context or {}
local M = Haidetrans_V19_Context
local D = Haidetrans_V12_Data or {}
local lower, sub, find, gsub = string.lower, string.sub, string.find, string.gsub

local function trim(s)
    return (s:gsub('^%s+', ''):gsub('%s+$', ''))
end
local function escape(s)
    return (s:gsub('([^%w])', '%%%1'))
end
local function replace_word(s, en, zh)
    return (gsub(s, '%f[%w]' .. escape(en) .. '%f[%W]', function()
        return zh
    end))
end
local function has_word(s, w)
    return find(s, '%f[%w]' .. escape(w) .. '%f[%W]') ~= nil
end
local function any_word(s, words)
    for _, w in ipairs(words) do
        if has_word(s, w) then return true end
    end
    return false
end

if D.words then
    D.words.ok = '好的'
    D.words.up = '上'
    D.words.reset = '重置'
    D.words.left = '左'
    D.words.right = '右'
    D.words.locks = '锁'
    D.words.locked = '锁定'
    D.words.min = '分钟'
    D.words.blacksmith = '铁匠'
    D.words.blacksmithing = '锻造'
    D.words.lf = '寻找'
    D.words.lfm = '招募'
end

function M.PrepareCase(text)
    local source = text or ''
    local lower_source = lower(source)

    local dungeon = any_word(lower_source, {
        'lfm', 'lfg', 'lf', 'dungeon', 'heroic', 'hc', 'normal',
    })

    local phrasal = {
        'hurry up', 'hurry up pls', 'hurry up please',
        'wake up', 'speed up', 'get up', 'look up', 'pick up',
        'level up', 'stack up', 'group up', 'hold up',
        'split up', 'up to', 'time is up', 'sign up',
        'queue up', 'set up', 'give up', 'come up',
        'move up', 'back up', 'catch up',
    }
    local preserve_up = false
    for _, p in ipairs(phrasal) do
        if find(lower_source, p, 1, true) then
            preserve_up = true
            break
        end
    end
    if dungeon and not preserve_up then
        source = gsub(source, '%f[%a]UP%f[%A]', '乌特加德之巅')
    end

    return source
end

local GEAR_WORDS = {
    'weapon', 'weapons', 'sword', 'axe', 'mace', 'dagger',
    'handed', 'onehand', 'one-handed', 'boe', 'item',
    'gear', 'loot', 'wtb', 'wts', 'res', 'reserved', 'hilt',
}
local RAID_WORDS = {
    'lfm', 'recruit', 'raid', 'icc', 'toc', 'rs', 'naxx',
    'need', 'spots', 'spot', 'slot', 'slots', 'remaining',
}
local CLASS_WORDS = {
    'lfm', 'lf', 'need', 'recruit', 'raid', 'party', 'icc',
    'warlock', 'warlocks', 'summon', 'dps', 'lock',
}

local function min_near_score(s, a, b)
    local near = sub(s, math.max(1, a - 18), math.min(#s, b + 18))
    return find(near, '%d+%.%d+') ~= nil
        or find(near, '%d+%.?%d*[kK]') ~= nil
end

local function min_by_context(s)
    local output, pos = {}, 1
    while true do
        local a, b = find(s, '%f[%a]min%f[%A]', pos)
        if not a then break end
        output[#output + 1] = sub(s, pos, a - 1)
        output[#output + 1] = min_near_score(s, a, b) and '最小' or '分钟'
        pos = b + 1
    end
    output[#output + 1] = sub(s, pos)
    return table.concat(output)
end

-- Recruit-ad shorthand must not change ordinary uses of 'war' or 'rest'.
-- Strong recruiting markers work without a named dungeon; 'need' alone is
-- not sufficient unless a group/raid/role context is also present.
local RECRUIT_MARKERS = {
    'lfm', 'lf', 'lfg', 'recruit', 'recruiting', 'recruitment',
}
local RECRUIT_CONTEXT = {
    'raid', 'raids', 'party', 'group', 'dungeon', 'heroic',
    'icc', 'toc', 'togc', 'rs', 'naxx', 'voa', 'ulduar', 'uld',
    'os', 'eoe', 'ony', 'rdf', 'rhc',
    'tank', 'tanks', 'dps', 'rdps', 'mdps', 'heal', 'healer',
    'healers', 'spot', 'spots', 'slot', 'slots',
}

function M.IsRecruitment(source)
    local raw = lower(source or '')
    if any_word(raw, RECRUIT_MARKERS)
        or find(raw, '%f[%a]lfm%d')
        or find(raw, '%f[%a]lf%d+m') then
        return true
    end
    local has_context = any_word(raw, RECRUIT_CONTEXT)
        or find(raw, '%f[%a]icc%s*%d')
        or find(raw, '%f[%a]toc%s*%d')
        or find(raw, '%f[%a]togc%s*%d')
        or find(raw, '%f[%a]rs%s*%d')
        or find(raw, '%f[%a]naxx%s*%d')
    if has_context and (
        any_word(raw, {'need', 'needs', 'needed', 'missing', 'spots', 'slots'})
        or find(raw, 'looking%s+for')
    ) then
        return true
    end
    return false
end

-- Run after role/sentence processing but before generic dictionary lookup.
function M.RecruitmentInline(s, original)
    if not M.IsRecruitment(original) then return s end
    s = replace_word(s, 'war', '战士')
    s = replace_word(s, 'rest', '余下的')
    return s
end

function M.Inline(s, original)
    local raw = lower(original or s)

    s = gsub(s, '%f[%w]and%s+ro%f[%W]', '之后散团')
    s = gsub(s, '%f[%w]dungeon%s+locks%s+(%d+)%s*h%f[%W]',
        '副本锁定%1小时')
    s = gsub(s, '%f[%w]dungeon%s+locks%f[%W]', '副本锁定')
    s = gsub(s, '%f[%w]raid%s+locks%f[%W]', '团队副本锁定')
    s = gsub(s, '%f[%w]time%s+is%s+up%f[%W]', '时间到了')
    s = gsub(s, '%f[%w]no%s+time%s+left%f[%W]', '没有剩余时间')
    s = gsub(s, '%f[%w]left%s+side%f[%W]', '左边')
    s = gsub(s, '%f[%d](%d+)%s+left%f[%W]', '剩余%1')
    s = gsub(s, '%f[%w]left%s+(%d+)%f[%W]', '剩余%1')
    s = gsub(s, '%f[%w]on%s+the%s+left%f[%W]', '在左边')
    s = gsub(s, '%f[%w]go%s+left%f[%W]', '向左走')
    s = gsub(s, '%f[%w]turn%s+left%f[%W]', '向左转')

    s = gsub(s, '%f[%d](%d+)%s*x%s*1%s*h%f[%W]', '%1把单手武器')

    local item_context = any_word(raw, GEAR_WORDS)
    s = gsub(s, '%f[%d](%d+)%s*h%f[%W]', function(n)
        if n == '1' and item_context and not find(raw, 'dungeon%s+locks') then
            return '单手'
        end
        return n .. '小时'
    end)

    s = min_by_context(s)

    local left_as_remainder = find(raw, '%d+%s+left%f[%W]')
        or find(raw, '%f[%w]left%s+%d+')
        or any_word(raw, RAID_WORDS)
    local left_as_direction = find(raw, 'left%s+side')
        or find(raw, 'on%s+the%s+left')
        or find(raw, 'go%s+left')
        or find(raw, 'turn%s+left')
    if not left_as_direction then
        s = replace_word(s, 'left', left_as_remainder and '剩余' or '左')
    end

    if any_word(raw, CLASS_WORDS)
        and not find(raw, 'dungeon%s+locks')
        and not find(raw, 'raid%s+locks') then
        s = replace_word(s, 'locks', '术士')
    else
        s = replace_word(s, 'locks', '锁')
    end
    s = replace_word(s, 'reset', '重置')
    s = replace_word(s, 'ok', '好的')
    return s
end

local VALID_ABBREVIATIONS = {
    lfm=true, lf=true, lfg=true, rdf=true, bg=true, gs=true,
    icc=true, toc=true, togc=true, rs=true, voa=true, os=true,
    naxx=true, uld=true, dps=true, tank=true, heal=true,
    healer=true, hc=true, nm=true, boe=true, cod=true,
    res=true, ress=true, rss=true, rez=true, bql=true,
    ro=true, lock=true, locks=true, h=true, min=true,
    up=true, ok=true, dk=true, p=true, b=true,
    m=true, k=true, u=true, r=true,
    im=true, youre=true, dont=true, doesnt=true,
    cant=true, wont=true, lets=true, gonna=true,
    wanna=true, bdk=true, ppally=true, sfs=true,
}

local phrase_by_first = {}
local function add_phrase(key)
    if type(key) ~= 'string' then return end
    local terms = {}
    for part in lower(key):gmatch('[%a]+') do
        terms[#terms + 1] = part
    end
    if #terms < 2 then return end
    local first = terms[1]
    phrase_by_first[first] = phrase_by_first[first] or {}
    phrase_by_first[first][#phrase_by_first[first] + 1] = terms
end

if D.phrases then
    for _, entry in ipairs(D.phrases) do
        local key, val = entry[1], entry[2]
        if type(val) == 'string' and not val:find('...', 1, true)
            and not val:find('……', 1, true) then
            add_phrase(key)
        end
    end
end

local V16 = Haidetrans_V16_Phrases
if V16 and V16.GetCoverageRules then
    for _, rule in ipairs(V16.GetCoverageRules()) do
        add_phrase(rule[1])
    end
end
for _, phrase in ipairs({
    'do you', 'no more', 'and ro', 'dungeon locks',
    'lfm icc', 'lfm toc', 'hurry up', 'hurry up guys',
    'fast before reset', 'does not respawn', 'has done',
    'have done', 'carry on', 'and you', 'are there',
    'do it then',
}) do
    add_phrase(phrase)
end

local function strip_protected(text)
    text = gsub(text, '|c%x%x%x%x%x%x%x%x.-|r', ' ')
    text = gsub(text, '|H.-|h.-|h', ' ')
    text = gsub(text, '|T.-|t', ' ')
    text = gsub(text, '[hH][tT][tT][pP][sS]?://[^%s]+', ' ')
    text = gsub(text, '%[[^%]%[]+%]', ' ')
    return text
end

local function is_known(word)
    if VALID_ABBREVIATIONS[word] then return true end
    local v = D.words and D.words[word]
    if type(v) == 'string' and v ~= '' and v ~= word
        and not v:find('...', 1, true)
        and not v:find('……', 1, true) then
        return true
    end
    local d = Haidetrans_In_EN
    if d then
        v = d.Exact and d.Exact[word]
        if type(v) == 'string' and v ~= '' and v ~= word then return true end
    end
    return false
end

function M.Coverage(source)
    local clean = strip_protected(source or '')
    local list = {}
    for token in clean:gmatch("[%a][%a']*") do
        local w = lower(token)

        local proper_name = token:match('^[A-Z][a-z]+$') ~= nil
        if not (proper_name and not is_known(w)) then
            list[#list + 1] = w
        end
    end
    local count = #list
    local marked, covered = {}, 0
    for i, w in ipairs(list) do
        if is_known(w) then marked[i] = true end
    end

    for i, w in ipairs(list) do
        local candidates = phrase_by_first[w]
        if candidates then
            for _, terms in ipairs(candidates) do
                local fits = i + #terms - 1 <= count
                if fits then
                    for j = 1, #terms do
                        if list[i + j - 1] ~= terms[j] then
                            fits = false
                            break
                        end
                    end
                end
                if fits then
                    for j = 1, #terms do marked[i + j - 1] = true end
                end
            end
        end
    end
    for i = 1, count do
        if marked[i] then covered = covered + 1 end
    end
    return covered, count
end

function M.ShouldKeepOriginal(source)
    local covered, total = M.Coverage(source)

    -- Keep the original only when fewer than 30% of the English words are recognized.
    -- Use integer arithmetic so exactly 30% still triggers translation.
    return total >= 8 and covered * 10 < total * 3, covered, total
end
