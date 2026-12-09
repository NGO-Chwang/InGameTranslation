local SRC = "Dict_Abbrev.lua"

local E_skill = {
  ["buf"] = "增益",
  ["buf up"] = "加增益",
  ["buff"] = "增益",
  ["buff up"] = "加增益",
  ["debuff"] = "减益",
  ["debuf"] = "减益",
  ["dot"] = "持续伤害",
  ["hot"] = "持续治疗",
  ["cd"] = "冷却",
  ["proc"] = "触发",
  ["brez"] = "战复",
  ["hs"] = "炉石",
}
for k, v in pairs(E_skill) do
  Haidetrans_AddInExact("EN", k, v, SRC)
end

local X_trade = {
  ["wts"] = "出售", ["wtb"] = "收购", ["wtt"] = "交换",
  ["ah"]  = "拍卖行", ["boost"] = "带刷", ["offer"] = "出价",
  ["gs"]  = "装等", ["carry"] = "代刷",
  ["stack"] = "一组",
  ["stacks"] = "组",  ["trade"] = "交易",
  ["lf"] = "寻找",["sfs"] = "橙斧碎片",["dm"] = "密",["/w"] = "私",
  ["hi"] = "嗨", ["hello"] = "你好", ["hey"] = "嘿",
  ["rdf"] = "随机地下城",["lfd"] = "随机地下城",["rhc"] = "英雄随机",["hc"] = "英雄模式",
  ["achiev"] = "成就",["wg"] = "冬拥湖",["prio"] = "优先",
}
for k, v in pairs(X_trade) do
  Haidetrans_AddInExact("EN", k, v, SRC)
end

local E_social = {
  ["hi"] = "嗨", ["hello"] = "你好", ["hey"] = "嘿",
  ["bye"] = "再见", ["bb"] = "拜拜", ["cya"] = "回见",
  ["thanks"] = "谢谢", ["thank you"] = "谢谢", ["ty"] = "谢谢", ["thx"] = "谢谢",
  ["sry"] = "抱歉", ["np"] = "不客气",
  ["gg"] = "好游戏", ["wp"] = "打得好", ["gl"] = "好运", ["hf"] = "玩得开心",
  ["lol"] = "笑死", ["lmao"] = "笑翻", ["rofl"] = "笑趴",
  ["wtf"] = "什么鬼", ["omg"] = "天哪",
  ["afk"] = "暂离", ["brb"] = "马上回来", ["g2g"] = "该走了",
  ["idk"] = "我不知道", ["imo"] = "我认为",["any"] = "任意",["some"] = "一些",
  ["lf"] = "寻找",["bro"] = "兄弟",["st"] = "服务器时间",["rdy"] = "准备好了",
  ["pref"] = "倾向于",["COD"] = "货到付款",["insta"] = "立马出发",["ps"] ="萨钢",["w8"] ="等一等",
  ["ppl"] ="人",["xD"] ="哈哈",["ez"] ="简简单单",["insa"] ="立刻",["ea"] ="每个",["bg"] ="战场",
  ["infor"]="信息", ["w8 a min"]="等一下",["omw"]="在路上",
  ["lfg"]="找队伍",["lfm"]="招募队友", ["tag"]="加入",
  ["lk"]="巫妖王",["afk check"]="就位检查",["bop"]="拾取绑定",["boe"]="装绑",
}
for k, v in pairs(E_social) do
  Haidetrans_AddInExact("EN", k, v, SRC)
end

local E_quest = {
  ["quest"] = "任务", ["daily"] = "日常", ["rep"] = "声望",["chain"] = "任务链",
  ["xp"] = "经验", ["turn in"] = "交任务", ["hand in"] = "交任务",
}
for k, v in pairs(E_quest) do
  Haidetrans_AddInExact("EN", k, v, SRC)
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
for k,v in pairs(P_classes) do
   Haidetrans_AddInExact("EN", k, v, SRC)
end

local X_specs = {

  ["arms"] = "武器", ["fwar"] = "狂暴战",["fwarr"] = "狂暴战", ["pwar"] = "防战",

  ["holy"] = "神圣",["hpala"] = "奶骑",["hpal"] = "奶骑", ["ret"] = "惩戒", ["retry"] = "惩戒",["rpala"] = "惩戒骑", ["rpal"] = "惩戒骑", ["rpa"] = "惩戒骑",
     ["ppala"] = "防骑",["ppal"] = "防骑",

  ["bm"] = "野兽", ["mm"] = "射击", ["sv"] = "生存", ["hunter"] = "猎人",

  ["ass"] = "刺杀", ["combat"] = "战斗",["crouge"] = "战斗", ["sub"] = "敏锐",["rouge"] = "盗贼",

  ["disc"] = "戒律", ["shadow"] = "暗影", ["spriest"] = "暗牧",["sp"] = "暗牧",["priest"] = "牧师",

  ["blood"] = "血坦",["bdk"] = "鲜血坦克DK" ,["frost"] = "冰霜", ["fdk"] = "冰霜",["udk"] = "邪恶",

  ["ele"] = "元素", ["enh"] = "增强", ["resto"] = "奶",

  ["arcane"] = "奥术",["arc"] = "奥术", ["fire"] = "火焰", ["frost"] = "冰霜",["mage"] = "法师",

  ["aff"] = "痛苦术", ["affl"] = "痛苦术", ["affli"] = "痛苦术",
  ["afflic"] = "痛苦术", ["afflock"] = "痛苦术",
  ["demo"] = "恶魔", ["destro"] = "毁灭",

  ["feral"] = "野德",["cat"] = "猫德",["bear"] = "熊", ["balance"] = "鸟德", ["boomkin"] = "鸟德",
     ["boomie"] = "鸟德", ["boomy"] = "鸟德",["resto"] = "树德",["tree"] = "树德",
}
for k,v in pairs(X_specs) do
   Haidetrans_AddInExact("EN", k, v, SRC)
end

local X_classes = {

  ["warr"] = "战士",

  ["pala"] = "圣骑", ["pal"] = "圣骑", ["pally"] = "圣骑",

  ["hunt"] = "猎人", ["hunter"] = "猎人",

  ["rog"]  = "盗贼", ["rogu"] = "盗贼",

  ["pri"]  = "牧师", ["prie"] = "牧师",

  ["dk"]   = "死骑",

  ["sham"] = "萨满", ["shammy"] = "萨满",["rshammy"] = "奶萨",["rshaman"] = "奶萨",["rsham"] = "奶萨",

  ["mag"]  = "法师", ["mage"] = "法师",

  ["lock"] = "术士", ["wl"] = "术士",

  ["dudu"] = "德鲁伊", ["druid"] = "德鲁伊",
}

for k, v in pairs(X_classes) do

  local pat = string.format("%%f[%%w][%s%s]%s%%f[%%W]",
      k:sub(1,1):upper(), k:sub(1,1):lower(), k:sub(2))
  Haidetrans_AddInExact("EN", k, v, SRC)
end

local X_roles = {
  ["tank"] = "坦克",["tanks"] = "坦克", ["healer"] = "治疗",["healers"] = "治疗", ["heal"] = "治疗",
  ["dps"] = "输出", ["mdps"] = "近战输出", ["rdps"] = "远程输出",["range"] = "远程(输出)",
  ["offtank"] = "副坦",["ot"] = "副坦",
}
for k,v in pairs(X_roles) do
   Haidetrans_AddInExact("EN", k, v, SRC)
end

local E_5m = {
  ["hor"] = "倒影大厅",   ["fos"] = "灵魂洪炉", ["pos"] = "萨隆矿坑",
  ["vh"]  = "紫罗兰监狱", ["uk"]  = "乌特加德城堡",
  ["dtk"] = "达克萨隆要塞",
  ["hol"] = "闪电大厅", ["hos"] = "石之大厅",
  ["oculus"] = "魔环", ["nexus"] = "魔枢",
  ["cos"] = "净化斯坦索姆", ["gundrak"] = "古达克",
}
for k,v in pairs(E_5m) do
    Haidetrans_AddInExact("EN", k, v, SRC)
end

local X_raidflow = {
	["inv"] = "邀请",
	["accept"] = "接受",
	["best"] = "最好",
	["sum"] = "召唤",
	["summon"] = "召唤",
	["rc"] = "准备检查",
	["roll"] = "掷点",
	["need"] = "需求",
	["greed"] = "贪婪",
	["de"] = "分解",
	["Disenchant"] = "分解",
	["pass"] = "放弃",
	["sts"] = "物片",
	["cts"] = "法片",
	["gts"] = "奶片",
	["pts"] = "坦片",
	["inside"] = "内场",
	["outside"] = "外场",
	["cloak"] = "披风",
	["bracers"] = "护腕",
}
for k,v in pairs(X_raidflow) do
    Haidetrans_AddInExact("EN", k, v, SRC)
end

local P_social = {
  ["%f[%w][Gg]ood%s*[Ll]uck%f[%W]"] = "祝好运",
  ["%f[%w][Gg]ood%s*[Gg]ame%f[%W]"] = "好游戏",
  ["%f[%w][Gg][Ll][Hh][Ff]%f[%W]"] = "好运玩得开心",
}
for k,v in pairs(P_social) do
   Haidetrans_AddInExact("EN", k, v, SRC)
end

local P_map = {
  ["%f[%w][Nn]orthrend%f[%W]"] = "诺森德",
  ["%f[%w][Oo]utland%f[%W]"]  = "外域",
  ["%f[%w][Dd]alaran%f[%W]"]  = "达拉然",
  ["%f[%w][Ss]tormwind%f[%W]"]= "暴风城",
  ["%f[%w][Oo]rgrimmar%f[%W]"]= "奥格瑞玛",
  ["%f[%w][Ii]ronforge%f[%W]"]= "铁炉堡",
  ["%f[%w][Uu]ndercity%f[%W]"]= "幽暗城",
}
for k,v in pairs(P_map) do
    Haidetrans_AddInExact("EN", k, v, SRC)
end
local X_gear = {
  ["plate"] = "板甲", ["mail"] = "锁甲", ["leather"] = "皮甲", ["cloth"] = "布甲",
  ["trinket"] = "饰品", ["ring"] = "戒指", ["cloak"] = "披风", ["boe"] = "装绑", ["bop"] = "拾绑",
     ["bis"] = "毕业", ["prebis"] = "前毕业",
}
for k,v in pairs(X_gear) do
   Haidetrans_AddInExact("EN", k, v, SRC)
end

local X_stats = {
  ["str"] = "力量", ["agi"] = "敏捷", ["int"] = "智力", ["sta"] = "耐力", ["spi"] = "精神",
  ["ap"] = "攻强", ["arp"] = "护甲穿透",
  ["crit"] = "暴击", ["hit"] = "命中", ["exp"] = "经验", ["haste"] = "急速",
  ["mp5"] = "每5秒回蓝",
  ["def"] = "防御", ["armor"] = "护甲",
}
for k,v in pairs(X_stats) do
   Haidetrans_AddInExact("EN", k, v, SRC)
end

local E_quality = {
  ["legendary"] = "传奇", ["epic"] = "史诗", ["rare"] = "稀有",
  ["uncommon"] = "优秀", ["common"] = "普通", ["poor"] = "粗糙",
  ["blue"] = "蓝装", ["purple"] = "紫装", ["green"] = "绿装", ["gray"] = "灰装", ["white"] = "白装",
}
for k,v in pairs(E_quality) do
   Haidetrans_AddInExact("EN", k, v, SRC)
end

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
  ["trink"] = "饰品",
  ["cd"] = "冷却",
  ["mt"] = "主坦",
  ["ot"] = "副坦",
  ["fm"] = "魔法专注",
}
for k,v in pairs(X_skillshort) do
   Haidetrans_AddInExact("EN", k, v, SRC)
end

local X_mechshort = {
  ["aoe"] = "群体",
  ["adds"] = "小怪",
  ["ph"] = "阶段",
  ["kite"] = "风筝",
  ["tank swap"] = "换坦",
  ["spread"] = "分散",
  ["hop"] = "保护之手",
  ["stack"] = "集合/一组",
  ["cleave"] = "顺劈",
  ["soak"] = "分摊",
  ["meteor"] = "流星",
  ["eof"] = "为了(寒冰)牌子",
  ["buf up"] = "加一下BUF",
  ["wake up"] = "醒醒",
  ["take care"] = "小心",
  ["how are you"] = "你好吗",
  ["how's it going"] = "最近怎么样",
  ["what's up"] = "最近咋样",
  ["long time no see"] = "好久不见",
  ["take care"] = "保重",
  ["see you later"] = "回头见",
  ["see you soon"] = "待会见",
  ["catch you later"] = "回头聊",
  ["nice to meet you"] = "很高兴见到你",
  ["nice to see you"] = "很高兴见到你",
  ["have a nice day"] = "祝你愉快",
  ["good luck"] = "祝你好运",
  ["welcome back"] = "欢迎回来",
  ["come on"] = "快点",
  ["no problem"] = "没问题",
  ["you bet"] = "当然",
  ["of course"] = "当然",
  ["sure thing"] = "没问题",
  ["sounds good"] = "听起来不错",
  ["all right"] = "好的",
  ["my bad"] = "我的错",
  ["no worries"] = "别担心",
  ["thank you"] = "谢谢",
  ["thanks a lot"] = "非常感谢",
  ["thank you very much"] = "非常感谢你",
  ["you're welcome"] = "不客气",
  ["excuse me"] = "打扰一下",
  ["sorry about that"] = "抱歉",
  ["I’m sorry"] = "对不起",
  ["could you help me"] = "你能帮我吗",
  ["can you help me"] = "你能帮我吗",
  ["please wait"] = "请稍等",
  ["just a moment"] = "等一下",
  ["hold on"] = "等一下",
  ["give me a second"] = "等我一下",
  ["let me see"] = "让我看看",
  ["I mean"] = "我的意思是",
  ["you know"] = "你知道的",
  ["I think so"] = "我觉得是",
  ["I don't think so"] = "我觉得不是",
  ["no way"] = "不可能",
  ["come on man"] = "别这样",
  ["give me a break"] = "饶了我吧",
  ["are you serious"] = "你认真的吗",
  ["you kidding me"] = "你在开玩笑吗",
  ["that's crazy"] = "太离谱了",
  ["that sucks"] = "太糟了",
  ["not bad"] = "不错",
  ["pretty good"] = "挺好的",
  ["so far so good"] = "目前还不错",
  ["it depends"] = "看情况",
  ["that makes sense"] = "有道理",
  ["I get it"] = "我懂了",
  ["got it"] = "明白了",
  ["I see"] = "我明白了",
  ["no kidding"] = "真的",
  ["for real"] = "真的",
  ["give up"] = "放弃",
  ["look after"] = "照顾",
  ["take off"] = "起飞",
  ["put on"] = "穿上",
  ["turn off"] = "关掉",
  ["turn on"] = "打开",
  ["turn down"] = "拒绝",
  ["turn up"] = "出现",
  ["run out of"] = "用完",
  ["find out"] = "发现",
  ["figure out"] = "弄明白",
  ["work out"] = "解决",
  ["bring up"] = "提起",
  ["set up"] = "设置",
  ["pick up"] = "捡起",
  ["drop off"] = "送下",
  ["check out"] = "查看",
  ["come back"] = "回来",
  ["go ahead"] = "继续",
  ["hang out"] = "闲逛",
  ["piece of cake"] = "小菜一碟",
  ["break a leg"] = "祝你成功",
  ["hit the books"] = "去学习",
  ["under the weather"] = "不舒服",
  ["on the way"] = "在路上",
  ["in a hurry"] = "很着急",
  ["by the way"] = "顺便说一下",
  ["at the moment"] = "此刻",
  ["as soon as possible"] = "尽快",
  ["asap"] = "尽快",
  ["in the end"] = "最后",
  ["at least"] = "至少",
  ["after all"] = "毕竟",
  ["for example"] = "例如",
  ["in fact"] = "事实上",
  ["of course not"] = "当然不是",
  ["let's go"] = "走吧",
  ["wait for me"] = "等我一下",
  ["follow me"] = "跟我来",
  ["stay here"] = "待在这里",
  ["pull the boss"] = "开怪",
  ["watch out"] = "小心",
  ["be careful"] = "小心点",
  ["group up"] = "集合",
  ["split up"] = "分开",
  ["go go go"] = "快快快",
  ["focus the boss"] = "集火boss",
  ["tank it"] = "抗住",
  ["nice job"] = "干得漂亮",
  ["well done"] = "做得好",
  ["good game"] = "打得不错",
  ["need nothing"] = "什么也不需求",
  ["over there"] = "在那边",

}
for k,v in pairs(X_mechshort) do
   Haidetrans_AddInExact("EN", k, v, SRC)
end
