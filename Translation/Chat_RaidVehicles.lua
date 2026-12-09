Haidetrans_V23_Ulduar = Haidetrans_V23_Ulduar or {}
local M = Haidetrans_V23_Ulduar
local lower, find, gsub = string.lower, string.find, string.gsub

local function has_word(s, key)
    return find(s, '%f[%w]' .. key .. '%f[%W]') ~= nil
end

local function has_any(s, terms)
    for _, term in ipairs(terms) do
        if has_word(s, term) then return true end
    end
    return false
end

local RAIDS = {
    'icc', 'toc', 'togc', 'rs', 'ulduar', 'uld', 'naxx',
    'voa', 'os', 'eoe', 'ony', 'onyxia',
    'icecrown citadel', 'ruby sanctum',
    'trial of the crusader', 'trial of the grand crusader',
    'vault of archavon', 'obsidian sanctum',
    '奥杜尔', '冰冠堡垒', '红玉圣殿',
    '十字军的试炼', '大十字军的试炼',
}
local RECRUIT_WORDS = {
    'lfm', 'lf', 'lfg', 'lf1m', 'lf2m', 'need',
    'needs', 'recruit', 'recruiting', 'looking for',
    'spots', 'slots', 'w/gs',
}

local function raid_message(s)
    for _, raid in ipairs(RAIDS) do
        if has_word(s, raid) then return true end
    end

    return find(s, '%f[%a]icc%d') ~= nil
        or find(s, '%f[%a]rs%d') ~= nil
        or find(s, '%f[%a]toc%d') ~= nil
        or find(s, '%f[%a]ulduar%d') ~= nil
        or find(s, '%f[%a]uld%d') ~= nil
        or find(s, '%f[%a]naxx%d') ~= nil
end

function M.IsRaidRecruitment(source)
    local s = lower(source or '')
    if not raid_message(s) then return false end
    if has_any(s, RECRUIT_WORDS) then return true end

    if find(s, '%f[%d]%d+u%f[%W]') then return true end
    if find(s, '%f[%w]reserved%f[%W]')
        or find(s, '%f[%w]ress%f[%W]') then
        return has_word(s, 'u')
    end
    return false
end

function M.ExpandU(s, source)
    if not M.IsRaidRecruitment(source) then return s end

    s = gsub(s, '%f[%w]u%s+r%f[%W]', 'you are')
    s = gsub(s, '%f[%w]and%s+u%f[%W]', 'and you')
    s = gsub(s, '%f[%w]u%s+guys%f[%W]', 'you guys')

    if find(s, '%f[%w]u%s*/%s*o%f[%W]') then return s end
    return (gsub(s, '%f[%w]u%f[%W]', '使用者'))
end

local FRONT_SUBZONES = {
    'expedition base camp', 'formation grounds',
    'iron concourse', '远征军营地', '远征队营地',
    '远征营地', '列队场地', '钢铁广场',
}
local VEHICLE_TERMS = {
    'vehicle', 'vehicles', 'demolisher', 'demolishers',
    'siege engine', 'siege engines', 'chopper', 'choppers',
    'pyrite', 'passenger', 'passengers', 'driver', 'drivers',
    'flame leviathan', 'leviathan', '烈焰巨兽',
}
local LATER_BOSSES = {
    'ignis', 'razorscale', 'xt-002', 'xt002',
    'kologarn', 'auriaya', 'hodir', 'thorim',
    'freya', 'mimiron', 'vezax', 'yogg',
    'algalon', 'iron council', 'steelbreaker',
}

local function is_early_subzone(location)
    if type(location) ~= 'table' then return false end
    local area = lower(location.subzone or '')
    if area == '' then return false end
    for _, name in ipairs(FRONT_SUBZONES) do
        if find(area, name, 1, true) then return true end
    end
    return false
end

local function is_later_boss_message(s)
    for _, boss in ipairs(LATER_BOSSES) do
        if find(s, boss, 1, true) then return true end
    end
    return false
end

local function demo_warlock(s)
    return find(s, '%f[%w]demo%s+locks?%f[%W]')
        or find(s, '%f[%w]demo%s+warlocks?%f[%W]')
        or find(s, '%f[%w]demonology%f[%W]')
        or find(s, '%f[%w]demo%s+spec%f[%W]')
end

function M.Vehicle(s, original, activity, location)
    if activity ~= 'ULD' then return s end
    local raw = lower(original or s)
    if is_later_boss_message(raw) then return s end

    local vehicle = has_any(raw, VEHICLE_TERMS)
        or has_word(raw, 'demo')
        or is_early_subzone(location)
    local is_class = demo_warlock(raw)
    if not is_class then
        s = gsub(s, '%f[%w]demos%f[%W]', '输出车')
        s = gsub(s, '%f[%w]demo%f[%W]', '输出车')
    end
    if vehicle and not (M.IsRaidRecruitment(raw) and not
        is_early_subzone(location) and not has_any(raw, VEHICLE_TERMS)) then
        s = gsub(s, '%f[%w]tanks%f[%W]', '坦克车')
        s = gsub(s, '%f[%w]tank%f[%W]', '坦克车')
    end
    return s
end
