Haidetrans_V22_Context = Haidetrans_V22_Context or {}
local M = Haidetrans_V22_Context
local D = Haidetrans_V12_Data or {}
local lower, gsub = string.lower, string.gsub

local function trim(text)
    return (text:gsub('^%s+', ''):gsub('%s+$', ''))
end

local function replace_word(s, key, zh)
    local escaped = key:gsub('([^%w])', '%%%1')
    local pattern = '%f[%w]' .. escaped .. '%f[%W]'
    return (gsub(s, pattern, function() return zh end))
end

local function replace_phrase(s, key, zh)
    local escaped = key:gsub('([^%w])', '%%%1')
    local pattern = '%f[%w]'
        .. escaped:gsub('%% ', '%%s+')
        .. '%f[%W]'
    return (gsub(s, pattern, function() return zh end))
end

local WORDS = {
    bugged = '出故障了',
    bleed = '流血',
    bleeding = '流血',
    retarded = '弱智的',
    unhappy = '不开心',
    disable = '禁用',
    disabled = '已禁用',
    unsatisfied = '不满意',
    unstatisfied = '不满意',
    stepdad = '继父',
    respawn = '刷新',
    respawns = '刷新',
    respawned = '已刷新',
    went = '去了',
    goes = '去',
}

if D.words then
    for key, value in pairs(WORDS) do
        D.words[key] = value
    end
    D.words.you = '你'
end

local PHRASES = {
    {'fast before reset', '重置前快点'},
    {'before reset', '重置前'},
    {'does not respawn', '不会刷新'},
    {'do not respawn', '不会刷新'},
    {'no respawn', '不会刷新'},
    {'have done', '已经做了'},
    {'has done', '已经做了'},
    {'had done', '已经做了'},
    {'carry on', '继续'},
    {'and you', '你呢'},
    {'are there any', '有没有'},
    {'are there', '有'},
    {'do it then', '那就做吧'},
}

function M.GetCoverageRules()
    return PHRASES
end

function M.Expand(s)
    s = replace_phrase(s, 'u r', 'you are')

    if not s:find('%f[%w]u%s*/%s*o%f[%W]') then
        s = replace_word(s, 'u', 'you')
    end
    s = replace_word(s, 'dosnt', 'does not')
    s = replace_word(s, 'dosent', 'does not')
    s = replace_word(s, 'doesnt', 'does not')
    return s
end

function M.Full(s)
    local bare = trim(lower(s))
    bare = trim(bare:gsub('[%?%!%.]+$', ''))
    local whole = {
        ['fast before reset'] = '重置前快点',
        ['bugged'] = '出故障了',
        ['does not respawn'] = '不会刷新',
        ['do not respawn'] = '不会刷新',
        ['has done'] = '已经做了',
        ['have done'] = '已经做了',
        ['had done'] = '已经做了',
        ['and you'] = '你呢',
        ['you are'] = '你是',
        ['you are ready'] = '你准备好了',
        ['you are right'] = '你说得对',
        ['carry on'] = '继续',
        ['bleed'] = '流血',
        ['do it then'] = '那就做吧',
        ['are there'] = '有吗？',
        ['are there any'] = '有吗？',
        ['are there any spots'] = '还有空位吗？',
        ['are there any slots'] = '还有空位吗？',
        ['are there any tanks'] = '有坦克吗？',
        ['are there any healers'] = '有治疗吗？',
        ['are there any people'] = '还有人吗？',
        ['goes'] = '去',
        ['went'] = '去了',
    }
    if whole[bare] then return whole[bare] end
    return nil
end

function M.Inline(s)
    for _, pair in ipairs(PHRASES) do
        s = replace_phrase(s, pair[1], pair[2])
    end
    return s
end
