if GetScriptDirectory == nil then GetScriptDirectory = function() return "bots" end end
local Utils = require(GetScriptDirectory() .. '/FuncLib/systems/utils')
local Customize = require(GetScriptDirectory() .. '/FuncLib/systems/custom_loader')

local M = {}
M.defaultPostfix = 'OHA'
M.maxTeamSize = 12

-- Curated from live Dota 2 Europe Leaderboards (dota2.com/leaderboards)
local radiantPool = {
    "Ашот Камшот",
    "залупа свиная",
    "ДРЕВНИЙ КВАКУН",
    "Стив Блоуджобс",
    "Спермопаста Саша",
    "писюняка прайм",
    "сильнаясперма1998",
    "сру говном",
    "Анальная язвочка",
    "Водитель по губам",
    "Влажный завхоз",
    "МИША СЛИЗЬ",
    "ЯЙЦЕДЁР",
    "иван говнов",
    "КАБАН ГАБЕН",
    "киберблядина",
    "Vomit^^Рыгачки",
    "король жопа",
    "ЗAВAЛИ ЕБAЛО",
    "стабильно хуевый",
    "agent Лёха Попуск",
    "Саня Кегля",
    "Такса в туфлях",
    "КоТэ ПоД НаРкОтЭ",
    "Фахівець",
    "Захар Беркут",
    "бойовий папуг",
    "палач.ua",
    "темний бабай",
    "хомяцьок",
    "fentanylpool expert",
    "shaker mid afk",
    "You can't win with me.",
    "Horny and tilted",
    "Bombaclat gameplay",
    "PIVO VERY HARD",
    "0% Win rate",
    "offlane npc",
    "Piss drawer",
    "sick my duck",
}

local direPool = {
    "ОБРАСТАЮ ВОЛОСАМ",
    "матвейубийца2013",
    "Даня Адидас",
    "Гарри потный",
    "Безумный Лёха",
    "я в дурдом",
    "СВАГАТЫРЬ",
    "я ракаю пуджа",
    "Я ранг 1000 (гг)",
    "НУ АККБАЕР И ЧЕ",
    "Капибара Prime(нет)",
    "БЕТМЕНннннннн",
    "Стас сигма гуччи",
    "Свен с армлетом",
    "Едрён батон (1/2 prime",
    "игрок в нарды",
    "Богдан иду в про",
    "4 выблядка",
    "Главный по 322",
    "160 cм зек",
    "Ольга Пузова",
    "АКБАЕР2007",
    "Жабная Чича",
    "САКАЕШ КОК (2)",
    "дарквилоу хентай",
    "пластилин колец",
    "1 IQ ДО ГЕНИЯ",
    "7к червь",
    "Анальный гений",
    "Менеджер Тему",
    "егорпомидор",
    "Быдло начитанное",
    "могу вруинить",
    "кто пиздел?",
    "7100птс 10кпоряды",
    "sex instructor",
    "Bomj German",
    "JORA KARAMEL",
    "Road to 2k MMR",
    "Krinzhik (volume100%)",
}

local teamTags = {
    "2K", "LP", "TILT", "MID", "322", "PUB", "ZXC", "EZ", "GG", "FEED"
}

local function shuffleCopy(list)
    local copy = {}
    for i = 1, #list do
        copy[i] = list[i]
    end
    for i = #copy, 2, -1 do
        local j = RandomInt(1, i)
        copy[i], copy[j] = copy[j], copy[i]
    end
    return copy
end

local function buildTeam(customNames, customTag, pool)
    local candidates = shuffleCopy(pool)
    local overridden = {}

    if customNames and #customNames > 0 then
        for i = 1, #customNames do
            if customNames[i] and customNames[i] ~= 'Random' then
                candidates[i] = customNames[i]
                table.insert(overridden, customNames[i])
            end
        end
    end

    local showTag = Customize and Customize.Enable and Customize.Show_Team_Names
    local tag = (customTag and customTag ~= '') and customTag or teamTags[RandomInt(1, #teamTags)]

    local result = {}
    for i = 1, M.maxTeamSize do
        local name = table.remove(candidates, 1) or ("Бот " .. tostring(i))
        if Utils.HasValue(overridden, name) or not showTag then
            table.insert(result, name)
        else
            table.insert(result, tag .. "." .. name)
        end
    end
    return result
end

function M.generateTeams(customTeams)
    local radiantCustom = customTeams and customTeams.Radiant or {}
    local direCustom = customTeams and customTeams.Dire or {}
    local radiantTag = (Customize and Customize.Enable and Customize.Radiant_Team_Name) or nil
    local direTag = (Customize and Customize.Enable and Customize.Dire_Team_Name) or nil

    return {
        Radiant = buildTeam(radiantCustom, radiantTag, radiantPool),
        Dire = buildTeam(direCustom, direTag, direPool),
    }
end

return M
