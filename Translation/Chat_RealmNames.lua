Haidetrans_Realms = Haidetrans_Realms or {}
local D = Haidetrans_V12_Data
if D and D.words then
    local names = {
        lordaeron = '洛丹伦',
        lordaneron = '洛丹伦',
        lordareon = '洛丹伦',
        lorderon = '洛丹伦',
        icecrown = '冰冠',
        onyxia = '奥妮克希亚',
        blackrock = '黑石',
        frostmourne = '霜之哀伤',
        frostmorne = '霜之哀伤',
        frostwolf = '霜狼',
        frost = '冰霜',
        dalaran = '达拉然',
        northrend = '诺森德',
        azeroth = '艾泽拉斯',
        kalimdor = '卡利姆多',
        outland = '外域',
        stormwind = '暴风城',
        orgrimmar = '奥格瑞玛',
        asia = '亚洲',
        japan = '日本',
        korea = '韩国',
        china = '中国',
        thailand = '泰国',
        singapore = '新加坡',
        malaysia = '马来西亚',
        vietnam = '越南',
        india = '印度',
        canada = '加拿大',
        america = '美国',
        australia = '澳大利亚',
        europe = '欧洲',
        germany = '德国',
        france = '法国',
        brazil = '巴西',
        russia = '俄罗斯',
        warmane = 'warmane官网',
    }
    for key, value in pairs(names) do
        D.words[key] = value
    end
    local serverPhrases = {
        {'icecrown citadel', '冰冠堡垒'},
        {'eastern kingdoms', '东部王国'},
        {'lordaeron realm', '洛丹伦服务器'},
    {'lordaneron realm', '洛丹伦服务器'},
        {'lordaneron realm', '洛丹伦服务器'},
        {'icecrown realm', '冰冠服务器'},
        {'onyxia realm', '奥妮克希亚服务器'},
        {'blackrock realm', '黑石服务器'},
        {'frostmourne realm', '霜之哀伤服务器'},
    {'frostmorne realm', '霜之哀伤服务器'},
        {'frostmorne realm', '霜之哀伤服务器'},
        {'frostwolf realm', '霜狼服务器'},
        {'warmane server', 'Warmane服务器'},
        {'warmane realm', 'Warmane服务器'},
    }
    for index = #serverPhrases, 1, -1 do
        table.insert(D.phrases, 1, serverPhrases[index])
    end
end

local function esc(value)
    return (value:gsub('([^%w])', '%%%1'))
end

local fullNames = {
    {'frostmourne realm', '霜之哀伤服务器'},
    {'frostmorne realm', '霜之哀伤服务器'},
        {'frostmorne realm', '霜之哀伤服务器'},
    {'lordaeron realm', '洛丹伦服务器'},
    {'lordaneron realm', '洛丹伦服务器'},
        {'lordaneron realm', '洛丹伦服务器'},
    {'icecrown realm', '冰冠服务器'},
    {'blackrock realm', '黑石服务器'},
    {'onyxia realm', '奥妮克希亚服务器'},
    {'frostwolf realm', '霜狼服务器'},
    {'frostmourne', '霜之哀伤'},
    {'frostmorne', '霜之哀伤'},
    {'lordaeron', '洛丹伦'},
    {'lordaneron', '洛丹伦'},
    {'lordareon', '洛丹伦'},
    {'lorderon', '洛丹伦'},
    {'frostwolf', '霜狼'},
}

function Haidetrans_Realms.Inline(text)
    for _, entry in ipairs(fullNames) do
        local pat = '%f[%w]' .. esc(entry[1]) .. '%f[%W]'
        text = text:gsub(pat, function() return entry[2] end)
    end
    return text
end
