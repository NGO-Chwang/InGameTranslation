Haidetrans_V15_Rules = Haidetrans_V15_Rules or {}
local R = Haidetrans_V15_Rules
local gsub = string.gsub
local CLASSES = {
    ret='惩戒骑', retpal='惩戒骑', retpala='惩戒骑',
    mage='法师', mages='法师', dk='死亡骑士', dks='死亡骑士',
    hunter='猎人', hunters='猎人', rogue='盗贼', rogues='盗贼',
    priest='牧师', priests='牧师', warlock='术士', warlocks='术士',
    druid='德鲁伊', druids='德鲁伊', paladin='圣骑士', paladins='圣骑士',
    warrior='战士', warriors='战士', shaman='萨满', shamans='萨满',
}

local function raid_recruitment(source)
    local mod = Haidetrans_V23_Ulduar
    if mod and mod.IsRaidRecruitment then
        return mod.IsRaidRecruitment(source)
    end
    return false
end

function R.Inline(s, source)
    local use_users = raid_recruitment(source)
    s = gsub(s, '%f[%w](%d+)([ur])%f[%W]', function(n, suffix)
        if suffix == 'r' then return n .. '全团' end
        if use_users then return n .. '使用者' end
        return n .. 'u'
    end)
    s = gsub(s, '%f[%w]armory%f[%W]', '英雄榜')
    s = gsub(s, '%f[%w]armoury%f[%W]', '英雄榜')

    s = gsub(s, '%f[%w]no%s+([%a]+)%s+([%a]+)%f[%W]', function(noun, ending)
        local zh=CLASSES[noun]
        if zh then
            if ending=='needed' or ending=='required' then return '不需要'..zh end
            if ending=='pls' or ending=='plz' or ending=='please' then return '不要'..zh end
        end
        return 'no '..noun..' '..ending
    end)
    s = gsub(s, '%f[%w]no%s+([%a]+)%f[%W]', function(noun)
        return CLASSES[noun] and ('不要'..CLASSES[noun]) or ('no '..noun)
    end)
    return s
end
