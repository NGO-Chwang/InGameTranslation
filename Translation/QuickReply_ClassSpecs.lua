Haidetrans_QuickSpec = Haidetrans_QuickSpec or {}
local M = Haidetrans_QuickSpec

local SPEC_OPTIONS = {
    HUNTER = {
        {'PVP', 'ms pvp'},
    },
    DRUID = {
        {'治疗', 'ms resto'},
        {'鸟德', 'ms balance'},
        {'猫德', 'ms feral dps'},
        {'熊德', 'ms feral tank'},
        {'PVP', 'ms pvp'},
    },
    WARRIOR = {
        {'武器', 'ms arms'},
        {'狂暴', 'ms fury'},
        {'防护', 'ms prot'},
        {'PVP', 'ms pvp'},
    },
    PALADIN = {
        {'神圣', 'ms holy'},
        {'惩戒', 'ms ret'},
        {'防护', 'ms prot'},
        {'PVP', 'ms pvp'},
    },
    ROGUE = {
        {'刺杀', 'ms assassination'},
        {'战斗', 'ms combat'},
        {'敏锐', 'ms subtlety'},
        {'PVP', 'ms pvp'},
    },
    PRIEST = {
        {'神圣', 'ms holy'},
        {'戒律', 'ms disc'},
        {'暗影', 'ms shadow'},
        {'PVP', 'ms pvp'},
    },
    DEATHKNIGHT = {
        {'鲜血', 'ms blood'},
        {'冰霜', 'ms frost'},
        {'邪恶', 'ms unholy'},
        {'坦克', 'ms tank'},
        {'PVP', 'ms pvp'},
    },
    SHAMAN = {
        {'恢复', 'ms resto'},
        {'元素', 'ms elemental'},
        {'增强', 'ms enhancement'},
        {'PVP', 'ms pvp'},
    },
    MAGE = {
        {'奥术', 'ms arcane'},
        {'火法', 'ms fire'},
        {'冰法', 'ms frost'},
        {'PVP', 'ms pvp'},
    },
    WARLOCK = {
        {'痛苦', 'ms affliction'},
        {'恶魔', 'ms demo'},
        {'毁灭', 'ms destro'},
        {'PVP', 'ms pvp'},
    },
}

function M.PlayerClass()
    if type(UnitClass) == 'function' then
        local _, classToken = UnitClass('player')
        if type(classToken) == 'string' then
            return classToken:upper()
        end
    end
    return nil
end

function M.Choices()
    local classToken = M.PlayerClass()
    return SPEC_OPTIONS[classToken] or {
        {'PVP', 'ms pvp'},
    }
end
