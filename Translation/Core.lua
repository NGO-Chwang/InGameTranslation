BINDING_HEADER_HAIDETRANS = 'HaideTrans'
BINDING_NAME_HAIDETRANS_TOGGLE = '开关聊天翻译'
BINDING_NAME_HAIDETRANS_QUICK_REPLY = '打开/关闭快捷回复'

Haidetrans = Haidetrans or {}

HaidetransDB = HaidetransDB or nil

local DEFAULT_DB = {
    enabled = true,
    skipIfContains = "通用语",
    debug = {
        showSource = false,
        showTraceMax = 6,
    },
    lang = {

        auto = false,
        sourceLang = "EN",
        enableRU = true,
        esDetectInGroupOnly = true,
        ruDetectInGroupOnly = true,
    },
    perf = { enabled = false },
    grammar = {
        contextWindow = 5,
    },
    channels = {
        SAY=true, YELL=true, PARTY=true, PARTY_LEADER=true, RAID=true, RAID_LEADER=true, GUILD=true, OFFICER=true,
        WHISPER=true, WHISPER_INFORM=false, CHANNEL=true, EMOTE=true, BATTLEGROUND=true,
           BATTLEGROUND_LEADER=true, RAID_WARNING=true,
        PUBLIC_GENERAL=true, PUBLIC_TRADE=true, PUBLIC_DEFENSE=true, PUBLIC_LFG=true, PUBLIC_WORLD=true,
           PUBLIC_OTHER=true,
    },
}

local function deep_copy(dst, src)
    if type(src) ~= "table" then return src end
    dst = dst or {}
    for k,v in pairs(src) do
        if type(v) == "table" then
            dst[k] = deep_copy(dst[k], v)
        elseif dst[k] == nil then
            dst[k] = v
        end
    end
    return dst
end

local function init_db()
    if type(HaidetransDB) ~= "table" then HaidetransDB = {} end
    HaidetransDB = deep_copy(HaidetransDB, DEFAULT_DB)

    if HaidetransDB.quietDefaultVersion ~= "V19" then
        HaidetransDB.debug.showSource = false
        HaidetransDB.perf.enabled = false
        HaidetransDB.quietDefaultVersion = "V19"
    end
end

Haidetrans_In_EN = Haidetrans_In_EN or { PhraseExact={}, PhrasePattern={}, Pattern={},
   Exact={}, Prefix={}, Filter={}, Ambiguous={}, LangHints={} }
Haidetrans_In_ES = Haidetrans_In_ES or { PhraseExact={}, PhrasePattern={}, Pattern={},
   Exact={}, Prefix={}, Filter={}, Ambiguous={}, LangHints={} }
Haidetrans_In_RU = Haidetrans_In_RU or { PhraseExact={}, PhrasePattern={}, Pattern={},
   Exact={}, Prefix={}, Filter={}, Ambiguous={}, LangHints={} }

Haidetrans_Grammar_EN = Haidetrans_Grammar_EN or {
    Noun={}, Verb={}, Adj={}, Adv={}, Prep={}, Pronoun={}, Det={}, RelativePronoun={}, Templates={}
}

function Haidetrans_AddGrammarEN(kind, key, val)
    if not kind or not key then return end
    Haidetrans_Grammar_EN[kind] = Haidetrans_Grammar_EN[kind] or {}
    Haidetrans_Grammar_EN[kind][key] = val
end

function Haidetrans_AddGrammarTemplateEN(pat, repl)
    Haidetrans_Grammar_EN.Templates = Haidetrans_Grammar_EN.Templates or {}
    Haidetrans_Grammar_EN.Templates[pat] = repl
end

Haidetrans_Sources = Haidetrans_Sources or { EN={}, ES={}, RU={} }
local function ensure_source(lang)
    Haidetrans_Sources[lang] = Haidetrans_Sources[lang] or {}
    local L = Haidetrans_Sources[lang]
    L.PhraseExact = L.PhraseExact or {}
    L.PhrasePattern = L.PhrasePattern or {}
    L.Pattern = L.Pattern or {}
    L.Exact = L.Exact or {}
    L.Prefix = L.Prefix or {}
    L.Filter = L.Filter or {}
    L.Ambiguous = L.Ambiguous or {}
end
ensure_source("EN"); ensure_source("ES"); ensure_source("RU")

local function get_in_table(lang)
    if lang == "ES" then return Haidetrans_In_ES end
    if lang == "RU" then return Haidetrans_In_RU end
    return Haidetrans_In_EN
end

local function ht_norm_dict_key(key)
    if type(key) ~= "string" then return key end
    return key:lower()
end

local function ht_is_plain_phrase_key(key)

    return type(key) == "string" and key:find("%s") and not key:find("%%")
end

function Haidetrans_AddInExact(lang, key, val, srcFile)
    local T = get_in_table(lang)
    local k = ht_norm_dict_key(key)
    T.Exact[k] = val
    ensure_source(lang)
    Haidetrans_Sources[lang].Exact[k] = srcFile or "unknown"

    if ht_is_plain_phrase_key(k) then
        T.PhraseExact[k] = val
        Haidetrans_Sources[lang].PhraseExact[k] = srcFile or "unknown"
    end
end

function Haidetrans_AddInPhraseExact(lang, key, val, srcFile)
    local T = get_in_table(lang)
    local k = ht_norm_dict_key(key)
    T.PhraseExact[k] = val
    ensure_source(lang)
    Haidetrans_Sources[lang].PhraseExact[k] = srcFile or "unknown"
end
function Haidetrans_AddInPattern(lang, pat, repl, srcFile)
    local T = get_in_table(lang); T.Pattern[pat] = repl
    ensure_source(lang); Haidetrans_Sources[lang].Pattern[pat] = srcFile or "unknown"
end
function Haidetrans_AddInPhrasePattern(lang, pat, repl, srcFile)
    local T = get_in_table(lang); T.PhrasePattern[pat] = repl
    ensure_source(lang); Haidetrans_Sources[lang].PhrasePattern[pat] = srcFile or "unknown"
end
function Haidetrans_AddInPrefix(lang, key, val, srcFile)
    local T = get_in_table(lang); T.Prefix[key] = val
    ensure_source(lang); Haidetrans_Sources[lang].Prefix[key] = srcFile or "unknown"
end
function Haidetrans_AddInFilter(lang, key, val, srcFile)
    local T = get_in_table(lang); T.Filter[key] = val
    ensure_source(lang); Haidetrans_Sources[lang].Filter[key] = srcFile or "unknown"
end
function Haidetrans_AddInAmbiguous(lang, key, val, srcFile)
    local T = get_in_table(lang); T.Ambiguous[key] = val
    ensure_source(lang); Haidetrans_Sources[lang].Ambiguous[key] = srcFile or "unknown"
end

local function trim(s) return (s:gsub("^%s+",""):gsub("%s+$","")) end

local function literal_pat(s)
    return (tostring(s or ""):gsub("([%%%^%$%(%)%%.%[%]%*%+%-%?])", "%%%1"))
end

local function frontier_pat(word)

    return "%f[%w]" .. literal_pat(word) .. "%f[%W]"
end

local function is_channel_enabled(evt, ...)
    local channels = HaidetransDB.channels
    if not channels then return true end
    if channels[evt] == false then return false end
    if evt ~= "CHANNEL" then return true end

    local channelString = tostring(select(2, ...) or ""):lower()
    local channelName = tostring(select(7, ...) or ""):lower()
    local label = channelName .. " " .. channelString
    local key
    if label:find("general", 1, true) or label:find("综合", 1, true) then key = "PUBLIC_GENERAL"
    elseif label:find("trade", 1, true) or label:find("交易", 1, true) then key = "PUBLIC_TRADE"
    elseif label:find("localdefense", 1, true) or label:find("本地防务", 1, true) then key = "PUBLIC_DEFENSE"
    elseif label:find("lookingforgroup", 1, true) or label:find("寻求组队", 1, true) then key = "PUBLIC_LFG"
    elseif label:find("world", 1, true) or label:find("世界", 1, true) then key = "PUBLIC_WORLD"
    else key = "PUBLIC_OTHER" end
    return channels[key] ~= false
end

local function contains_chinese(s)

    return s:find("[\228-\233][\128-\191]") ~= nil
end

local function protect_segments(msg)
    local segs = {}
    local idx = 0
    local function push(seg)
        idx = idx + 1
        segs[idx] = seg
        return "\31" .. idx .. "\31"
    end

    msg = msg:gsub("|c%x%x%x%x%x%x%x%x", push)
    msg = msg:gsub("|r", push)

    msg = msg:gsub("|T.-|t", push)

    msg = msg:gsub("|H.-|h.-|h", push)
    -- Keep website URLs/domains intact (notably warmane.com).
    msg = msg:gsub("[hH][tT][tT][pP][sS]?://[^%s]+", push)
    msg = msg:gsub("%f[%w][wW][wW][wW]%.%S+", push)
    msg = msg:gsub("%f[%w][%w_%-%.]+%.[%a][%a]+[%w%p]*", push)

    return msg, segs
end

local function restore_segments(msg, segs)
    if not segs then return msg end
    msg = msg:gsub("\31(%d+)\31", function(n) return segs[tonumber(n)] or "" end)
    return msg
end

local function norm_token(tok)

    local lead = tok:match("^%p+") or ""
    local tail = tok:match("%p+$") or ""
    local core = tok:gsub("^%p+",""):gsub("%p+$","")
    return lead, core, tail
end

local function tokenize_chat(s)
    local out = {}
    local i, n = 1, #s
    while i <= n do
        local ch = s:sub(i,i)
        if ch:match("%s") then
            local j = i
            while j <= n and s:sub(j,j):match("%s") do j = j + 1 end
            out[#out+1] = { kind="sep", v=s:sub(i, j-1) }
            i = j
        elseif ch == "(" or ch == ")" or ch == "/" then
            out[#out+1] = { kind="sep", v=ch }
            i = i + 1
        else
            local j = i
            while j <= n do
                local c = s:sub(j,j)
                if c:match("%s") or c == "(" or c == ")" or c == "/" then break end
                j = j + 1
            end
            out[#out+1] = { kind="word", v=s:sub(i, j-1) }
            i = j
        end
    end
    return out
end

local function detokenize_chat(tokens)
    local buf = {}
    for i=1,#tokens do buf[#buf+1] = tokens[i].v end
    return table.concat(buf, "")
end

local HT_SLASH_COMMANDS = {
    w=true, whisper=true, s=true, say=true, y=true, yell=true, p=true, party=true,
    raid=true, rw=true, guild=true, g=true, officer=true, o=true, r=true, reply=true,
    target=true, tar=true, cast=true, use=true, script=true, run=true, macro=true, m=true,
}

local function protect_slash_commands(tokens)
    for i=1,#tokens-1 do
        if tokens[i].kind == "sep" and tokens[i].v == "/" and tokens[i+1].kind == "word" then
            local lead, core, tail = norm_token(tokens[i+1].v)
            local c = core and core:lower() or ""
            if HT_SLASH_COMMANDS[c] then
                tokens[i+1].protected = true
            end
        end
    end
end

Haidetrans_Irregular = Haidetrans_Irregular or { Verb = {}, Noun = {} }

local function init_irregular_defaults()
    local V = Haidetrans_Irregular.Verb
    if not V["went"] then V["went"]="go" end
    if not V["gone"] then V["gone"]="go" end
    if not V["goes"] then V["goes"]="go" end
    if not V["going"] then V["going"]="go" end

    local pairsV = {
        ["am"]="be",["is"]="be",["are"]="be",["was"]="be",["were"]="be",["been"]="be",["being"]="be",
        ["did"]="do",["done"]="do",["does"]="do",["doing"]="do",
        ["had"]="have",["has"]="have",["having"]="have",
        ["got"]="get",["gotten"]="get",["getting"]="get",["gets"]="get",
        ["came"]="come",["coming"]="come",["comes"]="come",
        ["took"]="take",["taken"]="take",["taking"]="take",["takes"]="take",
        ["made"]="make",["making"]="make",["makes"]="make",
        ["said"]="say",["saying"]="say",["says"]="say",
        ["saw"]="see",["seen"]="see",["seeing"]="see",["sees"]="see",
        ["gave"]="give",["given"]="give",["giving"]="give",["gives"]="give",
        ["knew"]="know",["known"]="know",["knowing"]="know",["knows"]="know",
    }
    for k,b in pairs(pairsV) do if not V[k] then V[k]=b end end

    local N = Haidetrans_Irregular.Noun
    local pairsN = {
        ["mice"]="mouse",["children"]="child",["men"]="man",["women"]="woman",
        ["teeth"]="tooth",["feet"]="foot",["geese"]="goose",["people"]="person",
    }
    for k,b in pairs(pairsN) do if not N[k] then N[k]=b end end
end
init_irregular_defaults()

local function lemma_candidates(w)

    local cands = { w }

    local b = Haidetrans_Irregular.Verb[w] or Haidetrans_Irregular.Noun[w]
    if b and b ~= w then cands[#cands+1] = b end

    local function add(x)
        if x and x ~= "" then
            for _,e in ipairs(cands) do if e == x then return end end
            cands[#cands+1] = x
        end
    end

    if #w > 3 and w:sub(-3) == "ies" then
        add(w:sub(1,-4) .. "y")
    end
    if #w > 2 and w:sub(-2) == "es" then
        add(w:sub(1,-3))
    end
    if #w > 1 and w:sub(-1) == "s" then
        add(w:sub(1,-2))
    end

    if #w > 4 and w:sub(-3) == "ing" then
        local stem = w:sub(1,-4)
        add(stem)
        add(stem .. "e")

        if #stem >= 2 and stem:sub(-1) == stem:sub(-2,-2) then
            add(stem:sub(1,-2))
        end
    end

    if #w > 3 and w:sub(-3) == "ied" then
        add(w:sub(1,-4) .. "y")
    end
    if #w > 3 and w:sub(-2) == "ed" then
        local stem = w:sub(1,-3)
        add(stem)
        add(stem .. "e")
        if #stem >= 2 and stem:sub(-1) == stem:sub(-2,-2) then
            add(stem:sub(1,-2))
        end
    end

    return cands
end

local function resolve_base(lang, w, want_ambig)

    local T = get_in_table(lang)
    local pool = want_ambig and T.Ambiguous or T.Exact
    if pool and pool[w] then return w end

    local ir = Haidetrans_Irregular.Verb[w] or Haidetrans_Irregular.Noun[w]
    if ir and pool and pool[ir] then return ir end

    local cands = lemma_candidates(w)
    for _, c in ipairs(cands) do
        if want_ambig then
            if T.Ambiguous and T.Ambiguous[c] then return c end
            if T.Exact and T.Exact[c] then return c end
        else
            if T.Exact and T.Exact[c] then return c end
            if T.Ambiguous and T.Ambiguous[c] and T.Exact and T.Exact[c] then return c end
        end
    end
    return w
end

local function normalize_lang_mode()
    HaidetransDB.lang = HaidetransDB.lang or {}
    local L = HaidetransDB.lang

    if not L.sourceLang then
        if L.enableES and not L.enableEN then
            L.sourceLang = "ES"
        elseif L.enableRU and not L.enableEN and not L.enableES then
            L.sourceLang = "RU"
        else
            L.sourceLang = "EN"
        end
    end
    L.sourceLang = tostring(L.sourceLang):upper()
    if L.sourceLang ~= "EN" and L.sourceLang ~= "ES" and L.sourceLang ~= "RU" then
        L.sourceLang = "EN"
    end
    if L.auto == nil then L.auto = false end

    L.enableEN = (L.sourceLang == "EN")
    L.enableES = (L.sourceLang == "ES")
end

local function set_source_lang(lang)
    lang = tostring(lang or ""):upper()
    if lang ~= "EN" and lang ~= "ES" and lang ~= "RU" then return false end
    HaidetransDB.lang = HaidetransDB.lang or {}
    HaidetransDB.lang.auto = false
    HaidetransDB.lang.sourceLang = lang
    HaidetransDB.lang.enableEN = (lang == "EN")
    HaidetransDB.lang.enableES = (lang == "ES")
    return true
end

local function detect_incoming_lang(event, msg_lower)
    normalize_lang_mode()

    if not HaidetransDB.lang.auto then
        return HaidetransDB.lang.sourceLang or "EN"
    end

    local evt = event:match("CHAT_MSG_(.+)") or event
    local isGroup = (evt == "PARTY" or evt == "PARTY_LEADER" or evt == "RAID" or evt == "RAID_LEADER")

    if HaidetransDB.lang and HaidetransDB.lang.enableRU then
        local groupOnly = HaidetransDB.lang.ruDetectInGroupOnly
        if (not groupOnly) or isGroup then
            if msg_lower:find("[А-Яа-яЁё]") then return "RU" end
            local hintsRU = (type(Haidetrans_In_RU.LangHints) == "table") and Haidetrans_In_RU.LangHints or {}
            for _, w in ipairs(hintsRU) do
                if msg_lower:find(w) then return "RU" end
            end
        end
    end

    local groupOnly = HaidetransDB.lang.esDetectInGroupOnly
    if (not groupOnly) or isGroup then
        if msg_lower:find("[ñáéíóúü]") then return "ES" end
        local hintsES = (type(Haidetrans_In_ES.LangHints) == "table") and Haidetrans_In_ES.LangHints or {}
        for _, w in ipairs(hintsES) do
            if msg_lower:find(frontier_pat(w)) then return "ES" end
        end
    end

    return "EN"
end

local function debug_trace_print(traces)
    if not (HaidetransDB.debug and HaidetransDB.debug.showSource) then return end
    if type(traces) ~= "table" then return end
    local maxn = HaidetransDB.debug.showTraceMax or 6
    local shown = 0
    for i=1,#traces do
        DEFAULT_CHAT_FRAME:AddMessage("|cff88cceeHT debug|r: " .. traces[i])
        shown = shown + 1
        if shown >= maxn then break end
    end
end

local function en_strip_token(w)
    w = tostring(w or ""):lower()
    w = w:gsub("^%p+", ""):gsub("%p+$", "")
    return w
end

local function en_lookup(kind, w)
    w = en_strip_token(w)
    local G = Haidetrans_Grammar_EN or {}
    local pool = G[kind] or {}
    if pool[w] then return pool[w], w end
    local base = resolve_base("EN", w, kind == "Verb" or kind == "Noun")
    if pool[base] then return pool[base], base end
    local T = get_in_table("EN")
    if T.Exact and T.Exact[base] then return T.Exact[base], base end
    if T.Exact and T.Exact[w] then return T.Exact[w], w end
    return nil, base or w
end

local function en_noun(w, plural_hint)
    local z, base = en_lookup("Noun", w)
    if not z then z = en_lookup("Pronoun", w) end
    if not z then z = en_lookup("Det", w) end
    if not z then z = w end
    local lw = en_strip_token(w)
    local plural = plural_hint
    if plural == nil then
        if Haidetrans_Irregular and Haidetrans_Irregular.Noun and Haidetrans_Irregular.Noun[lw] then plural = true end
        if lw:match("s$") and not lw:match("ss$") then plural = true end
    end
    if plural and z ~= w and not z:find("们", 1, true) then
        if z == "玩家" or z == "坦克" or z == "治疗" or z == "输出" or z == "人" or z == "队友" then
            z = z .. "们"
        end
    end
    return z, base
end

local function en_verb(w)
    local z, base = en_lookup("Verb", w)
    if not z then z = w end
    return z, base
end

local function en_adj(w)
    local z, base = en_lookup("Adj", w)
    if not z then z = en_lookup("Adv", w) end
    if not z then z = w end
    return z, base
end

local EN_DET = { the=true, a=true, an=true, this=true, that=true, these=true, those=true,
   my=true, your=true, our=true, their=true }
local EN_BE = { is=true, are=true, was=true, were=true, be=true }
local EN_MODAL = { can="可以", could="可以", should="应该", must="必须", will="会", would="会", may="可以", might="可能" }
local EN_REL = { "who", "that", "which", "whom" }

local function en_drop_det(s)
    s = trim(tostring(s or ""))
    local first, rest = s:match("^([%w']+)%s+(.+)$")
    if first and EN_DET[first:lower()] then return rest end
    return s
end

local function en_obj_phrase(s)
    s = en_drop_det(s)
    if s == "" then return "" end
    local words = {}
    for w in s:gmatch("[%w']+") do words[#words+1] = w end
    if #words == 0 then return s end
    if #words == 1 then return en_noun(words[1]) end
    local noun = en_noun(words[#words])
    local mods = {}
    for i=1,#words-1 do
        local a = en_adj(words[i])
        if a and a ~= "" and a ~= words[i] then mods[#mods+1] = a end
    end
    if #mods > 0 then return table.concat(mods, "") .. "的" .. noun end
    return noun
end

local function en_clause_to_zh(clause)
    clause = trim(tostring(clause or "")):lower()
    clause = clause:gsub("%s+", " ")

    local first, rest = clause:match("^([%w']+)%s+(.+)$")
    if first then
        local f = first:lower()
        if f == "who" or f == "that" or f == "which" or f == "whom" then clause = rest end
    end
    first, rest = clause:match("^([%w']+)%s+(.+)$")
    if first and EN_BE[first:lower()] then clause = rest end
    first, rest = clause:match("^([%w']+)%s+(.+)$")
    if first and EN_MODAL[first:lower()] then clause = rest end
    first, rest = clause:match("^not%s+(.+)$")
    if first then clause = "不" .. first end

    local v, obj = clause:match("^([%w']+)%s+(.+)$")
    if v and obj then
        local zv = en_verb(v)
        local zo = en_obj_phrase(obj)
        if zv and zo and zv ~= v then return zv .. zo end
    end

    local adj = clause:match("^([%w']+)$")
    if adj then return en_adj(adj) end
    return clause
end

local function en_translate_relative_one(noun, clause)
    local zn = en_noun(noun)
    local zc = en_clause_to_zh(clause)
    if zc and zc ~= "" then return zc .. "的" .. zn end
    return zn
end

local function en_translate_vobj(please, modal, verb, obj)
    local zv = en_verb(verb)
    if not zv or zv == verb then
        local p = please or ""
        local m = modal or ""
        return p .. m .. verb .. " " .. obj
    end
    local prefix = ""
    if please and please ~= "" then prefix = "请" end
    if modal and modal ~= "" then prefix = prefix .. (EN_MODAL[trim(modal)] or "") end
    return prefix .. zv .. en_obj_phrase(obj)
end

local apply_en_comparatives

local function translate_en_grammar(s, traces)
    local before_all = s
    local G = Haidetrans_Grammar_EN or {}

    for pat, repl in pairs(G.Templates or {}) do
        local before = s
        if type(repl) == "function" then s = s:gsub(pat, repl) else s = s:gsub(pat, repl) end
        if before ~= s then traces[#traces+1] = "GrammarTemplate /" .. tostring(pat) .. "/ <- Chat_Grammar.lua" end
    end

    s = apply_en_comparatives(s, traces)

    for _, rel in ipairs(EN_REL) do
        s = s:gsub("%f[%w]the%s+([%w']+)%s+" .. rel .. "%s+([^%.%!%?,;]+)", function(noun, clause)
            return en_translate_relative_one(noun, clause)
        end)
        s = s:gsub("%f[%w]([%w']+)%s+" .. rel .. "%s+([^%.%!%?,;]+)", function(noun, clause)
            return en_translate_relative_one(noun, clause)
        end)
    end

    for be,_ in pairs(EN_BE) do
        s = s:gsub("%f[%w]([%w']+)%s+" .. be .. "%s+([%w']+)%f[%W]", function(subj, adj)
            return en_noun(subj) .. "很" .. en_adj(adj)
        end)
    end

    for modal,_ in pairs(EN_MODAL) do
        s = s:gsub("%f[%w]please%s+" .. modal .. "%s+([%w']+)%s+([^%.%!%?,;]+)", function(verb, obj)
            return en_translate_vobj("please", modal, verb, obj)
        end)
        s = s:gsub("%f[%w]" .. modal .. "%s+([%w']+)%s+([^%.%!%?,;]+)", function(verb, obj)
            return en_translate_vobj(nil, modal, verb, obj)
        end)
    end
    s = s:gsub("%f[%w]please%s+([%w']+)%s+([^%.%!%?,;]+)", function(verb, obj)
        return en_translate_vobj("please", nil, verb, obj)
    end)
    s = s:gsub("%f[%w]([%w']+)%s+([^%.%!%?,;]+)", function(verb, obj)
        return en_translate_vobj(nil, nil, verb, obj)
    end)

    if before_all ~= s then traces[#traces+1] = "GrammarEN sentence templates <- Core.lua" end
    return s
end

local function apply_common_wow_abbrev(s, traces)

    local before_all = s
    local map = {
        lfm = "招募队友",
        lfg = "找队伍",
        wts = "出售",
        wtb = "收购",
        wtt = "交换",
        pts = "密我",
    }
    local tokens = tokenize_chat(s)
    protect_slash_commands(tokens)
    for i=1,#tokens do
        if tokens[i].kind == "word" and not tokens[i].protected then
            local lead, core, tail = norm_token(tokens[i].v)
            local lc = core and core:lower() or nil
            local z = lc and map[lc] or nil
            if z then
                tokens[i].v = lead .. z .. tail
            end
        end
    end
    s = detokenize_chat(tokens)
    if before_all ~= s then traces[#traces+1] = "Common WoW abbreviation token replace <- Core.lua" end
    return s
end

local function apply_phrase_exact(lang, s, traces)
    local T = get_in_table(lang)
    local keys = {}
    for phrase, _ in pairs(T.PhraseExact) do
        keys[#keys+1] = phrase
    end
    table.sort(keys, function(a, b)
        if #a == #b then return a < b end
        return #a > #b
    end)

    for _, phrase in ipairs(keys) do
        local cn = T.PhraseExact[phrase]
        local pat = frontier_pat(phrase)
        local before = s
        s = s:gsub(pat, cn)
        if before ~= s then
            traces[#traces+1] = ("PhraseExact '%s' <- %s"):format(phrase, Haidetrans_Sources[lang].PhraseExact[phrase] or "?")
        end
    end
    return s
end

local function apply_phrase_pattern(lang, s, traces)
    local T = get_in_table(lang)
    for pat, repl in pairs(T.PhrasePattern) do
        local before = s
        if type(repl) == "function" then
            s = s:gsub(pat, repl)
        else
            s = s:gsub(pat, repl)
        end
        if before ~= s then
            traces[#traces+1] = ("PhrasePattern /%s/ <- %s"):format(pat, Haidetrans_Sources[lang].PhrasePattern[pat] or "?")
        end
    end
    return s
end

local function apply_pattern(lang, s, traces)
    local T = get_in_table(lang)
    for pat, repl in pairs(T.Pattern) do
        local before = s
        if type(repl) == "function" then
            s = s:gsub(pat, repl)
        else
            s = s:gsub(pat, repl)
        end
        if before ~= s then
            traces[#traces+1] = ("Pattern /%s/ <- %s"):format(pat, Haidetrans_Sources[lang].Pattern[pat] or "?")
        end
    end
    return s
end

local function is_decimal_number_text(x)
    return type(x) == "string" and x:find("%.") ~= nil
end

local function apply_en_special_token_rules(tokens, traces)

    for i=1,#tokens do
        if tokens[i].kind == "word" and not tokens[i].protected then
            local lead, core, tail = norm_token(tokens[i].v)
            if core then
                local lc = core:lower()
                local intnum = lc:match("^(%d+)min$")
                local decnum = lc:match("^(%d+%.%d+)min$")
                if intnum then
                    tokens[i].v = lead .. intnum .. "分钟" .. tail
                    traces[#traces+1] = "Special 'Nmin' integer -> N分钟 <- Core.lua"
                elseif decnum then
                    tokens[i].v = lead .. decnum .. "最低" .. tail
                    traces[#traces+1] = "Special 'N.min' decimal -> N最低 <- Core.lua"
                elseif lc == "min" then
                    local prev = nil
                    local j = i - 1
                    while j >= 1 do
                        if tokens[j].kind == "word" then prev = tokens[j].v; break end

                        j = j - 1
                    end
                    local _, pc, _ = norm_token(prev or "")
                    if pc and pc:match("^%d+$") then
                        tokens[i].v = lead .. "分钟" .. tail
                        traces[#traces+1] = "Special 'min' after integer -> 分钟 <- Core.lua"
                    else
                        tokens[i].v = lead .. "最低" .. tail
                        traces[#traces+1] = "Special 'min' -> 最低 <- Core.lua"
                    end
                end
            end
        end
    end
end

function apply_en_comparatives(s, traces)
    local before_all = s
    local simple = {
        better="更好", worse="更差", best="最好", worst="最差",
        cheaper="更便宜", cheapest="最便宜", expensive="贵", more="更", most="最",
        faster="更快", fastest="最快", slower="更慢", slowest="最慢",
        higher="更高", highest="最高", lower="更低", lowest="最低",
        harder="更难", hardest="最难", easier="更简单", easiest="最简单",
        safer="更安全", safest="最安全",
    }

    local function adj_cn(w)
        local a = en_adj(w)
        if a == w then return nil end
        return a
    end

    s = s:gsub("%f[%w]([%w']+)%s+is%s+([%w']+)%s+than%s+([^%.%!%?,;]+)", function(a, comp, b)
        local c = simple[comp:lower()]
        if c then return en_obj_phrase(a) .. "比" .. en_obj_phrase(b) .. c end
        return a .. " is " .. comp .. " than " .. b
    end)

    s = s:gsub("%f[%w]([%w']+)%s+has%s+([%w']+)%s+([%w']+)%s+than%s+([^%.%!%?,;]+)", function(a, comp, n, b)
        local c = simple[comp:lower()]
        local noun = en_noun(n)
        if c then return en_obj_phrase(a) .. "的" .. noun .. "比" .. en_obj_phrase(b) .. c end
        return a .. " has " .. comp .. " " .. n .. " than " .. b
    end)

    s = s:gsub("%f[%w]more%s+([%w']+)%f[%W]", function(adj)
        local z = adj_cn(adj)
        if z then return "更" .. z end
        return "more " .. adj
    end)
    s = s:gsub("%f[%w]most%s+([%w']+)%f[%W]", function(adj)
        local z = adj_cn(adj)
        if z then return "最" .. z end
        return "most " .. adj
    end)

    for w, z in pairs(simple) do
        s = s:gsub(frontier_pat(w), z)
    end

    if before_all ~= s then traces[#traces+1] = "Comparative/Superlative rules <- Core.lua" end
    return s
end

local HT_PREP_OBJECT_FALLBACK = {
    wall="墙", walls="墙",
    water="水",
    ground="地面", floor="地板",
    bridge="桥", door="门", gate="门", portal="传送门",
    boss="Boss", mob="小怪", mobs="小怪", add="小怪", adds="小怪",
    star="星星", skull="骷髅", cross="叉", square="方块", moon="月亮", diamond="菱形", triangle="三角",
    left="左边", right="右边", middle="中间", center="中间",
    room="房间", corner="角落", entrance="入口", exit="出口",
}

local function en_prep_object_to_zh(obj)
    obj = trim(tostring(obj or "")):lower()
    obj = obj:gsub("^the%s+", ""):gsub("^a%s+", ""):gsub("^an%s+", "")
    obj = trim(obj)
    if obj == "" then return "" end

    local phrase_map = {
        ["left side"] = "左边",
        ["right side"] = "右边",
        ["middle room"] = "中间房间",
        ["boss room"] = "Boss房间",
        ["raid entrance"] = "副本入口",
    }
    if phrase_map[obj] then return phrase_map[obj] end

    local zh = en_obj_phrase(obj)
    if zh and zh ~= "" and zh ~= obj then return zh end

    local direct = HT_PREP_OBJECT_FALLBACK[obj]
    if direct then return direct end

    local a, b = obj:match("^([%w']+)%s+([%w']+)$")
    if a and b then
        local bz = HT_PREP_OBJECT_FALLBACK[b] or en_obj_phrase(b)
        local az = en_adj(a)
        if bz and bz ~= "" and bz ~= b and az and az ~= "" and az ~= a then
            return az .. "的" .. bz
        elseif bz and bz ~= "" and bz ~= b then
            return bz
        end
    end

    return obj
end

local function apply_preposition_phrases(s, lang, traces)
    if lang ~= "EN" then return s end
    local before_all = s

    local fixed = {
        ["stack on star"] = "到星星集合",
        ["stack on skull"] = "到骷髅集合",
        ["stack on me"] = "到我这里集合",
        ["spread out"] = "分散",
    }
    for k, v in pairs(fixed) do
        s = s:gsub(frontier_pat(k), v)
    end

    local function repl_front(obj)
        obj = en_prep_object_to_zh(obj)
        if obj == "" then return "在前面" end
        return "在" .. obj .. "前面"
    end
    local function repl_of(fmt)
        return function(obj)
            obj = en_prep_object_to_zh(obj)
            if obj == "" then return "" end
            return fmt:format(obj)
        end
    end

    s = s:gsub("%f[%w]in%s+front%s+of%s+the%s+([%w']+)%f[%W]", repl_front)
    s = s:gsub("%f[%w]in%s+front%s+of%s+a%s+([%w']+)%f[%W]", repl_front)
    s = s:gsub("%f[%w]in%s+front%s+of%s+an%s+([%w']+)%f[%W]", repl_front)
    s = s:gsub("%f[%w]in%s+front%s+of%s+([%w']+)%f[%W]", repl_front)

    local two_word_objects = { "left side", "right side", "boss room", "middle room", "raid entrance" }
    local prep_fmt = {
        ["on"] = "在%s上",
        ["in"] = "在%s里",
        ["inside"] = "在%s里面",
        ["under"] = "在%s下面",
        ["below"] = "在%s下面",
        ["behind"] = "在%s后面",
        ["near"] = "在%s附近",
        ["beside"] = "在%s旁边",
        ["around"] = "在%s周围",
        ["at"] = "在%s",
        ["to"] = "到%s",
        ["from"] = "从%s",
    }

    for prep, fmt in pairs(prep_fmt) do
        for _, obj in ipairs(two_word_objects) do
            local objpat = obj:gsub("%s+", "%%s+")
            s = s:gsub("%f[%w]" .. prep .. "%s+the%s+" .. objpat .. "%f[%W]", fmt:format(en_prep_object_to_zh(obj)))
            s = s:gsub("%f[%w]" .. prep .. "%s+" .. objpat .. "%f[%W]", fmt:format(en_prep_object_to_zh(obj)))
        end
    end

    for prep, fmt in pairs(prep_fmt) do
        local fn = repl_of(fmt)
        s = s:gsub("%f[%w]" .. prep .. "%s+the%s+([%w']+)%f[%W]", fn)
        s = s:gsub("%f[%w]" .. prep .. "%s+a%s+([%w']+)%f[%W]", fn)
        s = s:gsub("%f[%w]" .. prep .. "%s+an%s+([%w']+)%f[%W]", fn)
        s = s:gsub("%f[%w]" .. prep .. "%s+([%w']+)%f[%W]", fn)
    end

    if before_all ~= s and traces then
        traces[#traces+1] = "EN preposition phrase templates <- Core.lua"
    end
    return s
end

local function disambiguate_nearby(lang, s, traces)
    local T = get_in_table(lang)
    if not T.Ambiguous then return s end

    local tokens = tokenize_chat(s)
    protect_slash_commands(tokens)

    if lang == "EN" then apply_en_special_token_rules(tokens, traces) end

    local cores = {}
    for i=1,#tokens do
        if tokens[i].kind == "word" and not tokens[i].protected then
            local _, c, _ = norm_token(tokens[i].v)
            cores[i] = (c and c ~= "") and c:lower() or nil
        else
            cores[i] = nil
        end
    end

    local WINDOW = 5
    if HaidetransDB and HaidetransDB.grammar and tonumber(HaidetransDB.grammar.contextWindow) then
        WINDOW = tonumber(HaidetransDB.grammar.contextWindow)
    end
    for i=1,#tokens do
        if tokens[i].kind == "word" and not tokens[i].protected and cores[i] then
            local lead, core, tail = norm_token(tokens[i].v)
            local w = core:lower()
            local base = resolve_base(lang, w, true)
            local rule = T.Ambiguous[base]
            if rule then

                local ctx = {}
                for j=math.max(1,i-WINDOW), math.min(#tokens,i+WINDOW) do
                    if j ~= i and cores[j] then
                        local raw = cores[j]
                        ctx[raw] = true
                        local rb = resolve_base(lang, raw, false)
                        ctx[rb] = true
                    end
                end

                local chosen = nil
                if type(rule[1]) == "table" then
                    for _, r in ipairs(rule) do
                        if type(r.when) == "table" then
                            for _, cue in ipairs(r.when) do
                                if ctx[cue] then
                                    chosen = r.to
                                    break
                                end
                            end
                        end
                        if chosen then break end
                    end
                    if not chosen then chosen = rule.default end
                else
                    chosen = rule.default
                end

                if chosen and chosen ~= "" then
                    tokens[i].v = lead .. chosen .. tail
                    traces[#traces+1] = ("Ambiguous '%s'(%s) -> '%s' <- %s"):format(
                        w, base, chosen, Haidetrans_Sources[lang].Ambiguous[base] or Haidetrans_Sources[lang].Ambiguous[w] or "?"
                    )
                end
            end
        end
    end

    return detokenize_chat(tokens)
end

local function apply_exact(lang, s, traces)
    local T = get_in_table(lang)
    local tokens = tokenize_chat(s)
    protect_slash_commands(tokens)

    for i=1,#tokens do
        if tokens[i].kind == "word" and not tokens[i].protected then
            local lead, core, tail = norm_token(tokens[i].v)
            if core and core ~= "" then
                local w = core:lower()
                local base = resolve_base(lang, w, false)
                local cn = (T.Exact and T.Exact[base]) or (T.Exact and T.Exact[w])
                local source = Haidetrans_Sources[lang].Exact[base] or Haidetrans_Sources[lang].Exact[w] or "?"

                if (not cn or cn == "") and lang == "EN" and Haidetrans_Grammar_EN then
                    local order = {"Noun", "Verb", "Adj", "Adv", "Pronoun", "Det", "Prep"}
                    for _, kind in ipairs(order) do
                        local pool = Haidetrans_Grammar_EN[kind] or {}
                        cn = pool[base] or pool[w]
                        if cn and cn ~= "" then
                            source = "Chat_Grammar.lua:" .. kind
                            break
                        end
                    end
                end

                if cn and cn ~= "" then
                    local before = tokens[i].v
                    tokens[i].v = lead .. cn .. tail
                    if before ~= tokens[i].v then
                        traces[#traces+1] = ("Exact '%s'(%s) <- %s"):format(w, base, source)
                    end
                end
            end
        end
    end

    return detokenize_chat(tokens)
end

local function apply_prefix(lang, s, traces)
    local T = get_in_table(lang)
    for pfx, cn in pairs(T.Prefix) do
        local before = s
        s = s:gsub("^%s*" .. pfx, cn)
        if before ~= s then
            traces[#traces+1] = ("Prefix '%s' <- %s"):format(pfx, Haidetrans_Sources[lang].Prefix[pfx] or "?")
        end
    end
    return s
end

local function apply_filter(lang, s, traces)
    local T = get_in_table(lang)
    for w, cn in pairs(T.Filter) do
        local before = s
        s = s:gsub(w, cn)
        if before ~= s then
            traces[#traces+1] = ("Filter '%s' <- %s"):format(w, Haidetrans_Sources[lang].Filter[w] or "?")
        end
    end
    return s
end

local function translate_incoming(lang, msg_lower)
    local traces = {}
    local out = msg_lower

    out = apply_common_wow_abbrev(out, traces)

    out = apply_phrase_exact(lang, out, traces)
    out = apply_phrase_pattern(lang, out, traces)
    if lang == "EN" then

        out = apply_preposition_phrases(out, lang, traces)
        out = translate_en_grammar(out, traces)
    end
    out = apply_pattern(lang, out, traces)
    out = disambiguate_nearby(lang, out, traces)
    out = apply_exact(lang, out, traces)
    out = apply_prefix(lang, out, traces)
    out = apply_filter(lang, out, traces)
    return out, traces
end

local apply_en_question_particle

local function ht_print(msg)
    if DEFAULT_CHAT_FRAME then DEFAULT_CHAT_FRAME:AddMessage(msg) else print(msg) end
end

local function debug_active_lang()
    normalize_lang_mode()
    if HaidetransDB.lang and HaidetransDB.lang.auto then return "AUTO" end
    return (HaidetransDB.lang and HaidetransDB.lang.sourceLang) or "EN"
end

local function debug_candidates_str(w)
    local cands = lemma_candidates(w)
    return table.concat(cands, ",")
end

local function debug_lookup_one_word(lang, raw)
    lang = tostring(lang or "EN"):upper()
    if lang == "AUTO" then lang = (HaidetransDB.lang and HaidetransDB.lang.sourceLang) or "EN" end
    if lang ~= "EN" and lang ~= "ES" and lang ~= "RU" then lang = "EN" end
    raw = trim(tostring(raw or "")):lower()
    local lead, core, tail = norm_token(raw)
    local w = (core and core ~= "") and core:lower() or raw
    local T = get_in_table(lang)
    local hits = {}
    local function add_hit(kind, key, val, src)
        hits[#hits+1] = kind .. "[" .. tostring(key) .. "]=" .. tostring(val) .. " <- " .. tostring(src or "?")
    end

    local baseExact = resolve_base(lang, w, false)
    local baseAmbig = resolve_base(lang, w, true)
    if T.Exact then
        if T.Exact[w] then add_hit("Exact", w, T.Exact[w], Haidetrans_Sources[lang].Exact[w]) end
        if baseExact ~= w and T.Exact[baseExact] then add_hit("Exact/base", baseExact,
           T.Exact[baseExact], Haidetrans_Sources[lang].Exact[baseExact]) end
    end
    if T.Ambiguous then
        if T.Ambiguous[w] then add_hit("Ambiguous", w, "context rule", Haidetrans_Sources[lang].Ambiguous[w]) end
        if baseAmbig ~= w and T.Ambiguous[baseAmbig] then add_hit("Ambiguous/base", baseAmbig,
           "context rule", Haidetrans_Sources[lang].Ambiguous[baseAmbig]) end
    end
    if lang == "EN" and Haidetrans_Grammar_EN then
        local order = {"Noun", "Verb", "Adj", "Adv", "Pronoun", "Det", "Prep", "RelativePronoun"}
        for _, kind in ipairs(order) do
            local pool = Haidetrans_Grammar_EN[kind] or {}
            if pool[w] then add_hit("Grammar." .. kind, w, pool[w], "Chat_Grammar.lua") end
            if baseExact ~= w and pool[baseExact] then add_hit("Grammar." .. kind .. "/base",
               baseExact, pool[baseExact], "Chat_Grammar.lua") end
        end
    end

    ht_print("|cff88cceeHT word|r lang=" .. lang
        .. " raw=" .. tostring(raw)
        .. " core=" .. tostring(w)
        .. " candidates=" .. debug_candidates_str(w))
    if #hits == 0 then
        ht_print("|cffff7777HT word|r MISS: 没有在 Exact/Ambiguous/Grammar 里命中。检查拼写、加载顺序，或是否被斜线命令/玩家名保护。")
    else
        for i=1,math.min(#hits, 12) do ht_print("|cff88cceeHT word|r " .. hits[i]) end
        if #hits > 12 then ht_print("|cff88cceeHT word|r ...还有 " .. tostring(#hits-12) .. " 条") end
    end
end

local function debug_line_detail(sample)
    sample = tostring(sample or "")
    local lower = sample:lower()
    local lang = detect_incoming_lang("CHAT_MSG_SAY", lower) or "EN"
    local out, traces = translate_incoming(lang, lower)
    if lang == "EN" then out = apply_en_question_particle(out, sample, traces) end
    ht_print("|cff88cceeHT line|r lang=" .. tostring(lang) .. " in=" .. sample)
    ht_print("|cff88cceeHT line|r out=" .. tostring(out))
    if traces and #traces > 0 then
        for i=1,math.min(#traces, 16) do ht_print("|cff88cceeHT trace|r " .. traces[i]) end
        if #traces > 16 then ht_print("|cff88cceeHT trace|r ...还有 " .. tostring(#traces-16) .. " 条") end
    else
        ht_print("|cffff7777HT trace|r no translation rule matched")
    end

    local tokens = tokenize_chat(lower)
    protect_slash_commands(tokens)
    local shown = 0
    for i=1,#tokens do
        if tokens[i].kind == "word" then
            shown = shown + 1
            local _, core = norm_token(tokens[i].v)
            if tokens[i].protected then
                ht_print("|cffaaaaaaHT token|r " .. tostring(core) .. " = protected slash command")
            else
                local T = get_in_table(lang)
                local w = (core or ""):lower()
                local base = resolve_base(lang, w, false)
                local cn = (T.Exact and (T.Exact[base] or T.Exact[w]))
                local src = (
                    Haidetrans_Sources[lang].Exact
                    and (
                        Haidetrans_Sources[lang].Exact[base]
                        or Haidetrans_Sources[lang].Exact[w]
                    )
                ) or "?"
                if (not cn or cn == "") and lang == "EN" then
                    local order = {"Noun", "Verb", "Adj", "Adv", "Pronoun", "Det", "Prep"}
                    for _, kind in ipairs(order) do
                        local pool = Haidetrans_Grammar_EN[kind] or {}
                        cn = pool[base] or pool[w]
                        if cn and cn ~= "" then src = "Chat_Grammar.lua:" .. kind; break end
                    end
                end
                if cn and cn ~= "" then
                    ht_print("|cff88cceeHT token|r " .. tostring(w) .. " -> " .. tostring(cn) .. " <- " .. tostring(src))
                else
                    ht_print("|cffff7777HT token|r " .. tostring(w) .. " MISS candidates=" .. debug_candidates_str(w))
                end
            end
            if shown >= 20 then break end
        end
    end
end

local ORIG_PREFIX = "haidet:orig:"
local orig_store = {}

local function add_original_link(translated, original)
    local id = tostring(time()) .. ":" .. tostring(math.random(100000,999999))
    orig_store[id] = original
    return translated .. " |H" .. ORIG_PREFIX .. id .. "|h[原文]|h"
end

local old_SetItemRef = SetItemRef
SetItemRef = function(link, text, button, chatFrame)
    if link and link:sub(1, #ORIG_PREFIX) == ORIG_PREFIX then
        local id = link:sub(#ORIG_PREFIX+1)
        local orig = orig_store[id]
        if orig then
            GameTooltip:SetOwner(UIParent, "ANCHOR_CURSOR")
            GameTooltip:ClearLines()
            GameTooltip:AddLine("原文", 0.8, 0.9, 1.0)
            GameTooltip:AddLine(orig, 1, 1, 1, true)
            GameTooltip:Show()
        end
        return
    end
    return old_SetItemRef(link, text, button, chatFrame)
end

local function ht_pattern_escape(s)
    return (tostring(s or ""):gsub("([%%%^%$%(%)%%.%[%]%*%+%-%?])", "%%%1"))
end

local function ht_ascii_case_pat(s)
    local out = {}
    s = tostring(s or "")
    for i=1,#s do
        local c = s:sub(i,i)
        if c:match("%a") then
            out[#out+1] = "[" .. c:lower() .. c:upper() .. "]"
        else
            out[#out+1] = ht_pattern_escape(c)
        end
    end
    return table.concat(out, "")
end

local function protect_slash_command_segments(msg)
    local segs, idx = {}, 0
    local function push(seg)
        idx = idx + 1
        segs[idx] = seg
        return "\29" .. idx .. "\29"
    end

    local commands = { "whisper", "reply", "party", "raid", "guild", "officer", "target",
       "tar", "cast", "use", "script", "run", "macro", "say", "yell", "rw", "w", "r", "p",
       "s", "y", "g", "o", "m" }
    for _, cmd in ipairs(commands) do
        local pat = "/" .. ht_ascii_case_pat(cmd) .. "%f[%W]"
        msg = msg:gsub(pat, function(m) return push(m) end)
    end
    return msg, segs
end

local function restore_slash_command_segments(msg, segs)
    if not segs then return msg end
    return msg:gsub("\29(%d+)\29", function(n) return segs[tonumber(n)] or "" end)
end

local function collect_group_names(author)
    local names, seen = {}, {}
    local function add(n)
        if type(n) ~= "string" or n == "" then return end
        local short = n:match("^([^%-]+)") or n
        if short ~= "" and not seen[short] then
            seen[short] = true
            names[#names+1] = short
        end
    end
    if author then add(author) end
    if GetNumRaidMembers and GetNumRaidMembers() and GetNumRaidMembers() > 0 then
        for i=1,GetNumRaidMembers() do add(UnitName("raid" .. i)) end
    elseif GetNumPartyMembers and GetNumPartyMembers() and GetNumPartyMembers() > 0 then
        add(UnitName("player"))
        for i=1,GetNumPartyMembers() do add(UnitName("party" .. i)) end
    end
    table.sort(names, function(a,b) return #a > #b end)
    return names
end

local function protect_group_names(msg, author)
    local segs, idx = {}, 0
    local function push(seg)
        idx = idx + 1
        segs[idx] = seg
        return "\30" .. idx .. "\30"
    end
    local names = collect_group_names(author)
    for _, name in ipairs(names) do
        if #name >= 2 then
            local pat = "%f[%w]" .. ht_ascii_case_pat(name) .. "%f[%W]"
            msg = msg:gsub(pat, function(m) return push(m) end)
        end
    end
    return msg, segs
end

local function restore_group_names(msg, segs)
    if not segs then return msg end
    return msg:gsub("\30(%d+)\30", function(n) return segs[tonumber(n)] or "" end)
end

local function ht_ends_with_question_particle(s)
    s = trim(tostring(s or ""))

    if s:find("吗%?%s*$") or s:find("吗？%s*$") then return true end
    if s:find("呢%?%s*$") or s:find("呢？%s*$") then return true end
    if s:find("哪%?%s*$") or s:find("哪？%s*$") then return true end
    if s:find("谁%?%s*$") or s:find("谁？%s*$") then return true end
    if s:find("什么%?%s*$") or s:find("什么？%s*$") then return true end
    return false
end

apply_en_question_particle = function(out, original, traces)
    if type(out) ~= 'string' or type(original) ~= 'string' then
        return out
    end
    if not original:find('%?') then return out end
    local before = out
    out = trim(out)
    out = out:gsub('吗%?%s*$', '吗？')
    out = out:gsub('呢%?%s*$', '呢？')
    out = out:gsub('哪%?%s*$', '哪？')
    out = out:gsub('什么%?%s*$', '什么？')
    out = out:gsub('%?%s*$', '？')
    if traces and before ~= out then
        traces[#traces + 1] = 'Question punctuation normalized'
    end
    return out
end

local function apply_case_sensitive_before_lower(s)
    s = s:gsub("%f[%w]AH%f[%W]", "拍卖行")
    s = s:gsub("%f[%w]ah%f[%W]", "啊")
    s = s:gsub("%f[%w]xD%f[%W]", "哈哈")
    s = s:gsub("%f[%w]xd%f[%W]", "小D")
    s = s:gsub("%f[%w]May%f[%W]", "五月")
    s = s:gsub("%f[%w]China%f[%W]", "中国")
    s = s:gsub("%f[%w]Chinese%f[%W]", "中国人")
    s = s:gsub("%f[%w]UP%f[%W]", "乌特加德之巅")
	s = s:gsub("%f[%w]WOW%f[%W]", "哇")
	s = s:gsub("%f[%w]RL%f[%W]", "团长")
	s = s:gsub("%f[%w]OH%f[%W]", "副手")
	s = s:gsub("%f[%w]STACK%f[%W]", "每组")
	s = s:gsub("%f[%w]HOT%f[%W]", "持续治疗")
    return s
end

local function incoming_filter(self, event, msg, author, ...)
    if not HaidetransDB.enabled then return false end
    local evt = event:match("CHAT_MSG_(.+)") or event
    if not is_channel_enabled(evt, ...) then return false end

    if HaidetransDB.skipIfContains and msg:find(HaidetransDB.skipIfContains, 1, true) then
        return false
    end

    if contains_chinese(msg) and not msg:find("[%aА-Яа-яЁё]") then
       return false
    end

    if not msg:find("[%aА-Яа-яЁё]") then return false end

    local perf
    if Haidetrans_Perf and Haidetrans_Perf.Enabled() then
        perf = Haidetrans_Perf
    end
    local pipelineStart = perf and perf.Start()
    local protected, segs = protect_segments(msg)

    local protected_names, name_segs = protect_group_names(protected, author)
    local protected_slash, slash_segs = protect_slash_command_segments(protected_names)
    protected_slash = apply_case_sensitive_before_lower(protected_slash)

    local lower = protected_slash:lower()
    local lang = detect_incoming_lang(event, lower)
    if not lang then return false end

    local out_lower, traces
    if lang == "EN" and Haidetrans_V12 and Haidetrans_V12.Translate then

        local engineStart = perf and perf.Start()
        local ok, result = pcall(Haidetrans_V12.Translate, apply_case_sensitive_before_lower(protected_names), evt)
        if perf then perf.Record("engine", engineStart) end
        if ok then
            out_lower = result

            traces = HaidetransDB.debug.showSource and {} or nil
        else
            if HaidetransDB.debug and HaidetransDB.debug.showSource then
                print("|cffff5555HaideTrans|r: "..tostring(result))
            end
            if not Haidetrans_FallbackLexiconReady then
                local data = Haidetrans_V12_Data
                if data and data.words then
                    local exact = Haidetrans_In_EN.Exact
                    for k, v in pairs(data.words) do
                        if exact[k] == nil then exact[k] = v end
                    end
                    local phraseExact = Haidetrans_In_EN.PhraseExact
                    for _, pair in ipairs(data.phrases or {}) do
                        if phraseExact[pair[1]] == nil then
                            phraseExact[pair[1]] = pair[2]
                        end
                    end
                    Haidetrans_FallbackLexiconReady = true
                end
            end
            out_lower, traces = translate_incoming(lang, lower)
        end
    else
        out_lower, traces = translate_incoming(lang, lower)
    end

    local out = restore_slash_command_segments(out_lower, slash_segs)
    out = restore_group_names(out, name_segs)
    out = restore_segments(out, segs)

    if lang == "EN" then
        out = apply_en_question_particle(out, msg, traces)
    end

    if out == msg or out == msg:lower() or not contains_chinese(out) then
        if perf then perf.Record("pipeline", pipelineStart) end
        return false
    end

    out = add_original_link(out, msg)
    if perf then perf.Record("pipeline", pipelineStart) end

    debug_trace_print(traces)
    return false, out, author, ...
end

function Haidetrans_ToggleTranslation()
    if type(HaidetransDB) ~= "table" then
        HaidetransDB = {}
    end
    HaidetransDB.enabled = not (HaidetransDB.enabled ~= false)
    if HaidetransSettingsPanel and HaidetransSettingsPanel.enabledCheck then
        HaidetransSettingsPanel.enabledCheck:SetChecked(
            HaidetransDB.enabled
        )
    end
    print("|cff88cceeHaidetrans|r: 聊天翻译"
        .. (HaidetransDB.enabled and "已开启" or "已关闭"))
    return HaidetransDB.enabled
end

SLASH_HAIDETRANS1 = "/ht"
SlashCmdList["HAIDETRANS"] = function(msg)
    msg = trim((msg or ""):lower())
    normalize_lang_mode()

    if msg == "on" or msg == "enable" then
        HaidetransDB.enabled = true
        print("|cff88cceeHaidetrans|r: 翻译已开启")
        return
    elseif msg == "off" or msg == "disable" then
        HaidetransDB.enabled = false
        print("|cff88cceeHaidetrans|r: 翻译已关闭")
        return
    elseif msg == "toggle" or msg == "t" then
        Haidetrans_ToggleTranslation()
        return
    elseif msg == "en" or msg == "english" or msg == "lang en" then
        set_source_lang("EN")
        print("|cff88cceeHaidetrans|r: 输入语言 = 英语，西语翻译已互斥关闭")
        return
    elseif msg == "es" or msg == "spanish" or msg == "lang es" then
        set_source_lang("ES")
        print("|cff88cceeHaidetrans|r: 输入语言 = 西班牙语，英语翻译已互斥关闭")
        return
    elseif msg == "ru" or msg == "russian" or msg == "lang ru" then
        set_source_lang("RU")
        print("|cff88cceeHaidetrans|r: 输入语言 = 俄语")
        return
    elseif msg == "auto" or msg == "lang auto" then
        HaidetransDB.lang.auto = true
        print("|cff88cceeHaidetrans|r: 输入语言 = 自动识别 EN/ES/RU")
        return
    elseif msg == "manual" then
        HaidetransDB.lang.auto = false
        print("|cff88cceeHaidetrans|r: 输入语言 = 手动模式 " .. tostring(HaidetransDB.lang.sourceLang))
        return
    elseif msg == "status" or msg == "" then
        print("|cff88cceeHaidetrans|r: 翻译="
            .. (HaidetransDB.enabled and "开启" or "关闭")
            .. ", 模式=" .. (HaidetransDB.lang.auto and "自动" or "手动")
            .. ", 输入语言=" .. tostring(HaidetransDB.lang.sourceLang))
        print("|cff88cceeHaidetrans|r: Grammar_EN="
            .. tostring(Haidetrans and Haidetrans.GrammarENLoaded)
            .. ", words=" .. tostring(Haidetrans and Haidetrans.GrammarENWordCount)
            .. ", templates=" .. tostring(Haidetrans and Haidetrans.GrammarENTemplateCount))
        return
    elseif msg == "check" or msg == "check grammar" or msg == "grammar" then
        print("|cff88cceeHaidetrans|r: Grammar_EN loaded=" .. tostring(Haidetrans and Haidetrans.GrammarENLoaded))
        print("|cff88cceeHaidetrans|r: Grammar_EN words="
            .. tostring(Haidetrans and Haidetrans.GrammarENWordCount)
            .. ", templates=" .. tostring(Haidetrans and Haidetrans.GrammarENTemplateCount))
        print("|cff88cceeHaidetrans|r: need="
            .. tostring(Haidetrans_Grammar_EN
                and Haidetrans_Grammar_EN.Verb
                and Haidetrans_Grammar_EN.Verb["need"])
            .. ", healer="
            .. tostring(Haidetrans_Grammar_EN
                and Haidetrans_Grammar_EN.Noun
                and Haidetrans_Grammar_EN.Noun["healer"]))
        return
    elseif msg:match("^debug%s+word%s+(.+)") then
        local rest = msg:match("^debug%s+word%s+(.+)") or ""
        local a, b = rest:match("^(%a%a)%s+(.+)$")
        if a and b and (a == "en" or a == "es" or a == "ru") then
            debug_lookup_one_word(a:upper(), b)
        else
            debug_lookup_one_word((HaidetransDB.lang and HaidetransDB.lang.sourceLang) or "EN", rest)
        end
        return
    elseif msg:match("^debug%s+line%s+(.+)") then
        local sample = msg:match("^debug%s+line%s+(.+)") or ""
        debug_line_detail(sample)
        return
    elseif msg:match("^debug") then
        local sw = msg:match("^debug%s+(%a+)")
        if sw == "on" then HaidetransDB.debug.showSource = true end
        if sw == "off" then HaidetransDB.debug.showSource = false end
        print("|cff88cceeHaidetrans|r: debug.showSource = " .. tostring(HaidetransDB.debug.showSource))
        print("|cff88cceeHaidetrans|r: 详细调试: /ht debug word need, /ht debug word en need, /ht debug line need healer")
        return
    elseif msg == "quiet" then
        HaidetransDB.debug.showSource = false
        HaidetransDB.perf = HaidetransDB.perf or {}
        HaidetransDB.perf.enabled = false
        print("|cff88cceeHaidetrans|r: 调试与实时计时已关闭")
    elseif msg == "perf" or msg:match("^perf%s+") then
        if Haidetrans_Perf then Haidetrans_Perf.Command(msg) end
        return
    elseif msg:match("^test%s+(.+)") then
        local sample = msg:match("^test%s+(.+)") or ""
        local lower = sample:lower()
        local lang = detect_incoming_lang("CHAT_MSG_SAY", lower) or "EN"
        local out, traces
        if lang == "EN" and Haidetrans_V12 then
            out = Haidetrans_V12.Translate(sample, "SAY")
            traces = {}
        else
            out, traces = translate_incoming(lang, lower)
            if lang == "EN" then out = apply_en_question_particle(out, sample, traces) end
        end
        print("|cff88cceeHaidetrans test|r lang=" .. tostring(lang) .. " => " .. tostring(out))
        if traces and #traces > 0 then
            for i=1,math.min(#traces, 8) do print("|cff88cceeHT trace|r " .. traces[i]) end
        else
            print("|cff88cceeHT trace|r no translation rule matched")
        end
        return
    elseif msg == "zh" or msg == "compose" or msg == "send"
        or msg == "reply" or msg == "quick" then
        if Haidetrans_OpenCompose then
            Haidetrans_OpenCompose()
        else
            print("|cffff7777HaideTrans|r: 快捷回复模块未加载，请核对插件文件。")
        end
        return
    elseif msg == "ui" or msg == "config" then
        if Haidetrans_OpenSettings then Haidetrans_OpenSettings() end
        return
    else
        print("|cff88cceeHaidetrans|r commands:"
            .. " /ht on|off|toggle, /ht en|es|ru, /ht auto|manual,"
            .. " /ht status|check, /ht debug on|off,"
            .. " /ht debug word <word>, /ht debug line <text>,"
            .. " /ht test <text>, /ht quick, /htr, /ht ui, /ht quiet, /ht perf")
    end
end

local f = CreateFrame("Frame")
f:RegisterEvent("ADDON_LOADED")

local ht_initialized = false
f:SetScript("OnEvent", function(_, event, ...)
    if event == "ADDON_LOADED" and not ht_initialized then
        local addonName = ...
        if tostring(addonName or ""):lower() ~= "haidetrans" then return end
        ht_initialized = true
        f:UnregisterEvent("ADDON_LOADED")
        init_db()
        normalize_lang_mode()
        if not HaidetransDB.bindingDefaultInitialized then
            HaidetransDB.bindingDefaultInitialized = true
            if type(GetBindingKey) == "function"
                and type(GetBindingAction) == "function"
                and type(SetBinding) == "function"
                and not GetBindingKey("HAIDETRANS_TOGGLE") then
                local key = "CTRL-SHIFT-T"
                local existing = GetBindingAction(key)
                if not existing or existing == "" or existing == "UNKNOWN" then
                    if SetBinding(key, "HAIDETRANS_TOGGLE")
                        and type(SaveBindings) == "function" then
                        local set = type(GetCurrentBindingSet) == "function"
                            and GetCurrentBindingSet() or 1
                        SaveBindings(set)
                    end
                end
            end
        end
        if not HaidetransDB.bindingQuickDefaultInitialized then
            HaidetransDB.bindingQuickDefaultInitialized = true
            if type(GetBindingKey) == "function"
                and type(GetBindingAction) == "function"
                and type(SetBinding) == "function"
                and not GetBindingKey("HAIDETRANS_QUICK_REPLY") then
                local key = "CTRL-SHIFT-R"
                local existing = GetBindingAction(key)
                if not existing or existing == "" or existing == "UNKNOWN" then
                    if SetBinding(key, "HAIDETRANS_QUICK_REPLY")
                        and type(SaveBindings) == "function" then
                        local set = type(GetCurrentBindingSet) == "function"
                            and GetCurrentBindingSet() or 1
                        SaveBindings(set)
                    end
                end
            end
        end
        if Haidetrans_CreateSettings then Haidetrans_CreateSettings() end

        local events = {
            "CHAT_MSG_SAY","CHAT_MSG_YELL","CHAT_MSG_PARTY","CHAT_MSG_PARTY_LEADER","CHAT_MSG_RAID",
              "CHAT_MSG_RAID_LEADER",
            "CHAT_MSG_GUILD","CHAT_MSG_OFFICER","CHAT_MSG_WHISPER","CHAT_MSG_WHISPER_INFORM",
              "CHAT_MSG_CHANNEL","CHAT_MSG_EMOTE","CHAT_MSG_BATTLEGROUND","CHAT_MSG_BATTLEGROUND_LEADER",
              "CHAT_MSG_RAID_WARNING",
        }
        for _,ev in ipairs(events) do
            ChatFrame_AddMessageEventFilter(ev, incoming_filter)
        end
        return
    end
end)

SLASH_HAIDETRANSQUICK1 = "/htr"
SlashCmdList["HAIDETRANSQUICK"] = function()
    if Haidetrans_OpenCompose then
        Haidetrans_OpenCompose()
    else
        print("|cffff7777HaideTrans|r: 快捷回复模块未加载，请核对插件文件。")
    end
end
