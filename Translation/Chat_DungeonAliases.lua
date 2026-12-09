Haidetrans_DungeonAliases = Haidetrans_DungeonAliases or {}
local D = Haidetrans_V12_Data
if D and D.words and D.phrases then
    D.words.rhc = '随机英雄本'
    D.words.rch = '随机英雄本'
    D.words.zg = '祖尔格拉布'
    D.words.zug = '祖尔格拉布'
    local phrases = {
        {'random heroic dungeon', '随机英雄本'},
        {'zul gurub', '祖尔格拉布'},
        {"zul'gurub", '祖尔格拉布'},
    }
    for i = #phrases, 1, -1 do
        table.insert(D.phrases, 1, phrases[i])
    end
end
