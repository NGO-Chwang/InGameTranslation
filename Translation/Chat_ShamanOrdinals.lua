Haidetrans_Ordinals = Haidetrans_Ordinals or {}
local M = Haidetrans_Ordinals
local D = Haidetrans_V12_Data

if D and D.words then
    D.words.manatide = '法力之潮图腾'
    D.words.mana_tide = '法力之潮图腾'
    D.words.first = '第一'
    D.words.second = '第二'
    D.words.third = '第三'
end

if D and D.phrases then
    table.insert(D.phrases, 1, {
        'mana tide', '法力之潮图腾',
    })
    table.insert(D.phrases, 1, {
        'mana tide totem', '法力之潮图腾',
    })
end

local ORDINALS = {
    {'1st', '第一'},
    {'2nd', '第二'},
    {'3rd', '第三'},
    {'4th', '第四'},
    {'5th', '第五'},
    {'6th', '第六'},
    {'7th', '第七'},
    {'8th', '第八'},
    {'9th', '第九'},
}

function M.Inline(text)
    local s = text
    s = s:gsub('%f[%w]mana%s+tide%s+totem%f[%W]',
        '法力之潮图腾')
    s = s:gsub('%f[%w]mana%s+tide%f[%W]',
        '法力之潮图腾')
    for _, pair in ipairs(ORDINALS) do
        local pat = '%f[%w]' .. pair[1] .. '%f[%W]'
        s = s:gsub(pat, pair[2])
    end
    s = s:gsub('%f[%d](%d+)th%f[%W]', function(n)
        return '第' .. n
    end)
    s = s:gsub('%f[%d](%d+)%s+seconds?%f[%W]', function(n)
        return n .. '秒'
    end)
    s = s:gsub('%f[%w]a%s+second%f[%W]', '一秒')
    return s
end
