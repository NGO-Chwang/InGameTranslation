local SRC = "Dict_Disambig.lua"

local function toc_name(n)
    n = tonumber(n)
    if n == 5 then return "冠军的试炼" end
    if n == 10 or n == 25 then return "十字军的试炼" end
    return "TOC（试炼）"
end
local function repl_toc_num(n) return toc_name(n) .. " " .. n.."人" end

Haidetrans_AddInPattern("EN","%f[%w]toc%s*(%d+)%f[%W]", function(n) return repl_toc_num(n) end, SRC)
Haidetrans_AddInPattern("EN","%f[%w](%d+)%s*toc%f[%W]", function(n) return repl_toc_num(n) end, SRC)

Haidetrans_AddInPattern("EN", "%f[%w]icc%s*(%d+)%f[%W]", function(n)
  return "冰冠堡垒 " .. n.."人"
end, SRC)

Haidetrans_AddInPattern("EN", "%f[%w](%d+)%s*icc%f[%W]", function(n)
  return "冰冠堡垒 " .. n.."人"
end, SRC)
Haidetrans_AddInPattern("EN", "%f[%w]rs%s*(%d+)%f[%W]", function(n)
  return "红玉圣殿 " .. n.."人"
end, SRC)
Haidetrans_AddInPattern("EN", "%f[%w](%d+)%s*rs%f[%W]", function(n)
  return "红玉圣殿 " .. n.."人"
end, SRC)
Haidetrans_AddInPattern("EN", "%f[%w]togc%s*(%d+)%f[%W]", function(n)
  return "十字军的试炼 " .. n.."人"
end, SRC)
Haidetrans_AddInPattern("EN", "%f[%w](%d+)%s*togc%f[%W]", function(n)
  return "十字军的试炼 " .. n.."人"
end, SRC)
Haidetrans_AddInPattern("EN", "%f[%w]ony%s*(%d+)%f[%W]", function(n)
  return "黑龙MM " .. n.."人"
end, SRC)
Haidetrans_AddInPattern("EN", "%f[%w](%d+)%s*ony%f[%W]", function(n)
  return "黑龙MM " .. n.."人"
end, SRC)
Haidetrans_AddInPattern("EN", "%f[%w]naxx%s*(%d+)%f[%W]", function(n)
  return "纳克萨玛斯 " .. n.."人"
end, SRC)
Haidetrans_AddInPattern("EN", "%f[%w](%d+)%s*naxx%f[%W]", function(n)
  return "纳克萨玛斯 " .. n.."人"
end, SRC)
Haidetrans_AddInPattern("EN", "%f[%w]voa%s*(%d+)%f[%W]", function(n)
  return "宝库 " .. n.."人"
end, SRC)
Haidetrans_AddInPattern("EN", "%f[%w](%d+)%s*voa%f[%W]", function(n)
  return "宝库 " .. n.."人"
end, SRC)

Haidetrans_AddInAmbiguous("EN","pull", {
    { when = {"boss","adds","pack","now","next","trash","rs","icc","toc"}, to = "开怪/拉怪" },
    { when = {"me","him","her","it","back","out"}, to = "拉/拽" },
    default = "拉/开怪",
}, SRC)

Haidetrans_AddInAmbiguous("EN","stack", {
    { when = {"up","on","together","here","me","boss"}, to = "集合/抱团" },
    { when = {"stacks","debuff","buff","many","too"}, to = "叠层/堆叠" },
    default = "集合/抱团",
}, SRC)
Haidetrans_AddInAmbiguous("EN","os", {
    { when = {"sarth", "sartharion", "obsidian", "3d", "2d", "1d", "10", "25"}, to = "黑曜石圣殿" },
    { when = {"spec", "offspec", "off", "ms", "gear", "loot", "roll"}, to = "副天赋" },
    default = "OS/副天赋",
}, SRC)

Haidetrans_AddInAmbiguous("EN","mark", {
    { when = {"skull", "cross", "square", "moon", "star", "target", "boss", "add", "adds"}, to = "标记" },
    { when = {"player", "name", "note"}, to = "记号/标记" },
    default = "标记",
}, SRC)

Haidetrans_AddInAmbiguous("EN","roll", {
    { when = {"loot", "item", "gear", "ms", "os", "need", "greed"}, to = "Roll点" },
    { when = {"out", "away", "move"}, to = "滚开/离开" },
    default = "Roll点",
}, SRC)

Haidetrans_AddInAmbiguous("EN","free", {
    { when = {"spot", "slot", "inv", "invite", "group", "party", "raid"}, to = "有空位" },
    { when = {"gold", "g", "price", "cheap", "cost"}, to = "免费" },
    default = "免费",
}, SRC)

Haidetrans_AddInAmbiguous("EN","charge", {
    { when = {"warrior", "tank", "boss", "mob", "add", "adds"}, to = "冲锋" },
    { when = {"gold", "g", "price", "cost", "fee"}, to = "收费" },
    default = "冲锋/收费",
}, SRC)

Haidetrans_AddInPhraseExact("EN", "make sure", "确认", SRC)
Haidetrans_AddInPhraseExact("EN", "make sense", "有道理", SRC)
Haidetrans_AddInPhraseExact("EN", "makes sense", "有道理", SRC)
Haidetrans_AddInPhraseExact("EN", "made sense", "有道理", SRC)
Haidetrans_AddInPhraseExact("EN", "making sense", "讲得通", SRC)

Haidetrans_AddInPattern("EN", "%f[%w]make%s+sure%s+(.+)", function(rest)
  return "确认/确保 " .. rest
end, SRC)

Haidetrans_AddInPattern("EN", "%f[%w]make%s+(%d+)%s*groups?%f[%W]", function(n)
  return "组" .. n .. "个队"
end, SRC)

Haidetrans_AddInAmbiguous("EN", "make", {

    { when = {"group", "groups", "grp", "party", "raid", "team", "roster"}, to = "组/建立" },

    { when = {"food", "water", "portal", "table", "flask", "potion", "gem", "gems", "item",
         "items", "gear", "belt", "boots", "cloth", "leather", "mail", "plate", "craft",
         "crafted"}, to = "制作" },

    { when = {"sure", "clear", "ready", "confirm", "check"}, to = "确认/确保" },

    { when = {"it", "there", "raid", "time", "tonight", "tomorrow"}, to = "赶上/能来" },

    { when = {"gold", "g", "money", "profit"}, to = "赚" },

    { when = {"leader", "lead", "assist", "assistant", "ml", "masterlooter", "master", "looter"}, to = "设为/给" },

    { when = {"mistake", "error", "errors"}, to = "犯" },

    default = "做/弄"
}, SRC)
Haidetrans_AddInPhraseExact("EN", "make group", "组队", SRC)
Haidetrans_AddInPhraseExact("EN", "make a group", "组队", SRC)
Haidetrans_AddInPhraseExact("EN", "make raid", "开团", SRC)
Haidetrans_AddInPhraseExact("EN", "make a raid", "开团", SRC)
Haidetrans_AddInPhraseExact("EN", "make party", "组队", SRC)
Haidetrans_AddInPhraseExact("EN", "make a party", "组队", SRC)
