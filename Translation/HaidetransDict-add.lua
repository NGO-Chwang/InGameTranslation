Mytrans_Pattern = Mytrans_Pattern or {}
Mytrans_Exact   = Mytrans_Exact   or {}
Mytrans_Prefix  = Mytrans_Prefix  or {}
Mytrans_Filter  = Mytrans_Filter  or {}
Mytrans_PhraseExact   = Mytrans_PhraseExact   or {}
Mytrans_PhrasePattern = Mytrans_PhrasePattern or {}

Haidetrans = Haidetrans or {}
Haidetrans.DictAddLoadStarted = true

local function _ht_mytrans_set_exact(k, v)
  if k and v then Mytrans_Exact[string.lower(k)] = v end
end

local function _ht_mytrans_set_phrase(k, v)
  if k and v then
    local key = string.lower(k)
    Mytrans_Exact[key] = v
    Mytrans_PhraseExact[key] = v
  end
end

function Mytrans_AddVerb(base, zh, forms)
  if not base then return end
  base = string.lower(base)
  _ht_mytrans_set_exact(base, zh)
  forms = forms or {}
  if forms.ing then _ht_mytrans_set_exact(base .. "ing", forms.ing) end
  if forms.ed then _ht_mytrans_set_exact(base .. "ed", forms.ed) end
  if forms.s then _ht_mytrans_set_exact(base .. "s", forms.s) end
end

function Mytrans_AddNoun(base, zh, forms)
  if not base then return end
  base = string.lower(base)
  _ht_mytrans_set_exact(base, zh)
  forms = forms or {}
  if forms.pl then
    _ht_mytrans_set_exact(forms.pl, zh)
  else
    _ht_mytrans_set_exact(base .. "s", zh)
  end
end

function Mytrans_AddPhraseWithAbbr(phrase, abbrs, zh)
  _ht_mytrans_set_phrase(phrase, zh)
  if type(abbrs) == "table" then
    for _, a in ipairs(abbrs) do _ht_mytrans_set_exact(a, zh) end
  end
end

local P_classes = {
  ["%f[%w][Ww]arrior%f[%W]"]            = "战士",
  ["%f[%w][Pp]aladin%f[%W]"]            = "圣骑",
  ["%f[%w][Hh]unter%f[%W]"]             = "猎人",
  ["%f[%w][Rr]ogue%f[%W]"]              = "盗贼",
  ["%f[%w][Pp]riest%f[%W]"]             = "牧师",
  ["%f[%w][Dd]eath%s*[Kk]night%f[%W]"]  = "死骑",
  ["%f[%w][Ss]haman%f[%W]"]             = "萨满",
  ["%f[%w][Mm]age%f[%W]"]               = "法师",
  ["%f[%w][Ww]arlock%f[%W]"]            = "术士",
  ["%f[%w][Dd]ruid%f[%W]"]              = "德鲁伊",

  ["%f[%w][Rr]ouge%f[%W]"]              = "盗贼",
  ["%f[%w][Pp]reist%f[%W]"]             = "牧师",
  ["%f[%w][Ss]hamman%f[%W]"]            = "萨满",
}
for k,v in pairs(P_classes) do Mytrans_Pattern[k] = v end

local X_classes = {

  ["warr"] = "战士",

  ["pala"] = "圣骑", ["pal"] = "圣骑", ["pally"] = "圣骑",

  ["hunt"] = "猎人", ["hunter"] = "猎人",

  ["rog"]  = "盗贼", ["rogu"] = "盗贼",

  ["pri"]  = "牧师", ["prie"] = "牧师",

  ["dk"]   = "死骑",

  ["sham"] = "萨满", ["shammy"] = "萨满",["rshaman"] = "奶萨",

  ["mag"]  = "法师", ["mage"] = "法师",

  ["lock"] = "术士", ["wl"] = "术士",

  ["dudu"] = "德鲁伊", ["druid"] = "德鲁伊",
}

for k, v in pairs(X_classes) do

  local pat = string.format("%%f[%%w][%s%s]%s%%f[%%W]",
      k:sub(1,1):upper(), k:sub(1,1):lower(), k:sub(2))
  Mytrans_Pattern[pat] = v
end

local X_specs = {

  ["arms"] = "武器", ["fwar"] = "狂暴战", ["pwar"] = "防战",

  ["holy"] = "神圣", ["ret"] = "惩戒", ["ppala"] = "防骑",

  ["BM"] = "野兽", ["MM"] = "射击", ["sv"] = "生存",

  ["ass"] = "刺杀", ["combat"] = "战斗",["crouge"] = "战斗", ["sub"] = "敏锐",

  ["disc"] = "戒律", ["shadow"] = "暗影", ["spriest"] = "暗牧",["sp"] = "暗牧",

  ["blood"] = "血坦",["BDK"] = "鲜血" ,["frost"] = "冰霜", ["fdk"] = "冰霜",["udk"] = "邪恶",

  ["ele"] = "元素", ["enh"] = "增强", ["resto"] = "奶",

  ["arcane"] = "奥术",["arc"] = "奥术", ["fire"] = "火焰", ["frost"] = "冰霜",

  ["aff"] = "痛苦术", ["affl"] = "痛苦术", ["affli"] = "痛苦术",
  ["afflic"] = "痛苦术", ["afflock"] = "痛苦术",
  ["demo"] = "恶魔", ["destro"] = "毁灭",

  ["feral"] = "野德",["cat"] = "猫德",["bear"] = "熊", ["balance"] = "鸟德", ["boomkin"] = "鸟德",
     ["boomie"] = "鸟德", ["resto"] = "树德",["tree"] = "树德",
}
for k,v in pairs(X_specs) do Mytrans_Prefix[k] = v end

local P_combat = {
  ["%f[%w][Kk]ick%f[%W]"]        = "脚踢/打断",
  ["%f[%w][Ii]nterrupt%f[%W]"]   = "打断",
  ["%f[%w][Tt]aunt%f[%W]"]       = "嘲讽",
  ["%f[%w][Aa]ggro%f[%W]"]       = "仇恨",
  ["%f[%w][Oo][Oo][Mm]%f[%W]"]   = "没蓝了",
  ["%f[%w][Cc][Dd]%f[%W]"]       = "冷却",
  ["%f[%w][Pp]op%s+[Cc][Dd]%f[%W]"] = "开大招",
  ["%f[%w][Bb]urst%f[%W]"]       = "爆发",
  ["%f[%w][Rr]ez%f[%W]"]         = "复活",
  ["%f[%w][Rr]es%f[%W]"]         = "复活",
  ["%f[%w][Cc][Cc]%f[%W]"]       = "控制",
  ["%f[%w][Aa][Oo][Ee]%f[%W]"]   = "群体伤害",
  ["%f[%w][Ss]tack%f[%W]"]       = "一组",
  ["%f[%w][Ss]pread%f[%W]"]      = "分散",
  ["%f[%w][Pp]ull%f[%W]"]        = "开怪",
  ["%f[%w][Ww]ipe%f[%W]"]        = "团灭",
  ["%f[%w][Rr]eady%s*[Cc]heck%f[%W]"] = "准备检查",
}
for k,v in pairs(P_combat) do Mytrans_Pattern[k] = v end

local X_roles = {
  ["tank"] = "坦克", ["healer"] = "治疗", ["heal"] = "治疗",
  ["dps"] = "输出", ["mdps"] = "近战输出", ["rdps"] = "远程输出",
  ["offtank"] = "副坦",
}
for k,v in pairs(X_roles) do Mytrans_Prefix[k] = v end

local E_skill = {
  ["buff"] = "增益", ["debuff"] = "减益",
  ["dot"] = "持续伤害", ["hot"] = "持续治疗",
  ["cd"] = "冷却", ["proc"] = "触发",
  ["brez"] = "战复",
  ["HS"] = "炉石",
}
for k,v in pairs(E_skill) do Mytrans_Exact[k] = v end

local E_raids = {
  ["icc"] = "冰冠堡垒",
  ["rs"]  = "红玉圣殿",
    ["RS"]  = "红玉圣殿",
  ["toc"] = "十字军试炼", ["togc"] = "十字军英雄",
  ["toc10"] = "10人十字军试炼", ["togc10"] = "10人十字军英雄",
  ["toc25"] = "25人十字军试炼", ["togc25"] = "25人十字军英雄",
  ["naxx"]= "纳克萨玛斯",
  ["uld"] = "奥杜尔",
  ["os"]  = "黑曜石圣殿",
  ["eoe"] = "永恒之眼",
  ["voa"] = "阿尔卡冯的宝库",
  ["ony"] = "奥MM",
}
for k,v in pairs(E_raids) do Mytrans_Exact[k] = v end

local P_osD = {

  ["%f[%w][Oo][Ss]%s*([0123])%s*[dD]%f[%W]"] = "黑曜石 %1龙",

  ["%f[%w][Oo]bsidian%s*[Ss]anctum%s*([0123])%s*[dD]%f[%W]"] = "黑曜石圣殿 %1龙",

  ["%f[%w][Ss]arth%w*%s*([0123])%s*[dD]%f[%W]"] = "黑曜石 %1龙",

  ["%f[%w]([0123])%s*[dD]%s*[Oo][Ss]%f[%W]"] = "黑曜石 %1龙",
}
for k, v in pairs(P_osD) do Mytrans_Pattern[k] = v end

local E_5m = {
  ["hor"] = "倒影大厅",   ["fos"] = "灵魂洪炉", ["pos"] = "萨隆矿坑",
  ["vh"]  = "紫罗兰监狱", ["uk"]  = "乌特加德城堡", ["up"] = "乌特加德之巅",
  ["dtk"] = "达克萨隆要塞", ["an"]  = "艾卓-尼鲁布", ["ok"] = "安卡赫特：古代王国",
  ["hol"] = "闪电大厅", ["hos"] = "石之大厅",
  ["oculus"] = "魔环", ["nexus"] = "魔枢",
  ["cos"] = "净化斯坦索姆", ["gundrak"] = "古达克",
}
for k,v in pairs(E_5m) do Mytrans_Exact[k] = v end

local X_raidflow = {
  ["lfm"] = "招募队友",
  ["lfg"] = "找队伍",
  ["inv"] = "邀请",
  ["summon"] = "召唤",
  ["rc"] = "准备检查",
  ["roll"] = "掷点",
  ["need"] = "需求",
  ["greed"] = "贪婪",
  ["pass"] = "放弃",
  ["STS"] = "物片",
  ["cts"] = "法片",
	["gts"] = "奶片",
	["pts"] = "坦片",
	["inside"] = "内场",
	["outside"] = "外场",
	["cloak"] = "披风",
	["bracers"] = "护腕",
}
for k,v in pairs(X_raidflow) do Mytrans_Prefix[k] = v end

local P_social = {
  ["%f[%w][Gg]ood%s*[Ll]uck%f[%W]"] = "祝好运",
  ["%f[%w][Gg]ood%s*[Gg]ame%f[%W]"] = "好游戏",
  ["%f[%w][Gg][Ll][Hh][Ff]%f[%W]"] = "好运玩得开心",
}
for k,v in pairs(P_social) do Mytrans_Pattern[k] = v end

local E_social = {
  ["hi"] = "嗨", ["hello"] = "你好", ["hey"] = "嘿",
  ["bye"] = "再见", ["bb"] = "拜拜", ["cya"] = "回见",
  ["thanks"] = "谢谢", ["thank you"] = "谢谢", ["ty"] = "谢谢", ["thx"] = "谢谢",
  ["sorry"] = "抱歉", ["sry"] = "抱歉", ["np"] = "不客气",
  ["gg"] = "好游戏", ["wp"] = "打得好", ["gl"] = "好运", ["hf"] = "玩得开心",
  ["lol"] = "笑死", ["lmao"] = "笑翻", ["rofl"] = "笑趴",
  ["wtf"] = "什么鬼", ["omg"] = "天哪",
  ["afk"] = "暂离", ["brb"] = "马上回来", ["g2g"] = "该走了",
  ["idk"] = "我不知道", ["imo"] = "我认为",["any"] = "任意",["some"] = "一些",
  ["lf"] = "寻找",
}
for k,v in pairs(E_social) do Mytrans_Exact[k] = v end

local E_quest = {
  ["quest"] = "任务", ["daily"] = "日常", ["rep"] = "声望",["chain"] = "任务链",
  ["xp"] = "经验", ["turn in"] = "交任务", ["hand in"] = "交任务",
}
for k,v in pairs(E_quest) do Mytrans_Exact[k] = v end

local P_map = {
  ["%f[%w][Nn]orthrend%f[%W]"] = "诺森德",
  ["%f[%w][Oo]utland%f[%W]"]  = "外域",
  ["%f[%w][Dd]alaran%f[%W]"]  = "达拉然",
  ["%f[%w][Ss]tormwind%f[%W]"]= "暴风城",
  ["%f[%w][Oo]rgrimmar%f[%W]"]= "奥格瑞玛",
  ["%f[%w][Ii]ronforge%f[%W]"]= "铁炉堡",
  ["%f[%w][Uu]ndercity%f[%W]"]= "幽暗城",
}
for k,v in pairs(P_map) do Mytrans_Pattern[k] = v end

local X_trade = {
  ["wts"] = "出售", ["wtb"] = "收购", ["wtt"] = "交换",
  ["ah"]  = "拍卖行", ["boost"] = "带刷", ["offer"] = "出价",
  ["gs"]  = "装等", ["carry"] = "代刷",
  ["g"]   = "金",
  ["stack"] = "一组", ["trade"] = "交易",
}
for k,v in pairs(X_trade) do Mytrans_Prefix[k] = v end

local X_gear = {
  ["plate"] = "板甲", ["mail"] = "锁甲", ["leather"] = "皮甲", ["cloth"] = "布甲",
  ["trinket"] = "饰品", ["ring"] = "戒指", ["cloak"] = "披风", ["boe"] = "装绑", ["bop"] = "拾绑",
     ["bis"] = "毕业", ["prebis"] = "前毕业",
}
for k,v in pairs(X_gear) do Mytrans_Prefix[k] = v end

local X_stats = {
  ["str"] = "力量", ["agi"] = "敏捷", ["int"] = "智力", ["sta"] = "耐力", ["spi"] = "精神",
  ["sp"]  = "法伤", ["ap"] = "攻强", ["arp"] = "护甲穿透",
  ["crit"] = "暴击", ["hit"] = "命中", ["exp"] = "经验", ["haste"] = "急速",
  ["mp5"] = "每5秒回蓝",
  ["def"] = "防御", ["armor"] = "护甲",
}
for k,v in pairs(X_stats) do Mytrans_Prefix[k] = v end

local E_quality = {
  ["legendary"] = "传奇", ["epic"] = "史诗", ["rare"] = "稀有",
  ["uncommon"] = "优秀", ["common"] = "普通", ["poor"] = "粗糙",
  ["blue"] = "蓝装", ["purple"] = "紫装", ["green"] = "绿装", ["gray"] = "灰装", ["white"] = "白装",
}
for k,v in pairs(E_quality) do Mytrans_Exact[k] = v end

local E_ui = {
  ["invite"] = "邀请", ["kick"] = "踢出", ["promote"] = "提升",
  ["lead"] = "队长", ["leader"] = "队长",
  ["ready check"] = "准备检查", ["summon"] = "召唤",
}
for k,v in pairs(E_ui) do Mytrans_Exact[k] = v end

local F_filter = {
  ["anal"] = "***",
  ["fuck"] = "***", ["fucking"] = "***",
  ["shit"] = "***",
  ["nude"] = "***", ["sex"] = "***",
  ["cheap%s+gold"] = "[广告屏蔽]",
  ["www%."] = "[广告屏蔽]", ["%.com"] = "[广告屏蔽]",
}
for pat,repl in pairs(F_filter) do Mytrans_Filter[pat] = repl end

local P_skills = {

  ["%f[%w][Ii]nterrupt%f[%W]"] = "打断",
  ["%f[%w][Dd]ispel%f[%W]"] = "驱散",
  ["%f[%w][Cc]leanse%f[%W]"] = "净化",
  ["%f[%w][Bb]loodlust%f[%W]"] = "嗜血",
  ["%f[%w][Hh]eroism%f[%W]"] = "英勇",
  ["%f[%w][Bb]ubble%f[%W]"] = "无敌",
  ["%f[%w][Ss]hield%s*wall%f[%W]"] = "盾墙",
  ["%f[%w][Ii]ce%s*block%f[%W]"] = "冰箱",
  ["%f[%w][Dd]ivine%s*shield%f[%W]"] = "圣盾术",
  ["%f[%w][Pp]ain%s*sup%f[%W]"] = "痛苦压制",
  ["%f[%w][Dd]ispersion%f[%W]"] = "暗影散射",
  ["%f[%w][Bbp]%s*heal%f[%W]"] = "治疗波",
  ["%f[%w][Rr]eincarnate%f[%W]"] = "复生",
  ["%f[%w][Ss]oul%s*stone%f[%W]"] = "灵魂石复活",
  ["%f[%w][Rr]elease%f[%W]"] = "释放灵魂",
  ["%f[%w][Ss]top%s*dps%f[%W]"] = "停止输出",
  ["%f[%w][Aa]ll%s*in%f[%W]"] = "全力输出",
}
for k,v in pairs(P_skills) do Mytrans_Pattern[k] = v end

local X_skillshort = {
  ["bl"] = "嗜血/英勇",
  ["lust"] = "嗜血/英勇",
  ["hero"] = "英勇",
  ["ss"] = "灵魂石",
  ["bop"] = "保护祝福",
  ["sac"] = "牺牲祝福",
  ["ds"] = "圣盾",
  ["ib"] = "冰箱",
  ["sw"] = "暴风城",
  ["painsup"] = "痛苦压制",
  ["md"] = "误导",
  ["tr"] = "饰品",
  ["cd"] = "冷却",
}
for k,v in pairs(X_skillshort) do Mytrans_Prefix[k] = v end

local P_mech = {
  ["%f[%w][Ss]pread%f[%W]"] = "分散站位",
  ["%f[%w][Ss]tack%f[%W]"] = "组",
  ["%f[%w][Ss]wap%f[%W]"] = "换T",
  ["%f[%w][Kk]ite%f[%W]"] = "风筝怪",
  ["%f[%w][Ss]oak%f[%W]"] = "分摊伤害",
  ["%f[%w][Ll]ine%f[%W]"] = "站位成线",
  ["%f[%w][Cc]leave%f[%W]"] = "顺劈",
  ["%f[%w][Aa]dd%f[%W]"] = "小怪",
  ["%f[%w][Mm]eteor%f[%W]"] = "流星/分摊技能",
  ["%f[%w][Oo]rb%f[%W]"] = "宝珠",
  ["%f[%w][Pp]hase%f[%W]"] = "阶段",
  ["%f[%w][Tt]ransition%f[%W]"] = "转阶段",
  ["%f[%w][Ss]pot%s*heal%f[%W]"] = "单点治疗",
  ["%f[%w][Aa]oe%s*heal%f[%W]"] = "群体治疗",
}
for k,v in pairs(P_mech) do Mytrans_Pattern[k] = v end

Mytrans_Pattern["%f[%w]1h%f[%W]"] = "单手"
Mytrans_Pattern["%f[%w]2h%f[%W]"] = "双手"
Mytrans_Pattern["%f[%w]mh%f[%W]"] = "主手"
Mytrans_Pattern["%f[%w]oh%f[%W]"] = "副手"

Mytrans_Pattern["%f[%w]([1-9])%s*[Hh][Ee][Aa][Ll]%w*%f[%W]"] = "%1治疗"
Mytrans_Pattern["%f[%w]([1-9])%s*[Hh][Ee][Aa][Ll][Ee][Rr]%w*%f[%W]"] = "%1治疗"
Mytrans_Pattern["%f[%w]([1-9])%s*[Tt][Aa][Nn][Kk]%w*%f[%W]"] = "%1坦克"
Mytrans_Pattern["%f[%w]([1-9])%s*[Dd][Pp][Ss]%f[%W]"] = "%1输出"

Mytrans_Pattern["%f[%w][Mm][Dd][Pp][Ss]%f[%W]"] = "近战输出"
Mytrans_Pattern["%f[%w][Rr][Dd][Pp][Ss]%f[%W]"] = "远程输出"

local X_mechshort = {
  ["aoe"] = "群体",
  ["adds"] = "小怪",
  ["ph"] = "阶段",
  ["kite"] = "风筝",
  ["tank swap"] = "换坦",
  ["spread"] = "分散",
  ["stack"] = "集合/一组",
  ["cleave"] = "顺劈",
  ["soak"] = "分摊",
  ["meteor"] = "流星",
}
for k,v in pairs(X_mechshort) do Mytrans_Prefix[k] = v end

local P_icc = {

  ["%f[%w][Bb]one%s*[Ss]pike%f[%W]"] = "骨针",
  ["%f[%w][Cc]old%s*[Ff]lame%f[%W]"] = "冷焰",

  ["%f[%w][Mm]ana%s*[Ss]hield%f[%W]"] = "法力护盾",
  ["%f[%w][Aa]dherent%f[%W]"] = "教徒小怪",

  ["%f[%w][Cc]annon%f[%W]"] = "炮台",
  ["%f[%w][Rr]ocket%f[%W]"] = "火箭",

  ["%f[%w][Mm]ark%f[%W]"] = "死亡印记",
  ["%f[%w][Bb]east%f[%W]"] = "血兽",

  ["%f[%w][Ss]pore%f[%W]"] = "孢子",
  ["%f[%w][Gg]astric%f[%W]"] = "胃酸层数",
  ["%f[%w][Oo]oze%f[%W]"] = "软泥",
  ["%f[%w][Ss]lime%s*[Ss]pray%f[%W]"] = "喷黏液",

  ["%f[%w][Vv]olatile%s*[Oo]oze%f[%W]"] = "不稳定软泥",
  ["%f[%w][Mm]alleable%s*[Gg]oo%f[%W]"] = "可塑软泥",
  ["%f[%w][Uu]nbound%s*[Pp]lague%f[%W]"] = "无主瘟疫",

  ["%f[%w][Kk]inetic%s*[Bb]omb%f[%W]"] = "动能炸弹",
  ["%f[%w][Ee]mpowerment%f[%W]"] = "赋能",
  ["%f[%w][Pp]act%f[%W]"] = "鲜血誓约（连线）",
  ["%f[%w][Bb]ite%f[%W]"] = "咬人/传染",

  ["%f[%w][Pp]ortal%f[%W]"] = "传送门",
  ["%f[%w][Hh]oT%f[%W]"] = "持续治疗（HoT）",

  ["%f[%w][Uu]nchained%s*[Mm]agic%f[%W]"] = "无束魔法",
  ["%f[%w][Bb]listering%s*[Cc]old%f[%W]"] = "寒冰爆裂",
  ["%f[%w][Ii]ce%s*[Tt]omb%f[%W]"] = "寒冰之墓",

  ["%f[%w][Ii]nfest%f[%W]"] = "侵扰",
  ["%f[%w][Dd]efile%f[%W]"] = "亵渎（黑水）",
  ["%f[%w][Vv]alk%w*%f[%W]"] = "瓦格里",
  ["%f[%w][Ss]oul%s*[Rr]eaper%f[%W]"] = "灵魂收割",
  ["%f[%w][Nn]ecrotic%s*[Pp]lague%f[%W]"] = "死疽瘟疫",
  ["%f[%w][Ff]rostmourne%f[%W]"] = "霜之哀伤内场",
}
for k,v in pairs(P_icc) do Mytrans_Pattern[k] = v end

local X_icc = {
  ["spike"] = "骨针", ["flame"] = "冷焰",
  ["mark"] = "死亡印记", ["beast"] = "血兽",
  ["spore"] = "孢子", ["ooze"] = "软泥", ["goo"] = "软泥",
  ["kinetic"] = "动能炸弹", ["empower"] = "赋能", ["pact"] = "连线",
  ["tomb"] = "冰墓", ["unc"] = "无束魔法", ["bcold"] = "寒冰爆裂",
  ["defile"] = "亵渎", ["valk"] = "瓦格里", ["reaper"] = "灵魂收割",
}
for k,v in pairs(X_icc) do Mytrans_Prefix[k] = v end

local P_toc = {

  ["%f[%w][Ii]mpale%f[%W]"] = "穿刺",
  ["%f[%w][Ss]nobold%f[%W]"] = "狗头人",
  ["%f[%w][Ff]ire%s*[Bb]omb%f[%W]"] = "火焰炸弹",
  ["%f[%w][Pp]aralytic%f[%W]"] = "麻痹毒",
  ["%f[%w][Tt]oxic%f[%W]"] = "剧毒",
  ["%f[%w][Cc]rash%f[%W]"] = "冲撞",

  ["%f[%w][Ll]egion%s*[Ff]lame%f[%W]"] = "军团烈焰",
  ["%f[%w][Ii]ncinerate%s*[Ff]lesh%f[%W]"] = "焚肉",
  ["%f[%w][Nn]ether%s*[Pp]ortal%f[%W]"] = "虚空传送门",
  ["%f[%w][Ii]nfernal%s*[Vv]olcano%f[%W]"] = "地狱火火山",

  ["%f[%w][Ff]ocus%s*[Ff]ire%f[%W]"] = "集火",

  ["%f[%w][Ll]ight%s*/%s*[Dd]ark%s*[Ee]ssence%f[%W]"] = "光暗能量",
  ["%f[%w][Vv]ortex%f[%W]"] = "旋风",
  ["%f[%w][Tt]ouch%f[%W]"] = "触碰/引爆",

  ["%f[%w][Pp]ermafrost%f[%W]"] = "永久冻土",
  ["%f[%w][Bb]urrow%f[%W]"] = "钻地",
  ["%f[%w][Ll]eeching%s*[Ss]warm%f[%W]"] = "吸血虫群",
  ["%f[%w][Pp]ursue%f[%W]"] = "追击",
}
for k,v in pairs(P_toc) do Mytrans_Pattern[k] = v end

local X_toc = {
  ["impale"] = "穿刺", ["snobold"] = "狗头人", ["crash"] = "冲撞",
  ["flame"] = "烈焰", ["incin"] = "焚肉",
  ["portal"] = "传送门", ["infernal"] = "地狱火", ["volcano"] = "火山",
  ["vortex"] = "旋风", ["essence"] = "能量", ["touch"] = "触碰",
  ["perma"] = "永久冻土", ["burrow"] = "钻地", ["swarm"] = "虫群", ["pursue"] = "追击",
}
for k,v in pairs(X_toc) do Mytrans_Prefix[k] = v end

local P_ulduar = {

  ["%f[%w][Vv]ehicle%f[%W]"] = "载具",
  ["%f[%w][Tt]ower%f[%W]"] = "防御塔",

  ["%f[%w][Hh]eart%f[%W]"] = "心脏阶段",
  ["%f[%w][Tt]antrum%f[%W]"] = "发脾气（群体伤害）",
  ["%f[%w][Ll]ight%s*[Bb]omb%f[%W]"] = "光明炸弹",
  ["%f[%w][Gg]ravity%s*[Bb]omb%f[%W]"] = "重力炸弹",

  ["%f[%w][Gg]rip%f[%W]"] = "石手抓握",

  ["%f[%w][Ff]ear%f[%W]"] = "恐惧",
  ["%f[%w][Ss]entry%f[%W]"] = "哨卫",

  ["%f[%w][Ff]lash%s*[Ff]reeze%f[%W]"] = "瞬冻",
  ["%f[%w][Bb]onfire%f[%W]"] = "营火取暖",

  ["%f[%w][Gg]auntlet%f[%W]"] = "长廊",
  ["%f[%w][Cc]hain%s*[Ll]ightning%f[%W]"] = "连锁闪电",

  ["%f[%w][Aa]dd%f[%W]"] = "小怪波次",
  ["%f[%w][Ll]asher%f[%W]"] = "鞭笞者",
  ["%f[%w][Dd]etonating%f[%W]"] = "自爆",

  ["%f[%w][Pp]hase%s*%d%f[%W]"] = "阶段",
  ["%f[%w][Ss]hock%s*[Bb]last%f[%W]"] = "冲击爆裂",
  ["%f[%w][Nn]apalm%s*[Ss]hell%f[%W]"] = "燃烧弹",
  ["%f[%w][Ll]aser%s*[Bb]arrage%f[%W]"] = "激光横扫",

  ["%f[%w][Nn]o%s*[Mm]ana%s*[Rr]egen%f[%W]"] = "无回蓝",
  ["%f[%w][Ss]aronite%s*[Vv]apors%f[%W]"] = "萨隆邪铁蒸汽",

  ["%f[%w][Ss]anity%f[%W]"] = "理智值",
  ["%f[%w][Bb]rain%s*[Rr]oom%f[%W]"] = "大脑房",

  ["%f[%w][Bb]ig%s*[Bb]ang%f[%W]"] = "大爆炸",
  ["%f[%w][Bb]lack%s*[Hh]ole%f[%W]"] = "黑洞",
}
for k,v in pairs(P_ulduar) do Mytrans_Pattern[k] = v end

local X_ulduar = {
  ["xt"] = "XT心脏", ["tantrum"] = "发脾气",
  ["light"] = "光炸弹", ["gravity"] = "重力炸弹",
  ["grip"] = "抓握", ["sentry"] = "哨卫",
  ["freeze"] = "冰冻", ["bonfire"] = "营火",
  ["gauntlet"] = "长廊", ["chain"] = "连锁",
  ["lasher"] = "鞭笞者", ["detonate"] = "自爆",
  ["phase"] = "阶段", ["shock"] = "冲击爆裂", ["napalm"] = "燃烧弹", ["laser"] = "激光",
  ["vapors"] = "蒸汽", ["sanity"] = "理智", ["brain"] = "大脑房",
  ["bigbang"] = "大爆炸", ["black"] = "黑洞",
}
for k,v in pairs(X_ulduar) do Mytrans_Prefix[k] = v end

local P_rs = {
  ["%f[%w][Tt]wilight%s*[Rr]ealm%f[%W]"] = "暮光位面",
  ["%f[%w][Cc]utter%s*[Bb]eam%f[%W]"] = "光割激光",
  ["%f[%w][Mm]eteor%s*[Ss]trike%f[%W]"] = "流星打击",
  ["%f[%w][Cc]orporeality%f[%W]"] = "实体化（伤害平衡）",
  ["%f[%w][Pp]ortal%f[%W]"] = "传送门",
}
for k,v in pairs(P_rs) do Mytrans_Pattern[k] = v end

local X_rs = {
  ["twilight"] = "暮光", ["beam"] = "激光",
  ["meteor"] = "流星", ["corp"] = "实体化",
  ["portal"] = "门",
}
for k,v in pairs(X_rs) do Mytrans_Prefix[k] = v end

local P_callouts = {
  ["%f[%w][Bb]loodlust%f[%W]"] = "嗜血",
  ["%f[%w][Hh]eroism%f[%W]"]   = "英勇",
  ["%f[%w][Pp]repot%f[%W]"]    = "战前嗑药",
  ["%f[%w][Pp]op%s*[Cc][Dd]%f[%W]"] = "开大招",
  ["%f[%w][Ss]top%s*[Dd][Pp][Ss]%f[%W]"] = "停止输出",
  ["%f[%w][Hh]ealth%s*[Ss]tone%f[%W]"] = "治疗石",
  ["%f[%w][Ss]oul%s*[Ss]tone%f[%W]"]   = "灵魂石",
  ["%f[%w][Mm]isdirect%f[%W]"]         = "误导",
  ["%f[%w][Tt]rick[sS]?%f[%W]"]        = "偷天换日",
  ["%f[%w][Ii]nnervate%f[%W]"]         = "激活",
  ["%f[%w][Rr]e[bB]irth%f[%W]"]        = "战复（复生）",
  ["%f[%w][Hh]ealth%s*[Pp]otion%f[%W]"] = "治疗药水",
  ["%f[%w][Mm]ana%s*[Pp]otion%f[%W]"]   = "法力药水",
}
for k,v in pairs(P_callouts) do Mytrans_Pattern[k] = v end

local X_callouts = {
  ["bl"]   = "嗜血/英勇",
  ["lust"] = "嗜血/英勇",
  ["md"]   = "误导",
  ["tot"]  = "偷天换日",
  ["tricks"]= "偷天换日",
  ["ss"]   = "灵魂石",
  ["hs"]   = "治疗石",
  ["prepot"]= "战前嗑药",
  ["pot"]  = "药水",
  ["rc"]   = "准备检查",
  ["rez"]  = "复活", ["brez"] = "战复",
  ["wipe"] = "团灭",
  ["oom"]  = "没蓝",
}
for k,v in pairs(X_callouts) do Mytrans_Prefix[k] = v end

local P_warrior = {
  ["%f[%w][Ss]hield%s*[Ww]all%f[%W]"] = "盾墙",
  ["%f[%w][Ll]ast%s*[Ss]tand%f[%W]"]  = "破釜沉舟",
  ["%f[%w][Cc]harge%f[%W]"]           = "冲锋",
  ["%f[%w][Pp]ummel%f[%W]"]           = "拳击（打断）",
  ["%f[%w][Ii]ntimidating%s*[Ss]hout%f[%W]"] = "破胆怒吼",
}
for k,v in pairs(P_warrior) do Mytrans_Pattern[k] = v end
Mytrans_Prefix["ls"] = "破釜沉舟"
Mytrans_Prefix["pum"]= "拳击"

local P_paladin = {
  ["%f[%w][Dd]ivine%s*[Ss]hield%f[%W]"] = "圣盾术",
  ["%f[%w][Hh]and%s*[Oo]f%s*[Pp]rotection%f[%W]"] = "保护祝福",
  ["%f[%w][Hh]and%s*[Oo]f%s*[Ss]acrifice%f[%W]"]  = "牺牲祝福",
  ["%f[%w][Hh]ammer%s*[Oo]f%s*[Jj]ustice%f[%W]"]  = "制裁之锤（眩晕）",
  ["%f[%w][Aa]venger'?s?%s*[Ss]hield%f[%W]"]      = "复仇者之盾（沉默）",
  ["%f[%w][Cc]leanse%f[%W]"]                      = "清洁术",
  ["%f[%w][Bb]lessing%s*[Oo]f%s*[Ss]acrifice%f[%W]"]= "牺牲祝福",
}
for k,v in pairs(P_paladin) do Mytrans_Pattern[k] = v end
Mytrans_Prefix["ds"]  = "圣盾"
Mytrans_Prefix["bop"] = "保护"
Mytrans_Prefix["sac"] = "牺牲"
Mytrans_Prefix["hof"] = "自由祝福"
Mytrans_Prefix["hoj"] = "制裁之锤"
Mytrans_Prefix["as"]  = "复仇者之盾"

local P_hunter = {
  ["%f[%w][Mm]isdirection%f[%W]"] = "误导",
  ["%f[%w][Ii]nterrupt%f[%W]"]    = "打断",
  ["%f[%w][Ff]reezing%s*[Tt]rap%f[%W]"] = "冰冻陷阱（控场）",
  ["%f[%w][Ss]ilencing%s*[Ss]hot%f[%W]"] = "沉默射击",
  ["%f[%w][Dd]eterrence%f[%W]"] = "威慑（保命）",
}
for k,v in pairs(P_hunter) do Mytrans_Pattern[k] = v end
Mytrans_Prefix["md"] = "误导"
Mytrans_Prefix["ss"] = "沉默射击"
Mytrans_Prefix["det"]= "威慑"

local P_rogue = {
  ["%f[%w][Kk]ick%f[%W]"] = "脚踢（打断）",
  ["%f[%w][Cc]heap%s*[Ss]hot%f[%W]"] = "偷袭",
  ["%f[%w][Kk]idney%s*[Ss]hot%f[%W]"] = "肾击",
  ["%f[%w][Vv]anish%f[%W]"] = "消失",
  ["%f[%w][Cc]loak%s*[Oo]f%s*[Ss]hadows%f[%W]"] = "斗篷（解负面）",
}
for k,v in pairs(P_rogue) do Mytrans_Pattern[k] = v end
Mytrans_Prefix["kick"] = "脚踢"
Mytrans_Prefix["cos"]  = "斗篷"
Mytrans_Prefix["ks"]   = "肾击"

local P_priest = {
  ["%f[%w][Pp]ain%s*[Ss]uppression%f[%W]"] = "痛苦压制",
  ["%f[%w][Pp]sychic%s*[Ss]cream%f[%W]"]   = "心灵尖啸（恐惧）",
  ["%f[%w][Dd]ispersion%f[%W]"]            = "暗影散射（保命）",
  ["%f[%w][Pp]ower%s*[Ii]nfusion%f[%W]"]   = "能量灌注",
  ["%f[%w][Mm]ass%s*[Dd]ispel%f[%W]"]      = "群体驱散",
}
for k,v in pairs(P_priest) do Mytrans_Pattern[k] = v end

Mytrans_Prefix["pi"]   = "能量灌注"
Mytrans_Prefix["md"]   = "心控/驱散（视语境）"

local P_dk = {
  ["%f[%w][Mm]ind%s*[Ff]reeze%f[%W]"] = "心智冰冻（打断）",
  ["%f[%w][Aa]nti%-?magic%s*[Ss]hell%f[%W]"] = "反魔法护罩",
  ["%f[%w][Ii]cebound%s*[Ff]ortitude%f[%W]"] = "冰固（保命）",
  ["%f[%w][Aa]rmy%s*[Oo]f%s*[Tt]he%s*[Dd]ead%f[%W]"] = "亡者大军",
  ["%f[%w][Dd]eath%s*[Gg]rip%f[%W]"] = "死亡之握",
}
for k,v in pairs(P_dk) do Mytrans_Pattern[k] = v end
Mytrans_Prefix["ams"] = "反魔法护罩"
Mytrans_Prefix["ibf"] = "冰固"
Mytrans_Prefix["grip"]= "死亡之握"
Mytrans_Prefix["aotd"]= "亡者大军"

local P_shaman = {
  ["%f[%w][Ww]ind%s*[Ss]hear%f[%W]"] = "风剪（打断）",
  ["%f[%w][Ss]hamanistic%s*[Rr]age%f[%W]"] = "萨满之怒（保命回蓝）",
  ["%f[%w][Tt]remor%s*[Tt]otem%f[%W]"] = "战栗图腾",
  ["%f[%w][Gg]rounding%s*[Tt]otem%f[%W]"] = "根基图腾",
  ["%f[%w][Hh]eroism%f[%W]"] = "英勇",
}
for k,v in pairs(P_shaman) do Mytrans_Pattern[k] = v end
Mytrans_Prefix["ws"]  = "风剪"
Mytrans_Prefix["sr"]  = "萨满之怒"
Mytrans_Prefix["tt"]  = "战栗图腾"
Mytrans_Prefix["gt"]  = "根基图腾"

local P_mage = {
  ["%f[%w][Cc]ounter%s*[Ss]pell%f[%W]"] = "法术反制（打断）",
  ["%f[%w][Ii]ce%s*[Bb]lock%f[%W]"]     = "冰箱（保命）",
  ["%f[%w][Ii]nvisibility%f[%W]"]       = "隐形术",
  ["%f[%w][Aa]rcane%s*[Pp]ower%f[%W]"]  = "奥强",
  ["%f[%w][Cc]ombustion%f[%W]"]         = "燃烧",
}
for k,v in pairs(P_mage) do Mytrans_Pattern[k] = v end
Mytrans_Prefix["cs"]  = "法术反制"
Mytrans_Prefix["ib"]  = "冰箱"
Mytrans_Prefix["ap"]  = "奥强"

local P_warlock = {
  ["%f[%w][Ss]hadowfury%f[%W]"]     = "暗怒（群控）",
  ["%f[%w][Dd]emonic%s*[Cc]ircle%f[%W]"] = "恶魔法阵",
  ["%f[%w][Ss]oul%s*[Ss]tone%f[%W]"] = "灵魂石",
  ["%f[%w][Mm]etamorphosis%f[%W]"] = "恶魔变形",
  ["%f[%w][Ff]ear%f[%W]"]          = "恐惧",
}
for k,v in pairs(P_warlock) do Mytrans_Pattern[k] = v end
Mytrans_Prefix["sf"]  = "暗怒"
Mytrans_Prefix["tp"]  = "法阵传送"

local P_druid = {
  ["%f[%w][Ii]nnervate%f[%W]"] = "激活",
  ["%f[%w][Bb]arkskin%f[%W]"]  = "树皮术（保命）",
  ["%f[%w][Tt]ranquility%f[%W]"] = "宁静（群疗）",
  ["%f[%w][Cc]yclone%f[%W]"]   = "飓风术（控场）",
  ["%f[%w][Rr]ebirth%f[%W]"]   = "复生（战复）",
}
for k,v in pairs(P_druid) do Mytrans_Pattern[k] = v end
Mytrans_Prefix["inn"] = "激活"
Mytrans_Prefix["bark"]= "树皮"
Mytrans_Prefix["tranq"]= "宁静"
Mytrans_Prefix["rb"]  = "复生"

local P_prof = {
  ["%f[%w][Aa]lchemy%f[%W]"]        = "炼金",
  ["%f[%w][Bb]lacksmithing%f[%W]"]  = "锻造",
  ["%f[%w][Ee]nchanting%f[%W]"]     = "附魔",
  ["%f[%w][Ee]ngineering%f[%W]"]    = "工程",
  ["%f[%w][Hh]erbalism%f[%W]"]      = "采药",
  ["%f[%w][Ii]nscription%f[%W]"]    = "铭文",
  ["%f[%w][Jj]ewelcrafting%f[%W]"]  = "珠宝",
  ["%f[%w][Ll]eatherworking%f[%W]"] = "制皮",
  ["%f[%w][Mm]ining%f[%W]"]         = "采矿",
  ["%f[%w][Ss]kinning%f[%W]"]       = "剥皮",
  ["%f[%w][Tt]ailoring%f[%W]"]      = "裁缝",
  ["%f[%w][Cc]ooking%f[%W]"]        = "烹饪",
  ["%f[%w][Ff]irst%s*[Aa]id%f[%W]"] = "急救",
  ["%f[%w][Ff]ishing%f[%W]"]        = "钓鱼",
}
for k,v in pairs(P_prof) do Mytrans_Pattern[k] = v end

local X_prof = {
  ["alc"] = "炼金", ["alch"] = "炼金",
  ["bs"]  = "锻造",
  ["ench"]= "附魔",
  ["eng"] = "工程", ["engi"] = "工程",
  ["herb"]= "采药",
  ["insc"]= "铭文", ["scribe"] = "铭文",
  ["jc"]  = "珠宝",
  ["lw"]  = "制皮",
  ["min"] = "采矿",
  ["skin"]= "剥皮",
  ["tailor"] = "裁缝", ["tail"] = "裁缝",
  ["cook"] = "烹饪",
  ["fish"] = "钓鱼",
}
for k,v in pairs(X_prof) do Mytrans_Prefix[k] = v end

local E_orebar = {
  ["copper"] = "铜",
  ["tin"]    = "锡",
  ["iron"]   = "铁",
  ["mithril"]= "秘银",
  ["thorium"]= "瑟银",
  ["fel iron"] = "魔铁",
  ["adamantite"] = "精金",
  ["khorium"] = "氪金",
  ["cobalt"] = "钴",
  ["saronite"] = "萨隆邪铁",
  ["titanium"] = "泰坦神铁",
  ["obsidium"] = "黑曜石（若有私服扩展可保留）",
}
for k,v in pairs(E_orebar) do Mytrans_Exact[k] = v end
Mytrans_Prefix["bar"] = "锭"

local E_herb = {

  ["peacebloom"] = "宁神花",
  ["silverleaf"] = "银叶草",
  ["earthroot"]  = "地根草",
  ["mageroyal"]  = "魔皇草",
  ["briarthorn"] = "石南草",
  ["stranglekelp"]= "荆棘藻",
  ["kingsblood"] = "皇血草",
  ["liferoot"]   = "活根草",
  ["fadeleaf"]   = "枯叶草",
  ["goldthorn"]  = "金棘草",
  ["khadgar"]    = "卡德加的胡须",
  ["wintersbite"]= "冬刺草",
  ["firebloom"]  = "火焰花",
  ["sungrass"]   = "太阳草",
  ["blindweed"]  = "盲目草",
  ["ghost mushroom"] = "幽灵菇",
  ["gromsblood"] = "格罗姆之血",
  ["dreamfoil"]  = "梦叶草",
  ["golden sansam"] = "黄金参",
  ["mountain silversage"] = "山鼠草",
  ["plaguebloom"]= "瘟疫花",
  ["icecap"]     = "冰盖草",
  ["black lotus"] = "黑莲花",

  ["felweed"]     = "魔草",
  ["dreaming glory"]= "梦露花",
  ["terocone"]    = "泰罗果",
  ["netherbloom"] = "虚空花",
  ["nightmare vine"]= "噩梦藤",
  ["ragveil"]     = "拉格维花",
  ["ancient lichen"]= "远古苔",
  ["flame cap"]   = "火帽花",
  ["mana thistle"]= "法力蓟",

  ["goldclover"]  = "金苜蓿",
  ["talandra"]    = "塔兰德拉的玫瑰",
  ["tiger lily"]  = "虎百合",
  ["adder's tongue"]= "蛇信草",
  ["lichbloom"]   = "巫妖花",
  ["icethorn"]    = "冰棘草",
  ["frost lotus"] = "冰蓟花",
}
for k,v in pairs(E_herb) do Mytrans_Exact[k] = v end

local E_cloth = {
  ["linen"]      = "亚麻布",
  ["wool"]       = "毛料",
  ["silk"]       = "丝绸",
  ["mageweave"]  = "魔纹布",
  ["runecloth"]  = "符文布",
  ["netherweave"]= "灵纹布",
  ["frostweave"] = "霜纹布",
}
for k,v in pairs(E_cloth) do Mytrans_Exact[k] = v end

local E_leather = {
  ["light leather"] = "轻皮",
  ["medium leather"]= "中皮",
  ["heavy leather"] = "重皮",
  ["thick leather"] = "厚皮",
  ["rugged leather"]= "硬甲皮",
  ["knothide leather"] = "结缝皮",
  ["borean leather"]   = "北风皮革",
  ["icy dragonscale"]  = "冰霜龙鳞",
  ["nerubian chitin"]  = "蛛魔甲壳",
}
for k,v in pairs(E_leather) do Mytrans_Exact[k] = v end

local E_elems = {

  ["crystallized fire"]   = "晶化之火",
  ["crystallized water"]  = "晶化之水",
  ["crystallized air"]    = "晶化之气",
  ["crystallized earth"]  = "晶化之土",
  ["crystallized shadow"] = "晶化之影",
  ["crystallized life"]   = "晶化之生命",
  ["eternal fire"]   = "永恒之火",
  ["eternal water"]  = "永恒之水",
  ["eternal air"]    = "永恒之气",
  ["eternal earth"]  = "永恒之土",
  ["eternal shadow"] = "永恒之影",
  ["eternal life"]   = "永恒之生命",

  ["mote of fire"]   = "火焰微粒",
  ["mote of water"]  = "水之微粒",
  ["mote of air"]    = "空气微粒",
  ["mote of earth"]  = "土之微粒",
  ["mote of shadow"] = "暗影微粒",
  ["mote of life"]   = "生命微粒",
  ["primal fire"]   = "源生之火",
  ["primal water"]  = "源生之水",
  ["primal air"]    = "源生之气",
  ["primal earth"]  = "源生之土",
  ["primal shadow"] = "源生之影",
  ["primal life"]   = "源生之生命",
}
for k,v in pairs(E_elems) do Mytrans_Exact[k] = v end

local E_ench = {
  ["strange dust"]   = "奇异之尘",
  ["soul dust"]      = "灵魂之尘",
  ["vision dust"]    = "幻象之尘",
  ["dream dust"]     = "幻梦之尘",
  ["arcane dust"]    = "奥法之尘",
  ["infinite dust"]  = "无限之尘",
  ["lesser magic essence"]   = "次级魔法精华",
  ["greater magic essence"]  = "强效魔法精华",
  ["lesser astral essence"]  = "次级星界精华",
  ["greater astral essence"] = "强效星界精华",
  ["lesser mystic essence"]  = "次级秘法精华",
  ["greater mystic essence"] = "强效秘法精华",
  ["lesser nether essence"]  = "次级虚空精华",
  ["greater nether essence"] = "强效虚空精华",
  ["lesser planar essence"]  = "次级位面精华",
  ["greater planar essence"] = "强效位面精华",
  ["cosmic essence"]         = "宇宙精华",
  ["dream shard"]            = "梦境裂片",
  ["small dream shard"]      = "小梦境裂片",
  ["large prismatic shard"]  = "大块棱光碎片",
  ["small prismatic shard"]  = "小块棱光碎片",
  ["abyss crystal"]          = "深渊水晶",
}
for k,v in pairs(E_ench) do Mytrans_Exact[k] = v end

local E_gems = {
  ["cardinal ruby"]    = "赤玉石",
  ["king's amber"]     = "王者琥珀",
  ["majestic zircon"]  = "海纹石",
  ["dreadstone"]       = "恐惧石",
  ["ametrine"]         = "黄晶玉",
  ["eye of zul"]       = "祖尔之眼",
  ["dragon's eye"]     = "龙眼石",

  ["red gem"]    = "红宝石系",
  ["yellow gem"] = "黄宝石系",
  ["blue gem"]   = "蓝宝石系",
  ["meta gem"]   = "多彩宝石",
}
for k,v in pairs(E_gems) do Mytrans_Exact[k] = v end

local X_gabbr = {
  ["cr"]  = "赤玉石",
  ["ka"]  = "王者琥珀",
  ["mz"]  = "海纹石",
  ["ds"]  = "恐惧石",
  ["am"]  = "黄晶玉",
  ["eoz"] = "祖尔之眼",
}
for k,v in pairs(X_gabbr) do Mytrans_Prefix[k] = v end

local P_consume = {
  ["%f[%w][Ff]lask%s*[Oo]f%s*[Tt]he%s*[Ff]rost%s*[Ww]yrm%f[%W]"]   = "冰霜巨龙合剂",
  ["%f[%w][Ff]lask%s*[Oo]f%s*[Ss]toneblood%f[%W]"]                 = "石血合剂",
  ["%f[%w][Ff]lask%s*[Oo]f%s*[Ee]ndless%s*[Rr]age%f[%W]"]          = "无尽怒气合剂",
  ["%f[%w][Pp]otion%s*[Oo]f%s*[Ss]peed%f[%W]"]                     = "迅捷药水",
  ["%f[%w][Pp]otion%s*[Oo]f%s*[Ww]ild%s*[Mm]agic%f[%W]"]           = "狂野魔法药水",
  ["%f[%w][Hh]ealth%s*[Ss]tone%f[%W]"]                              = "治疗石",
  ["%f[%w][Rr]unescroll%s*[Oo]f%s*[Ff]ortitude%f[%W]"]             = "坚韧符文卷轴",
  ["%f[%w][Gg]reat%s*[Ff]east%f[%W]"]                               = "大餐",
  ["%f[%w][Ff]ish%s*[Ff]east%f[%W]"]                                = "鱼宴",
}
for k,v in pairs(P_consume) do Mytrans_Pattern[k] = v end

local E_items = {
  ["flask"] = "合剂", ["elixir"] = "药剂",
  ["food"]  = "食物", ["feast"] = "盛宴",
  ["scroll"] = "卷轴",
}
for k,v in pairs(E_items) do Mytrans_Exact[k] = v end

local X_items = {
  ["ff"]  = "鱼宴",
  ["gf"]  = "大餐",
  ["fosf"]= "冰霜巨龙合剂",
  ["sr"]  = "石血合剂",
  ["er"]  = "无尽怒气合剂",
  ["speed"] = "迅捷药水",
  ["wm"]    = "狂野魔法药水",

}

for k,v in pairs(X_items) do Mytrans_Prefix[k] = v end

local P_basic = {

  ["%f[%w][Ii]%f[%W]"]       = "我",
  ["%f[%w][Mm]e%f[%W]"]      = "我",
  ["%f[%w][Mm]y%f[%W]"]      = "我的",
  ["%f[%w][Mm]ine%f[%W]"]    = "我的",
  ["%f[%w][Yy]ou%f[%W]"]     = "你",
  ["%f[%w][Yy]our%f[%W]"]    = "你的",
  ["%f[%w][Hh]e%f[%W]"]      = "他",
  ["%f[%w][Hh]is%f[%W]"]     = "他的",
  ["%f[%w][Hh]im%f[%W]"]     = "他",
  ["%f[%w][Ss]he%f[%W]"]     = "她",
  ["%f[%w][Hh]er%f[%W]"]     = "她的",
  ["%f[%w][Tt]hey%f[%W]"]    = "他们",
  ["%f[%w][Tt]hem%f[%W]"]    = "他们",
  ["%f[%w][Tt]heir%f[%W]"]   = "他们的",
  ["%f[%w][Ww]e%f[%W]"]      = "我们",
  ["%f[%w][Oo]ur%f[%W]"]     = "我们的",

  ["%f[%w][Aa]m%f[%W]"]      = "是",
  ["%f[%w][Ii]s%f[%W]"]      = "是",
  ["%f[%w][Aa]re%f[%W]"]     = "是",
  ["%f[%w][Ww]as%f[%W]"]     = "是",
  ["%f[%w][Ww]ere%f[%W]"]    = "是",
  ["%f[%w][Bb]e%f[%W]"]      = "是",

  ["%f[%w][Hh]ave%f[%W]"]    = "有",
  ["%f[%w][Hh]as%f[%W]"]     = "有",
  ["%f[%w][Hh]ad%f[%W]"]     = "有过",

  ["%f[%w][Dd]o%f[%W]"]      = "做",
  ["%f[%w][Dd]oes%f[%W]"]    = "做",
  ["%f[%w][Dd]id%f[%W]"]     = "做了",
  ["%f[%w][Cc]an%f[%W]"]     = "能",
  ["%f[%w][Cc]ould%f[%W]"]   = "能",
  ["%f[%w][Ww]ill%f[%W]"]    = "会",
  ["%f[%w][Ww]ould%f[%W]"]   = "会",
  ["%f[%w][Ss]hall%f[%W]"]   = "应当",
  ["%f[%w][Ss]hould%f[%W]"]  = "应该",
  ["%f[%w][Mm]ay%f[%W]"]     = "可能",
  ["%f[%w][Mm]ight%f[%W]"]   = "也许",
  ["%f[%w][Mm]ust%f[%W]"]    = "必须",
  ["%f[%w][Nn]ot%f[%W]"]     = "不",
  ["%f[%w][Dd]on't%f[%W]"]   = "不要",
  ["%f[%w][Cc]an't%f[%W]"]   = "不能",
  ["%f[%w][Ww]on't%f[%W]"]   = "不会",
  ["%f[%w][Ss]houldn't%f[%W]"] = "不该",
  ["%f[%w][Hh]aven't%f[%W]"] = "没有",
  ["%f[%w][Hh]asn't%f[%W]"]  = "没有",

  ["%f[%w][Aa]%f[%W]"]       = "一个",
  ["%f[%w][Aa]n%f[%W]"]      = "一个",
  ["%f[%w][Tt]he%f[%W]"]     = "",
  ["%f[%w][Aa]nd%f[%W]"]     = "和",
  ["%f[%w][Oo]r%f[%W]"]      = "或",
  ["%f[%w][Bb]ut%f[%W]"]     = "但是",
  ["%f[%w][Ff]or%f[%W]"]     = "为了",
  ["%f[%w][Oo]f%f[%W]"]      = "的",
  ["%f[%w][Ii]n%f[%W]"]      = "在",
  ["%f[%w][Oo]n%f[%W]"]      = "在",
  ["%f[%w][Aa]t%f[%W]"]      = "在",
  ["%f[%w][Ff]rom%f[%W]"]    = "来自",
  ["%f[%w][Tt]o%f[%W]"]      = "到",
  ["%f[%w][Ww]ith%f[%W]"]    = "和",
  ["%f[%w][Ww]ithout%f[%W]"] = "没有",
  ["%f[%w][Bb]y%f[%W]"]      = "通过",
}
for k,v in pairs(P_basic) do Mytrans_Pattern[k] = v end

local P_faction_full = {
  ["%f[%w][Aa]lliance%f[%W]"] = "联盟",
  ["%f[%w][Hh]orde%f[%W]"]    = "部落",
}
for k,v in pairs(P_faction_full) do Mytrans_Pattern[k] = v end

local P_faction_typos = {

  ["%f[%w][Aa]llaince%f[%W]"] = "联盟",
  ["%f[%w][Aa]llience%f[%W]"] = "联盟",
  ["%f[%w][Aa]lliace%f[%W]"]  = "联盟",

  ["%f[%w][Hh]ord%f[%W]"]      = "部落",
  ["%f[%w][Hh]orda%f[%W]"]     = "部落",
}
for k,v in pairs(P_faction_typos) do Mytrans_Pattern[k] = v end

local X_faction_abbr = {
  ["ally"] = "联盟",
  ["alli"] = "联盟",
  ["hord"] = "部落",
  ["horda"]= "部落",
  ["horde"]= "部落",
}
for k,v in pairs(X_faction_abbr) do Mytrans_Prefix[k] = v end

local P_faction_tags = {
  ["%[[Aa]%]"] = "联盟",
  ["%[[Hh]%]"] = "部落",
  ["%([Aa]%)"] = "联盟",
  ["%([Hh]%)"] = "部落",
  ["<{[Aa]}>"] = "联盟",
  ["<{[Hh]}>"] = "部落",
}
for k,v in pairs(P_faction_tags) do Mytrans_Pattern[k] = v end

local P_faction_side = {
  ["%f[%w][Aa]lliance%s*[Ss]ide%f[%W]"] = "联盟方",
  ["%f[%w][Hh]orde%s*[Ss]ide%f[%W]"]    = "部落方",
}
for k,v in pairs(P_faction_side) do Mytrans_Pattern[k] = v end

Mytrans_Prefix["/w"] = "密"
Mytrans_Prefix["scrol"] = "幻化卷轴"
Mytrans_Prefix["run"] = "下副本"
Mytrans_Prefix["so"] = "所以"

Mytrans_Prefix["thx"] = "谢谢"
Mytrans_Prefix["rdy"] = "准备好了"
Mytrans_Prefix["pref"] = "倾向于"
Mytrans_Prefix["ty"] = "谢谢"
Mytrans_Prefix["for"] = "为了"
Mytrans_Prefix["fish"] = "鱼"
Mytrans_Prefix["bro"] = "兄弟"
Mytrans_Prefix["COD"] = "货到付款"
Mytrans_Prefix["instant"] = "立马出发"
Mytrans_Prefix["insta"] = "立马出发"
Mytrans_Prefix["farm"] = "刷"
Mytrans_Prefix["base"] = "基地"
Mytrans_Prefix["new"] = "新的"
Mytrans_Prefix["nothing"] = "没有东西是"
Mytrans_Prefix["tmog"] = "幻化"
Mytrans_Prefix["mount"] = "坐骑"
Mytrans_Prefix["dungeon"] = "副本"
Mytrans_Prefix["lvl"] = "等级"
Mytrans_Prefix["only"] = "只需要"
Mytrans_Prefix["pls"] = "请"
Mytrans_Prefix["hide"] = "藏起来"
Mytrans_Prefix["join"] = "加入"
Mytrans_Prefix["event"] = "节日"
Mytrans_Prefix["dmg"] = "输出"
Mytrans_Prefix["kill"] = "杀"
Mytrans_Prefix["last"] = "最后"
Mytrans_Prefix["help"] = "帮我"
Mytrans_Prefix["characters"] = "角色"
Mytrans_Prefix["character"] = "角色"
Mytrans_Prefix["money"] = "金币"
Mytrans_Prefix["$"] = "金币"
Mytrans_Prefix["please"] = "拜托"
Mytrans_Prefix["dala"] = "达拉然"
Mytrans_Prefix["full"] = "满了"
Mytrans_Prefix["ur"] = "你"
Mytrans_Prefix["level"] = "等级/升级"
Mytrans_Prefix["ms"] = "主天赋"
Mytrans_Prefix["change"] = "更改"
Mytrans_Prefix["allow"] = "允许"
Mytrans_Prefix["allowed"] = "允许"
Mytrans_Prefix["halion"] = "海里昂"
Mytrans_Prefix["all"] = "所有的"
Mytrans_Prefix["normal"] = "普通"
Mytrans_Prefix["onyxia"] = "奥MM"
Mytrans_Prefix["os"] = "黑曜石"
Mytrans_Prefix["nm"] = "普通"
Mytrans_Prefix["this"] = "这个"
Mytrans_Prefix["server"] = "服务器"
Mytrans_Prefix["dad"] = "死亡(dead)"
Mytrans_Prefix["dead"] = "死亡"
Mytrans_Prefix["u&o"] = "能用的和团队"
Mytrans_Prefix["make"] = "制作"
Mytrans_Prefix["hate"] = "讨厌"
Mytrans_Prefix["like"] = "喜欢"
Mytrans_Prefix["que"] = "排队伍"
Mytrans_Prefix["how much"] = "多少钱"
Mytrans_Prefix["im"] = "我"
Mytrans_Prefix["level"] = "等级/升级"
Mytrans_Prefix["if"] = "如果"
Mytrans_Prefix["drop"] = "掉落"
Mytrans_Prefix["drops"] = "掉落"
Mytrans_Prefix["loot"] = "拾取"
Mytrans_Prefix["partner"] = "搭子"
Mytrans_Prefix["mob"] = "小怪"
Mytrans_Prefix["now"] = "现在"
Mytrans_Prefix["mat"] = "材料"
Mytrans_Prefix["material"] = "材料"
Mytrans_Prefix["yr"] = "你的"
Mytrans_Prefix["small"] = "少量"
Mytrans_Prefix["tip"] = "小费"
Mytrans_Prefix["tips"] = "消费"
Mytrans_Prefix["hi all"] ="大家好"
Mytrans_Prefix["who"] ="谁"
Mytrans_Prefix["let"] ="让"
Mytrans_Prefix["dog"] ="狗"
Mytrans_Prefix["dogs"] ="狗"
Mytrans_Prefix["out"] ="出去"
Mytrans_Prefix["up"] ="上面"
Mytrans_Prefix["the"] =""
Mytrans_Prefix["pls"] ="请"
Mytrans_Prefix["via"] ="通过"
Mytrans_Prefix["warmane"] ="warmane官网"
Mytrans_Prefix["couple"] ="一些"
Mytrans_Prefix["arena"] ="竞技场"
Mytrans_Prefix["weapon"] ="武器"
Mytrans_Prefix["around"] ="武器"
Mytrans_Prefix["anyone"] ="有人"
Mytrans_Prefix["want"] ="想"
Mytrans_Prefix["frm"] ="刷(farm?)"
Mytrans_Prefix["more"] ="更多"
Mytrans_Prefix["prepare"] ="准备"
Mytrans_Prefix["one sec"] ="等一下"
Mytrans_Prefix["coin"] ="C(官网硬币)"
Mytrans_Prefix["dbw"] ="死神的意志"
Mytrans_Prefix["dispell"] ="驱散"
Mytrans_Prefix["go"] ="上"
Mytrans_Prefix["why"] ="为什么"

Mytrans_Prefix["free"] ="免费"
Mytrans_Prefix["big"] ="大"
Mytrans_Prefix["talk about"] ="谈论"
Mytrans_Prefix["focus magic"] ="专注"
Mytrans_Prefix["dependance"] ="依靠"
Mytrans_Prefix["multibox"] ="多开器"
Mytrans_Prefix["one"] ="一个"
Mytrans_Prefix["every"] ="每个"
Mytrans_Prefix["insa"] ="立刻"
Mytrans_Prefix["ez"] ="简简单单"
Mytrans_Prefix["also"] ="也"
Mytrans_Prefix["chat"] ="聊天"
Mytrans_Prefix["current"] ="现在"
Mytrans_Prefix["currently"] ="现在"
Mytrans_Prefix["next round"] ="下一轮"
Mytrans_Prefix["council"] ="团长分配"
Mytrans_Prefix["rep farm"] ="刷声望"
Mytrans_Prefix["premade"] ="预组队"
Mytrans_Prefix["when"] ="什么时候"
Mytrans_Prefix["about"] ="关于"
Mytrans_Prefix["each"] ="每个"
Mytrans_Prefix["ea"] ="每个"
Mytrans_Prefix["china"] ="中国"
Mytrans_Prefix["a"] ="一个"
Mytrans_Prefix["country"] ="国家"
Mytrans_Prefix["great"] ="伟大的"
Mytrans_Prefix["xD"] ="哈哈"
Mytrans_Prefix["ro"] ="散团"
Mytrans_Prefix["wave"] ="一波"
Mytrans_Prefix["thats"] ="那个是"
Mytrans_Prefix["weekly"] ="周长"
Mytrans_Prefix["nope"] ="不"
Mytrans_Prefix["just"] ="仅仅"
Mytrans_Prefix["sexy"] ="性感"
Mytrans_Prefix["yea"] ="是的"
Mytrans_Prefix["high"] ="高"
Mytrans_Prefix["such"] ="这种"
Mytrans_Prefix["confuse"] ="困扰"
Mytrans_Prefix["ofc"] ="当然"
Mytrans_Prefix["nice"] ="好极了"
Mytrans_Prefix["slow"] ="慢一点"
Mytrans_Prefix["safe"] ="安全的"
Mytrans_Prefix["never"] ="从不"
Mytrans_Prefix["its"] ="它是"
Mytrans_Prefix["zero"] ="0"
Mytrans_Prefix["fast"] ="快速"
Mytrans_Prefix["guild"] ="公会"
Mytrans_Prefix["someone"] ="有人"
Mytrans_Prefix["how"] ="怎么"
Mytrans_Prefix["available"] ="可以"
Mytrans_Prefix["lk"] ="巫妖王"
Mytrans_Prefix["gs hc"] ="炮舰打英雄"
Mytrans_Prefix["good"] ="好"
Mytrans_Prefix["life"] ="生活"
Mytrans_Prefix["ninja"] ="毛装备"
Mytrans_Prefix["spec"] ="天赋"

Mytrans_AddVerb("heal", "治疗", { ing = "治疗中", ed = "已治疗" })
Mytrans_AddVerb("buy", "买", { ing = "买", ed = "买了" })
Mytrans_AddVerb("jump", "跳", { ing = "跳", ed = "跳" })
Mytrans_AddVerb("interupt", "打断", { ing = "打断", ed = "打断" })
Mytrans_AddVerb("sell", "卖", { ing = "卖", ed = "卖" })
Mytrans_AddVerb("win", "赢", { ing = "赢", ed = "赢" })
Mytrans_AddVerb("cast", "施法", { ing = "施法", ed = "施法" })
Mytrans_AddVerb("see", "看到", { ing = "正在看", ed = "看到了" })

Mytrans_AddVerb("aim", "目标", { ing = "目标", ed = "目标" })
Mytrans_AddVerb("fly", "飞行", { ing = "正在飞行", ed = "飞过" })
Mytrans_AddVerb("learn", "学习", { ing = "学习", ed = "学习" })
Mytrans_AddVerb("remain", "剩余", { ing = "剩余", ed = "剩余" })
Mytrans_AddVerb("start", "开始", { ing = "开始", ed = "开始" })
Mytrans_AddVerb("look", "看起来", { ing = "看起来", ed = "看起来" })
Mytrans_AddVerb("queue", "排", { ing = "排", ed = "排" })
Mytrans_AddVerb("come", "来", { ing = "来", ed = "来" })
Mytrans_AddVerb("cut", "切", { ing = "切", ed = "切" })
Mytrans_AddVerb("get", "得到", { ing = "变得", ed = "得到" })
Mytrans_AddVerb("use", "使用", { ing = "使用", ed = "二手" })
Mytrans_AddVerb("say", "说", { ing = "说", ed = "说" })
Mytrans_AddNoun("boss", "首领")
Mytrans_AddNoun("minute", "分钟")
Mytrans_AddNoun("today", "今天")
Mytrans_AddNoun("dick", "大佬")
Mytrans_AddNoun("quantity", "数量")
Mytrans_AddNoun("boss", "首领")
Mytrans_AddNoun("hour", "小时")
Mytrans_AddNoun("buff", "增益")

Mytrans_AddPhraseWithAbbr("wintergrasp", {"wg"}, "冬拥湖")
Mytrans_AddPhraseWithAbbr("primordial saronite", {"ps"}, "萨冈")
Mytrans_AddPhraseWithAbbr("minimum", {"min"}, "最低")

Mytrans_Pattern["%f[%w][Tt][Oo][Cc]10([Nn]|[Hh]([Cc])?)?%f[%W]"]   = "10人十字军试炼"
Mytrans_Pattern["%f[%w][Tt][Oo][Cc]25([Nn]|[Hh]([Cc])?)?%f[%W]"]   = "25人十字军试炼"

Mytrans_Pattern["%f[%w][Tt][Oo][Gg][Cc]10([Hh]([Cc])?)?%f[%W]"]   = "10人十字军英雄"
Mytrans_Pattern["%f[%w][Tt][Oo][Gg][Cc]25([Hh]([Cc])?)?%f[%W]"]   = "25人十字军英雄"

Mytrans_Exact["rdf"] = "随机地下城"
Mytrans_Exact["lfd"] = "随机地下城"
Mytrans_Exact["rhc"] = "英雄随机"
Mytrans_Exact["hc"] = "英雄模式"

local P_slots = {
  ["%f[%w][Hh]ead%f[%W]"]      = "头部",
  ["%f[%w][Hh]elm%f[%W]"]      = "头盔",
  ["%f[%w][Ff]ace%f[%W]"]      = "面部",
  ["%f[%w][Nn]eck%f[%W]"]      = "项链",
  ["%f[%w][Ss]houlder%f[%W]"]  = "肩膀",
  ["%f[%w][Ss]houlders%f[%W]"] = "肩膀",
  ["%f[%w][Cc]loak%f[%W]"]     = "披风",
  ["%f[%w][Bb]ack%f[%W]"]      = "背部",
  ["%f[%w][Cc]hest%f[%W]"]     = "胸部",
  ["%f[%w][Bb]reastplate%f[%W]"] = "胸甲",
  ["%f[%w][Rr]obe%f[%W]"]      = "长袍",
  ["%f[%w][Tt]unic%f[%W]"]     = "外套",
  ["%f[%w][Ss]hirt%f[%W]"]     = "衬衣",
  ["%f[%w][Tt]abard%f[%W]"]    = "战袍",
  ["%f[%w][Ww]rist%f[%W]"]     = "护腕",
  ["%f[%w][Bb]race%f[%W]"]     = "护腕",
  ["%f[%w][Gg]loves?%f[%W]"]   = "手套",
  ["%f[%w][Hh]ands?%f[%W]"]    = "手部",
  ["%f[%w][Bb]elt%f[%W]"]      = "腰带",
  ["%f[%w][Ww]aist%f[%W]"]     = "腰部",
  ["%f[%w][Pp]ants?%f[%W]"]    = "裤子",
  ["%f[%w][Ll]eggings?%f[%W]"] = "护腿",
  ["%f[%w][Ll]egs?%f[%W]"]     = "腿部",
  ["%f[%w][Bb]oots?%f[%W]"]    = "靴子",
  ["%f[%w][Ff]eet%f[%W]"]      = "脚部",
  ["%f[%w][Ss]hoes?%f[%W]"]    = "鞋子",
  ["%f[%w][Rr]ing%f[%W]"]      = "戒指",
  ["%f[%w][Tt]rinke?t?s?%f[%W]"] = "饰品",
  ["%f[%w][Mm]ain%s*[Hh]and%f[%W]"] = "主手",
  ["%f[%w][Oo]ff%s*[Hh]and%f[%W]"]  = "副手",

  ["%f[%w][Ww]eapon%f[%W]"]    = "武器",
  ["%f[%w][Ss]hield%f[%W]"]    = "盾牌",
  ["%f[%w][Rr]anged%f[%W]"]    = "远程",
  ["%f[%w][Bb]ow%f[%W]"]       = "弓",
  ["%f[%w][Gg]un%f[%W]"]       = "枪",
  ["%f[%w][Cc]rossbow%f[%W]"]  = "弩",
  ["%f[%w][Ww]and%f[%W]"]      = "魔杖",
  ["%f[%w][Rr]elic%f[%W]"]     = "圣物",
  ["%f[%w][Ii]dols?%f[%W]"]    = "神像",
  ["%f[%w][Tt]otems?%f[%W]"]   = "图腾",
  ["%f[%w][Ss]igils?%f[%W]"]   = "符印",
}
for k,v in pairs(P_slots) do Mytrans_Pattern[k] = v end

local X_slots = {
  ["head"] = "头",
  ["neck"] = "项链",
  ["shoulder"] = "肩膀",
  ["back"] = "披风",
  ["chest"] = "胸甲",
  ["wrist"] = "护腕",
  ["hand"] = "手套",
  ["glove"] = "手套",
  ["belt"] = "腰带",
  ["waist"] = "腰带",
  ["legs"] = "护腿",
  ["feet"] = "靴子",
  ["boots"] = "靴子",
  ["ring"] = "戒指",
  ["trinket"] = "饰品",
  ["mh"] = "主手",
  ["oh"] = "副手",
  ["shield"] = "盾牌",
  ["ranged"] = "远程",
}
for k,v in pairs(X_slots) do Mytrans_Prefix[k] = v end

local P_rdf = {
  ["%f[%w][Rr]andom%s*[Dd]ungeon%s*[Ff]inder%f[%W]"] = "随机地下城",
  ["%f[%w][Dd]ungeon%s*[Ff]inder%f[%W]"]             = "地下城查找器",
  ["%f[%w][Qq]ueue%s*for%s*[Rr][Dd][Ff]%f[%W]"]      = "排随机地下城",
  ["%f[%w][Rr][Dd][Ff]%s*[Qq]ueue%f[%W]"]            = "随机地下城排队",
}
for k,v in pairs(P_rdf) do Mytrans_Pattern[k] = v end

do
  local SRC = "HaidetransDict-add.lua"
  local function register_mytrans_additions()
    if type(Haidetrans_AddInExact) ~= "function" then
      if DEFAULT_CHAT_FRAME then DEFAULT_CHAT_FRAME:AddMessage("|cffff0000HaidetransDict-add: Core API not ready|r") end
      return
    end
    local nExact, nPrefix, nPattern, nFilter, nPhraseExact, nPhrasePattern = 0, 0, 0, 0, 0, 0
    for k, v in pairs(Mytrans_PhraseExact or {}) do
      Haidetrans_AddInPhraseExact("EN", k, v, SRC)
      nPhraseExact = nPhraseExact + 1
    end
    for k, v in pairs(Mytrans_PhrasePattern or {}) do
      Haidetrans_AddInPhrasePattern("EN", k, v, SRC)
      nPhrasePattern = nPhrasePattern + 1
    end
    for k, v in pairs(Mytrans_Pattern or {}) do
      Haidetrans_AddInPattern("EN", k, v, SRC)
      nPattern = nPattern + 1
    end
    for k, v in pairs(Mytrans_Exact or {}) do
      Haidetrans_AddInExact("EN", k, v, SRC)
      nExact = nExact + 1
    end
    for k, v in pairs(Mytrans_Prefix or {}) do
      Haidetrans_AddInPrefix("EN", k, v, SRC)
      nPrefix = nPrefix + 1
    end
    for k, v in pairs(Mytrans_Filter or {}) do
      Haidetrans_AddInFilter("EN", k, v, SRC)
      nFilter = nFilter + 1
    end
    Haidetrans = Haidetrans or {}
    Haidetrans.DictAddLoaded = true
    Haidetrans.DictAddLoadFinished = true
    Haidetrans.DictAddCounts = {
      Exact = nExact,
      Prefix = nPrefix,
      Pattern = nPattern,
      Filter = nFilter,
      PhraseExact = nPhraseExact,
      PhrasePattern = nPhrasePattern,
    }
  end
  register_mytrans_additions()
end
