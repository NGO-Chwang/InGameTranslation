Haidetrans = Haidetrans or {}
Haidetrans.GrammarENLoaded = true
Haidetrans.GrammarENLoadStartedAt = date and date("%Y-%m-%d %H:%M:%S") or "loaded"

Haidetrans_Grammar_EN = Haidetrans_Grammar_EN or {
  Noun={}, Verb={}, Adj={}, Adv={}, Prep={}, Pronoun={}, Det={}, RelativePronoun={}, Templates={}
}

local function _ht_add_grammar(kind, key, val)
  if not kind or not key then return end
  Haidetrans_Grammar_EN[kind] = Haidetrans_Grammar_EN[kind] or {}
  Haidetrans_Grammar_EN[kind][key] = val
  if type(Haidetrans_AddGrammarEN) == "function" then
    Haidetrans_AddGrammarEN(kind, key, val)
  end
end

local function _ht_add_template(pat, repl)
  if not pat then return end
  Haidetrans_Grammar_EN.Templates = Haidetrans_Grammar_EN.Templates or {}
  Haidetrans_Grammar_EN.Templates[pat] = repl
  if type(Haidetrans_AddGrammarTemplateEN) == "function" then
    Haidetrans_AddGrammarTemplateEN(pat, repl)
  end
end

local function add(kind, t)
  for k, v in pairs(t) do
    _ht_add_grammar(kind, k, v)
  end
end

add("Pronoun", {
  ["i"]="我", ["me"]="我", ["you"]="你", ["he"]="他", ["she"]="她", ["we"]="我们", ["us"]="我们", ["they"]="他们", ["them"]="他们",
})

add("Det", {
  ["all"]="所有", ["any"]="任意", ["some"]="一些", ["this"]="这个", ["that"]="那个", ["these"]="这些", ["those"]="那些",
})

add("Noun", {

  ["player"]="玩家", ["person"]="人", ["people"]="人", ["member"]="队友",
  ["tank"]="坦克", ["healer"]="治疗", ["heal"]="治疗", ["dps"]="输出",
  ["warrior"]="战士", ["paladin"]="圣骑", ["hunter"]="猎人", ["rogue"]="盗贼", ["priest"]="牧师",
  ["dk"]="死亡骑士", ["deathknight"]="死亡骑士", ["shaman"]="萨满", ["mage"]="法师", ["warlock"]="术士", ["druid"]="德鲁伊",

  ["boss"]="Boss", ["mob"]="小怪", ["add"]="小怪", ["adds"]="小怪", ["trash"]="小怪",
  ["raid"]="团", ["party"]="队伍", ["group"]="队伍", ["dungeon"]="地下城", ["instance"]="副本",
  ["target"]="目标", ["skull"]="骷髅", ["cross"]="叉", ["square"]="方块", ["moon"]="月亮", ["star"]="星星",

  ["buff"]="增益", ["debuff"]="减益", ["curse"]="诅咒", ["poison"]="毒", ["disease"]="疾病", ["magic"]="魔法",
  ["mana"]="蓝", ["hp"]="血", ["health"]="血", ["threat"]="仇恨", ["aggro"]="仇恨",
  ["item"]="物品", ["quest"]="任务", ["achievement"]="成就", ["achiev"]="成就", ["gear"]="装备", ["gs"]="装等",
  ["gold"]="金币", ["g"]="金", ["stack"]="一组", ["spot"]="位置", ["slot"]="位置",
})

add("Verb", {

  ["need"]="需要", ["needs"]="需要", ["needed"]="需要", ["needing"]="需要",
  ["want"]="想要", ["wants"]="想要", ["wanted"]="想要", ["looking"]="寻找", ["look"]="寻找", ["lf"]="寻找",
  ["invite"]="邀请", ["inv"]="邀请", ["join"]="加入", ["come"]="来", ["go"]="去", ["wait"]="等", ["whisper"]="密", ["w"]="密",

  ["pull"]="开怪", ["pulled"]="开怪", ["pulling"]="开怪",
  ["attack"]="攻击", ["hit"]="打", ["kill"]="击杀", ["nuke"]="集火", ["focus"]="集火",
  ["interrupt"]="打断", ["kick"]="打断", ["silence"]="沉默", ["stun"]="晕", ["cc"]="控制",
  ["dispel"]="驱散", ["cleanse"]="驱散", ["heal"]="治疗", ["taunt"]="嘲讽", ["tank"]="抗",
  ["stack"]="集合", ["spread"]="分散", ["move"]="移动", ["run"]="跑", ["dodge"]="躲", ["soak"]="分摊",
  ["mark"]="标记", ["roll"]="Roll", ["loot"]="拾取", ["trade"]="交易", ["buy"]="收", ["sell"]="卖",
  ["drop"]="掉落", ["drops"]="掉落", ["dropped"]="掉落",
})

add("Adj", {
  ["ready"]="准备好了", ["rdy"]="准备好了", ["afk"]="暂离", ["dead"]="死了", ["alive"]="活着", ["full"]="满了", ["empty"]="空的",
  ["good"]="好的", ["bad"]="差的", ["easy"]="简单", ["hard"]="困难", ["fast"]="快", ["slow"]="慢",
  ["normal"]="普通", ["heroic"]="英雄", ["hc"]="英雄", ["safe"]="安全", ["dangerous"]="危险",
  ["cheap"]="便宜", ["expensive"]="贵", ["free"]="免费", ["left"]="左边", ["right"]="右边", ["middle"]="中间",
  ["low"]="低", ["high"]="高", ["oom"]="没蓝", ["lowhp"]="低血量",
})

Haidetrans_Irregular = Haidetrans_Irregular or { Verb={}, Noun={} }
local V = Haidetrans_Irregular.Verb
V["invited"]="invite"; V["inviting"]="invite"
V["joined"]="join"; V["joining"]="join"
V["came"]="come"; V["coming"]="come"
V["ran"]="run"; V["running"]="run"
V["killed"]="kill"; V["killing"]="kill"
V["attacked"]="attack"; V["attacking"]="attack"
V["interrupted"]="interrupt"; V["interrupting"]="interrupt"
V["dispelled"]="dispel"; V["dispelling"]="dispel"
V["healed"]="heal"; V["healing"]="heal"
V["taunted"]="taunt"; V["taunting"]="taunt"
V["marked"]="mark"; V["marking"]="mark"
V["traded"]="trade"; V["trading"]="trade"

local N = Haidetrans_Irregular.Noun
N["tanks"]="tank"; N["healers"]="healer"; N["players"]="player"; N["members"]="member"
N["mobs"]="mob"; N["bosses"]="boss"; N["items"]="item"; N["quests"]="quest"

_ht_add_template("%f[%w]lfm%s+(.+)", function(rest)
  return "招募队友 " .. rest
end)

_ht_add_template("%f[%w]lfg%s+(.+)", function(rest)
  return "找队伍 " .. rest
end)

_ht_add_template("%f[%w]wts%s+(.+)", function(rest)
  return "出售 " .. rest
end)

_ht_add_template("%f[%w]wtb%s+(.+)", function(rest)
  return "收购 " .. rest
end)

_ht_add_template("%f[%w]need%s+(%d+)%s+more%s+(.+)", function(n, rest)
  return "还需要" .. n .. "个 " .. rest
end)

_ht_add_template("%f[%w]need%s+more%s+(.+)", function(rest)
  return "还需要更多 " .. rest
end)

_ht_add_template("%f[%w](%w+)%s+is%s+not%s+(%w+)%f[%W]", function(subj, adj)
  local s = subj
  local a = adj

  local mapS = { tank="坦克", healer="治疗", dps="输出", boss="Boss", player="玩家" }
  local mapA = { ready="准备好", dead="死", safe="安全", good="好" }
  return (mapS[s] or s) .. "不" .. (mapA[a] or a)
end)

local function _ht_count_table(t)
  local n = 0
  if type(t) == "table" then
    for _ in pairs(t) do n = n + 1 end
  end
  return n
end

Haidetrans = Haidetrans or {}
Haidetrans.GrammarENLoaded = true
Haidetrans.GrammarENWordCount = 0
if type(Haidetrans_Grammar_EN) == "table" then
  for _, kind in ipairs({"Noun", "Verb", "Adj", "Adv", "Prep", "Pronoun", "Det", "RelativePronoun"}) do
    Haidetrans.GrammarENWordCount = Haidetrans.GrammarENWordCount + _ht_count_table(Haidetrans_Grammar_EN[kind])
  end
  Haidetrans.GrammarENTemplateCount = _ht_count_table(Haidetrans_Grammar_EN.Templates)
end

if DEFAULT_CHAT_FRAME then
  DEFAULT_CHAT_FRAME:AddMessage(
      "|cff88cceeHaidetrans|r: Chat_Grammar.lua loaded, words="
      .. tostring(Haidetrans.GrammarENWordCount)
      .. ", templates=" .. tostring(Haidetrans.GrammarENTemplateCount))
else
  print("|cff88cceeHaidetrans|r: Chat_Grammar.lua loaded, words="
      .. tostring(Haidetrans.GrammarENWordCount)
      .. ", templates=" .. tostring(Haidetrans.GrammarENTemplateCount))
end
