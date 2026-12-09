Haidetrans_V12 = Haidetrans_V12 or {}
local M=Haidetrans_V12
local D=Haidetrans_V12_Data
local find, sub, lower, gsub, match = string.find,string.sub,string.lower,string.gsub,string.match
local insert, concat, sort = table.insert,table.concat,table.sort
local function trim(s) return (gsub(gsub(s,'^%s+',''),'%s+$','')) end
local function esc(s) return (gsub(s,'([^%w])','%%%1')) end
local function word(s,w) return find(s,'%f[%w]'..esc(w)..'%f[%W]')~=nil end
local function sw(s,w,r) return (gsub(s,'%f[%w]'..esc(w)..'%f[%W]',function() return r end)) end
local function simple(s,pat,repl) return (gsub(s,pat,repl)) end
local function anyword(s,list) for i=1,#list do if word(s,list[i]) then return true end end return false end
local function contains(s,x) return find(s,x,1,true)~=nil end
local function starts(s,p) return sub(s,1,#p)==p end
local function in_group(evt)
    return evt == 'PARTY' or evt == 'PARTY_LEADER'
        or evt == 'RAID' or evt == 'RAID_LEADER'
        or evt == 'RAID_WARNING' or evt == '小队'
        or evt == '团队' or evt == '团队警告'
end
local function count_words(s) local n=0 for _ in s:gmatch('[%a]+') do n=n+1 end return n end
local function native_location()
 local name, typ, difficulty
 if type(GetInstanceInfo)=='function' then name,typ,difficulty=GetInstanceInfo() end
 local zone=type(GetRealZoneText)=='function' and GetRealZoneText() or ''
 local subzone=type(GetSubZoneText)=='function' and GetSubZoneText() or ''
 if zone=='' and type(GetZoneText)=='function' then zone=GetZoneText() end
 return {instance=name or '',zone=zone or '',subzone=subzone or '',instanceType=typ or '',difficulty=difficulty}
end
M.CurrentLocation=native_location

local ACTIVITY={
 ICC={'icc','icecrown citadel','冰冠堡垒'},
 TOC={'toc','togc','trial of the crusader','trial of the champion','十字军的试炼','冠军的试炼'},
 VOA={'voa','vault of archavon','阿尔卡冯的宝库'},
 NAXX={'naxx','naxxramas','纳克萨玛斯'},
 RS={'rs','ruby sanctum','红玉圣殿'},
 ULD={'ulduar','uld','奥杜尔'},
}
local function message_activity(s)
 local found=nil;local num=0

 for a,aliases in pairs(ACTIVITY) do
  local has=false
  for _,v in ipairs(aliases) do if not find(v,'[^%a ]') and #v<3 then
   if word(s,v) or (v=='icc' and find(s,'%f[%w]icc%d')) or (v=='toc' and find(s,'%f[%w]toc%d')) or (v=='rs' and find(s,
     '%f[%w]rs%d')) or (v=='voa' and find(s,'%f[%w]voa%d')) or (v=='naxx' and find(s,'%f[%w]naxx%d')) then has=true;
     break end
  elseif not find(v,'[^%a ]') then
   if word(s,v) or (v=='icc' and find(s,'%f[%w]icc%d')) or (v=='toc' and find(s,'%f[%w]toc%d')) or (v=='rs' and find(s,
     '%f[%w]rs%d')) or (v=='voa' and find(s,'%f[%w]voa%d')) or (v=='naxx' and find(s,'%f[%w]naxx%d')) then has=true;
     break end
  elseif find(s,v,1,true) then has=true;break end end
  if has then num=num+1;found=a end
 end
 return num==1 and found or nil, num
end
local function location_activity(loc)
 if type(loc)=='string' then loc={instance=loc} end
 loc=loc or native_location()
 local s=lower((loc.instance or '')..' '..(loc.zone or '')..' '..(loc.subzone or ''))
 local found=nil;local num=0
 for a,aliases in pairs(ACTIVITY) do
  local ok=false
  for _,v in ipairs(aliases) do
   if #v>2 and contains(s,v) then ok=true;break end
   if #v<=3 and word(s,v) then ok=true;break end
  end
  if ok then num=num+1;found=a end
 end
 return num==1 and found or nil
end
function M.Context(source,location)
 local s=lower(source)
 local explicit,n=message_activity(s)
 if n>1 then return nil,'mixed_message' end
 if explicit then return explicit,'message' end
 local act=location_activity(location)
 return act, act and 'location' or 'none'
end

local function protect(s)
 local saved={}
 local function hide(value)
  insert(saved,value)
  return '\001'..#saved..'\002'
 end

 s=gsub(s,'|c%x%x%x%x%x%x%x%x.-|r',hide)
 s=gsub(s,'|H.-|h.-|h',hide)
 s=gsub(s,'|T.-|t',hide)
 s=gsub(s,'[hH][tT][tT][pP][sS]?://[^%s]+',hide)
 s=gsub(s,'%f[%w][wW][wW][wW]%.%S+',hide)
 s=gsub(s,'%f[%w][%w_%-%.]+%.[%a][%a]+[%w%p]*',hide)
 s=gsub(s,'%[[^%]%[]+%]',hide)

 return s,saved
end
local function restore(s,saved)
 return (gsub(s,'\001(%d+)\002',function(n)return saved[tonumber(n)] or '' end))
end

local function phrase(s,key,value)
 local pattern='%f[%w]'..esc(key):gsub('%% ','%%s+')..'%f[%W]'
 return (gsub(s,pattern,function() return value end))
end
local function typo(s)

 return (gsub(s,'%f[%a][%a]+%f[%A]',function(t) return D.typos[lower(t)] or t end))
end
local function known_link(s)
 local known={['the light of dawn']='黎明之光', ["anub'rekhan must die!"]='阿努布雷坎必须死', ["anub'rekhan must die"]='阿努布雷坎必须死',
   ['a tribute to immortality']='对不朽的嘉奖',['the immortal']='永恒者',['the undying']='不朽者'}

 return (gsub(s,'%[([^%]]+)%]',function(t) return '['..(known[lower(trim(t))] or t)..']' end))
end
local function pre_v11(s, evt, act)
 s=gsub(s,'%f[%d](10)%s*m%f[%W]','%1人')
 s=gsub(s,'%f[%d](25)%s*m%f[%W]','%1人')
 local counts={'bdk','dk','ppal','ppala','hpal','rshammy','boomie','hunter','rogue','mage',
   'priest','warlock','druid','tank','heal','dps','mdps','rdps','healer','healers','tanks',
   'disco','spriest','rsham','hpala'}
 s=gsub(s,'%f[%d](%d+)%s*x%s*([%a]+)%f[%W]',function(n,r)
  for _,v in ipairs(counts) do if r==v then return (n=='1' and '一' or n)..'个'..r end end
  return n..'x'..r
 end)
 s=gsub(s,'@(%S)',function(x)return '在'..x end)
 if act=='ICC' then s=sw(s,'lady','亡语者女士') end
 if match(trim(s),'^fish%s*[%.%!%?]*$') or match(trim(s),'^any%s+fish%s*[%.%!%?]*$') then return '有鱼吗？' end
 local raid=anyword(s,{'icc','toc','togc','rs','voa','naxx','ulduar','os','eoe','ps'})
 local short=in_group(evt) and count_words(s)<=7
 local revive=(find(s,'re[sz]+%s+me') or find(s,'re[sz]+%s+him') or find(s,'re[sz]+%s+her') or find(s,
   're[sz]+%s+us') or find(s,'can%s+u%s+re[sz]+'))~=nil
 if short and revive and not raid then
  s=gsub(s,'%f[%w]re[sz]+%s+me%s+pls%f[%W]','请复活我')
  s=gsub(s,'%f[%w]re[sz]+%s+me%f[%W]','复活我')
  for _,w in ipairs({'ress','rss','res','rez','rezz'}) do s=sw(s,w,'复活') end
 else
  for _,w in ipairs({'ress','rss','res','rez','rezz'}) do s=sw(s,w,'预留') end
 end
 return s
end
local function advanced(s,original)
 s=phrase(s,'anub\'rekhan must die!','阿努布雷坎必须死')
 s=phrase(s,'the light of dawn','黎明之光')
 s=gsub(s,'%f[%w]icc%s*/%s*rs%s+25%s+heroic%f[%W]','25人英雄冰冠堡垒与25人英雄红玉圣殿')
 s=gsub(s,'%f[%w]icc%s*/%s*rs%s+25%s+h[c]?%f[%W]','25人英雄冰冠堡垒与25人英雄红玉圣殿')
 s=gsub(s,'%f[%w]pos%s*%-?%s*hc?%f[%W]','5人英雄萨隆矿坑')
 s=gsub(s,'%f[%w]fos%s*%-?%s*hc?%f[%W]','5人英雄灵魂洪炉')
 s=gsub(s,'%f[%w]rs%s*%-?%s*hc%f[%W]','英雄红玉圣殿')
 s=gsub(s,'%f[%d](%d+)%s+boe%s*itms%f[%W]','%1件装绑装备')
 s=gsub(s,'%f[%d](%d+)%s+boe%s*items%f[%W]','%1件装绑装备')
 s=gsub(s,'%f[%d](%d+)%s+boe%f[%W]','%1件装绑装备')
 s=gsub(s,'%f[%d](%d+)%s+bis%s*items%f[%W]','%1件毕业装备')
 s=gsub(s,'%f[%w]x%s*2%s+talents?%f[%W]','双天赋')
 s=gsub(s,'%f[%w]x%s*2%s+profs?%f[%W]','双专业')
 s=gsub(s,'%f[%d](%d+)%s+hc%s+marks?%f[%W]','%1个英雄印记')
 s=gsub(s,'%f[%d](%d+)%s+nm%s+marks?%f[%W]','%1个普通印记')
 s=gsub(s,'%f[%d](10)%s+man%s+runs?%f[%W]','%1人团')
 s=gsub(s,'%f[%d](25)%s+man%s+runs?%f[%W]','%1人团')
 s=phrase(s,'wts boosting runs for gold','出售金币代刷服务')
 s=phrase(s,'togc immortality','大十字军的试炼“对不朽的嘉奖”成就团')
 s=phrase(s,'immortal and undying runs','永恒者（25人）及不朽者（10人）成就团')
 s=phrase(s,'the rest of the raid','其余队员');s=phrase(s,'the rest of the group','其余队员')
 s=phrase(s,'the rest of the party','其余队员');s=phrase(s,'the rest of the team','其余队员')
 s=phrase(s,'rest of','其余的');s=phrase(s,'rest up','休息一下');s=phrase(s,'take a rest','休息一下')
 if word(original,'lfm') or word(original,'lf') or word(original,'need') then s=phrase(s,'and go','满员就开打')
 else s=phrase(s,'and go','然后出发') end
 s=phrase(s,"we're",'我们');s=phrase(s,"we've",'我们已经');s=phrase(s,"i'm",'我')
 s=phrase(s,'we are','我们')
 s=phrase(s,'priest shadow','暗牧');s=phrase(s,'prist shdow','暗牧')
 if anyword(original,{'wtb','wts','wtt','price','gold','selling','buying'}) then s=sw(s,'pc','询价') end
 s=gsub(s,'/ws?%s+me%f[%W]','私聊我')
 s=phrase(s,'stack on me','到我身边集合');s=phrase(s,'stack with me','到我身边集合')
 s=phrase(s,'stack up','集合站位')
 if anyword(original,{'wtb','wts','cod','gold'}) then s=sw(s,'stack','组');s=sw(s,'stacks','组')
 else s=sw(s,'stack','集合') end
 s=phrase(s,'mark skull','标记目标');s=phrase(s,'mark star','标记目标');s=phrase(s,'mark cross','标记目标')
 s=phrase(s,'raid time','团队活动时间');s=phrase(s,'raid times','团队活动时间')
 s=phrase(s,'looking for','正在招募');s=phrase(s,'skilled players','技术熟练的玩家')
 s=phrase(s,'/w gs','密报 gs');s=phrase(s,'/w spec','密报 spec');s=phrase(s,'/w ach','密报 ach')
 s=phrase(s,'/w me','私聊我')
 s=phrase(s,'experienced raiders','有经验的团本玩家');s=phrase(s,'raiding guild','团队副本公会')
 s=phrase(s,'end game','高端团本');s=phrase(s,'english speaking','使用英语交流的')
 s=phrase(s,'raid experience','团本经验');s=phrase(s,'boosting community','代刷团队')
 s=phrase(s,'ranged dps','远程输出');s=phrase(s,'melee dps','近战输出')
 s=phrase(s,'blue items','蓝色装备');s=phrase(s,'blue gear','蓝色装备')
 s=phrase(s,'information','信息')
 return s
end
local function game_phrases(s,activity)
 s=gsub(s,'%f[%w]full%s+gems?%s*%+%s*full%s+enchants?%f[%W]','宝石插满、附魔齐全')
 s=phrase(s,'full gems','宝石插满');s=phrase(s,'full enchant','附魔齐全')
 s=phrase(s,'prot pala','防骑');s=phrase(s,'prot pally','防骑');s=phrase(s,'prot paladin','防骑')
 s=phrase(s,'prot warr','防战');s=phrase(s,'protection warrior','防战')
 s=phrase(s,'disc priest','戒律牧');s=phrase(s,'discipline priest','戒律牧')
 s=sw(s,'shp','暗牧');s=sw(s,'spriest','暗牧')
 s=sw(s,'crog','战斗贼');s=sw(s,'crogue','战斗贼');s=sw(s,'crouge','战斗贼')
 local counts={dps='输出',rdps='远程输出',mdps='近战输出',tank='坦克',tanks='坦克',healer='治疗',healers='治疗',
   heal='治疗',heals='治疗',disco='戒律牧',shp='暗牧',hpala='奶骑',hpal='奶骑',bdk='血DK',rsham='奶萨'}
 s=gsub(s,'%f[%d](%d+)(%a+)%f[%W]',function(n,t) return counts[t] and (n..counts[t]) or (n..t) end)
 s=phrase(s,'wts boosting run for gold','出售金币代刷服务')
 if activity=='ICC' then
  s=phrase(s,'muradin spyglass ress','穆拉丁的望远镜预留')
  s=phrase(s,"muradin's spyglass ress",'穆拉丁的望远镜预留')
 end
 if activity=='NAXX' then s=sw(s,'qrun','周常任务团');s=sw(s,'qrunn','周常任务团') end
 if activity=='TOC' then
  s=sw(s,'orb','十字军宝珠');s=sw(s,'orbs','十字军宝珠')
 elseif activity=='VOA' or activity=='RS' then
  s=sw(s,'orb','球形小怪');s=sw(s,'orbs','球形小怪')
 elseif activity=='ICC' then
  s=sw(s,'orb','球体');s=sw(s,'orbs','球体')
 else
  s=sw(s,'orb','宝珠');s=sw(s,'orbs','宝珠')
 end

 s=gsub(s,'%f[%w]gs%s*[:=]?%s*(%d+)[%.,](%d+)%s*k%f[%W]',function(a,b) return tostring(math.floor(tonumber(a..'.'..b)*1000+0.5))..'装等' end)
 s=gsub(s,'%f[%d](%d+)[%.,](%d+)%s*gs%f[%W]',function(a,b)return tostring(math.floor(tonumber(a..'.'..b)*1000+0.5))..'装等' end)
 return s
end
local function corpus(s,evt)
 s=gsub(s,'%f[%d](%d+)%s+weeks%f[%W]','%1周')
 s=gsub(s,'%f[%d](%d+)%s*minutes%f[%W]','%1分钟')
 s=gsub(s,'%f[%d](%d+)%s*minute%f[%W]','%1分钟')
 s=gsub(s,'%f[%d](%d+)%s*rdd%f[%W]','%1远程输出')
 s=gsub(s,'%f[%d](%d+)%s*dd%f[%W]','%1输出')
 s=gsub(s,'%f[%d](%d+)%s+man%f[%W]','%1人')
 s=gsub(s,'%f[%d](%d+)%s+bosses%s+down%f[%W]','已击败%1个首领')
 s=gsub(s,'%f[%d](%d+)%s+bosses%f[%W]','%1个首领')
 s=gsub(s,'%f[%w]rs%s+25m%f[%W]','25人红玉圣殿')
 s=gsub(s,'%f[%w]icc%s+25n%f[%W]','25人普通冰冠堡垒')
 s=gsub(s,'%f[%w]gs%s*(%d%d%d%d)%+?%f[%W]','装等%1+')
 s=phrase(s,'last spot','最后一个位置');s=sw(s,'lastspot','最后一个位置')
 s=gsub(s,'%f[%w]c%s*%.?%s*o%s*%.?%s*d%.?%f[%W]','货到付款')
 s=phrase(s,'lfm for','lfm');s=phrase(s,'lf for','lf')
 s=phrase(s,'need all','全职业招募');s=phrase(s,'ms change','主天赋更改')
 s=phrase(s,'123 pls','123，请拉我')
 if in_group(evt) then if match(trim(s),'^go%s*[%.%!]*$') then s='上' end end
 s=gsub(s,'货到付款%s+me%s+all%f[%W]','全部货到付款邮寄给我')
 s=gsub(s,'货到付款%s+me%s+everything%f[%W]','全部货到付款邮寄给我')
 s=phrase(s,'货到付款 me all','全部货到付款邮寄给我')
 s=phrase(s,'货到付款 to me all','全部货到付款邮寄给我')
 s=phrase(s,'货到付款 me everything','全部货到付款邮寄给我')
 s=gsub(s,'货到付款%s+me%f[%W]','货到付款邮寄给我')
 s=phrase(s,'货到付款 me','货到付款邮寄给我')
 return s
end
local function context_chat(s,evt)
 local short=in_group(evt) and count_words(s)<=5
 local raid=anyword(s,{'icc','toc','togc','rs','voa','naxx','uld','ps'})
 local loot=anyword(s,{'boe','orb','orbs','sfs','blood','trinket','loot','reserved','reserve','sts','cts'})
 local revive=short and not raid and not loot and (match(trim(s),'^ress?[%s%w%?!%.]*$') or match(trim(s),
   '^rez[%s%w%?!%.]*$'))
 for _,w in ipairs({'ress','res','rez','rezz','rss'}) do s=sw(s,w,revive and '复活' or '预留') end
 for _,raidname in ipairs({{'icc','冰冠堡垒'},{'toc','十字军的试炼'},{'rs','红玉圣殿'}}) do
  local code,cn=raidname[1],raidname[2]
  for _,n in ipairs({'10','25'}) do
   s=phrase(s,'lfm '..n..' '..code,'招募队友参加'..n..'人'..cn)
   s=phrase(s,'lfm '..code..' '..n,'招募队友参加'..n..'人'..cn)
  end
 end
 s=sw(s,'lfm','招募队友')
 return s
end
local function chat_sentence(s)
 local x=trim(s)
 local simplephrases={['no']='不',['nah']='不',['nope']='不',['no ty']='不用了，谢谢',['no thanks']='不用了，谢谢',
   ['no thank you']='不用了，谢谢',['no thx']='不用了，谢谢',['no problem']='没事，没问题',['no problems']='没事，没问题',
   ['np']='没事，没问题',['all good']='没事，没问题',['no need']='不需要',['no time']='没时间',['no one here']='这里没人',
   ['no one']='没人',['nobody']='没人',['not ready']='还没准备好',['not yet']='还没有',['not now']='现在不行',
   ['not enough']='还不够',['what is your name']='你叫什么名字？'}
 local t=gsub(x,'[%?%!%.]+$','');t=trim(t)
 if simplephrases[t] then return simplephrases[t] end
 local act=match(t,'^can you (%a+) me$')
 if act then
  local names={invite='拉我进组',inv='拉我进组',heal='治疗我',help='帮帮我',summon='拉我过去',res='复活我',ress='复活我',rez='复活我'}
  return '你能'..names[act]..'吗？'
 end
 local n,role=match(t,'^need%s+(%d+)%s+more%s+(%a+)$')
 if n then local roles={tank='坦克',tanks='坦克',healer='治疗',healers='治疗',dps='输出',player='玩家',
   players='玩家'};return '还需要'..n..'名'..(roles[role] or role) end
 local number=match(t,'^pull%s+in%s+(%d+)%s*%a*$')
 if number then return number..(find(t,'min',1,true) and '分钟后开怪' or '秒后开怪') end
 if t=='dont pull yet' or t=="don't pull yet" or t=='do not pull yet' then return '先别开怪' end
 if t=='pull boss now' or t=='pull the boss now' then return '现在开Boss' end
 return nil
end
local function forced(s,original)
 local icc=word(original,'icc') or word(original,'icecrown')
 local toc=(word(original,'toc') or word(original,'trial of the crusader')) and (find(original,
   '%f[%d]10%s*toc%f[%W]') or find(original,'%f[%d]25%s*toc%f[%W]') or find(original,'%f[%w]toc%s*10%f[%W]') or find(original,
   '%f[%w]toc%s*25%f[%W]'))
 if icc and toc then return s end
 if icc then
  s=sw(s,'b','装绑'); s=sw(s,'p','源生萨隆邪铁')

  s=gsub(s,'%f[%w]blood%f[%W]',function()
    if find(original,'blood%s+dk') or find(original,'blood%s+tank') then return 'blood' end
    return '任务血'
  end)
 elseif toc then

  s=gsub(s,'%f[%w]b%s*%+%s*o%s*%+%s*p%f[%W]','\003TOCBOP\004')
  s=sw(s,'p','图纸')
  s=gsub(s,'\003TOCBOP\004','b+o+p')
 end
 return s
end
local function evidence(s,act,origin,abbr)
 local e={}
 if act and (act=='ICC' or act=='TOC' or act=='VOA') then insert(e,(origin=='location' and 'location_' or 'message_')..lower(act)) end
 local bop= find(s,'%f[%w]b%s*%+%s*o%s*%+%s*p%f[%W]')~=nil
 local bp= find(s,'%f[%w]b%s*%+%s*p%f[%W]')~=nil
 if abbr=='B' or abbr=='P' then
  if bop then insert(e,'combo_bop')
  elseif bp then insert(e,'combo_bp')
  elseif anyword(s,{'res','ress','rez','reserved','reserve','boe','loot','drop'}) then insert(e,'loot_reservation') end
 end
 if abbr=='B' then
  if find(s,'b%s*%+%s*p%s*[%+,&/]%s*blood') then insert(e,'blood_listed_separately')
  elseif anyword(s,{'festergut','rotface'}) or contains(s,'blood quest') then insert(e,'blood_quest_terms') end
 end
 if abbr=='Q' then
  if find(s,'%f[%w]q%s*:') then insert(e,'question_label')
  elseif anyword(s,{'rdf','rhc','dungeon','dung','bg','rbg','random'}) then insert(e,'queue_terms')
  elseif anyword(s,{'quest','quests','questing','daily','weekly','finish','complete','chain'}) then insert(e,
    'quest_terms') end
 end
 if abbr=='F' then
  if anyword(s,{'frost','ice','toravon'}) then insert(e,'frost_terms') end
  if anyword(s,{'fire','flame','koralon'}) then insert(e,'fire_terms') end
 end
 return e
end
local SENSE={B={blood='烂肠/腐面任务血',boe='装绑'},P={primordial_saronite='源生萨隆邪铁'},Q={queue='排队',
    quest='任务',question='问题'},F={frost_boss='寒冰王',fire_boss='火王',frost_school='冰霜',fire_school='火焰'}}
local function bayes(abbr,e,allow)
 if not allow then return nil end
 local config=D.priors[abbr]
 if not config or #e==0 then return nil end
 local scores={};local total=0
 for sense,p in pairs(config.priors) do
  local score=p
  for _,feature in ipairs(e) do local t=config.likelihoods[feature];if t and t[sense] then score=score*t[sense] end end
  scores[sense]=score;total=total+score
 end
 if total==0 then return nil end
 local best=nil;local first,second=-1,-1
 for sense,score in pairs(scores) do
  local prob=score/total
  if prob>first then second=first;first=prob;best=sense
  elseif prob>second then second=prob end
 end
 if best=='unknown' or first<D.threshold or first-second<D.margin then return nil end
 if abbr=='B' then
  local supported=false
  for _, x in ipairs(e) do
    if x == 'combo_bp' or x == 'combo_bop'
        or x == 'loot_reservation' or x == 'blood_quest_terms'
        or x == 'blood_listed_separately' then
      supported = true
    end
  end
  if not supported then return nil end
 end
 return SENSE[abbr][best]
end
local function disambiguate(s,raw,act,origin)

 if act=='VOA' then s=gsub(s,'%f[%w]f%s*%+%s*f%f[%W]','寒冰王+火王') end
 if act=='TOC' then
  s=gsub(s,'%f[%w]b%s*[%+,/&]%s*o%s*[%+,/&]%s*p%f[%W]','装绑装备+十字军宝珠+专业图纸')
  if anyword(raw,{'ress','res','rez','reserved'}) then s=sw(s,'bop','装绑装备+十字军宝珠+专业图纸') end
 end
 local multiple=select(2,message_activity(raw))>1
 for _,abbr in ipairs({'B','P','Q','F'}) do
  local e=evidence(raw,act,origin,abbr)
  local result=bayes(abbr,e,not multiple or abbr=='Q')
  if result then s=sw(s,lower(abbr),result) end
 end
 return s
end

local INST={
 {'trial of the grand crusader','大十字军的试炼','10,25'},
 {'trial of the champion','冠军的试炼','5'},
 {'trial of the crusader','十字军的试炼','10,25'},
 {'icecrown citadel','冰冠堡垒','10,25'},
 {'ruby sanctum','红玉圣殿','10,25'},
 {'vault of archavon','阿尔卡冯的宝库','10,25'},
 {'naxxramas','纳克萨玛斯','10,25'},
 {'onyxia\'s lair','奥妮克希亚的巢穴','10,25'},
 {'onyxia','奥妮克希亚的巢穴','10,25'},
 {'obsidian sanctum','黑曜石圣殿','10,25'},
 {'eye of eternity','永恒之眼','10,25'},
 {'pit of saron','萨隆矿坑','5'},
 {'forge of souls','灵魂洪炉','5'},
 {'halls of reflection','映像大厅','5'},
 {'togc','大十字军的试炼','10,25'}, {'toc','十字军的试炼','5,10,25'}, {'icc','冰冠堡垒','10,25'},
 {'rs','红玉圣殿','10,25'}, {'voa','阿尔卡冯的宝库','10,25'}, {'naxx','纳克萨玛斯','10,25'},
 {'ulduar','奥杜尔','10,25'}, {'uld','奥杜尔','10,25'}, {'ony','奥妮克希亚的巢穴','10,25'},
 {'os','黑曜石圣殿','10,25'}, {'eoe','永恒之眼','10,25'}, {'pos','萨隆矿坑','5'},
 {'fos','灵魂洪炉','5'}, {'hor','映像大厅','5'},
}
local MODES={hc='英雄',hm='英雄',h='英雄',heroic='英雄',hardmode='英雄',nm='普通',n='普通',normal='普通'}
local function format_instances(s)

 s=gsub(s,'(%d+)人%s*man%f[%W]','%1人')
 s=gsub(s,'(%d+)人%s*m%f[%W]','%1人')
 for _,i in ipairs(INST) do
  local code,cn,valid=i[1],i[2],i[3]
  local function named(n) return code=='toc' and n=='5' and '冠军的试炼' or cn end
  if contains(','..valid..',',',10,') and contains(','..valid..',',',25,') then
   s=gsub(s,'%f[%w]'..code..'%s*%-?%s*10%s*/%s*25%f[%W]','10/25人'..cn)
   s=gsub(s,'%f[%w]'..code..'%s*%-?%s*25%s*/%s*10%f[%W]','25/10人'..cn)
  end

  s=gsub(s,'%f[%w]'..code..'%s*%-?%s*(%d+)人',function(n)
    if contains(','..valid..',',','..n..',') then return n..'人'..named(n) end
    return code..n..'人'
  end)
  local suffixes={scroll=true,eof=true,alt=true,full=true,aim=true,trinket=true,hunt=true,fresh=true}
  s=gsub(s,'%f[%w]'..code..'%s*%-?%s*(%d+)([%a]+)',function(n,suffix)
    if suffixes[suffix] and contains(','..valid..',',','..n..',') then return n..'人'..named(n)..' '..suffix end
    return code..n..suffix
  end)
  local pat='%f[%w]'..code..'%s*%-?%s*(%d+)(%s*)([%a]*)'
  s=gsub(s,pat,function(n,sp,mod)
    if not contains(','..valid..',',','..n..',') then return code..n..sp..mod end
    if mod=='m' or mod=='man' then mod='' end
    if mod~='' and not MODES[mod] then
      if sp~='' then return n..'人'..named(n)..sp..mod end
      return code..n..mod
    end
    return n..'人'..(MODES[mod] or '')..named(n)
  end)
  s=gsub(s,'%f[%d]('..(valid=='5' and '5' or '10')..')%s+'..code..'%f[%W]',function(n)return n..'人'..named(n) end)
  if valid~='5' then s=gsub(s,'%f[%d](25)%s+'..code..'%f[%W]',function(n)return n..'人'..cn end) end
 end
 return s
end

function M.SetLocationRule(location_name,english,zh)
 if type(location_name)~='string' or location_name=='' or type(english)~='string' or english=='' or type(zh)~='string' then return false end
 HaidetransDB=HaidetransDB or {}
 HaidetransDB.locationOverrides=HaidetransDB.locationOverrides or {}
 HaidetransDB.locationOverrides[location_name]=HaidetransDB.locationOverrides[location_name] or {}
 HaidetransDB.locationOverrides[location_name][lower(english)]=zh
 return true
end
local function custom_location(s,loc)
 if type(HaidetransDB)~='table' or type(HaidetransDB.locationOverrides)~='table' then return s end
 local key=type(loc)=='string' and loc or ((loc or {}).instance or (loc or {}).zone or (loc or {}).map or '')
 local chosen=HaidetransDB.locationOverrides[key]
 if type(chosen)~='table' then return s end
 local keys={};for k,v in pairs(chosen) do if type(k)=='string' and type(v)=='string' then insert(keys,k) end end
 sort(keys,function(a,b)return #a>#b end)
 for _,k in ipairs(keys) do s=phrase(s,lower(k),chosen[k]) end
 return s
end
local function static_lua_patterns(s)

 for _,entry in ipairs(D.static) do
  local ok,out=pcall(gsub,s,entry[1],entry[2])
  if ok then s=out end
 end
 return s
end
local function dictionary(s)

 for _,pair in ipairs(D.phrases) do s=phrase(s,pair[1],pair[2]) end
 local words=D.words
 local irregular={tanks='tank',healers='healer',players='player',members='member',mobs='mob',
   bosses='boss',items='item',quests='quest',invited='invite',inviting='invite',joined='join',
   joining='join',came='come',coming='come',ran='run',running='run',killed='kill',killing='kill',
   healed='heal',healing='heal',attacked='attack',attacking='attack',interrupted='interrupt',
   interrupting='interrupt',taunted='taunt',taunting='taunt'}
 return (gsub(s,'%f[%w][%a][%a%d_%-\']*%f[%W]',function(t)
  local key=lower(t); local v=words[key];if v then return v end

  if find(key,'-',1,true) then
   return (gsub(t,'[%a]+',function(bit) return words[lower(bit)] or bit end))
  end
  local base=irregular[key] or key
  v=words[base];if v then return v end
  if #key>4 and sub(key,-3)=='ies' then v=words[sub(key,1,-4)..'y'];if v then return v end end
  if #key>4 and sub(key,-2)=='es' then v=words[sub(key,1,-3)];if v then return v end end
  if #key>3 and sub(key,-1)=='s' then v=words[sub(key,1,-2)];if v then return v end end
  if #key>5 and sub(key,-3)=='ing' then v=words[sub(key,1,-4)] or words[sub(key,1,-4)..'e'];if v then return v end end
  if #key>4 and sub(key,-2)=='ed' then v=words[sub(key,1,-3)] or words[sub(key,1,-2)];if v then return v end end
  return t
 end))
end
local function polish(source,s)
 s=gsub(s,'%s%s+',' ')
 s=gsub(s,'血死亡骑士','血DK');s=gsub(s,'冰死亡骑士','冰DK');s=gsub(s,'邪死亡骑士','邪DK')
 for i=1,5 do
  local next_s,n=gsub(s,'([\228-\233][\128-\191][\128-\191])%s+([\228-\233][\128-\191][\128-\191])','%1%2')
  s=next_s
  if n==0 then break end
 end
 for _,punct in ipairs({'，','。','！','？','；','：'}) do s=gsub(s,'%s+'..punct,punct) end

 s=gsub(s,'!!+','！')
 s=gsub(s,'!+！','！')
 s=gsub(s,'！！+','！')
 s=gsub(s,'%?%?+','？')
 s=gsub(s,'%?+？','？')
 s=gsub(s,'？？+','？')
 s=gsub(s,'%s+([%?%!])','%1')
 local function strip_punctuation(value)
   for _,punct in ipairs({'?', '!', '？', '！', '。'}) do
     value=gsub(value,esc(punct)..'%s*$','')
   end
   return value
 end
 if match(trim(source),'%?$') then s=strip_punctuation(s)..'？'
 elseif match(trim(source),'!$') then s=strip_punctuation(s)..'！' end
 if contains(lower(source),'all') and find(s,'货到付款我%s+所有') then s=gsub(s,'货到付款我%s+所有','全部货到付款邮寄给我') end
 if contains(source,'all') and find(s,'货到付款邮寄给我%s+所有') then s=gsub(s,'货到付款邮寄给我%s+所有','全部货到付款邮寄给我') end
 if match(lower(trim(source)),'^watch%s*[%.%!]*$') then return '看' end
 if anyword(lower(source),{'watch'}) and (find(lower(source),'a%s+watch') or find(lower(source),
   'my%s+watch') or find(lower(source),'buy%s+watch') or find(lower(source),'the%s+watch')) then
  s=sw(s,'watch','手表');s=gsub(s,'观看%s*$','手表')
 end

 for original in source:gmatch('[A-Za-z][A-Za-z%d_]*') do
  if original ~= lower(original) and #original>=3 then
   local lowword=lower(original)
   if not D.words[lowword] then s=sw(s,lowword,original) end
  end
 end
 for digits,letter in source:gmatch('(%d+%.?%d*)([Kk])%f[%W]') do
  if letter=='K' then s=gsub(s,'%f[%d]'..esc(digits)..'k%f[%W]',digits..'K') end
 end
 return trim(s)
end
local function gs_context(s,orig,act)
 local numeric=(find(orig,'%d+%.?%d*%s*k%s*gs') or find(orig,'%f[%w]gs%s*%d') or find(orig,'%d+%s*gs'))~=nil
 if numeric then s=sw(s,'gs','装等')
 elseif act=='ICC' and (find(orig,'%f[%w]gs%s+h%f[%W]') or find(orig,'%f[%w]gs%s+hc%f[%W]')) and anyword(orig,
   {'done','at','boss','progress'}) then
  s=gsub(s,'%f[%w]gs%s+hc%f[%W]','英雄炮舰战')
  s=gsub(s,'%f[%w]gs%s+h%f[%W]','英雄炮舰战')
  s=sw(s,'gs','炮舰战')
  s=sw(s,'done','已打完')
 end
 return s
end
function M.Translate(source,evt,location)
 if type(source)~='string' or source=='' then return source,'empty' end
 local raw=lower(source)
 local P=Haidetrans_V11_Parity
 local V15=Haidetrans_V15_Rules
 local V16=Haidetrans_V16_Phrases
 local V17=Haidetrans_V17_Words
 local V19=Haidetrans_V19_Context
 local V22=Haidetrans_V22_Context
 local V23=Haidetrans_V23_Ulduar
 local C=Haidetrans_V17_Contractions
 if P and P.IsGibberish(raw) then return source,'unknown_game_language' end

 local bare=trim(raw)
 if in_group(evt) and (match(bare,'^can%s+u%s+res+%s*[%?%!%.]*$') or match(bare,'^can%s+you%s+res+%s*[%?%!%.]*$') or match(bare,
   '^could%s+u%s+res+%s*[%?%!%.]*$') or match(bare,'^could%s+you%s+res+%s*[%?%!%.]*$')) then return '能复活一下吗？',
   'sentence_rule' end
 if not find(raw,'[%a]') then return source,'no_latin_text' end
 if V19 and V19.ShouldKeepOriginal(source) then
  return source,'low_coverage'
 end
 if match(trim(raw),'^no%s+ress?[%!%.]*$') or match(trim(raw),'^bop%s+gear[%!%.]*$') then return source,
   'ambiguous_preserved' end
 local location_data=location or native_location()
 local act,origin=M.Context(raw,location_data)
 local translated_links=known_link(P and P.PreProtect(source) or source)
 local protected,saved=protect(translated_links)
 if V19 then protected=V19.PrepareCase(protected) end
 local low=lower(protected)
 if Haidetrans_WLKExtraTerms then low=Haidetrans_WLKExtraTerms.PreInline(low,raw) end
 if Haidetrans_RunAndCities then low=Haidetrans_RunAndCities.PreInline(low,source) end

 if P then low=P.Resistance(low,raw) end

 local msgact=select(1,message_activity(raw))
 low=pre_v11(low,evt,msgact)
 if V15 then low=V15.Inline(low,raw) end
 low=typo(low)
 if Haidetrans_Realms then
  low=Haidetrans_Realms.Inline(low)
 end
 if Haidetrans_WordSenses then
  low=Haidetrans_WordSenses.Inline(low)
 end
 if Haidetrans_WordContexts then
  low=Haidetrans_WordContexts.Inline(low)
 end
 if V17 then
  local full=V17.Full(low)
  if full then
   return polish(source,restore(dictionary(format_instances(full)),saved)),'v17_sentence'
  end
 end
 if V16 then
  local greeting=V16.Full(low)
  if greeting and not V16.HasCustomWord(low,location_data) then
   return polish(source,restore(greeting,saved)),'v16_phrase'
  end
 end

 if V23 then low=V23.ExpandU(low,raw) end
 if V22 then low=V22.Expand(low) end
 if V23 then low=V23.Vehicle(low,raw,act,location_data) end

 if C then
  low=C.Expand(low)
  if Haidetrans_WordContexts then
   low=Haidetrans_WordContexts.Inline(low)
  end
  local v22whole=V22 and V22.Full(low)
  if v22whole then
   return polish(source,restore(dictionary(format_instances(v22whole)),saved)),
     'v22_sentence'
  end
  local whole=C.Full(low)
  if whole then
   return polish(source,restore(dictionary(format_instances(whole)),saved)),
     'v17_contraction_sentence'
  end
 end
 if Haidetrans_RaidSpeech then
  local short=Haidetrans_RaidSpeech.Full(low,raw,act)
  if short then
   return polish(source,restore(short,saved)),'raid_speech_sentence'
  end
  low=Haidetrans_RaidSpeech.Inline(low,raw,act)
 end
 if P then
  local full=P.Sentence(low,evt)
  if full then
    if P.Pop then full=P.Pop(full,raw,evt) end
    return polish(source,restore(dictionary(format_instances(full)),saved)),'chat_sentence'
  end
  low=P.Advanced(low,raw)
 end
 if V16 then low=V16.Inline(low,location_data) end
 if V22 then low=V22.Inline(low) end
 if C then low=C.Inline(low) end
 if V17 then low=V17.Inline(low,raw) end
 if Haidetrans_WLKExtraTerms then low=Haidetrans_WLKExtraTerms.Inline(low,raw) end
 if V19 then low=V19.Inline(low,raw) end
 if Haidetrans_RunAndCities then
  low=Haidetrans_RunAndCities.Inline(low,raw)
 end
 if Haidetrans_Ordinals then
  low=Haidetrans_Ordinals.Inline(low)
 end
 low=advanced(low,raw)
 if Haidetrans_TOCRecruitment then low=Haidetrans_TOCRecruitment.Inline(low,raw) end
 low=game_phrases(low,act)
 if P then low=P.Game(low,raw,act) end
 if V19 and V19.RecruitmentInline then low=V19.RecruitmentInline(low,raw) end
 low=corpus(low,evt)
 low=context_chat(low,evt)
 if P then
   low=P.Inline(low,raw)
   if P.Pop then low=P.Pop(low,raw,evt) end
 end
 local sentence=chat_sentence(low)
 if sentence then return polish(source,restore(sentence,saved)),'chat_sentence' end
 low=phrase(low,'resto shaman','奶萨');low=phrase(low,'resto shammy','奶萨');low=phrase(low,'resto druid','奶德')
 low=phrase(low,'last spots','最后几个空位')
 low=forced(low,raw)
 if P then low=P.ResSense(low,raw,evt) end
 if find(raw,'%f[%w]a%s+watch%f[%W]') or find(raw,'%f[%w]my%s+watch%f[%W]') or find(raw,'%f[%w]buy%s+watch%f[%W]') then
   low=sw(low,'watch','手表')
 end
 low=gsub(low,'%f[%w]pull%s+in%s+(%d+)%s*(%a*)',function(n,u) return n..(starts(u,'min') and '分钟后开怪' or '秒后开怪') end)
 low=disambiguate(low,raw,act,origin)
 low=gs_context(low,raw,act)

 low=gsub(low,'/%s*w%s*/%s*gs','密报 gs')
 low=gsub(low,'/%s*w%s*/%s*spec','密报 spec')
 low=gsub(low,'/%s*w%s*/%s*ach','密报 ach')
 low=gsub(low,'/%s*w%s+gs','密报 gs')
 low=gsub(low,'/%s*w%s+spec','密报 spec')
 low=gsub(low,'/%s*w%s+ach','密报 ach')
 low=gsub(low,'%f[%d](%d+%.?%d*)%s*k%s*装等',function(n) return tostring(math.floor(tonumber(n)*1000+0.5))..'装等' end)
 low=gsub(low,'%f[%d](%d+%.?%d*)%s*k%s*gs%f[%W]',function(n) return tostring(math.floor(tonumber(n)*1000+0.5))..'装等' end)
 low=gsub(low,'%f[%d](%d+)%s*g%f[%W]','%1金')
 low=format_instances(low)
 if Haidetrans_Comparatives then low=Haidetrans_Comparatives.Inline(low) end
 for _,instance in ipairs({'冰冠堡垒','红玉圣殿','十字军的试炼','大十字军的试炼','纳克萨玛斯','阿尔卡冯的宝库','奥杜尔','冠军的试炼'}) do
  for _,n in ipairs({'5','10','25'}) do
   low=phrase(low,'招募队友 '..n..'人'..instance,'招募队友参加'..n..'人'..instance)
  end
 end

 for _,raidcn in ipairs({'冰冠堡垒','红玉圣殿','十字军的试炼','大十字军的试炼','纳克萨玛斯','阿尔卡冯的宝库','奥杜尔','冠军的试炼','黑曜石圣殿','永恒之眼'}) do
  low=gsub(low,'招募队友%s+([12]%d人[^ ]-'..raidcn..')','招募队友参加%1')
  low=gsub(low,'招募队友%s+([12]%d人[^ ]-'..raidcn..')','招募队友参加%1')
 end
 low=custom_location(low,location_data)
 low=static_lua_patterns(low)
 low=dictionary(low)
 low=gsub(low,'\005HT_POP_UNKNOWN\006','pop')
 low=gsub(low,'没有%s*预留','无预留')
 low=gsub(low,'不%s*预留','无预留')
 low=gsub(low,'无%s*预留','无预留')
 low=restore(low,saved)
 low=polish(source,low)
 if low==source or low==raw then return low,'unchanged' end
 return low,'rules'
end
