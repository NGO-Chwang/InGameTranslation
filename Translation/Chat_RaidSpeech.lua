Haidetrans_RaidSpeech = Haidetrans_RaidSpeech or {}
local M = Haidetrans_RaidSpeech
local D = Haidetrans_V12_Data

if D and D.words then
    D.words.orb = '宝珠'
    D.words.orbs = '宝珠'
    D.words.paid = '已支付'
    D.words.pay = '支付'
    D.words.paying = '支付中'
    D.words.payment = '付款'
    D.words.win = '赢'
    D.words.wins = '赢'
    D.words.won = '赢了'
    D.words.chill = '冷静点'
    D.words.chilled = '冰冷的'
    D.words.realm = '服务器'
    D.words.realms = '服务器'
end
if D and D.phrases then
    table.insert(D.phrases, 1, {'chilled meat', '冰冷的肉'})
end

local function esc(s)
    return (s:gsub('([^%w])', '%%%1'))
end

local function replace_phrase(s, en, zh)
    local pattern = '%f[%w]' .. esc(en):gsub('%% ', '%%s+')
        .. '%f[%W]'
    return (s:gsub(pattern, function() return zh end))
end

local function replace_word(s, en, zh)
    return (s:gsub('%f[%w]' .. esc(en) .. '%f[%W]',
        function() return zh end))
end

local RAID_PHRASES = {
    {'cross-realm', '跨服'},
    {'cross realm', '跨服'},
    {'same realm', '同服'},
    {'different realm', '不同服务器'},
    {'realm transfer', '转服'},
    {'chill on the dps', '放缓输出'},
    {'chill on dps', '放缓输出'},
    {'chill the dps', '放缓输出'},
    {'chill your dps', '放缓输出'},
    {'chill dps please', '请放缓输出'},
    {'chill dps pls', '请放缓输出'},
    {'chill dps guys', '大家放缓输出'},
    {'chill dps', '放缓输出'},
    {'slow down dps', '放缓输出'},
    {'slow dps', '放缓输出'},
    {'chill out', '放轻松'},
    {'chill guys', '大家冷静点'},
    {'chill bro', '哥们冷静点'},
    {'already paid', '已经付过了'},
    {'i got paid', '我收到钱了'},
    {'got paid', '收到钱了'},
    {'paid runs', '付费团'},
    {'paid run', '付费团'},
    {'we won', '我们赢了'},
    {'you won', '你赢了'},
    {'i won', '我赢了'},
    {'and you', '你呢'},
    {'and u', '你呢'},
    {'what about you', '你呢'},
    {'how about you', '你呢'},
    {'and then', '然后'},
    {'and ro', '之后散团'},
    {'come with me', '跟我来'},
    {'go with me', '跟我走'},
    {'come with us', '跟我们来'},
    {'go with us', '跟我们走'},
}

local RS_PHRASES = {
    {'outside realm', '外场'},
    {'inside realm', '内场'},
    {'fire realism', '外场'},
    {'fire shadow', '外场、内场'},
    {'shadow fire', '内场、外场'},
    {'shadow realism', '内场'},
    {'fire realm', '外场'},
    {'shadow realm', '内场'},
    {'twilight realm', '内场'},
    {'physical realm', '外场'},
    {'material realm', '外场'},
    {'fire side', '外场'},
    {'shadow side', '内场'},
    {'go outside', '去外场'},
    {'go inside', '进内场'},
    {'stay outside', '留在外场'},
    {'stay inside', '留在内场'},
    {'go fire', '去外场'},
    {'go shadow', '进内场'},
    {'outside', '外场'},
    {'inside', '内场'},
}

local function strip_tail(s)
    s = s:gsub('^%s+', ''):gsub('%s+$', '')
    return (s:gsub('[%?%!%.]+$', ''):gsub('%s+$', ''))
end

function M.Full(s, original, activity)
    local bare = strip_tail(s)
    local source = strip_tail(original or s)
    local general = {
        ['and you'] = '你呢',
        ['and u'] = '你呢',
        ['chill dps'] = '放缓输出',
        ['chill'] = '冷静点',
        ['won'] = '赢了',
        ['win'] = '赢',
        ['paid'] = '已支付',
        ['with me'] = '跟我一起',
        ['with us'] = '跟我们一起',
    }
    if general[bare] then return general[bare] end
    if general[source] then return general[source] end

    if activity == 'RS' then
        local rs = {
            ['inside'] = '内场',
            ['outside'] = '外场',
            ['fire'] = '外场',
            ['shadow'] = '内场',
            ['fire realm'] = '外场',
            ['shadow realm'] = '内场',
            ['fire realism'] = '外场',
            ['shadow realism'] = '内场',
            ['twilight realm'] = '内场',
            ['physical realm'] = '外场',
            ['material realm'] = '外场',
            ['fire shadow'] = '外场、内场',
            ['shadow fire'] = '内场、外场',
        }
        if rs[bare] then return rs[bare] end
        if rs[source] then return rs[source] end
    end
    return nil
end

function M.Inline(s, original, activity)
    if activity == 'RS' then
        for _, entry in ipairs(RS_PHRASES) do
            s = replace_phrase(s, entry[1], entry[2])
        end
    end

    for _, entry in ipairs(RAID_PHRASES) do
        s = replace_phrase(s, entry[1], entry[2])
    end

    if activity == 'RS' then
        s = replace_word(s, 'inside', '内场')
        s = replace_word(s, 'outside', '外场')
        s = s:gsub('(%f[%w]rs%s+)fire(%f[%W])', '%1外场%2')
        s = s:gsub('(%f[%w]rs%s+)shadow(%f[%W])', '%1内场%2')
    end
    return s
end
