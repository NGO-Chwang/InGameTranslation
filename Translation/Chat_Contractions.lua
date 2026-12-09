Haidetrans_V17_Contractions = Haidetrans_V17_Contractions or {}
local M = Haidetrans_V17_Contractions
local lower, gsub, match = string.lower, string.gsub, string.match

local function trim(s)
    return (s:gsub('^%s+', ''):gsub('%s+$', ''))
end

local function escape(s)
    return (s:gsub('([^%w])', '%%%1'))
end

local function word(s, source, replacement)
    local pattern = '%f[%w]' .. escape(source) .. '%f[%W]'
    return (gsub(s, pattern, function() return replacement end))
end

local FORMS = {
    {"i'm", 'i am'}, {"im", 'i am'},
    {"you're", 'you are'}, {"youre", 'you are'},
    {"we're", 'we are'},
    {"they're", 'they are'}, {"theyre", 'they are'},
    {"he's", 'he is'}, {"hes", 'he is'},
    {"she's", 'she is'}, {"shes", 'she is'},
    {"it's", 'it is'},
    {"that's", 'that is'}, {"thats", 'that is'},
    {"what's", 'what is'}, {"whats", 'what is'},
    {"who's", 'who is'}, {"whos", 'who is'},
    {"where's", 'where is'}, {"wheres", 'where is'},
    {"there's", 'there is'}, {"theres", 'there is'},
    {"here's", 'here is'}, {"heres", 'here is'},
    {"let's", 'let us'},
    {"can't", 'cannot'}, {"cant", 'cannot'},
    {"won't", 'will not'}, {"wont", 'will not'},
    {"don't", 'do not'}, {"dont", 'do not'},
    {"doesn't", 'does not'}, {"doesnt", 'does not'},
    {"didn't", 'did not'}, {"didnt", 'did not'},
    {"isn't", 'is not'}, {"isnt", 'is not'},
    {"aren't", 'are not'}, {"arent", 'are not'},
    {"wasn't", 'was not'}, {"wasnt", 'was not'},
    {"weren't", 'were not'}, {"werent", 'were not'},
    {"couldn't", 'could not'}, {"couldnt", 'could not'},
    {"wouldn't", 'would not'}, {"wouldnt", 'would not'},
    {"shouldn't", 'should not'}, {"shouldnt", 'should not'},
    {"haven't", 'have not'}, {"havent", 'have not'},
    {"hasn't", 'has not'}, {"hasnt", 'has not'},
    {"hadn't", 'had not'}, {"hadnt", 'had not'},
    {"mustn't", 'must not'}, {"mustnt", 'must not'},
    {"needn't", 'need not'}, {"neednt", 'need not'},
    {"i've", 'i have'}, {"ive", 'i have'},
    {"you've", 'you have'}, {"youve", 'you have'},
    {"we've", 'we have'}, {"weve", 'we have'},
    {"they've", 'they have'}, {"theyve", 'they have'},
    {"i'll", 'i will'}, {"you'll", 'you will'},
    {"we'll", 'we will'}, {"they'll", 'they will'},
    {"he'll", 'he will'}, {"she'll", 'she will'},
    {"it'll", 'it will'},
    {"i'd", 'i would'}, {"you'd", 'you would'},
    {"we'd", 'we would'}, {"they'd", 'they would'},
    {"y'all", 'you all'},
    {"gonna", 'going to'}, {"wanna", 'want to'},
    {"gotta", 'have to'}, {"lemme", 'let me'},
    {"gimme", 'give me'}, {"dunno", 'do not know'},
}

function M.Expand(s)

    s = lower(s)
    s = s:gsub('’', "'"):gsub('‘', "'")

    for _, subject in ipairs({'he', 'she', 'it'}) do
        for _, suffix in ipairs({' got', ' been'}) do
            s = word(s, subject .. "'s" .. suffix, subject .. ' has' .. suffix)
            s = word(s, subject .. 's' .. suffix, subject .. ' has' .. suffix)
        end
    end

    s = word(s, "i'd been", 'i had been')
    s = word(s, "i'd done", 'i had done')

    for _, pair in ipairs(FORMS) do
        s = word(s, pair[1], pair[2])
    end
    s = word(s, 'lets', 'let us')

    s = gsub(s, '%f[%w]let us%s+(you)%f[%W]', 'lets %1')
    s = gsub(s, '%f[%w]let us%s+(him)%f[%W]', 'lets %1')
    s = gsub(s, '%f[%w]let us%s+(her)%f[%W]', 'lets %1')
    return s
end

function M.Full(s)
    local bare = trim(lower(s))
    bare = trim((gsub(bare, '[%?%!%.]+$', '')))
    local whole = {
        ['i am back']='我回来了', ['i am ready']='我准备好了',
        ['i am here']='我在这里', ['i am coming']='我来了',
        ['i am fine']='我很好', ['i am sorry']='对不起',
        ['you are right']='你说得对', ['you are ready']='你准备好了',
        ['you are welcome']='不客气',
        ['we are ready']='我们准备好了',
        ['they are ready']='他们准备好了',
        ['you are not ready']='你还没准备好',
        ['i am not ready']='我还没准备好',
        ['will not join']='不会加入',
        ['let us go']='出发吧', ['let us pull']='开怪吧',
        ['let us start']='开始吧', ['let us try again']='再试一次吧',
        ['i do not know']='我不知道', ['do not know']='不知道',
        ['i cannot']='我不能', ['we cannot']='我们不能',
        ['i will']='我会的', ['i am']='我是',
        ['you are']='你是', ['we are']='我们是',
        ['they are']='他们是',
    }
    if whole[bare] then return whole[bare] end
    local raid = bare:match('^let us%s+run%s+(.+)$')
        or bare:match('^let us%s+do%s+(.+)$')
    if raid then return '一起打' .. raid end
    local target = bare:match('^do%s+not%s+kill%s+(.+)$')
    if target then return '别杀' .. target end
    target = bare:match('^there is%s+a%s+(.+)$')
    if target then return '有一个' .. target end
    target = bare:match('^i am%s+looking%s+for%s+(.+)$')
    if target then return '我在找' .. target end
    target = bare:match('^i am%s+at%s+(.+)$')
    if target then return '我在' .. target end
    target = bare:match('^you%s+are%s+at%s+(.+)$')
    if target then return '你在' .. target end
    target = bare:match('^you%s+do%s+not%s+need%s+(.+)$')
    if target then return '你不需要' .. target end
    return nil
end

function M.Inline(s)
    s = gsub(s, '%f[%w]i%s+am%s+(%d+)%s+weeks%s+late%f[%W]',
        '我迟到了%1周')
    local patterns = {
        {'i am dead', '我死了'},
        {'i am gonn', '我要'},
        {'i am going to', '我要'},
        {'i am tank', '我是坦克'},
        {'i am healer', '我是治疗'},
        {'if you do not see', '如果你没看到'},
        {'you do not need', '你不需要'},
        {'i do not care', '我不在乎'},
        {'do not care', '不在乎'},
        {'do not kill', '别杀'},
        {'i do not', '我不'},
        {'you do not', '你不'},
        {'we do not', '我们不'},
        {'they do not', '他们不'},
        {'do not', '别'},
        {'i did not', '我没'},
        {'you did not', '你没'},
        {'we did not', '我们没'},
        {'did not', '没'},
        {'does not', '不'},
        {'have not', '还没有'},
        {'has not', '还没有'},
        {'are not', '不是'},
        {'is not', '不是'},
        {'have to', '得'},
        {'i am looking for', '我在找'},
        {'i am going to', '我打算'},
        {'i am ready', '我准备好了'},
        {'i am not ready', '我还没准备好'},
        {'you are not ready', '你还没准备好'},
        {'we are ready', '我们准备好了'},
        {'they are ready', '他们准备好了'},
        {'you are at', '你在'},
        {'i am at', '我在'},
        {'i am back', '我回来了'},
        {'you are right', '你说得对'},
        {'let us go', '出发吧'},
        {'let us pull', '开怪吧'},
        {'let us start', '开始吧'},
        {'i do not know', '我不知道'},
        {'do not know', '不知道'},
        {'do not need', '不需要'},
        {'i have got', '我有'},
        {'you have got', '你有'},
        {'we have got', '我们有'},
        {'they have got', '他们有'},
        {'he has got', '他有'},
        {'she has got', '她有'},
        {'there is a', '有一个'},
        {'will not', '不会'},
        {'cannot', '不能'},
        {'i am', '我'},
    }
    for _, pair in ipairs(patterns) do
        local p = '%f[%w]' .. escape(pair[1]):gsub('%% ', '%%s+') .. '%f[%W]'
        s = gsub(s, p, function() return pair[2] end)
    end
    return s
end

M.FormCount = #FORMS
