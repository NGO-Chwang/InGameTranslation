Haidetrans_V17_Words = Haidetrans_V17_Words or {}
local M = Haidetrans_V17_Words
local D = Haidetrans_V12_Data
local lower, gsub, match = string.lower, string.gsub, string.match

local function trim(s)
    return (gsub(gsub(s, '^%s+', ''), '%s+$', ''))
end

local function escape(s)
    return (gsub(s, '([^%w])', '%%%1'))
end

local function replace_word(s, word, replacement)
    local pat = '%f[%w]' .. escape(word) .. '%f[%W]'
    return (gsub(s, pat, function() return replacement end))
end

local function replace_phrase(s, text, replacement)
    local pat = '%f[%w]' .. escape(text):gsub('%% ', '%%s+') .. '%f[%W]'
    return (gsub(s, pat, function() return replacement end))
end

local function has_placeholder(text)
    return text:find('……', 1, true)
        or text:find('…', 1, true)
        or text:find('...', 1, true)
end

local CLEAN_WORDS = {
    above='上方', after='之后', among='其中', before='之前',
    beneath='下方', between='之间', characterize='描述特征',
    consist='由组成', during='期间', except='除了',
    impress='留下深刻印象', ['in']='在', justify='证明合理',
    of='的', on='在', onto='到', over='上方',
    under='在下面', upon='在', ['while']='当', within='之内',
}

local GAME_WORDS = {
    remind='提醒',
    reminder='提醒',
    disgusting='恶心',
    untrue='不真实的',
    mini='小',
    bql='鲜血女王兰娜瑟尔',
    choker='项圈',
    hilt='剑柄',
    got='得到了',
    invoke='调用',
    invokes='调用',
    invoked='调用了',
    invoking='调用',
    random='随机',
    dunge='副本',
    dunges='副本',
    minimap='小地图',
}

local CLEAN_PHRASES = {
    ['in addition to']='除了',
    ['as a result of']='由于',
    ['in accordance with']='根据',
    ['be consistent with']='与一致',
    ['be relevant to']='与有关',
    ['be similar to']='与相似',
    ['be different from']='与不同',
    ['with the exception of']='除了',
    ['take advantage of']='利用',
    ['take pride in']='以此为荣',
    ['keep track of']='持续跟踪',
    ['lose track of']='失去踪迹',
    ['lose control of']='失去控制',
    ['make a difference to']='产生影响',
    ['on condition that']='如果',
    ['for the sake of']='为了',
    ['in the course of']='在过程中',
    ['on the point of']='即将',
    ['be capable of']='有能力',
    ['be familiar to']='熟悉',
    ['be helpful to']='有帮助',
    ['be sufficient for']='足够',
    ['have faith in']='相信',
    ['lose faith in']='不再相信',
    ['in touch with']='保持联系',
    ['be in touch with']='保持联系',
    ['be responsible for']='负责',
    ['bear responsibility for']='承担责任',
    ['make a response to']='回复',
    ['be qualified for']='有资格',
    ['be sensitive to']='对敏感',
    ['be resistant to']='有抗性',
    ['be critical of']='批评',
    ['be ashamed of']='感到羞愧',
    ['be content with']='满意',
    ['keep pace with']='跟上',
    ['go along with']='同意',
    ['be subject to']='受影响',
    ['in return for']='作为回报',
    ['recovery from']='恢复',
    ['on behalf of']='代表',
    ['make preparations for']='为此准备',
    ['in proportion to']='按比例',
    ['be superior to']='优于',
    ['be inferior to']='不如',
    ['be contrary to']='与相反',
    ['be distinct from']='不同于',
    ['be beneficial to']='有利于',
}

local removed_words, removed_phrases = 0, 0
if D and D.words then
    for word, translation in pairs(D.words) do
        if type(translation)=='string' and has_placeholder(translation) then

            if CLEAN_WORDS[word] then
                D.words[word] = CLEAN_WORDS[word]
            else
                D.words[word] = nil
            end
            removed_words = removed_words + 1
        end
    end
    for word, translation in pairs(GAME_WORDS) do
        D.words[word] = translation
    end
end

if D and D.phrases then
    for i=#D.phrases, 1, -1 do
        local entry = D.phrases[i]
        if has_placeholder(entry[1]) or has_placeholder(entry[2]) then
            table.remove(D.phrases, i)
            removed_phrases = removed_phrases + 1
        end
    end
    for source, translation in pairs(CLEAN_PHRASES) do
        D.phrases[#D.phrases+1] = {source, translation}
    end
    table.sort(D.phrases, function(a, b)
        return #a[1] > #b[1]
    end)
end

if type(Haidetrans_In_EN)=='table' then
    for _, name in ipairs({'Exact', 'PhraseExact', 'Prefix'}) do
        local dict = Haidetrans_In_EN[name]
        if type(dict)=='table' then
            for key, value in pairs(dict) do
                if type(value)=='string' and has_placeholder(value) then
                    dict[key] = CLEAN_WORDS[key] or CLEAN_PHRASES[key]
                end
            end
        end
    end
end

M.RemovedWords = removed_words
M.RemovedPhrases = removed_phrases

function M.Full(s)
    local bare = lower(trim(s))
    bare = trim((gsub(bare, '[%?%!%.]+$', '')))
    if bare == 'do you' then return '你是否' end
    if bare == 'what do you need' then return '你需要什么？' end
    if bare == 'what do you want' then return '你想要什么？' end
    if bare == 'where do you live' then return '你住在哪里？' end
    if bare == 'do you know' then return '你知道吗？' end
    if bare == 'do you have' then return '你有吗？' end
    if bare == 'do you need' then return '你需要吗？' end
    if bare == 'do you want' then return '你想要吗？' end
    if bare == 'do you want to join' then return '你想加入吗？' end
    if bare == 'do you want to go' then return '你想去吗？' end
    if bare == 'do you want to come' then return '你想来吗？' end
    if bare == 'got it' or bare == 'i got it' then return '明白了' end
    if bare == 'got time' or bare == 'got time to play' then return '有时间吗？' end
    if bare == 'got a spot' or bare == 'got room' then return '还有位置吗？' end

    local activity = match(bare, '^do%s+you%s+want%s+to%s+(.+)$')
    if activity then
        if activity:match('^join') then
            return '你想加入' .. activity:sub(5) .. '吗？'
        end
        if activity:match('^run%s+') then
            return '你想打' .. activity:sub(5) .. '吗？'
        end
        if activity:match('^go%s+to%s+') then
            return '你想去' .. activity:sub(7) .. '吗？'
        end
        return '你想' .. activity .. '吗？'
    end

    local verbs = {
        need='需要', have='有', want='想要', know='知道',
        like='喜欢', play='玩', use='使用', see='看到',
        remember='记得', understand='理解',
    }
    local verb, tail = match(bare, '^do%s+you%s+(%a+)%s+(.+)$')
    if verb and verbs[verb] then
        return '你' .. verbs[verb] .. tail .. '吗？'
    end
    for word, translation in pairs(verbs) do
        if bare == 'do you ' .. word then
            return '你' .. translation .. '吗？'
        end
    end
    return nil
end

function M.Inline(s, original)
    local raw = lower(original or s)

    -- Compact recruit/raid goal counts: aim10 / AIM10 -> 目标10个.
    -- The word boundaries prevent replacements inside longer words or links.
    s = gsub(s, '%f[%a]aim(%d+)%f[%W]', '目标%1个')

    s = replace_phrase(s, "blood queen's crimson choker", '鲜血皇后的殷红项圈')
    s = replace_phrase(s, 'blood queens crimson choker', '鲜血皇后的殷红项圈')
    s = replace_phrase(s, 'bql choker', '鲜血皇后的殷红项圈')
    s = replace_phrase(s, 'battered hilt', '残破的剑柄')
    s = replace_phrase(s, 'invoke the spirits', '召唤灵魂')
    s = replace_phrase(s, 'invoke a spell', '施放法术')
    s = replace_phrase(s, 'invoke spell', '施放法术')
    s = replace_phrase(s, 'random dungeon', '随机地下城')
    s = replace_phrase(s, 'random dunge', '随机副本')

    s = gsub(s, '%f[%w]mini%s+gs%s+(%d+)[%.,](%d+)%s*k%f[%W]',
        function(a, b)
            local score = tonumber(a .. '.' .. b) * 1000
            return '最低装等' .. tostring(math.floor(score + 0.5))
        end)
    s = gsub(s, '%f[%w]mini%s+gs%s+(%d+)%s*k%f[%W]',
        function(n) return '最低装等' .. tostring(tonumber(n) * 1000) end)
    s = gsub(s, '%f[%w]mini%s+gs%s+(%d%d%d%d)%f[%W]',
        '最低装等%1')
    s = replace_phrase(s, 'mini gs', '最低装等')
    s = replace_phrase(s, 'mini pet', '小宠物')
    s = replace_phrase(s, 'mini map', '小地图')
    s = replace_phrase(s, 'mini boss', '小首领')
    s = replace_phrase(s, 'got time', '有时间')
    if raw:find('%f[%w]gs%f[%W]')
        or raw:find('%d+%.?%d*%s*[kK]%s*gs') then
        s = replace_word(s, 'got', '有')
    end

    if raw:find('%f[%w]wtb%f[%W]') or raw:find('%f[%w]wts%f[%W]')
        or raw:find('%f[%w]buying%f[%W]')
        or raw:find('%f[%w]selling%f[%W]') then
        s = replace_word(s, 'hilt', '残破的剑柄')
    end

    s = replace_phrase(s, 'do you', '你是否')
    return s
end
