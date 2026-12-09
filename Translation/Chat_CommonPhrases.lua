Haidetrans_V16_Phrases = Haidetrans_V16_Phrases or {}
local M = Haidetrans_V16_Phrases

local find = string.find
local gsub = string.gsub
local lower = string.lower
local sort = table.sort

local function trim(s)
    return (gsub(gsub(s, '^%s+', ''), '%s+$', ''))
end

local function escape_pattern(s)
    return (gsub(s, '([^%w])', '%%%1'))
end

local GREETINGS = {
    ['good morning'] = '早上好',
    ['good moring'] = '早上好',
    ['good mornig'] = '早上好',
    ['good mornin'] = '早上好',
    ['gud morning'] = '早上好',
    ['good afternoon'] = '下午好',
    ['good evening'] = '晚上好',
    ['good night'] = '晚安',
    ['good nite'] = '晚安',
    ['good n8'] = '晚安',
    ['night night'] = '晚安',
    ['nite nite'] = '晚安',
    ['welcome back'] = '欢迎回来',
    ['wb'] = '欢迎回来',
    ['see you later'] = '回头见',
    ['see ya later'] = '回头见',
    ['see you soon'] = '待会儿见',
    ['see you tomorrow'] = '明天见',
    ['see ya'] = '再见',
    ['cya'] = '再见',
    ['bye bye'] = '再见',
    ['goodbye'] = '再见',
    ['take care'] = '保重',
    ['have a nice day'] = '祝你今天愉快',
    ['have a good day'] = '祝你今天愉快',
    ['nice to meet you'] = '很高兴认识你',
    ['good luck'] = '祝好运',
    ['gl hf'] = '祝好运，玩得开心',
    ['glhf'] = '祝好运，玩得开心',
    ['have fun'] = '玩得开心',
    ['good job'] = '干得漂亮',
    ['nice job'] = '干得漂亮',
    ['well done'] = '干得漂亮',
    ['great work'] = '干得漂亮',
    ['no worries'] = '别担心',
    ['no worries mate'] = '别担心',
    ['hold on'] = '稍等',
    ['hang on'] = '稍等',
    ['one moment'] = '稍等',
    ['one sec'] = '稍等一下',
    ['just a sec'] = '稍等一下',
    ['wait a sec'] = '等一下',
    ['wait a minute'] = '等一下',
    ['be right back'] = '马上回来',
    ['right back'] = '马上回来',
    ['i am back'] = '我回来了',
    ["i'm back"] = '我回来了',
    ['im back'] = '我回来了',
    ['ready to go'] = '可以开打了',
    ['all set'] = '准备好了',
    ['are we ready'] = '大家准备好了吗？',
    ['we are full'] = '人满了',
    ['any room'] = '还有位置吗？',
    ['any spots left'] = '还有空位吗？',
    ['got room for one more'] = '还能再加一个人吗？',
    ['need summon'] = '需要拉我一下',
    ['summon me please'] = '请拉我一下',
    ['summon me pls'] = '请拉我一下',
    ['be careful'] = '小心',
    ['watch out'] = '小心',
    ['come on'] = '快点',
    ['hurry up'] = '快点',
    ['hurry up please'] = '请快一点',
    ['hurry up pls'] = '请快一点',
    ['hurry up guys'] = '大家快点',
    ['hurry up everyone'] = '大家快点',
    ['wake up'] = '醒醒',
    ['speed up'] = '加快速度',
    ['go ahead'] = '开始吧',
    ['go for it'] = '上吧',
    ['out of mana'] = '没蓝了',
    ['oom'] = '没蓝了',
}

local GROUP_SUFFIXES = {
    everyone = true,
    everybody = true,
    guys = true,
    guild = true,
    all = true,
    team = true,
}

local GROUP_PREFIXES = {
    'good morning',
    'good moring',
    'good mornig',
    'good mornin',
    'gud morning',
    'good afternoon',
    'good evening',
    'good night',
    'good nite',
}

function M.Full(s)

    local bare = lower(trim(s))
    bare = trim((gsub(bare, '[%?%!%.！？。]+$', '')))
    if GREETINGS[bare] then
        return GREETINGS[bare]
    end
    for _, greeting in ipairs(GROUP_PREFIXES) do
        local suffix = bare:match('^' .. greeting .. '%s+([%a]+)$')
        if suffix and GROUP_SUFFIXES[suffix] then
            return GREETINGS[greeting] .. '，大家'
        end
    end
    return nil
end

local RULES = {

    {'good morning', '早上好'},
    {'good moring', '早上好'},
    {'good mornig', '早上好'},
    {'good mornin', '早上好'},
    {'gud morning', '早上好'},
    {'good afternoon', '下午好'},
    {'good evening', '晚上好'},
    {'good night', '晚安'},
    {'good nite', '晚安'},
    {'good n8', '晚安'},
    {'welcome back', '欢迎回来'},
    {'see you tomorrow', '明天见'},
    {'see you later', '回头见'},
    {'see you soon', '待会儿见'},
    {'see ya later', '回头见'},
    {'see ya', '再见'},
    {'bye bye', '再见'},
    {'have a nice day', '祝你今天愉快'},
    {'have a good day', '祝你今天愉快'},
    {'nice to meet you', '很高兴认识你'},
    {'good luck', '祝好运'},
    {'gl hf', '祝好运，玩得开心'},
    {'have fun', '玩得开心'},
    {'good job', '干得漂亮'},
    {'nice job', '干得漂亮'},
    {'well done', '干得漂亮'},
    {'great work', '干得漂亮'},
    {'no worries', '别担心'},
    {'no worry', '别担心'},
    {'be right back', '马上回来'},
    {'right back', '马上回来'},
    {'wait a second', '等一下'},
    {'wait a minute', '等一下'},
    {'wait a sec', '等一下'},
    {'wait for me', '等我一下'},
    {'give me a second', '给我一点时间'},
    {'give me a sec', '给我一点时间'},
    {'just a second', '稍等一下'},
    {'just a sec', '稍等一下'},
    {'one moment', '稍等'},
    {'one sec', '稍等一下'},
    {'hold on', '稍等'},
    {'hang on', '稍等'},
    {'take care of', '照顾'},
    {'take care', '保重'},

    {'hurry up please', '请快一点'},
    {'hurry up pls', '请快一点'},
    {'hurry up guys', '大家快点'},
    {'hurry up everyone', '大家快点'},
    {'hurry up', '快点'},
    {'wake up', '醒醒'},
    {'speed up', '加快速度'},
    {'level up', '升级'},
    {'group up', '集合'},
    {'queue up', '排队'},
    {'stack up', '集合'},
    {'look forward to', '期待'},
    {'look out for', '留意'},
    {'look after', '照顾'},
    {'look around', '四处看看'},
    {'look into', '调查'},
    {'look out', '小心'},
    {'look for', '寻找'},
    {'look at', '看'},
    {'look up', '查找'},
    {'get back to', '回复'},
    {'get back', '回来'},
    {'come back', '回来'},
    {'go back', '回去'},
    {'get in', '进去'},
    {'get out of', '离开'},
    {'get out', '出去'},
    {'get on', '上去'},
    {'get off', '下来'},
    {'get ready', '准备好'},
    {'go ahead', '开始吧'},
    {'go for it', '上吧'},
    {'go on', '继续'},
    {'go away', '走开'},
    {'come over', '过来'},
    {'come here', '过来'},
    {'run away', '快跑'},
    {'stay away', '远离'},
    {'stay close', '靠近'},
    {'stay alive', '活下来'},
    {'move out', '离开范围'},
    {'move in', '靠近'},
    {'back off', '后退'},
    {'spread out', '分散站位'},
    {'pull back', '拉回来'},
    {'keep up with', '跟上'},
    {'keep up', '跟上'},
    {'find out', '弄清楚'},
    {'figure out', '弄明白'},
    {'run out of', '用完'},
    {'ran out of', '用完了'},
    {'running out of', '快用完了'},
    {'get rid of', '摆脱'},
    {'make sure', '确保'},
    {'give up', '放弃'},
    {'fill up', '补满'},
    {'top up', '补满'},
    {'pick up the quest', '接任务'},
    {'pick up a quest', '接任务'},
    {'pick up quests', '接任务'},
    {'pick up loot', '拾取战利品'},
    {'pick up', '拾取'},
    {'put down', '放下'},
    {'put on', '穿上'},
    {'take off', '脱下'},
    {'turn in the quest', '交任务'},
    {'turn in a quest', '交任务'},
    {'turn in quests', '交任务'},
    {'turn in', '上交'},
    {'turn on', '开启'},
    {'turn off', '关闭'},
    {'turn around', '转身'},
    {'set up a group', '组队'},
    {'set up a raid', '组织团队'},
    {'set up', '安排'},
    {'check in', '登记'},
    {'check out', '查看'},
    {'log in', '登录'},
    {'log out', '下线'},
    {'sign in', '登录'},
    {'sign up', '报名'},
    {'switch to', '切换到'},
    {'change to', '换成'},

    {'out of mana', '没蓝了'},
    {'out of range', '距离不够'},
    {'out of combat', '脱战'},
    {'out of time', '没时间了'},
    {'on cooldown', '冷却中'},
    {'cooldown ready', '冷却好了'},
    {'ready check', '准备确认'},
    {'focus fire', '集火'},
    {'switch target', '换目标'},
    {'break line of sight', '卡视角'},
    {'line of sight', '视线'},
    {'interrupt cast', '打断施法'},
    {'interrupt the cast', '打断施法'},
    {'roll need', '点需求'},
    {'roll greed', '点贪婪'},
    {'need on', '点需求'},
    {'greed on', '点贪婪'},
    {'pass on loot', '放弃战利品'},
    {'pass on the loot', '放弃战利品'},
    {'join the group', '进组'},
    {'join group', '进组'},
    {'leave the group', '退队'},
    {'leave group', '退队'},
    {'make room', '腾个位置'},
    {'save a spot', '留个位置'},
    {'last spot', '最后一个位置'},
    {'spots left', '剩余位置'},
    {'need summon', '需要拉我一下'},
    {'summon me', '拉我一下'},
    {'port me', '传送我一下'},
    {'ready to go', '可以开打了'},
    {'need a break', '需要休息一下'},
    {'break time', '休息时间'},

    {'as soon as possible', '尽快'},
    {'as long as', '只要'},
    {'as well as', '以及'},
    {'at the moment', '目前'},
    {'at least', '至少'},
    {'at most', '最多'},
    {'by the way', '顺便说一下'},
    {'of course', '当然'},
    {'for example', '例如'},
    {'so far', '到目前为止'},
    {'right now', '现在'},
    {'for now', '暂时'},
    {'after that', '之后'},
    {'before that', '在此之前'},
    {'even though', '即使'},
    {'no longer', '不再'},
    {'on the way back', '在回程路上'},
    {'on the way', '在路上'},
    {'on the left', '在左边'},
    {'on the right', '在右边'},
}

function M.GetCoverageRules()
    return RULES
end

sort(RULES, function(a, b)
    if #a[1] == #b[1] then
        return a[1] < b[1]
    end
    return #a[1] > #b[1]
end)

local PATTERNS = {}
for i, rule in ipairs(RULES) do
    PATTERNS[i] = '%f[%w]'
        .. escape_pattern(rule[1]):gsub('%% ', '%%s+')
        .. '%f[%W]'
end

local function location_overrides(location)
    local db = HaidetransDB
    if type(db) ~= 'table' or type(db.locationOverrides) ~= 'table' then
        return nil
    end
    local key = location
    if type(location) == 'table' then
        key = location.instance or location.zone or location.map
    end
    return db.locationOverrides[key]
end

function M.HasCustomWord(s, location)
    local custom = location_overrides(location)
    if type(custom) ~= 'table' then
        return false
    end
    for key in pairs(custom) do
        if type(key) == 'string' then
            local pattern = '%f[%w]' .. escape_pattern(lower(key)) .. '%f[%W]'
            if find(s, pattern) then
                return true
            end
        end
    end
    return false
end

function M.Inline(s, location)
    local custom = location_overrides(location)
    for i, rule in ipairs(RULES) do
        local skip = false
        if type(custom) == 'table' then
            for key in pairs(custom) do
                if type(key) == 'string' then
                    local pat = '%f[%w]' .. escape_pattern(lower(key)) .. '%f[%W]'
                    if find(rule[1], pat) then
                        skip = true
                        break
                    end
                end
            end
        end
        if not skip then
            s = gsub(s, PATTERNS[i], function()
                return rule[2]
            end)
        end
    end
    return s
end

M.RuleCount = #RULES
M.GreetingCount = 0
for _ in pairs(GREETINGS) do
    M.GreetingCount = M.GreetingCount + 1
end
