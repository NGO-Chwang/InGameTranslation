-- Common English adjective comparatives/superlatives used in WotLK chat.
-- This file changes only incoming EN -> ZH translation; it adds no UI controls.
Haidetrans_Comparatives = Haidetrans_Comparatives or {}
local M = Haidetrans_Comparatives
local D = Haidetrans_V12_Data
local gsub, find, sub = string.gsub, string.find, string.sub
local sort, insert = table.sort, table.insert

-- { comparative, superlative, Chinese adjective }
local REGULAR = {
    {'cheaper', 'cheapest', '便宜'},
    {'faster', 'fastest', '快'}, {'slower', 'slowest', '慢'},
    {'higher', 'highest', '高'}, {'lower', 'lowest', '低'},
    {'bigger', 'biggest', '大'}, {'smaller', 'smallest', '小'},
    {'stronger', 'strongest', '强'}, {'weaker', 'weakest', '弱'},
    {'closer', 'closest', '近'}, {'farther', 'farthest', '远'},
    {'further', 'furthest', '远'},
    {'longer', 'longest', '长'}, {'shorter', 'shortest', '短'},
    {'earlier', 'earliest', '早'}, {'later', 'latest', '晚'},
    {'easier', 'easiest', '简单'}, {'harder', 'hardest', '难'},
    {'safer', 'safest', '安全'}, {'quicker', 'quickest', '快'},
    {'brighter', 'brightest', '亮'}, {'darker', 'darkest', '暗'},
    {'lighter', 'lightest', '轻'}, {'heavier', 'heaviest', '重'},
    {'newer', 'newest', '新'}, {'older', 'oldest', '旧'},
    {'younger', 'youngest', '年轻'}, {'richer', 'richest', '富'},
    {'poorer', 'poorest', '穷'}, {'hotter', 'hottest', '热'},
    {'colder', 'coldest', '冷'}, {'warmer', 'warmest', '暖'},
    {'cooler', 'coolest', '酷'},
    {'deeper', 'deepest', '深'}, {'shallower', 'shallowest', '浅'},
    {'wider', 'widest', '宽'}, {'narrower', 'narrowest', '窄'},
    {'larger', 'largest', '大'}, {'thinner', 'thinnest', '薄'},
    {'thicker', 'thickest', '厚'}, {'tougher', 'toughest', '硬'},
    {'tankier', 'tankiest', '能抗'}, {'squishier', 'squishiest', '脆'},
    {'rarer', 'rarest', '稀有'}, {'deadlier', 'deadliest', '致命'},
    {'better', 'best', '好'}, {'worse', 'worst', '差'},
}

-- "more / most + adjective" is not normally formed with -er/-est.
local PERIPHRASTIC = {
    {'expensive', '贵'}, {'powerful', '强力'}, {'useful', '有用'},
    {'difficult', '难'}, {'important', '重要'}, {'valuable', '值钱'},
    {'reliable', '可靠'}, {'efficient', '高效'}, {'interesting', '有趣'},
    {'comfortable', '舒适'}, {'accurate', '准确'}, {'effective', '有效'},
    {'dangerous', '危险'}, {'popular', '受欢迎'},
    {'experienced', '有经验'}, {'skilled', '熟练'},
    {'flexible', '灵活'}, {'convenient', '方便'},
    {'available', '可用'}, {'suitable', '合适'},
    {'affordable', '实惠'}, {'competitive', '有竞争力'},
    {'stable', '稳定'}, {'geared', '装备好'},
}

local COMPARISON = {}
local LEXICAL = {}
local function register(comparative, superlative, meaning)
    local diff = '更' .. meaning
    local max = '最' .. meaning
    LEXICAL[comparative] = diff
    LEXICAL[superlative] = max
    COMPARISON[#COMPARISON+1] = {comparative, diff}
end
for _, entry in ipairs(REGULAR) do register(entry[1], entry[2], entry[3]) end
for _, entry in ipairs(PERIPHRASTIC) do
    register('more '..entry[1], 'most '..entry[1], entry[2])
end
sort(COMPARISON, function(a,b) return #a[1] > #b[1] end)

if D and D.words then
    for _, entry in ipairs(REGULAR) do
        D.words[entry[1]] = LEXICAL[entry[1]]
        D.words[entry[2]] = LEXICAL[entry[2]]
    end
    -- Full words are necessary even when another phrase pass was skipped.
    D.words['better'] = '更好'; D.words['best'] = '最好的'
    D.words['worse'] = '更差'; D.words['worst'] = '最差'
    D.phrases = D.phrases or {}
    for _, entry in ipairs(PERIPHRASTIC) do
        insert(D.phrases, 1, {'more '..entry[1], '更'..entry[2]})
        insert(D.phrases, 1, {'most '..entry[1], '最'..entry[2]})
    end
    -- Common quantity comparisons (not tied to an adjective).
    insert(D.phrases, 1, {'less than', '少于'})
    insert(D.phrases, 1, {'more than', '超过'})
end

local function escape(s) return (gsub(s, '([^%w])', '%%%1')) end
local function boundary_phrase(s)
    return '%f[%w]'..escape(s):gsub('%% ', '%%s+')
end
local QUALIFIERS = {my=true, your=true, his=true, her=true, their=true, our=true,
    its=true, the=true, this=true, that=true, these=true, those=true,
    a=true, an=true}
local UNITS = {gold=true, silver=true, copper=true, gs=true, ilvl=true,
    lvl=true, level=true, hp=true, mana=true, dps=true, seconds=true,
    second=true, minutes=true, minute=true}

-- Reorder common "X-er than Y" to "比Y更X" before the word-dictionary pass.
-- Keep Y as raw words here, so the existing WoW item / number lexicon
-- can translate it (e.g. 100g -> 100金) without duplicate processing.
function M.Inline(s)
    if type(s) ~= 'string' or not find(s, 'than', 1, true) then return s end
    for _, entry in ipairs(COMPARISON) do
        local english, meaning = entry[1], entry[2]
        local prefix = boundary_phrase(english)..'%s+than%s+'
        -- The previous number pass may already have produced Chinese currency.
        s = gsub(s, prefix..'(%d+%.?%d*)金', function(n)
            return '比'..n..'金'..meaning
        end)
        -- Two-word objects: "my gear", "that one", "100 gold".
        s = gsub(s, prefix..'([%w_%.%-]+)%s+([%w_%.%-]+)%f[%W]', function(a,b)
            if QUALIFIERS[a] or (a:match('^%d') and UNITS[b]) then
                return '比'..a..' '..b..meaning
            end
            return '比'..a..meaning..' '..b
        end)
        -- Single-word objects: "that", "mine", "100g", "5k".
        s = gsub(s, prefix..'([%w_%.%-]+)%f[%W]', function(target)
            return '比'..target..meaning
        end)
        -- A clipped chat message such as "cheaper than?".
        s = gsub(s, boundary_phrase(english)..'%s+than%f[%W]', meaning)
    end
    return s
end
