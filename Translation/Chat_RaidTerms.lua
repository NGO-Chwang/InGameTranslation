local terms = {
  ['ignis the furnace master must die'] = '掌炉者伊格尼斯必须死',
  ['noth the plaguebringer must die'] = '瘟疫使者诺斯必须死',
  ['xt-002 deconstructor must die'] = 'XT-002拆解者必须死',
  ['glory of the icecrown raider'] = '冰冠团队的荣耀',
  ['flame leviathan must die'] = '烈焰巨兽必须死',
  ['bane of the fallen king'] = '弑君者',
  ['lord marrowgar must die'] = '玛洛加尔领主必须死',
  ['the twilight destroyer'] = '暮光毁灭者',
  ['deathbringer saurfang'] = '死亡使者萨鲁法尔',
  ["blood-queen lana'thel"] = '鲜血女王兰娜瑟尔',
  ['valithria dreamwalker'] = '踏梦者瓦莉瑟瑞娅',
  ['a tribute to insanity'] = '疯狂献礼',
  ['alone in the darkness'] = '黑暗中的孤独',
  ['trial of the crusader'] = '十字军的试炼',
  ['blood prince council'] = '鲜血王子议会',
  ['algalon the observer'] = '观察者奥尔加隆',
  ["anub'rekhan must die"] = '阿努布雷坎必须死',
  ['professor putricide'] = '普崔塞德教授',
  ['razorscale must die'] = '锋鳞必须死',
  ['primordial saronite'] = '源生萨隆邪铁',
  ['patchwerk must die'] = '帕奇维克必须死',
  ['lady deathwhisper'] = '亡语者女士',
  ['faction champions'] = '阵营冠军',
  ['the light of dawn'] = '黎明之光',
  ['the dedicated few'] = '少数精锐',
  ['vault of archavon'] = '阿尔卡冯的宝库',
  ['icecrown citadel'] = '冰冠堡垒',
  ['lord marrowgar'] = '玛洛加尔领主',
  ['gunship battle'] = '炮舰战',
  ['the lich king'] = '巫妖王',
  ['lord jaraxxus'] = '加拉克苏斯大王',
  ["i'm on a boat"] = '我在船上',
  ["twin val'kyr"] = '瓦格里双子',
  ['the immortal'] = '永恒者',
  ['deathwhisper'] = '亡语者女士',
  ['weekly quest'] = '周常任务',
  ['ruby sanctum'] = '红玉圣殿',
  ['the undying'] = '不朽者',
  ['weekly raid'] = '周常团队副本',
  ['sindragosa'] = '辛达苟萨',
  ['sartharion'] = '萨塔里奥',
  ["kel'thuzad"] = '克尔苏加德',
  ['yogg-saron'] = '尤格-萨隆',
  ['full house'] = '欢聚一堂',
  ['festergut'] = '烂肠',
  ["anub'arak"] = '阿努巴拉克',
  ['marrowgar'] = '玛洛加尔领主',
  ['putricide'] = '普崔塞德教授',
  ['jaraxxus'] = '加拉克苏斯大王',
  ['rotface'] = '腐面',
  ['malygos'] = '玛里苟斯',
  ['lady dw'] = '亡语者女士',
  ['gunship'] = '炮舰战',
  ['halion'] = '海里昂',
  ['eof'] = '寒冰纹章',
  ['eot'] = '凯旋纹章',
}
local function word(s, token)
    return s:find('%f[%w]' .. token .. '%f[%W]') ~= nil
end
local function subword(s, token, replacement)
    return (s:gsub('%f[%w]' .. token .. '%f[%W]', replacement))
end
local function context(source)
    local icc = word(source, 'icc') or word(source, 'icecrown')
    local toc = word(source, 'toc') or word(source, 'trial of the crusader')
    local raid = icc or toc or word(source,'rs') or word(source,'naxx') or word(source,
      'ulduar') or word(source,'voa') or word(source,'ps')
    return icc,toc,raid
end
function Haidetrans_V11_Pre(s, evt)
    local icc,toc,raid = context(s)

    s = s:gsub('%f[%w](%d+)m%f[%W]', '%1人')
    s = s:gsub('%f[%w](%d+)%s*x%s*(bdk)%f[%W]', function(n,c) return (n=='1' and '一' or n)..'个'..c end)
    s = s:gsub('%f[%w](%d+)%s*x%s*(hunter)%f[%W]', function(n,c) return (n=='1' and '一' or n)..'个'..c end)
    s = s:gsub('%f[%w](%d+)%s*x%s*(tank)%f[%W]', function(n,c) return (n=='1' and '一' or n)..'个'..c end)
    s = s:gsub('%f[%w](%d+)%s*x%s*(heal)%f[%W]', function(n,c) return (n=='1' and '一' or n)..'个'..c end)
    s = s:gsub('@(%S+)', '在%1')
    if icc then s = subword(s,'lady','亡语者女士') end
    if s:match('^%s*any%s+fish%s*[%?%!%.]*%s*$') or s:match('^%s*fish%s*[%?%!%.]*%s*$') then return '有鱼吗？' end
    local short = #s <= 50 and select(2,s:gsub('%S+','')) <= 7
    local group = evt=='RAID' or evt=='RAID_LEADER' or evt=='PARTY' or evt=='PARTY_LEADER'
    local revive = s:find('%f[%w]re[sz]+%s+me%f[%W]')
        or s:find('%f[%w]re[sz]+%s+him%f[%W]')
        or s:find('%f[%w]re[sz]+%s+her%f[%W]')
        or s:find('%f[%w]can%s+u%s+re[sz]+%f[%W]')
    if group and short and revive and not raid then
        s = s:gsub('%f[%w]re[sz]+%s+me%s*pls%f[%W]','请复活我')
        s = s:gsub('%f[%w]re[sz]+%s+me%f[%W]','复活我')
        s = s:gsub('%f[%w]re[sz]+%f[%W]','复活')
    else
        for _,w in ipairs({'ress','rss','res','rez','rezz'}) do s=subword(s,w,'预留') end
    end
    if icc then

        s = subword(s,'b','装绑')
        s = subword(s,'p','源生萨隆邪铁')
        if not s:find('blood%s+dk') and not s:find('blood%s+tank') then s=subword(s,'blood','任务血') end
    elseif toc and (
        s:find('%f[%w]10%s*toc%f[%W]')
        or s:find('%f[%w]25%s*toc%f[%W]')
        or s:find('%f[%w]toc%s*10%f[%W]')
        or s:find('%f[%w]toc%s*25%f[%W]')
    ) then
        s=subword(s,'p','图纸')
    end

    if s:find('%d+%.?%d*%s*k%s*gs') or s:find('%f[%w]gs%s*%d') or s:find('%d+%s*gs') then
        s=subword(s,'gs','装等')
    elseif icc
        and (s:find('%f[%w]gs%s+h%f[%W]')
            or s:find('%f[%w]gs%s+hc%f[%W]'))
        and (s:find('done') or s:find('at%s+gs')
            or s:find('boss') or s:find('progress')) then
        s=subword(s,'gs','炮舰战')
    end
    if s:match('^%s*lfm%s+%d+%s+icc%s*$') then
        local n=s:match('lfm%s+(%d+)'); return '招募队友参加'..n..'人冰冠堡垒'
    elseif s:match('^%s*lfm%s+icc%s+%d+%s*$') then
        local n=s:match('icc%s+(%d+)'); return '招募队友参加'..n..'人冰冠堡垒'
    end

    for _,entry in ipairs(Haidetrans_V11_TermOrder) do s=subword(s,entry[1],entry[2]) end
    return s
end
function Haidetrans_V11_Post(source, out, evt)
    local low=source:lower()
    if low:match('^%s*watch%s*[%.!]*%s*$') then return '看' end
    if low:find('%f[%w]a%s+watch%f[%W]') or low:find('%f[%w]my%s+watch%f[%W]') or low:find('%f[%w]buy%s+watch%f[%W]') then
        out=subword(out,'watch','手表')
    end
    return out
end
Haidetrans_V11_TermOrder={}
for k,v in pairs(terms) do table.insert(Haidetrans_V11_TermOrder,{k,v}) end
table.sort(Haidetrans_V11_TermOrder,function(a,b) return #a[1]>#b[1] end)
