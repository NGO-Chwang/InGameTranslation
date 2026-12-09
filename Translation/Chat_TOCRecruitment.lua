-- TOC25/TOGC25 recruitment shorthand for trinket reservations.
-- Do not turn every "dc" in ordinary chat into Death's Choice.
Haidetrans_TOCRecruitment = Haidetrans_TOCRecruitment or {}
local M = Haidetrans_TOCRecruitment

local function word(s, key)
    return s:find('%f[%w]' .. key .. '%f[%W]') ~= nil
end

local function toc25(s)
    return s:find('%f[%w]toc%s*%-?%s*25%f[%W]')
        or s:find('%f[%w]togc%s*%-?%s*25%f[%W]')
        or s:find('%f[%d]25%s*m?%s*toc%f[%W]')
        or s:find('%f[%d]25%s*m?%s*togc%f[%W]')

end

local function recruitment(s)
    local vehicle = Haidetrans_V23_Ulduar
    if vehicle and vehicle.IsRaidRecruitment and vehicle.IsRaidRecruitment(s) then
        return true
    end
    for _, key in ipairs({'lfm', 'lf', 'lfg', 'need', 'needs', 'recruit',
        'recruiting', 'reserved', 'reserve', 'ress', 'res', 'sr', 'hr'}) do
        if word(s, key) then return true end
    end
    return s:find('looking%s+for') ~= nil
end

local TERMS = {
    {"solace of the defeated", '战败者的慰藉'},
    {"solace of the fallen", '阵亡者的慰藉'},
    {"death's choice", '死亡的选择'},
    {"deaths choice", '死亡的选择'},
    {"death's verdict", '死亡的裁决'},
    {"deaths verdict", '死亡的裁决'},
    {"reign of the dead", '亡者的统治'},
    {"reign of the unliving", '死者的统治'},
    {"satrina's impeding scarab", '萨崔娜的抗阻甲虫'},
    {"juggernaut's vitality", '主宰之力'},
}

function M.Inline(s, source)
    local raw = (source or ''):lower()
    if not toc25(raw) or not recruitment(raw) then return s end
    -- Full names must be replaced before their shorthand variants.
    for _, pair in ipairs(TERMS) do
        local pattern = '%f[%w]' .. pair[1]:gsub('([^%w%s])', '%%%1')
            :gsub('%s+', '%%s+') .. '%f[%W]'
        s = s:gsub(pattern, pair[2])
    end
    s = s:gsub('%f[%w]solace%f[%W]', '慰藉饰品')
    s = s:gsub('%f[%w]dc%f[%W]', '死亡的选择/裁决')
    s = s:gsub('%f[%w]dv%f[%W]', '死亡的裁决')
    s = s:gsub('%f[%w]reign%f[%W]', '统治饰品')
    s = s:gsub('%f[%w]satrina%f[%W]', '萨崔娜甲虫饰品')
    return s
end
