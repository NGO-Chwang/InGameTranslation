Haidetrans_WordSenses = Haidetrans_WordSenses or {}
local M = Haidetrans_WordSenses
local D = Haidetrans_V12_Data

if D and D.words then
    D.words.dude = '哥们'
    D.words.dudes = '哥们'
    D.words.sound = '声音'
end

local function escape(value)
    return (value:gsub('([^%w])', '%%%1'))
end

local function replace_phrase(text, phrase, meaning)
    local pat = '%f[%w]' .. escape(phrase):gsub('%% ', '%%s+')
        .. '%f[%W]'
    return (text:gsub(pat, function()
        return meaning
    end))
end

local PHRASES = {
    {'does that sound good to you', '你觉得这样可以吗'},
    {'how does that sound', '你觉得怎么样'},
    {'how does it sound', '听起来怎么样'},
    {'does that sound good', '听起来不错吧'},
    {'does it sound good', '听起来好吗'},
    {'the server is dead', '这个服务器已经没人了'},
    {'this server is dead', '这个服务器已经没人了'},
    {'server is dead', '服务器已经没人了'},
    {'server is dad', '服务器已经没人了'},
    {'casual dad server', '休闲玩家服务器'},
    {'casual dad realm', '休闲玩家服务器'},
    {'dad servers', '休闲玩家服务器'},
    {'dead servers', '死服'},
    {'dad server', '休闲玩家服务器'},
    {'dead server', '死服'},
    {'dad realm', '休闲玩家服务器'},
    {'dead realm', '死服'},
    {'sound the alarm', '拉响警报'},
    {'sound the warning', '发出警告'},
    {'sound the horn', '按响喇叭'},
    {'sounds like a plan', '听起来可行'},
    {'sound like a plan', '听起来可行'},
    {'sounds like fun', '听起来很有趣'},
    {'sound like fun', '听起来很有趣'},
    {'sounds like', '听起来像'},
    {'sound like', '听起来像'},
    {'sounded like', '听起来像'},
    {'sound effects', '音效'},
    {'sound effect', '音效'},
    {'sound check', '试音'},
    {'sounds of battle', '战斗的声音'},
    {'the sound of battle', '战斗的声音'},
    {'sound of battle', '战斗的声音'},
    {'sound advice', '靠谱的建议'},
    {'sound plan', '可靠的计划'},
    {'no sound', '没声音'},
    {'hey dude', '嘿，哥们'},
    {'hi dude', '嗨，哥们'},
    {'sup dude', '哥们，最近怎么样'},
}

local QUALITIES = {
    {'good', '听起来不错'},
    {'great', '听起来很棒'},
    {'fine', '听起来没问题'},
    {'nice', '听起来不错'},
    {'perfect', '听起来很完美'},
    {'bad', '听起来不妙'},
    {'awful', '听起来很糟'},
    {'weird', '听起来很奇怪'},
    {'strange', '听起来很奇怪'},
    {'wrong', '听起来不对'},
    {'right', '听起来没问题'},
    {'interesting', '听起来很有趣'},
    {'fun', '听起来有意思'},
    {'tired', '听起来很累'},
    {'sick', '听起来不舒服'},
    {'upset', '听起来很难过'},
}

local SUBJECTS = {
    'your voice', 'my voice', 'the voice', 'the music',
    'this idea', 'that idea', 'the plan', 'the game',
    'you', 'it', 'this', 'that', 'i', 'we',
    'they', 'he', 'she', 'u',
}

function M.Inline(text)
    text = text:gsub('%f[%w]dude%s*,%s*', '哥们，')
    for _, pair in ipairs(PHRASES) do
        text = replace_phrase(text, pair[1], pair[2])
    end
    for _, pair in ipairs(QUALITIES) do
        for _, form in ipairs({'sounded', 'sounds', 'sound'}) do
            text = replace_phrase(text, form .. ' ' .. pair[1],
                pair[2])
        end
    end
    for _, subject in ipairs(SUBJECTS) do
        local prefix = '%f[%w]' .. escape(subject):gsub('%% ', '%%s+')
            .. '%s+'
        for _, form in ipairs({'sounded', 'sounds', 'sound'}) do
            text = text:gsub('(' .. prefix .. ')' .. form .. '%f[%W]',
                function(before)
                    return before .. '听起来'
                end)
        end
    end
    return text
end
