Haidetrans_Perf = Haidetrans_Perf or {}
local M = Haidetrans_Perf
local MAX_SAMPLES = 5000

local function clock_ms()
    if type(debugprofilestop) == "function" then return debugprofilestop() end
    if type(GetTime) == "function" then return GetTime() * 1000 end
    return nil
end

local function say(s)
    print("|cff88cceeHaideTrans Perf|r: " .. tostring(s))
end

local function fresh()
    return {n=0, total=0, minimum=nil, maximum=0, samples={}, nextIndex=1}
end
M.stats = M.stats or {engine=fresh(), pipeline=fresh()}

function M.Enabled()
    return type(HaidetransDB)=="table" and type(HaidetransDB.perf)=="table" and HaidetransDB.perf.enabled == true
end
function M.Start()
    if not M.Enabled() then return nil end
    return clock_ms()
end
local function add(st, elapsed)
    if type(elapsed) ~= "number" or elapsed < 0 or elapsed > 60000 then return end
    st.n = st.n + 1
    st.total = st.total + elapsed
    if st.minimum == nil or elapsed < st.minimum then st.minimum = elapsed end
    if elapsed > st.maximum then st.maximum = elapsed end
    st.samples[st.nextIndex] = elapsed
    st.nextIndex = (st.nextIndex % MAX_SAMPLES) + 1
end
function M.Record(kind, started)
    if started == nil then return end
    local stopped = clock_ms()
    if stopped == nil then return end
    local st = M.stats[kind]
    if st then add(st, stopped - started) end
end

local function percentile(sorted, p)
    if #sorted == 0 then return 0 end
    return sorted[math.max(1, math.min(#sorted, math.ceil(p * #sorted)))]
end
local function show_stats(name, st)
    if not st or st.n == 0 then say(name .. ": 没有记录；先运行 /ht perf on，并接收需要翻译的聊天消息") return end
    local ordered = {}
    for i=1,#st.samples do ordered[i] = st.samples[i] end
    table.sort(ordered)
    local avg = st.total / st.n
    say(string.format("%s: 总计 %d 条，累计 %.3f ms，平均 %.3f ms",name,st.n,st.total,avg))
    say(string.format("%s: 最小 %.3f / P50 %.3f / P95 %.3f / P99 %.3f / 最大 %.3f ms",name,
      st.minimum or 0,percentile(ordered,.50),percentile(ordered,.95),percentile(ordered,
      .99),st.maximum))
    if st.n > #ordered then say(name .. ": 分位数统计最近 " .. #ordered .. " 条；平均值统计全部消息") end
end
function M.Stats()
    if type(debugprofilestop) ~= "function" then
        say("提示：debugprofilestop 不可用，已尝试 GetTime（分辨率可能不足以准确测量毫秒以下耗时）")
    end
    say("引擎 = 英文→中文翻译函数；处理链 = 聊天过滤器内预处理、翻译与输出恢复，不含聊天框渲染或网络延迟")
    show_stats("引擎",M.stats.engine)
    show_stats("处理链",M.stats.pipeline)
end
function M.Reset()
    M.stats = {engine=fresh(), pipeline=fresh()}
    say("计时统计已清零")
end

local function benchmark(repeats, msg)
    if not (Haidetrans_V12 and type(Haidetrans_V12.Translate)=="function") then
        say("当前没有可用的英文→中文翻译引擎")
        return
    end
    if clock_ms()==nil then say("找不到可用计时器（debugprofilestop / GetTime）") return end
    local n = math.max(1,math.min(500,tonumber(repeats) or 100))
    local text = (msg and msg ~= "") and msg or "LFM 10 ICC"
    for i=1,math.min(n,10) do Haidetrans_V12.Translate(text,"SAY") end
    local st = fresh()
    local result
    for i=1,n do
        local t = clock_ms()
        result = Haidetrans_V12.Translate(text,"SAY")
        local elapsed = clock_ms() - t
        add(st,elapsed)
    end
    say("基准测试（仅翻译引擎）：" .. n .. " 次；不会发送任何聊天消息")
    show_stats("BENCH",st)
    say("最后一次译文："..tostring(result))
    say("这组数据不包括聊天过滤器、网络或聊天框显示；请与实时统计分开比较")
end

function M.Command(cmd)
    local action = cmd:match("^perf%s+(%S+)") or "help"
    if action == "on" then
        HaidetransDB.perf = HaidetransDB.perf or {}
        HaidetransDB.perf.enabled = true
        say("已开启实时计时；正常聊天不会逐条刷屏。使用 /ht perf stats 查看结果")
    elseif action == "off" then
        HaidetransDB.perf = HaidetransDB.perf or {}
        HaidetransDB.perf.enabled = false
        say("已停止实时计时；既有统计仍可查看")
    elseif action == "reset" then
        M.Reset()
    elseif action == "stats" or action == "status" then
        say("当前实时计时："..(M.Enabled() and "开启" or "关闭"))
        M.Stats()
    elseif action == "bench" then
        local n, str = cmd:match("^perf%s+bench%s+(%d+)%s*(.*)$")
        if n then
            benchmark(n,str)
        else
            local strOnly = cmd:match("^perf%s+bench%s+(.+)$")
            benchmark(100,strOnly or "LFM 10 ICC")
        end
    else
        say("命令：/ht perf on | off | stats | reset | bench 200 LFM 10 ICC")
        say("建议先 reset、on，再去团队/公共频道实际收集至少 100 条消息，最后 stats")
    end
end
