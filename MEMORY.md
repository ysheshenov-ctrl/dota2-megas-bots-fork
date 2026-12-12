# MEMORY — OHA Megas Fork

> Документ для швидкого відновлення контексту після `/compact` або в новій сесії.

## 1. Де лежить проєкт і як запускається
- **Незалежний локальний Git-форк (безпечно поза Dota 2, щоб не заважав VAC):**
  `d:\SteamLibrary\dota2-megas-fork`
- **Увімкнути ботів перед bot-матчем (`Local Dev Script`):**
  `d:\SteamLibrary\dota2-megas-fork\bots_on.bat` (копіює тільки чисті файли ботів без `.git` у `vscripts\bots`, не чіпаючи `vscripts\game\`)
- **Очистити перед онлайн-грою з людьми (VAC-safe):**
  `d:\SteamLibrary\dota2-megas-fork\vac_clean.bat` (прибирає `vscripts\bots` і `vscripts\game\Customize`)
- **Папка Steam Workshop (активний workspace IDE, Steam може її перезаписувати або перевіряти):**
  `d:\SteamLibrary\steamapps\workshop\content\570\3246316298`
- **Базова версія:** Open Hyper AI (OHA) `0.7.41`
- **Поточна версія форку:** **`v0.1.10`** (`Megas Fork v0.1.10 (OHA 0.7.41)`)
- **Гілка Git:** `main` (локальний репозиторій у `d:\SteamLibrary\dota2-megas-fork`, теги `v0.1.0` .. `v0.1.10`)

## 2. Правила розробки та версійності
- **Мова спілкування з користувачем:** українська, лаконічно, без води.
- **Локалізація ботів:** російську (`ru`) повністю видалено; дефолтна мова — українська (`uk`, аліас `ua`).
- **Версійність:** кожна нова зміна/фіча у форку `d:\SteamLibrary\dota2-megas-fork` збільшує патч-версію на `+0.0.1`, оновлює `FuncLib/systems/version.lua` та `CHANGELOG.md`, робить commit і annotated tag `vX.Y.Z` через:
  ```powershell
  .\bump-version.ps1 -Message "Опис зміни"
  ```
- **VAC-безпека:** НІКОЛИ не тримати `.git` або `vscripts\game\Customize` усередині `dota 2 beta`. Для тестів ботів запускати `bots_on.bat`, перед матчмейкінгом із людьми — `vac_clean.bat`.
- **Кодування:** усі `.lua` файли суворо **UTF-8 без BOM** (критично для Dota 2 LuaJIT + кирилиця).
- **Після кожної правки Lua:** проганяти PowerShell-аудит балансу `()`, `{}`, `[]`, `function|if|do` vs `end` та відсутності BOM.
- **Синхронізація:** правки робимо в workspace `3246316298` (або прямо у `d:\SteamLibrary\dota2-megas-fork`), копіюємо в `d:\SteamLibrary\dota2-megas-fork` і запускаємо `bump-version.ps1`.
- **Не ламати:** у `FuncLib/data/team_names.lua` обов'язково зберегти `c.defaultPostfix = 'OHA'` та `c.maxTeamSize = 12` (перевіряється у `FretBots.lua` та `FretBots/Chat.lua`).

---

## 3. Критичні факти та пастки Dota 2 Bot API (засвоєні уроки!)
1. **Окремі Lua VM між `hero_selection.lua` і ботами (`role.lua`):**
   - Зміни `RoleAssignment` у `hero_selection.lua` можуть НЕ передатися в ігрову VM ботів.
   - **Рішення:** у `FuncLib/systems/role.lua` працює `a.SolveOptimalRoles(team)` (повний перебір `5! = 120` перестановок по `hero_pos_weights.lua`), який запускається і в `role.lua` на старті PreGame, і в `UpdateLaneAssignments()` у `hero_selection.lua` — обидві VM дають 100% однакові позиції 1–5 (ручні `!pos X` на PreGame збережені).
2. **НІКОЛИ не блокувати `CDOTA_Bot_Script:Action_AttackUnit` мовчки в `global_overrides.lua`:**
   - Скрипт викликає `Action_AttackUnit` і робить `return`, тому мовчазне ігнорування "заморожує" бота (бот стоїть АФК і пропускає денаї/сейв).
   - Захист фарму робити в decision-точках (`mode_team_roam_generic.lua`, `mode_laning_generic.lua`, `mode_farm_generic.lua`), а в `global_overrides.lua` тримати лише м'який блок спелів сапорта по кріпах до `10 хв`, коли в радіусі `750` немає ворожих героїв.
3. **У 90% сапортів на лінії працює вбудований Valve C++ laning mode (`g == nil` у `mode_laning_generic.lua`):**
   - Тому активний денай своїх кріпів для 100% усіх сапортів реалізовано через `k.GetLastHitCreep()` у `mode_team_roam_generic.lua` (`BOT_DESIRE_OVERRIDE * 1.5`).
4. **У живого гравця (human) `GetActiveMode()` завжди `BOT_MODE_NONE`, а `GetTarget()` — `nil`:**
   - Тому перевірки типу `IsGoingOnSomeone(ally)` НЕ спрацьовують на людину! Для реакції на живого гравця (дайв під вишку, смок-ганг, пінги) потрібно перевіряти `WasRecentlyDamagedByHero`, `enemy:GetAttackTarget() == ally`, `ally:GetAttackTarget()`, `HasModifier("modifier_smoke_of_deceit")`.
5. **Не можна писати в чат з `hero_selection.lua`:**
   - `ActionImmediate_Chat` є тільки на заспавненому герої (`PRE_GAME`+). Під час `HERO_SELECTION` писати в чат може лише серверний `FretBots.lua` (`GameRules:SendCustomMessage`).
6. **Таймер піку в Turbo / Bot Match:**
   - `IsHumanPlayerInTeam` не можна кешувати як `false` до `PRE_GAME`.
   - Занадто довгий `waitLim` у Turbo (~20–25с вся фаза піку) змушує Dota 2 примусово рандомити всіх ботів (`"навмання обирає"`).
   - У `v0.1.6` додано `_getStateTimeLeft()` через `GetGameStateTimeRemaining()` — боти чекають до `20с`, але гарантовано пікають, коли лишається `<= 7.0с` на таймері фази піку.
7. **Не створювати асиметрію проти команди гравця:**
   - Раніше відключення `defendPings` для команди людини, форсований fallback laning на сапортах людини й 14000-range assemble пінги роняли вінрейт — усе виправлено.

---

## 4. Карта реалізованих фіч по файлах
- **Драфт, ролі, синергії, контрпіки, бани:**
  - `hero_selection.lua` — порядок піку 5→4→3→1→2 без `ShufflePickOrder`, очікування людини до 20с (з `GetGameStateTimeRemaining() <= 7s` запобіжником), `_adaptRolesToHuman()`, `pcall`-броня, композиція команди (фронтлейн поз 3, квота дізейблів, анти-стек пасивних сапортів, анти `melee+melee`), бот-бани (`_nominateBotBans`).
  - `FuncLib/data/hero_pos_weights.lua` — перебалансовані ваги `{pos1..pos5}` для всіх 128 героїв.
  - `FuncLib/data/hard_counters.lua` — ~70 таблиць контрпіків (вкл. сапортів: CM, WD, Bane, SD, Omni, Abaddon тощо), двосторонні синергії (`M.Synergies`), `M.MetaBans`.
  - `FuncLib/systems/role.lua` — `a.SolveOptimalRoles(team)` (120 перестановок), синхронізація `!pos X`.
  - `FuncLib/systems/utils.lua` — фікс передчасного кешування `IsHumanPlayerInTeam`.
  - `FuncLib/hero/captain_mode.lua` — розумні бани й контрпіки в CM.
- **Українізація, трешток, ніки:**
  - `Customize/general.lua` — `Localization = 'uk'`, `Trash_Talk_Level = 2`, `Showoff_When_Ahead = true`, `Showoff_Strength = 1.0`, `Default_Difficulty = 0`, `Allow_To_Vote = false`.
  - `FuncLib/systems/localization.lua` — дефолт `uk` без `ru`, трешток, `say_smoke_follow`, `welcome_msgs` про 20с ("шкіряний").
  - `FuncLib/data/team_names.lua` — 80 ніків із EU Dota 2 leaderboard + `Ашот Камшот` без `.OHA`.
  - `FretBots.lua` — українські попередження 20с / 10с ("шкіряний") на екрані піку при активному FretBots.
- **Сапорти, денаї, захист під вишкою, смок-командир:**
  - `mode_team_roam_generic.lua` — активні денаї своїх кріпів для сапортів (`< 14 хв`, поруч із кором `<= 1150`), порятунок керрі на лейнінгу та на лоу-ХП (прибрано `HP > 0.2`).
  - `mode_assemble_generic.lua` — **Smoke Gank Commander Mode** (`desire = 0.92`: збір до засмоченого гравця, ТП, ескорт, 12–14с вікно гангу, `SetTarget` по цілі гравця або ворогу що б'є гравця) + **Tower-Dive / Ally-Save Trigger** (`desire = 0.86` під нашою вишкою / `0.76` на лінії, працює на живого гравця!).
  - `item_purchase_generic.lua` & `ability_item_usage_generic.lua` — резерв мінімум 1 Smoke of Deceit у крамниці для людей (`stock >= 2`), відключено злив смоку на фонтані о `00:00`, прибрано сміттєві ТП на фонтан, активний трешток.
  - `mode_laning_generic.lua`, `mode_farm_generic.lua`, `FuncLib/systems/global_overrides.lua` — захист фарму корів (радіус `1000–1100`, м'який блок спелів сапорта `< 10 хв` при відсутності ворогів у `750`), миттєве скидання фарму при смоку та мас-пуші бази.
- **Баланс, камбеки, анти-чіт:**
  - `FuncLib/systems/team_info.lua`, `site.lua`, `combat.lua`, `mode_retreat_generic.lua`, `mode_ward_generic.lua`, `defend.lua`, `push.lua`, `FuncLib/systems/override_generic/mode_attack_generic.lua` — "двіж на мувіки" коли ведуть, дефенсивні варди + смоки + анти-соло-фід коли програють, фокус беклайну (Drow/Sniper), деф Т2/ХГ, пінги тільки від живих гравців.
  - `FretBots/BonusTimers.lua`, `OnEntityKilled.lua`, `SettingsDefault.lua`, `Buff/Buff.lua` — нуль чит-бонусів ворожим і союзним ботам.

---

## 5. Поточний статус і відкриті задачі
- **Щойно випущено `v0.1.6`:** потребує перевірки в 1 матчі (Turbo + All Pick), чи спрацьовує `GetGameStateTimeRemaining() <= 7.0` до `0:00` (щоб більше ніколи не було `"навмання обирає"`). У лог консолі Доти пишеться `[DRAFT-PICK]` / `[DRAFT-ERR]` для миттєвої діагностики.
- **Паралельний проєкт (окремий агент):** `TODO_POS1_LANING_AI.md` — нейромережевий пресет лайнінгу «Дрозофіла» (tiny MLP на LuaJIT) для `pos 1`.
