local SRC = "Dict_Chat.lua"

local function trim2(s)
  return (s or ""):gsub("^%s+",""):gsub("%s+$","")
end

Haidetrans_AddInPattern("EN",
  "%f[%w]is%s+there%s+anyone%s+([^%?%!%.]+)%s*%??%f[%W]",
  function(rest)
    rest = trim2(rest)
    return "有人 " .. rest .. " 吗？"
  end, SRC)

Haidetrans_AddInPattern("EN",
  "%f[%w]is%s+anyone%s+([^%?%!%.]+)%s*%??%f[%W]",
  function(rest)
    rest = trim2(rest)
    return "有人 " .. rest .. " 吗？"
  end, SRC)

Haidetrans_AddInPattern("EN",
  "%f[%w]anyone%s+([^%?%!%.]+)%s*%??%f[%W]",
  function(rest)
    rest = trim2(rest)
    return "有人 " .. rest .. " 吗？"
  end, SRC)

Haidetrans_AddInPattern("EN",
  "%f[%w]can%s+anyone%s+([^%?%!%.]+)%s*%??%f[%W]",
  function(rest)
    rest = trim2(rest)
    return "有人能 " .. rest .. " 吗？"
  end, SRC)

Haidetrans_AddInPattern("EN",
  "%f[%w]does%s+anyone%s+([^%?%!%.]+)%s*%??%f[%W]",
  function(rest)
    rest = trim2(rest)
    return "有人 " .. rest .. " 吗？"
  end, SRC)

Haidetrans_AddInPattern("EN",
  "%f[%w]where%s+is%s+([^%?%!%.]+)%s*%??%f[%W]",
  function(rest)
    rest = trim2(rest)
    return rest .. " 在哪？"
  end, SRC)

Haidetrans_AddInPattern("EN",
  "%f[%w]where%s+are%s+([^%?%!%.]+)%s*%??%f[%W]",
  function(rest)
    rest = trim2(rest)
    return rest .. " 在哪？"
  end, SRC)

Haidetrans_AddInPattern("EN",
  "%f[%w]what%s+is%s+([^%?%!%.]+)%s*%??%f[%W]",
  function(rest)
    rest = trim2(rest)
    return rest .. " 是什么？"
  end, SRC)

Haidetrans_AddInPattern("EN",
  "%f[%w]who%s+has%s+([^%?%!%.]+)%s*%??%f[%W]",
  function(rest)
    rest = trim2(rest)
    return "谁有 " .. rest .. "？"
  end, SRC)

Haidetrans_AddInPattern("EN",
  "%f[%w]who%s+got%s+([^%?%!%.]+)%s*%??%f[%W]",
  function(rest)
    rest = trim2(rest)
    return "谁有 " .. rest .. "？"
  end, SRC)

Haidetrans_AddInPattern("EN",
  "%f[%w]any%s+([^%?%!%.]+)%s*%??%f[%W]",
  function(rest)
    rest = trim2(rest)
    return "有 " .. rest .. " 吗？"
  end, SRC)

Haidetrans_AddInPhraseExact("EN","go ahead","去吧",SRC)
Haidetrans_AddInPhraseExact("EN","hold on","坚持住",SRC)
Haidetrans_AddInPhraseExact("EN","my bad","我的锅",SRC)
Haidetrans_AddInPhraseExact("EN","nice try","不错的尝试",SRC)
Haidetrans_AddInExact("EN","wait","等一下",SRC)
Haidetrans_AddInExact("EN","right","右边",SRC)
Haidetrans_AddInExact("EN","behind","身后",SRC)

Haidetrans_AddInExact("EN","agree on / with","同意",SRC)
Haidetrans_AddInExact("EN","arrive at / in","到达",SRC)
Haidetrans_AddInExact("EN","break in (on)","强行进入、打断、插嘴",SRC)
Haidetrans_AddInExact("EN","call on / upon","访问、拜访（某人）、号召、呼吁",SRC)
Haidetrans_AddInExact("EN","cut down (on)","消减、降低",SRC)
Haidetrans_AddInExact("EN","drop by / in","顺便拜访",SRC)
Haidetrans_AddInExact("EN","get along / on with","进展、过得",SRC)
Haidetrans_AddInExact("EN","go along with","陪同前往",SRC)
Haidetrans_AddInExact("EN","go for","追求、喜爱、适用于",SRC)
Haidetrans_AddInExact("EN","hand in","上交、递交",SRC)
Haidetrans_AddInExact("EN","let go (of)","放开、松手",SRC)
Haidetrans_AddInExact("EN","pull in","（车）停下、进站、（船）靠岸",SRC)
Haidetrans_AddInExact("EN","put across / over","解释清楚、说明",SRC)
Haidetrans_AddInExact("EN","run out","用完、伸向、流出",SRC)
Haidetrans_AddInExact("EN","turn in","拐入、上缴、上床睡觉",SRC)
Haidetrans_AddInExact("EN","care for / about","关心、担心、计较（用于否定或疑问句）",SRC)
Haidetrans_AddInExact("EN","check upon / up","检查、检验",SRC)
Haidetrans_AddInExact("EN","cut across / along / through","穿过（某地）",SRC)
Haidetrans_AddInExact("EN","destined to do sth / for sth","命定、注定做某事",SRC)
Haidetrans_AddInExact("EN","double sb. up","使弯身、使弯腰",SRC)
Haidetrans_AddInExact("EN","dwell on / upon","细想、详述",SRC)
Haidetrans_AddInExact("EN","dwell at / in","住、留居",SRC)
Haidetrans_AddInExact("EN","fill in (for sb.)","临时替换、补缺",SRC)
Haidetrans_AddInExact("EN","give sb. sth. away","出卖、泄漏",SRC)
Haidetrans_AddInExact("EN","give oneself up (to sb.)","投案、自首",SRC)
Haidetrans_AddInExact("EN","hang back (from sth.)","踌躇、犹豫",SRC)
Haidetrans_AddInExact("EN","see about sth. / doing sth.","办完、办理",SRC)
Haidetrans_AddInExact("EN","set out to do sth.","开始做某事",SRC)
Haidetrans_AddInExact("EN","stick sth. out","坚持到底、忍受",SRC)
Haidetrans_AddInExact("EN","subject sth./sb. to","使服从、使遭受",SRC)
Haidetrans_AddInExact("EN","arouse sb.’s curiosity about sth.","激起某人的兴趣",SRC)
Haidetrans_AddInExact("EN","bring / put into operation","实施、使生效",SRC)
Haidetrans_AddInExact("EN","bring/call to mind","想起",SRC)
Haidetrans_AddInExact("EN","catch one’s breath","喘息",SRC)
Haidetrans_AddInExact("EN","call down / lay a curse upon sb.","诅咒某人",SRC)
Haidetrans_AddInExact("EN","catch sb.’s eye","引人注目",SRC)
Haidetrans_AddInExact("EN","come to sb.’s knowledge","被某人知道",SRC)
Haidetrans_AddInExact("EN","come to sb.’s notice","引起某人的注意",SRC)
Haidetrans_AddInExact("EN","come / go into effect","实施、生效",SRC)
Haidetrans_AddInExact("EN","commit / make an error","犯错误",SRC)
Haidetrans_AddInExact("EN","come into possession of sth.","占有某物",SRC)
Haidetrans_AddInExact("EN","come / go into operation","实行、生效",SRC)
Haidetrans_AddInExact("EN","come to one’s senses","恢复理性、苏醒过来",SRC)
Haidetrans_AddInExact("EN","come to / arrive at a decision","做出决定",SRC)
Haidetrans_AddInExact("EN","come to sb.’s assistance","帮助某人",SRC)
Haidetrans_AddInExact("EN","competition with / against sb.","与某人竞争",SRC)
Haidetrans_AddInExact("EN","do/try one’s best","尽力、努力",SRC)
Haidetrans_AddInExact("EN","do sb. harm","伤害某人",SRC)
Haidetrans_AddInExact("EN","draw/reach/come to/arrive at a conclusion","得出结论",SRC)
Haidetrans_AddInExact("EN","drive sb. to despair","使某人绝望",SRC)
Haidetrans_AddInExact("EN","express sympathy for / with sb.","对某人表示慰问",SRC)
Haidetrans_AddInExact("EN","express one’s gratitude to sb. for sth.","为某事感谢某人",SRC)
Haidetrans_AddInExact("EN","feel sympathy for sb.","同情某人",SRC)
Haidetrans_AddInExact("EN","find fault (with)","找茬、抱怨",SRC)
Haidetrans_AddInExact("EN","follow / tread in sb.’s steps","踏着某人的足迹",SRC)
Haidetrans_AddInExact("EN","gain / have an advantage over","优于、胜过",SRC)
Haidetrans_AddInExact("EN","get / go / fly into a temper","发脾气",SRC)
Haidetrans_AddInExact("EN","give / extend assistance to sb.","给某人帮助",SRC)
Haidetrans_AddInExact("EN","give (accept) a challenge","挑战（应战）",SRC)
Haidetrans_AddInExact("EN","give one’s regards to sb.","向某人致敬",SRC)
Haidetrans_AddInExact("EN","grant sb. the privilege of doing sth.","赋予某人做某事的特权",SRC)
Haidetrans_AddInExact("EN","have a talk with sb.","与某人交谈",SRC)
Haidetrans_AddInExact("EN","have a prejudice against sb.","对某人有偏见",SRC)
Haidetrans_AddInExact("EN","have / run a temperature","发烧",SRC)
Haidetrans_AddInExact("EN","have a terror of sth.","惧怕某事",SRC)
Haidetrans_AddInExact("EN","have confidence in sb.","信任某人",SRC)
Haidetrans_AddInExact("EN","have the determination to do sth.","决心干某事",SRC)
Haidetrans_AddInExact("EN","have / find difficulty/trouble (in) doing sth.","做某事有困难",SRC)
Haidetrans_AddInExact("EN","have sth. in mind","记的、想到",SRC)
Haidetrans_AddInExact("EN","hunger for / after","渴望",SRC)
Haidetrans_AddInExact("EN","have resort to sb.","求助于某人",SRC)
Haidetrans_AddInExact("EN","keep / control one’s temper","忍住不发脾气",SRC)

Haidetrans_AddInExact("EN","keep one’s balance","保持平衡",SRC)
Haidetrans_AddInExact("EN","keep (break) one’s appointment","守（违）约",SRC)
Haidetrans_AddInExact("EN","keep sb. company","陪伴某人",SRC)
Haidetrans_AddInExact("EN","keep(break) faith","忠于（背弃）信仰",SRC)
Haidetrans_AddInExact("EN","keep one’s mind on","专注于",SRC)
Haidetrans_AddInExact("EN","keep/bear in mind","记住",SRC)
Haidetrans_AddInExact("EN","keep one’s head","保持镇定",SRC)
Haidetrans_AddInExact("EN","keep (carry out) a promise","遵守（履行）诺言",SRC)
Haidetrans_AddInExact("EN","keep in touch with sb.","与某人保持联系",SRC)
Haidetrans_AddInExact("EN","keep one’s word","守信用",SRC)
Haidetrans_AddInExact("EN","lay / put / place emphasis on / upon","着重于、强调",SRC)
Haidetrans_AddInExact("EN","leave sth. out of consideration","不考虑某事",SRC)
Haidetrans_AddInExact("EN","lose one’s balance","失去平衡",SRC)
Haidetrans_AddInExact("EN","lose one’s head","慌乱、惊慌失措",SRC)
Haidetrans_AddInExact("EN","lose one’s temper","发脾气",SRC)
Haidetrans_AddInExact("EN","make an appeal to sb. (for sth.)","向某人呼吁某事",SRC)
Haidetrans_AddInExact("EN","make an appointment with sb.","与某人约会",SRC)
Haidetrans_AddInExact("EN","make an attempt to do sth.","企图做某事",SRC)
Haidetrans_AddInExact("EN","make the acquaintance of sb.","结识某人",SRC)
Haidetrans_AddInExact("EN","(make) comments on/upon sth.","评论",SRC)
Haidetrans_AddInExact("EN","make / offer an apology to sb.","向某人道歉",SRC)
Haidetrans_AddInExact("EN","make no exception(s)","不容许有例外",SRC)
Haidetrans_AddInExact("EN","make one’s farewell(s)","告别、道别",SRC)
Haidetrans_AddInExact("EN","make inquiries of sb. about sth.","向某人询问某事",SRC)
Haidetrans_AddInExact("EN","make up one’s mind","下决心",SRC)
Haidetrans_AddInExact("EN","make / offer resistance to","抵御、抵抗",SRC)
Haidetrans_AddInExact("EN","make sense","讲得通、言之有理",SRC)
Haidetrans_AddInExact("EN","put / bring / carry into effect","实行、使起作用",SRC)
Haidetrans_AddInExact("EN","play a joke on sb.","开某人的玩笑",SRC)
Haidetrans_AddInExact("EN","play a trick on sb.","作弄某人",SRC)
Haidetrans_AddInExact("EN","put in / into practice","实施、实行",SRC)
Haidetrans_AddInExact("EN","put sb. to shame","羞辱某人",SRC)
Haidetrans_AddInExact("EN","run / take a risk","冒险",SRC)

Haidetrans_AddInExact("EN","set / give a good example to sb.","给某人树立榜样",SRC)
Haidetrans_AddInExact("EN","substitute for sth.","代替物",SRC)
Haidetrans_AddInExact("EN","take (no) account of","（不）考虑",SRC)
Haidetrans_AddInExact("EN","take one’s departure","动身、出发",SRC)
Haidetrans_AddInExact("EN","take one’s farewell of sb.","向某人道别",SRC)
Haidetrans_AddInExact("EN","throw / cast light on/upon","使人了解某事",SRC)
Haidetrans_AddInExact("EN","take / make an objection to","反对",SRC)
Haidetrans_AddInExact("EN","take the resolution to do sth.","决心做某事",SRC)
Haidetrans_AddInExact("EN","take the responsibility for (of)","负起做某事的责任",SRC)
Haidetrans_AddInExact("EN","take / bear one’s share of","承担自己的一份",SRC)
Haidetrans_AddInExact("EN","take a stand for (against) sth.","赞成（反对）某事",SRC)
Haidetrans_AddInExact("EN","take one’s temperature","量体温",SRC)
Haidetrans_AddInExact("EN","take one’s time","不着急",SRC)
Haidetrans_AddInExact("EN","throw a scare into sb.","吓坏某人",SRC)
Haidetrans_AddInExact("EN","throw / cast / put into the shade","使逊色、使相形见绌",SRC)
Haidetrans_AddInExact("EN","try one’s fortune","碰运气",SRC)
Haidetrans_AddInExact("EN","yield / give way to temptation","经不起诱惑",SRC)

Haidetrans_AddInExact("EN","be dependent on / upon","依赖、依靠",SRC)
Haidetrans_AddInExact("EN","be doubtful about/of","怀疑",SRC)
Haidetrans_AddInExact("EN","be essential to/for","必不可少的、基本的",SRC)
Haidetrans_AddInExact("EN","be generous with / in (doing)","慷慨、大方",SRC)

Haidetrans_AddInExact("EN","be indispensable for / to","必需的",SRC)
Haidetrans_AddInExact("EN","be secure from / against","安全的",SRC)
Haidetrans_AddInExact("EN","be skillful at / in","善于、精于",SRC)
Haidetrans_AddInExact("EN","and so on / forth","等等、诸如此类",SRC)
Haidetrans_AddInExact("EN","as for / to","关于、至于",SRC)
Haidetrans_AddInExact("EN","at sb.’s disposal","由某人支配、供某人使用",SRC)
Haidetrans_AddInExact("EN","in a / one way","在某种程度上",SRC)
Haidetrans_AddInExact("EN","in a / one word","总之、简而言之",SRC)
Haidetrans_AddInExact("EN","in future / from now on","今后、从今以后",SRC)
Haidetrans_AddInExact("EN","in quantity = in large quantities","大量",SRC)
Haidetrans_AddInExact("EN","in / with relation to","涉及、关于",SRC)
Haidetrans_AddInExact("EN","in / within sight of","看得见、在视野范围内",SRC)
Haidetrans_AddInExact("EN","in (the) least","丝毫、一点儿",SRC)
Haidetrans_AddInExact("EN","off and on / on and off","有时、断断续续地",SRC)
Haidetrans_AddInExact("EN","on (an / the) average","平均、通常",SRC)
Haidetrans_AddInExact("EN","on occasion(s)","有时、间或",SRC)
Haidetrans_AddInExact("EN","on one’s guard","警惕、提防",SRC)
Haidetrans_AddInExact("EN","on one’s own","独自地、独立地",SRC)
Haidetrans_AddInExact("EN","on (the) one hand","一方面",SRC)
Haidetrans_AddInExact("EN","once (and) for all","一劳永逸、永远地",SRC)
Haidetrans_AddInExact("EN","once more / again","再一次",SRC)
Haidetrans_AddInExact("EN","over and over (again)","反复、再三",SRC)
Haidetrans_AddInExact("EN","under / in the circumstances","在这种情况下",SRC)
Haidetrans_AddInExact("EN","with / in regard to","关于、至于",SRC)
Haidetrans_AddInExact("EN","a","一个",SRC)
Haidetrans_AddInExact("EN","active","积极的",SRC)
Haidetrans_AddInExact("EN","alive","活着的",SRC)
Haidetrans_AddInExact("EN","all","全部",SRC)
Haidetrans_AddInExact("EN","AM","上午",SRC)
Haidetrans_AddInExact("EN","another","另一个",SRC)
Haidetrans_AddInExact("EN","any","任何",SRC)
Haidetrans_AddInExact("EN","anybody","任何人",SRC)
Haidetrans_AddInExact("EN","anyone","任何人",SRC)
Haidetrans_AddInExact("EN","army","军队",SRC)
Haidetrans_AddInExact("EN","aspect","方面",SRC)
Haidetrans_AddInExact("EN","bad","坏的",SRC)
Haidetrans_AddInExact("EN","bear","忍受",SRC)
Haidetrans_AddInExact("EN","blind","盲的",SRC)
Haidetrans_AddInExact("EN","block","街区",SRC)
Haidetrans_AddInExact("EN","blood","血",SRC)
Haidetrans_AddInExact("EN","blue","蓝色的",SRC)
Haidetrans_AddInExact("EN","buy","购买",SRC)
Haidetrans_AddInExact("EN","cast","投掷",SRC)
Haidetrans_AddInExact("EN","chain","链条",SRC)
Haidetrans_AddInExact("EN","character","人物",SRC)
Haidetrans_AddInExact("EN","charge","收费",SRC)
Haidetrans_AddInExact("EN","cheap","便宜的",SRC)
Haidetrans_AddInExact("EN","class","班级",SRC)
Haidetrans_AddInExact("EN","command","命令",SRC)
Haidetrans_AddInExact("EN","common","普通的",SRC)
Haidetrans_AddInExact("EN","community","社区",SRC)
Haidetrans_AddInExact("EN","creation","创造",SRC)
Haidetrans_AddInExact("EN","cross","穿过",SRC)
Haidetrans_AddInExact("EN","daily","每日的",SRC)
Haidetrans_AddInExact("EN","dangerous","危险的",SRC)
Haidetrans_AddInExact("EN","dead","死的",SRC)
Haidetrans_AddInExact("EN","drop","落下",SRC)
Haidetrans_AddInExact("EN","easy","容易的",SRC)
Haidetrans_AddInExact("EN","equipment","设备",SRC)
Haidetrans_AddInExact("EN","expensive","昂贵的",SRC)
Haidetrans_AddInExact("EN","farm","农场",SRC)
Haidetrans_AddInExact("EN","fast","快速的",SRC)
Haidetrans_AddInExact("EN","fear","害怕",SRC)
Haidetrans_AddInExact("EN","fire","火",SRC)
Haidetrans_AddInExact("EN","fly","飞",SRC)
Haidetrans_AddInExact("EN","focus","焦点",SRC)
Haidetrans_AddInExact("EN","for","为了",SRC)
Haidetrans_AddInExact("EN","free","免费",SRC)
Haidetrans_AddInExact("EN","fresh","新鲜的",SRC)
Haidetrans_AddInExact("EN","full","满的",SRC)
Haidetrans_AddInExact("EN","gray","灰色的",SRC)
Haidetrans_AddInExact("EN","green","绿色的",SRC)
Haidetrans_AddInExact("EN","group","小组",SRC)
Haidetrans_AddInExact("EN","hard","困难的",SRC)
Haidetrans_AddInExact("EN","health","健康",SRC)
Haidetrans_AddInExact("EN","hero","英雄",SRC)
Haidetrans_AddInExact("EN","high","高的",SRC)
Haidetrans_AddInExact("EN","hit","打击",SRC)
Haidetrans_AddInExact("EN","hot","热的",SRC)
Haidetrans_AddInExact("EN","inner","内部的",SRC)
Haidetrans_AddInExact("EN","instance","例子",SRC)
Haidetrans_AddInExact("EN","item","项目",SRC)
Haidetrans_AddInExact("EN","jump","跳跃",SRC)
Haidetrans_AddInExact("EN","kick","踢",SRC)
Haidetrans_AddInExact("EN","kill","杀死",SRC)
Haidetrans_AddInExact("EN","lead","领导",SRC)
Haidetrans_AddInExact("EN","leader","领导者",SRC)
Haidetrans_AddInExact("EN","link","连接",SRC)
Haidetrans_AddInExact("EN","lock","锁",SRC)
Haidetrans_AddInExact("EN","look","看",SRC)
Haidetrans_AddInExact("EN","low","低的",SRC)
Haidetrans_AddInExact("EN","most","大多数",SRC)
Haidetrans_AddInExact("EN","mount","安装",SRC)
Haidetrans_AddInExact("EN","nobody","没有人",SRC)
Haidetrans_AddInExact("EN","none","没有一个",SRC)
Haidetrans_AddInExact("EN","normal","正常的",SRC)
Haidetrans_AddInExact("EN","nothing","没有什么",SRC)
Haidetrans_AddInExact("EN","ok","好",SRC)
Haidetrans_AddInExact("EN","only","仅仅",SRC)
Haidetrans_AddInExact("EN","or","或者",SRC)
Haidetrans_AddInExact("EN","pack","打包",SRC)
Haidetrans_AddInExact("EN","pattern","模式",SRC)
Haidetrans_AddInExact("EN","PC","个人电脑",SRC)
Haidetrans_AddInExact("EN","people","人们",SRC)
Haidetrans_AddInExact("EN","pet","宠物",SRC)
Haidetrans_AddInExact("EN","point","点",SRC)
Haidetrans_AddInExact("EN","poor","贫穷的",SRC)
Haidetrans_AddInExact("EN","prefer","更喜欢",SRC)
Haidetrans_AddInExact("EN","presence","存在",SRC)
Haidetrans_AddInExact("EN","profession","职业",SRC)
Haidetrans_AddInExact("EN","progress","进步",SRC)
Haidetrans_AddInExact("EN","promote","促进",SRC)
Haidetrans_AddInExact("EN","protection","保护",SRC)
Haidetrans_AddInExact("EN","pull","拉",SRC)
Haidetrans_AddInExact("EN","rare","罕见的",SRC)
Haidetrans_AddInExact("EN","ready","准备好的",SRC)
Haidetrans_AddInExact("EN","reflect","反映",SRC)
Haidetrans_AddInExact("EN","remain","保持",SRC)
Haidetrans_AddInExact("EN","remaining","剩余的",SRC)
Haidetrans_AddInExact("EN","replace","替代",SRC)
Haidetrans_AddInExact("EN","right","正确的",SRC)
Haidetrans_AddInExact("EN","roll","滚动",SRC)
Haidetrans_AddInExact("EN","run","跑",SRC)
Haidetrans_AddInExact("EN","safe","安全的",SRC)
Haidetrans_AddInExact("EN","second","第二",SRC)
Haidetrans_AddInExact("EN","see","看见",SRC)
Haidetrans_AddInExact("EN","shadow","阴影",SRC)
Haidetrans_AddInExact("EN","slow","慢的",SRC)
Haidetrans_AddInExact("EN","somebody","某人",SRC)
Haidetrans_AddInExact("EN","someone","某人",SRC)
Haidetrans_AddInExact("EN","sorry","抱歉的",SRC)
Haidetrans_AddInExact("EN","spot","地点",SRC)
Haidetrans_AddInExact("EN","spread","传播",SRC)
Haidetrans_AddInExact("EN","square","正方形",SRC)
Haidetrans_AddInExact("EN","steal","偷",SRC)
Haidetrans_AddInExact("EN","strategy","策略",SRC)
Haidetrans_AddInExact("EN","sure","确定的",SRC)
Haidetrans_AddInExact("EN","table","桌子",SRC)
Haidetrans_AddInExact("EN","tactic","策略",SRC)
Haidetrans_AddInExact("EN","talent","才能",SRC)
Haidetrans_AddInExact("EN","tap","轻敲",SRC)
Haidetrans_AddInExact("EN","the","这",SRC)
Haidetrans_AddInExact("EN","threat","威胁",SRC)
Haidetrans_AddInExact("EN","trade","贸易",SRC)
Haidetrans_AddInExact("EN","up","向上",SRC)
Haidetrans_AddInExact("EN","wait","等待",SRC)
Haidetrans_AddInExact("EN","weekly","每周的",SRC)
Haidetrans_AddInExact("EN","whisper","低语",SRC)
Haidetrans_AddInExact("EN","white","白色的",SRC)
Haidetrans_AddInExact("EN","wipe","擦",SRC)
Haidetrans_AddInExact("EN","with","和",SRC)
local WORDS_EN2ZH = {

  ["go"] = "去",
  ["come"] = "来",
  ["take"] = "拿/带",
  ["give"] = "给",
  ["need"] = "需要",
  ["want"] = "想要",
  ["help"] = "帮助",
  ["follow"] = "跟随",

  ["box"] = "箱子",
  ["party"] = "队伍/派对",
  ["guild"] = "公会",
  ["tank"] = "坦克/坦",
  ["healer"] = "治疗",
  ["dps"] = "输出",

  ["good"] = "好的",
  ["bad"] = "差的",
  ["fast"] = "快的",
  ["slow"] = "慢的",
  ["free"] = "免费",
}

for en, zh in pairs(WORDS_EN2ZH) do
  Haidetrans_AddInExact("EN", en, zh)
end
