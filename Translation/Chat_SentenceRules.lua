Haidetrans_V11_Parity = Haidetrans_V11_Parity or {}
local P = Haidetrans_V11_Parity
local find, match, gsub, lower, sub = string.find, string.match, string.gsub, string.lower, string.sub
local function trim(s) return (gsub(gsub(s,'^%s+',''),'%s+$','')) end
local function esc(s) return (gsub(s,'([^%w])','%%%1')) end
local function word(s,w) return find(s,'%f[%w]'..esc(w)..'%f[%W]')~=nil end
local function sw(s,w,r) return (gsub(s,'%f[%w]'..esc(w)..'%f[%W]',function()return r end)) end
local function phrase(s,w,r) return (gsub(s,'%f[%w]'..esc(w):gsub('%% ','%%s+')..'%f[%W]',function()return r end)) end
local function in_group(e)
 return e=='RAID' or e=='PARTY' or e=='RAID_WARNING'
     or e=='RAID_LEADER' or e=='PARTY_LEADER'
     or e=='团队' or e=='小队' or e=='团队警告'
end
local ROLE={dps='输出',rdps='远程输出',mdps='近战输出',tank='坦克',tanks='坦克',heal='治疗',heals='治疗',
  healer='治疗',healers='治疗',player='玩家',players='玩家'}
local TRADE={jc='珠宝加工',engi='工程学',engineering='工程学',tailor='裁缝',tailoring='裁缝',bs='锻造',
  blacksmith='锻造',alchemy='炼金',alch='炼金',enchanting='附魔',ench='附魔',lw='制皮',leatherworking='制皮'}
local function role(x)return ROLE[lower(trim(x))] or x end
local function stripped(s) return trim((gsub(s,'[%?!%.。！？%s]+$',''))) end
local function object(s)
 s=stripped(s)
 for _,p in ipairs({'pls','plz','please'}) do s=gsub(s,'%s+'..p..'$','') end
 return trim(s)
end
local function verb(s)
 if find(s,'%f[%w]icc') or find(s,'%f[%w]toc') or find(s,'%f[%w]rs%f[%W]') or find(s,'%f[%w]naxx') or find(s,
   '%f[%w]voa') or find(s,'%f[%w]rdf%f[%W]') or find(s,'%f[%w]rhc%f[%W]') or word(s,'dungeon') or word(s,
   'raid') or word(s,'bg') or word(s,'wg') then return '打' end
 if find(s,'[',1,true) or word(s,'quest') or word(s,'quests') or word(s,'weekly') or word(s,
   'daily') or find(s,'ring of blood',1,true) then return '做' end
 return '参加'
end
local function request_help(s)
 s=object(s)
 if s=='' then return '有人能帮帮我吗？' end
 if s=='ring of blood in nagrand' then return '有人能帮忙做纳格兰的鲜血竞技场任务吗？' end
 if word(s,'quest') or word(s,'q') or find(s,'ring of blood',1,true) or find(s,'[',1,true) then return '有人能帮忙做 '..s..' 吗？' end
 return '有人能帮忙处理 '..s..' 吗？'
end
local someone='(?:someone|somebody|some1|anyone|anybody|any1)'

local function normalize(s)
 s=lower(trim(s))
 s=gsub(s,'’',"'")
 s=gsub(s,'%f[%w]some1%f[%W]','someone')
 s=gsub(s,'%f[%w]any1%f[%W]','anyone')
 s=gsub(s,'%f[%w]somebody%f[%W]','someone')
 s=gsub(s,'%f[%w]anybody%f[%W]','anyone')
 s=gsub(s,'%f[%w]could%f[%W]','can')
 s=gsub(s,'%f[%w]wanna%f[%W]','want to')
 s=gsub(s,'%f[%w]dont%f[%W]',"don't")
 s=gsub(s,'%f[%w]cannot%f[%W]',"can't")
 s=gsub(s,'%f[%w]cant%f[%W]',"can't")
 s=gsub(s,'%f[%w]plz%f[%W]','pls')
 s=gsub(s,'%f[%w]please%f[%W]','pls')
 return s
end
local shortmap={
 ['no']='不',['nah']='不',['nope']='不',['no ty']='不用了，谢谢',['no thanks']='不用了，谢谢',['no thx']='不用了，谢谢',
   ['no thank you']='不用了，谢谢',
 ['no problem']='没事，没问题',['no problems']='没事，没问题',['all good']='没事，没问题',['np']='没事，没问题',
 ['no more']='已有足够的',['no more wipes']='别再灭团了',['no need']='不需要',['no time']='没时间',['no one here']='这里没人',
   ['no one']='没人',['nobody']='没人',
 ['not ready']='还没准备好',['not yet']='还没有',['not now']='现在不行',['not enough']='还不够',
 ['what is your name']='你叫什么名字？',['no invite']='没有邀请',['no loot']='没有战利品',
 ["don't pull"]='别开怪',["don't attack"]='别攻击',["don't pull yet"]='先别开怪',
 ['trust no one']='不要相信任何人',['flying omw']='正在飞过去',['omw']='在路上',['on my way']='在路上',
 ['who is mt']='谁是主坦？',['why no aoe']='为什么不用群攻？',['why no aoe btw']='为什么不用群攻？',
 ['who has key']='谁有钥匙？',['who has the key']='谁有钥匙？',
 ['ready']='准备好了吗？',['are you ready']='你准备好了吗？',['you ready']='你准备好了吗？',['u ready']='你准备好了吗？',
 ['u coming']='你来吗？',['can i join']='我能加入吗？',['can i get in']='我能加入吗？',
 ['can i get inv']='能拉我进组吗？',['can i get invite']='能拉我进组吗？',['can i get a inv']='能拉我进组吗？',
   ['can i get an inv']='能拉我进组吗？',
 ['i cannot log in']='我无法登录',["i can't log in"]='我无法登录',
 ['i dont know']='我不知道',["i don't know"]='我不知道',['idk']='我不知道',
 ['idk what that means']='我不知道那是什么意思',['idk what this means']='我不知道那是什么意思',['idk what it means']='我不知道那是什么意思',
 ['i dont know what that means']='我不知道那是什么意思',["i don't know what that means"]='我不知道那是什么意思',
 ['pull the boss now']='现在开Boss',['pull boss now']='现在开Boss',
 ['no1 join']='没人想加入',['no 1 join']='没人想加入',['no one join']='没人想加入',
 ['inv me']='拉我进组，谢谢',['invite me']='拉我进组，谢谢',['inv me pls']='拉我进组，谢谢',['invite me pls']='拉我进组，谢谢',
 ['pls help']='请帮帮我',['pls help me']='请帮帮我',
 ['ty']='谢谢',['thx']='谢谢',['thanks']='谢谢',['thank you']='谢谢',['ty all']='谢谢大家',['thx all']='谢谢大家',
   ['thanks all']='谢谢大家',['thank you all']='谢谢大家',['thanks guys']='谢谢大家',['ty guys']='谢谢大家',
 ['can someone help']='有人能帮我吗？',['can anyone help']='有人能帮我吗？',['someone can help']='有人能帮我吗？',
 ['can someone help me']='有人能帮我吗？',['can anyone help me']='有人能帮我吗？',['someone can help me']='有人能帮我吗？',
 ['can someone inv me']='有人能邀请我进组吗？',['can someone invite me']='有人能邀请我进组吗？',['can anyone inv me']='有人能邀请我进组吗？',
   ['can anyone invite me']='有人能邀请我进组吗？',
 ['someone can invite me']='有人能邀请我进组吗？',['someone can inv me']='有人能邀请我进组吗？',
 ['anyone else want to join']='还有人想加入吗？',['anyone else wants to join']='还有人想加入吗？',
}
function P.Sentence(input,evt)
 local s=normalize(input)

 local bare=stripped(s)
 if shortmap[bare] then return shortmap[bare] end

 if find(bare,'^can%s+') then bare=gsub(bare,'%s+pls$','') end
 local polite=bare:gsub('%s+pls$','')
 if shortmap[polite] then return shortmap[polite] end
 if bare=='no res' or bare=='no ress' or bare=='bop gear' then return nil end
 if match(bare,'^no%s*1%s+wants?%s+to%s+join$') then return '没人想加入' end
 local pron,r=match(bare,'^(i)%s+don.t%s+need%s+any%s+more%s+(%a+)$')
 if not pron then pron,r=match(bare,'^(we)%s+don.t%s+need%s+any%s+more%s+(%a+)$') end
 if not pron then pron,r=match(bare,'^(i)%s+don.t%s+need%s+more%s+(%a+)$') end
 if not pron then pron,r=match(bare,'^(we)%s+don.t%s+need%s+more%s+(%a+)$') end
 if pron and ROLE[r] then return (pron=='i' and '我' or '我们')..'不再需要'..role(r)..'了' end
 pron,r=match(bare,'^(i)%s+don.t%s+need%s+(%a+)$')
 if not pron then pron,r=match(bare,'^(we)%s+don.t%s+need%s+(%a+)$') end
 if pron and ROLE[r] then return (pron=='i' and '我' or '我们')..'不需要'..role(r) end
 local act=match(bare,'^can%s+you%s+pls%s+(%a+)%s+me$') or match(bare,'^can%s+you%s+(%a+)%s+me%s+pls$') or match(bare,
   '^can%s+you%s+(%a+)%s+me$')
 if act then local acts={invite='拉我进组',inv='拉我进组',heal='治疗我',help='帮帮我',summon='拉我过去',res='复活我',ress='复活我',rez='复活我'}
  if acts[act] then return '你能'..acts[act]..'吗？' end end
 local t=match(bare,'^who%s+has%s+(.+)$') or match(bare,'^who%s+got%s+(.+)$')
 if t then return '谁有 '..object(t)..'？' end
 t=match(bare,'^what%s+is%s+(.+)$');if t then return object(t)..' 是什么？' end
 act=match(bare,'^who%s+can%s+(%a+)$')
 local actnames={heal='治疗',tank='当坦克',dps='打输出',summon='召唤',res='复活',ress='复活',rez='复活'}
 if act and actnames[act] then return '谁能'..actnames[act]..'？' end
 local who,ability=match(bare,'^need%s+(%a+)%s+who%s+can%s+(%a+)$')
 if not who then who,ability=match(bare,'^we%s+need%s+(%a+)%s+who%s+can%s+(%a+)$') end
 if who and (who=='someone' or who=='anyone') and ({heal=1,tank=1,summon=1,help=1})[ability] then
  return '需要一名能'..({heal='治疗',tank='当坦克',summon='召唤',help='帮忙'})[ability]..'的玩家' end
 local nr=match(bare,'^no%s+more%s+(%a+)$')
 if nr and ROLE[nr] then return '已有足够的'..role(nr) end
 nr=match(bare,'^no%s+(%a+)$');if nr and ROLE[nr] then return '没有'..role(nr) end
 local r2,obj=match(bare,'^no%s+need%s+(%a+)%s+for%s+(.+)$')
 if r2 and ROLE[r2] then return '打 '..object(obj)..' 不需要'..role(r2) end
 nr=match(bare,'^no%s+more%s+(%a+)%s+needed$') or match(bare,'^no%s+more%s+(%a+)%s+wanted$')
 if nr and ROLE[nr] then return '已有足够的'..role(nr) end
 nr=match(bare,'^need%s+some%s+(%a+)$') or match(bare,'^we%s+need%s+some%s+(%a+)$')
 if nr then if nr=='help' then return '需要帮忙' end if ROLE[nr] then return '需要几名'..role(nr) end end
 local cannot,action=match(bare,'^(i)%s+can.t%s+(%a+)$')
 if not cannot then action=match(bare,'^can.t%s+(%a+)$') end
 local cantactions={join='我没法加入',come='我来不了',go='我去不了',help='我帮不了忙'}
 if action and cantactions[action] then return cantactions[action] end
 local v=match(bare,"^i%s+don.t%s+(%a+)$") or match(bare,"^don.t%s+(%a+)$")
 if v then local n={know='我不知道',need='我不需要',have='我没有',want='我不想要'} if n[v] then return n[v] end end
 local n,unit=match(bare,'^brb%s+(%d+)%s*(%a+)$')
 if n and ({sec=1,secs=1,second=1,seconds=1,min=1,mins=1,minute=1,minutes=1})[unit] then return '暂离'..n..(sub(unit,
   1,3)=='min' and '分钟' or '秒')..'，马上回来' end
 local item=match(bare,'^inv%s+me%s+for%s+(.+)$') or match(bare,'^invite%s+me%s+for%s+(.+)$')
 if item then return object(item)..' 拉我进组' end
 t=match(bare,'^where%s+is%s+(.+)$') or match(bare,'^where%s+are%s+(.+)$')
 if t then return object(t)..' 在哪里？' end
 local count,rr,obj=match(bare,'^need%s+(%d+)%s+(%a+)%s+for%s+(.+)$')
 if not count then count,rr,obj=match(bare,'^we%s+need%s+(%d+)%s+(%a+)%s+for%s+(.+)$') end
 if count and ROLE[rr] then return '打 '..object(obj)..' 还需要'..count..'名'..role(rr) end
 local extra=match(bare,'^need%s+(%d+)%s+more%s+(%a+)$')
 if extra then local a,b=match(bare,'^need%s+(%d+)%s+more%s+(%a+)$');return '还需要'..a..'名'..role(b) end

 local o=match(bare,'^is%s+there%s+anyone%s+for%s+(.+)$') or match(bare,'^is%s+anyone%s+for%s+(.+)$') or match(bare,
   '^is%s+anyone%s+(.+)$')
 if o then return '有人想参加 '..object(o)..' 吗？' end
 local b=match(bare,'^lf%s+someone%s+for%s+(.+)$')
 if not b then b=match(bare,'^looking%s+for%s+someone%s+for%s+(.+)$') or match(bare,'^lf%s+anyone%s+for%s+(.+)$') or match(bare,
   '^looking%s+for%s+anyone%s+for%s+(.+)$') end
 if b then return '寻找一起'..verb(b)..' '..object(b)..' 的玩家' end
 b=match(bare,'^lf%s+someone%s+with%s+(.+)$') or match(bare,'^looking%s+for%s+someone%s+with%s+(.+)$')
 if b then return '找会 '..(TRADE[object(b)] or object(b))..' 的玩家' end
 b=match(bare,'^anyone%s+with%s+(.+)$') or match(bare,'^anybody%s+with%s+(.+)$')
 if b then return '有会 '..(TRADE[object(b)] or object(b))..' 的玩家吗？' end
 b=match(bare,'^anyone%s+for%s+(.+)$')
 if b then return '有人想'..verb(b)..' '..object(b)..' 吗？' end
 local begin=match(bare,'^(can%s+someone)%s+(.+)$') or match(bare,'^(can%s+anyone)%s+(.+)$') or match(bare,
   '^(someone%s+can)%s+(.+)$')
 if begin then
  local tail=match(bare,'^can%s+someone%s+(.+)$') or match(bare,'^can%s+anyone%s+(.+)$') or match(bare,
    '^someone%s+can%s+(.+)$')
  if tail then
   local ob=match(tail,'^help%s+me%s+with%s+(.+)$') or match(tail,'^help%s+with%s+(.+)$')
   if ob then return request_help(ob) end
   ob=match(tail,'^send%s+me%s+(.+)$')
   if ob then
    ob=object(ob)
    if find(ob,'elvui',1,true) then
     ob=gsub(ob,'%f[%w]ret%s+pala%f[%W]','惩戒骑');ob=phrase(ob,'elvui profile','ElvUI配置')
     ob=phrase(ob,'ElvUI配置 for 惩戒骑','惩戒骑的ElvUI配置')
    end
    return '有人能把 '..ob..' 发给我吗？'
   end
  end
 end

 for _,action in ipairs({'do','run','join','go to'}) do
  local activity=match(bare,'^anyone%s+want%s+to%s+'..action:gsub(' ','%%s+')..'%s+(.+)$')
  if activity then return '有人想'..verb(activity)..' '..object(activity)..' 吗？' end
 end
 b=match(bare,'^anyone%s+need%s+(.+)$') or match(bare,'^anyone%s+needs%s+(.+)$') or match(bare,
   '^anyone%s+want%s+(.+)$') or match(bare,'^anyone%s+wants%s+(.+)$')
 if b then return '有人需要 '..object(b)..' 吗？' end
 b=match(bare,'^anyone%s+have%s+(.+)$') or match(bare,'^anyone%s+has%s+(.+)$') or match(bare,'^anyone%s+got%s+(.+)$')
 if b then return '有人有 '..object(b)..' 吗？' end
 for _,action in ipairs({'do','run','join','go to'}) do
  b=match(bare,'^anyone%s+want%s+to%s+'..action:gsub(' ','%%s+')..'%s+(.+)$')
  if b then return '有人想'..verb(b)..' '..object(b)..' 吗？' end
 end
 b=match(bare,'^someone%s+is%s+making%s+a?%s*group$') or match(bare,'^someone%s+is%s+forming%s+a?%s*group$')
 if b or bare=='someone is making a group' or bare=='someone is forming a group' or bare=='someone is making group' then return '有人正在组队' end
 local opt,action,rest=match(bare,'^(i)%s+want%s+to%s+(%a+)%s+(.+)$')
 if not action then action,rest=match(bare,'^want%s+to%s+(%a+)%s+(.+)$') end
 if action and ({["do"]=1,run=1,join=1})[action] then return (opt and '我' or '')..'想'..verb(rest)..' '..object(rest) end
 local uact,thing=match(bare,'^u%s+guys%s+want%s+to%s+(%a+)%s+(.+)$')
 if uact and ({["do"]=1,run=1,join=1})[uact] then return '你们想'..verb(thing)..' '..object(thing)..' 吗？' end
 return nil
end
function P.Inline(s, original)

 s=phrase(s,"i don't see them no more",'我再也看不到他们')
 s=phrase(s,"i dont see them no more",'我再也看不到他们')
 s=phrase(s,"don't see them no more",'再也看不到他们')
 if Haidetrans_V19_Context and Haidetrans_V19_Context.IsRecruitment
     and Haidetrans_V19_Context.IsRecruitment(original or s) then
  s=gsub(s,"%f[%w]no%s+more%s+war['’]?s%f[%W]",'已有足够的战士')
 end
 s=phrase(s,'no problems','没问题');s=phrase(s,'no problem','没问题')
 for _,v in ipairs({{'no thanks','不用了，谢谢'},{'no thx','不用了，谢谢'},{'no ty','不用了，谢谢'},{'no need',
     '不需要'},{'no time','没时间'},{'no one','没人'},{'nothing ress','无预留'},{'nothing res','无预留'},
   {'some people','一些人'},{"don't pull",'别开怪'},{'dont pull','别开怪'},{"don't attack",'别攻击'},
   {'dont attack','别攻击'},{'no wipe','不灭团'},{'no wipes','不灭团'},{'not ready','还没准备好'},{'not yet',
     '还没有'},{'some help','帮个忙'},{'cannot join','无法加入'},{"can't join",'无法加入'},{"don't know",
     '不知道'},{'dont know','不知道'}}) do s=phrase(s,v[1],v[2]) end
 s=gsub(s,'%f[%w]no%s+more%s+(%a+)%s+needed%f[%W]',function(r)return ROLE[r] and '已有足够的'..role(r) or 'no more '..r..' needed' end)
 s=gsub(s,'%f[%w]no%s+more%s+(%a+)%f[%W]',function(r)return ROLE[r] and '已有足够的'..role(r) or 'no more '..r end)
 s=phrase(s,'no more wipes','别再灭团');s=phrase(s,'no more wipe','别再灭团')
 s=phrase(s,'no more','已有足够的')
 s=gsub(s,'%f[%w]no%s+(%a+)%s+needed%f[%W]',function(r)return ROLE[r] and '没有'..role(r) or 'no '..r..' needed' end)
 s=gsub(s,'%f[%w]some%s+(%a+)%f[%W]',function(r)return ROLE[r] and '几名'..role(r) or 'some '..r end)
 s=gsub(s,'%f[%w]can%s+someone%f[%W]','有人能');s=gsub(s,'%f[%w]can%s+anyone%f[%W]','有人能');s=phrase(s,'someone can','有人能')
 return s
end

function P.Pop(s, original, evt)
 local raw=lower(original or s)

 for _,e in ipairs({
   {'pop music','流行音乐'}, {'pop song','流行歌曲'}, {'pop star','流行歌星'},
   {'boss will pop soon','首领马上刷新'}, {'boss pops soon','首领马上刷新'},
   {'instant queue pop','秒排'}, {'instant pop','秒排'}, {'insta pop','秒排'}, {'instapop','秒排'},
   {'queue popped','排到了'}, {'queue pop','排队匹配成功'},
   {'bg popped','战场排到了'}, {'rdf popped','随机本排到了'},
   {'waiting for pop','等待排队匹配'}, {'wait for pop','等待排队匹配'},
   {'pop heroism','开英勇'}, {'pop hero','开英勇'}, {'pop bloodlust','开嗜血'}, {'pop lust','开嗜血'},
   {'pop cooldowns','开爆发技能'}, {'pop cooldown','开爆发技能'}, {'pop cds','开爆发技能'}, {'pop cd','开爆发技能'},
   {'pop trinkets','开饰品'}, {'pop trinket','开饰品'},
 }) do s=phrase(s,e[1],e[2]) end
 local queue=(word(raw,'rdf') or word(raw,'rhc') or word(raw,'bg') or word(raw,'rbg')
   or word(raw,'queue') or word(raw,'queued') or word(raw,'dungeon') or word(raw,'battleground'))
 local spawn=(word(raw,'spawn') or word(raw,'respawn') or word(raw,'spawns') or word(raw,'boss') or word(raw,'mob'))
 local skill=(word(raw,'cd') or word(raw,'cds') or word(raw,'cooldown') or word(raw,'cooldowns')
   or word(raw,'hero') or word(raw,'heroism') or word(raw,'lust') or word(raw,'bloodlust') or word(raw,'trinket'))
 local music=word(raw,'music') or word(raw,'song') or word(raw,'star') or word(raw,'genre')
 if queue then
   s=sw(s,'popped','排到了')
   s=sw(s,'pop','排到')
 elseif spawn then
   s=sw(s,'popped','刷新了')
   s=sw(s,'pop','刷新')
 elseif skill then
   s=sw(s,'pop','开')
 elseif not music then

   s=sw(s,'pop','\005HT_POP_UNKNOWN\006')
 end
 return s
end

local GIB={luo=true,goth=true,ash=true,vrum=true,eynes=true,nagan=true,ador=true,noth=true,
  veld=true,gloin=true,hir=true,far=true,bor=true,se=true,ti=true,nud=true,agol=true,uden=true}
local SAFE={lfm=1,icc=1,toc=1,togc=1,voa=1,rs=1,rdf=1,rhc=1,need=1,wts=1,wtb=1,the=1,['for']=1,
  ['and']=1,we=1,can=1,could=1,you=1,i=1,but=1,was=1,were=1,have=1,has=1,['do']=1,does=1,
  someone=1,anyone=1,please=1,help=1,what=1,who=1,["not"]=1}
function P.IsGibberish(s)
 local count,gib,short,known=0,0,0,false
 for w in lower(s):gmatch('[%a]+') do count=count+1;if GIB[w] then gib=gib+1 end;if #w<=3 then short=short+1 end;
   if SAFE[w] then known=true end end
 return count>=5 and (gib/count>=0.27 or (count>=8 and short/count>=0.70 and not known))
end

function P.Advanced(s,original)
 s=gsub(s,'%f[%w]icc%s*(10)%s*(%d%d?)%s*/%s*12%s*hc%f[%W]','icc%1（%2/12英雄进度）')
 s=gsub(s,'%f[%w]icc%s*(25)%s*(%d%d?)%s*/%s*12%s*hc%f[%W]','icc%1（%2/12英雄进度）')
 s=gsub(s,'%f[%d](%d+)%s*x%s*(lod)%f[%W]','%1场黎明之光团')
 s=gsub(s,'%f[%d](%d+)%s*x%s*(rs%s*%-?%s*25%s*[hH][cC]?)%f[%W]',function(n,raid) return n..'场'..raid..'团' end)
 s=gsub(s,'%f[%d](%d+)%s*x%s*(icc%s*%-?%s*25%s*[hH][cC]?)%f[%W]',function(n,raid) return n..'场'..raid..'团' end)

 s=gsub(s,'%f[%w]fully?%s+gem[s]?%s*%+%s*full%s+enchant[s]?%f[%W]','宝石插满、附魔齐全')
 s=gsub(s,'%f[%w]full%s+gem[s]?%s*%+%s*enchant[s]?%f[%W]','宝石插满、附魔齐全')
 s=gsub(s,'%f[%w]full%s+gem[s]?%s*%+%s*enchat%f[%W]','宝石插满、附魔齐全')
 s=gsub(s,'%f[%w]pos%s*%-?%s*hm%f[%W]','5人英雄萨隆矿坑')
 s=gsub(s,'%f[%w]fos%s*%-?%s*hm%f[%W]','5人英雄灵魂洪炉')
 s=gsub(s,'%f[%d](%d+)%s*boe%s*itms%f[%W]','%1件装绑装备')
 s=gsub(s,'%f[%d](%d+)%s*boe%f[%W]','%1件装绑装备')
 s=gsub(s,'%f[%d](%d+)%s*bis%s*itms%f[%W]','%1件毕业装备')
 s=gsub(s,'%f[%d](%d+)%s*bis%s*items%f[%W]','%1件毕业装备')
 s=gsub(s,'%f[%w]x%s*2%s+profis%f[%W]','双专业')
 s=gsub(s,'%f[%d](%d+)%s*nm%s*marks?%f[%W]','%1个普通印记')
 s=gsub(s,'%f[%d](%d+)%s*n%s*marks?%f[%W]','%1个普通印记')
 s=gsub(s,'%f[%d](%d+)%s*hc%s*marks?%f[%W]','%1个英雄印记')
 s=gsub(s,'%f[%d](%d+)%s*hm%s*marks?%f[%W]','%1个英雄印记')
 s=gsub(s,'%f[%d](%d+)%s*h%s*marks?%f[%W]','%1个英雄印记')
 s=gsub(s,'%f[%w]we%s+can%s+teach%s+tactics%s+but%s+we%s+can.t%s+fix%s+stupid%f[%W]','我们可以教打法，但无法改变不愿学习的态度')
 s=gsub(s,'%f[%w]join%s+our%s+(discord)%f[%W]','加入我们的%1')
 s=phrase(s,'to strengthen','以增强')
 s=gsub(s,'%f[%w]we.re%s+an?%s+end%s*game%s+raiding%s+guild%f[%W]','我们是一家高端团本公会')
 s=gsub(s, '%f[%w]we.re%s+an?%s+([%w%s]+)%s+guild%f[%W]',
     function(what)
       if #what < 41 then
         return '我们是一家' .. trim(what) .. '公会'
       end
       return 'we are a ' .. what .. ' guild'
     end)
 s=phrase(s,'公会 looking for','公会，正在招募')
 s=sw(s,'equipped','装备');s=sw(s,'equipment','装备');s=sw(s,'equip','装备')
 s=sw(s,'troll','巨魔');s=phrase(s,'class talent','天赋');s=phrase(s,'class talents','天赋')
 s=sw(s,'speaking','交流')
 for _,r in ipairs({'heal','healer','dps','tank'}) do
  local cn=({heal='治疗',healer='治疗',dps='输出',tank='坦克'})[r]
  s=gsub(s,'%f[%w]need%s+'..r..'%s+for%s+pos%s*%-?%s*h%f[%W]','打5人英雄萨隆矿坑需要'..cn)
  s=gsub(s,'%f[%w]need%s+'..r..'%s+for%s+fos%s*%-?%s*h%f[%W]','打5人英雄灵魂洪炉需要'..cn)
  s=gsub(s,'^%s*lfm?%s+'..r..'%s+last%s+spots?%s*[!.]*%s*$','最后一个空位招'..cn)
 end
 s=phrase(s,'for more information','了解更多详情');s=phrase(s,'for more informations','了解更多详情');
   s=phrase(s,'for more details','了解更多详情')
 s=gsub(s,'%f[%w]raid%s+times?%s*:','活动时间：')
 s=gsub(s,'%f[%w]currently%s+doing%s+(%d+场)','目前安排%1')
 s=gsub(s,'%f[%w]clearing%s+(%d+场)','目前安排%1')
 s=phrase(s,'guild roster','团队名单');s=phrase(s,'roster','团队名单')
 s=gsub(s,'%f[%w]lf%s+melee%s+and%s+heal%s+for%s+(5人英雄[^ ]+)','打%1招募近战输出和治疗')
 s=gsub(s,'%f[%w]lfm%s+melee%s+and%s+heal%s+for%s+(5人英雄[^ ]+)','打%1招募近战输出和治疗')
 s=phrase(s,'guild raid run','公会团');s=phrase(s,'guild raid runs','公会团')
 s=phrase(s,'boost runs','代刷团');s=phrase(s,'boosting runs','代刷团')
 s=phrase(s,'raid experience','团本经验');s=phrase(s,'raid raiders','团本玩家')
 s=sw(s,'raiding','打团');s=sw(s,'experienced','有经验');s=sw(s,'pov','视角');s=sw(s,'dynamics','动态')
 s=phrase(s,'togc immortality','大十字军的试炼“对不朽的嘉奖”成就团')
 s=sw(s,'infos','详情');s=sw(s,'details','详情');s=sw(s,'immortality','不朽')
 s=sw(s,'achivs','成就');s=sw(s,'achis','成就');s=sw(s,'achieves','成就');s=sw(s,'achieve','成就')
 s=sw(s,'information','信息');s=sw(s,'informations','信息')
 s=sw(s,'raiders','团本玩家');s=sw(s,'skilled','技术熟练')
 s=phrase(s,'looking for','正在招募')
 return s
end

function P.Game(s,original,activity)
 local recruiting = Haidetrans_V19_Context and Haidetrans_V19_Context.IsRecruitment
   and Haidetrans_V19_Context.IsRecruitment(original)
 if recruiting then s=phrase(s,'rest dps','其余队员为输出') end
 s=phrase(s,'prot pal','防骑');s=phrase(s,'protection paladin','防骑');s=phrase(s,'protection pala','防骑')
 s=phrase(s,'protection warrior','防战');s=phrase(s,'prot warr','防战');s=phrase(s,'prot war','防战')
 s=phrase(s,'discipline priest','戒律牧');s=phrase(s,'disco priest','戒律牧');s=phrase(s,'disc priest','戒律牧')
 s=sw(s,'shp','暗牧');s=sw(s,'spriest','暗牧');s=sw(s,'crouge','战斗贼');s=sw(s,'crogue','战斗贼');s=sw(s,'crog','战斗贼')
 s=sw(s,'achie','成就');s=sw(s,'achiev','成就')

 if recruiting then s=sw(s,'war','战士') end
 local classes={dps='输出',rdps='远程输出',mdps='近战输出',tank='坦克',tanks='坦克',heal='治疗',heals='治疗',
   healer='治疗',healers='治疗',disco='戒律牧',shp='暗牧',hpala='奶骑',hpal='奶骑',bdk='血DK',rsham='奶萨'}
 s=gsub(s,'%f[%d](%d+)([%a]+)%f[%W]',function(n,r) return classes[r] and n..classes[r] or n..r end)

 local function role_list(n1,r1,n2,r2,n3,r3,n4,r4)
  if not classes[r1] or not classes[r2] then return nil end
  local bits={(n1 or '')..classes[r1],(n2 or '')..classes[r2]}
  if n3 and classes[r3] then table.insert(bits,n3..classes[r3]) end
  if n4 and classes[r4] then table.insert(bits,n4..classes[r4]) end
  if #bits==2 then return '需要'..bits[1]..'和'..bits[2] end
  return '需要'..table.concat(bits,'、',1,#bits-1)..'和'..bits[#bits]
 end
 s=gsub(s,'%f[%w]need%s+(%d+)%s*(%a+)%s+(%d+)%s*(%a+)%s+(%d+)%s*(%a+)%s+(%d+)%s*(%a+)%f[%W]',
   function(a,b,c,d,e,f,g,h) return role_list(a,b,c,d,e,f,g,h) or ('need '..a..' '..b..' '..c..' '..d..' '..e..' '..f..' '..g..' '..h) end)
 s=gsub(s,'%f[%w]need%s+(%d+)%s*(%a+)%s+(%d+)%s*(%a+)%s+(%d+)%s*(%a+)%f[%W]',function(a,
   b,c,d,e,f) return role_list(a,b,c,d,e,f) or ('need '..a..' '..b..' '..c..' '..d..' '..e..' '..f) end)
 s=gsub(s,'%f[%w]need%s+(%d+)%s*(%a+)%s+(%d+)%s*(%a+)%f[%W]',function(a,b,c,d) return role_list(a,
   b,c,d) or ('need '..a..' '..b..' '..c..' '..d) end)
 if activity=='NAXX' and (word(original,'qrun') or word(original,'qrunn') or word(original,'quest runs')) then
  s=sw(s,'qrun','周常任务团');s=sw(s,'qrunn','周常任务团');s=phrase(s,'quest runs','周常任务团')
 end
 s=gsub(s,'%[%s*boe%s*/%s*primo%s+ress%s+only%s*%]','【仅装绑和源生萨隆邪铁预留】')
 if word(original,'lfm') or word(original,'lf') or word(original,'wts') then
  for _,loot in ipairs({'gts','cts','sts','skull','sfs','dbw','warglaives','muradin'}) do
   s=gsub(s,'%f[%w]'..loot..'%s+res[sz]?%f[%W]',loot..' 预留')
  end
 end
 return s
end

function P.Resistance(s,original)
 local raw=lower(original)
 if word(raw,'icc') or word(raw,'toc') or word(raw,'rs') or word(raw,'boe') or word(raw,
   'orb') or word(raw,'loot') then return s end
 for _,school in ipairs({'frost','fire','shadow','arcane','nature'}) do
  s=gsub(s,'%f[%w]'..school..'%s+res%s+gear%f[%W]',school..' 抗性装备')
  s=gsub(s,'%f[%w]'..school..'%s+res%s+cap%f[%W]',school..' 抗性上限')
  s=gsub(s,'%f[%w]'..school..'%s+res%f[%W]',school..' 抗性')
 end
 s=gsub(s,'%f[%w]res%s+gear%f[%W]','抗性装备')
 s=gsub(s,'%f[%w]res%s+cap%f[%W]','抗性上限')
 return s
end

function P.ResSense(s,source,evt)
 local src=lower(source)
 local raid=false
 for _,w in ipairs({'icc','toc','togc','rs','voa','naxx','ulduar','os','eoe','ps','boe',
   'orb','orbs','sfs','blood','trinket','loot','reserved','reserve','sts','cts'}) do if word(src,
   w) then raid=true;break end end
 local num=0;for _ in src:gmatch('[%a]+') do num=num+1 end
 local target=match(src,'%f[%w]res[sz]*%s+me%f[%W]') or match(src,'%f[%w]res[sz]*%s+him%f[%W]') or match(src,
   '%f[%w]res[sz]*%s+her%f[%W]') or match(src,'%f[%w]res[sz]*%s+us%f[%W]')
 local ask=find(src,'can%s+u%s+res[sz]*') or find(src,'can%s+you%s+res[sz]*') or find(src,'could%s+u%s+res[sz]*')
 local isrevive=in_group(evt) and num<=7 and not raid and (target or ask)
 if isrevive then
  if find(src,'res[sz]*%s+me%s+pls') then return gsub(s,'%f[%w]res[sz]*%s+me%s+pls%f[%W]','请复活我') end
  if find(src,'res[sz]*%s+me') then return gsub(s,'%f[%w]res[sz]*%s+me%f[%W]','复活我') end
 end
 return s
end

function P.ExplicitLocationContext(raw,location)
 local s=lower(raw);local found,number=nil,0
 local instances={{'ICC',{'icc','icecrown citadel'}},{'TOC',{'toc','togc','trial of the crusader',
       'trial of the champion'}},{'RS',{'rs','ruby sanctum'}},{'VOA',{'voa','vault of archavon'}},
   {'NAXX',{'naxx','naxxramas'}},{'ULD',{'uld','ulduar'}}}
 for _,entry in ipairs(instances) do
  local ok=false
  for _,v in ipairs(entry[2]) do if word(s,v) or (#v>3 and find(s,v,1,true)) or find(s,
    '%f[%w]'..esc(v)..'%d') then ok=true;break end end
  if ok then number=number+1;found=entry[1] end
 end
 if number>1 then return nil end
 if number==1 then return found end
 local loc = ''
 if type(location) == 'table' then
  loc = lower((location.instance or '') .. ' '
      .. (location.zone or '') .. ' '
      .. (location.subzone or ''))
 else
  loc = lower(location or '')
 end
 for _,entry in ipairs(instances) do for _,v in ipairs(entry[2]) do if find(loc,v,1,true) then return entry[1] end end end
 return nil
end

function P.PreProtect(source)
 source=gsub(source,'%[%s*[bB][oO][eE]%s*[/+]%s*[pP][rR][iI][mM][oO]%s+[rR][eE][sS][sS]?%s+[oO][nN][lL][yY]%s*%]',
   '【仅装绑和源生萨隆邪铁预留】')
 source=gsub(source,'%[%s*[bB][oO][eE]%s*[/+]%s*[pP][rR][iI][mM][oO]%s+[rR][eE][sS][eE][rR][vV][eE][dD]%s+[oO][nN][lL][yY]%s*%]',
   '【仅装绑和源生萨隆邪铁预留】')
 return source
end
