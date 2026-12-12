# Changelog — OHA Megas Fork

Формат версійності: `vMAJOR.MINOR.PATCH` — кожна нова зміна/ідея збільшує патч на `+0.0.1` (`v0.1.0` → `v0.1.1` → `v0.1.2` ...) із відповідним Git-тегом.

Для швидкого релізу нової версії в локальному репозиторії запускати:
```powershell
.\bump-version.ps1 -Message "Короткий опис зміни"
```

---

## [v0.1.10] - 2026-12-12

- Make Pos 4/5 supports actively buy and use Smoke of Deceit throughout mid/late game (remove 10k NW and 2-empty-slot caps) while always leaving at least 1 smoke in shop for human

## [v0.1.9] - 2026-12-12

- Fix Naga Siren / illusion hero 1v5 bug: deduplicate enemy illusions by PlayerID in GetRealEnemyHeroes, CountEnemyHeroesNear, WeAreStronger, mode_retreat_generic, and mode_attack_generic (plus prefer highest-HP real hero among duplicates)

## [v0.1.8] - 2026-12-12

- Fix Smoke of Deceit stock reservation: fix wrong module reference (e/f -> utils.IsHumanPlayerInTeam), use raw GetTeamPlayers(team, true), prevent Pos 4+5 same-tick double-buy (stock >= 2 for pos5, >= 3 for pos4), and add hard global ActionImmediate_PurchaseItem guard

## [v0.1.7] - 2026-12-12

- Fix bots picking immediately without waiting: remove raw GameTime() absLim (already >16s after load/ban), guard GetGameStateTimeRemaining() with _sawHighStateTime + 8s min wait + phase-jump reset, and retry SelectHero on 0.5s

## [v0.1.6] - 2026-12-12

- **Захист від авторандому Dota 2 у Turbo/AP (`hero_selection.lua`):** додано читання реального залишку часу фази піку через `GetGameStateTimeRemaining()`. Боти чекають гравця до `20` с, але гарантовано починають швидкий пік, коли на таймері фази піку лишається `<= 7.0` с (і `urgent` при `<= 6.5` с), плюс діагностичне логування `[DRAFT-PICK]`.

## [v0.1.5] - 2026-12-11

- **20 секунд очікування для всіх модів (`hero_selection.lua`):** єдиний таймер очікування піку гравця (`20` с) із швидким допіком (`0.15` с) після спливання часу.
- **Фрази про «шкіряний» (`FretBots.lua`, `FuncLib/systems/localization.lua`):** додано попередження на 20 с і 10 с у чат під час драфту (для `FretBots`) та оновлено вітальну підказку на фонтані українською.

## [v0.1.4] - 2026-12-11

- **Фікс таймауту драфту та `pcall`-броня (`hero_selection.lua`):** відлік часу піку ведеться від реального початку фази вибору (`IsPlayerInHeroSelectionControl`), прискорено піки ботів (до `1.7–2.7` с замість `9–10` с), додано `urgent`-допік, жорстку прив'язку пулів `_rolePools[botPos]` і захисні `pcall` навколо всіх функцій драфту.

## [v0.1.3] - 2026-12-10

- **Фікс «підвисання» сапортів (`FuncLib/systems/global_overrides.lua`):** прибрано мовчазне блокування `Action_AttackUnit`; блок спелів сапорта по кріпах обмежено першими `10` хв і відсутністю ворожих героїв у радіусі `750`.
- **Активні денаї сапортів (`mode_team_roam_generic.lua`):** на лінії (`< 14` хв) поруч із кором (`<= 1150`) усі сапорти (включно з Valve C++ laning) активно денаять своїх кріпів (рендж → прапороносець → мілі) замість красти ворожих.
- **Миттєвий захист при дайві під вишку (`mode_assemble_generic.lua`, `mode_team_roam_generic.lua`):** увімкнено порятунок керрі під час лейнінгу, прибрано поріг `HP > 0.2`, додано тригер під живого гравця та корів (`desire = 0.86` під нашою вишкою / `0.76` поруч на лінії) із миттєвим `SetTarget(diver)`.

## [v0.1.2] - 2026-12-10

- **Захист фарму корів (`mode_laning_generic.lua`, `mode_farm_generic.lua`, `global_overrides.lua`):** сапорти `pos 4/5` не лізуть добивати хвилі та лісові кемпи поруч із живим кором (`pos 1–3`, радіус `1000–1100`).
- **Резерв Smoke of Deceit (`item_purchase_generic.lua`, `ability_item_usage_generic.lua`):** якщо в команді є живий гравець, боти купують смок лише при `stock >= 2` (завжди залишають мінімум 1 смок людині) і не зливають смок на фонтані о `00:00`.
- **Smoke Gank Commander Mode (`mode_assemble_generic.lua`, `mode_farm_generic.lua`, `localization.lua`):** коли живий гравець прожимає смок, усі живі союзні боти кидають фарм (`desire = 0.92`), роблять ТП при дистанції `> 3400`, ідуть ескортом за гравцем без ударів по кріпах і протягом 12–14 с бою фокусять ціль гравця / захищають його від нападників (плюс українські репліки `say_smoke_follow`).

## [v0.1.1] - 2026-12-10

- **Оптимальний солвер ролей (`FuncLib/systems/role.lua`, `hero_selection.lua`):** перебір `5! = 120` комбінацій на старті PreGame та в `UpdateLaneAssignments()` синхронізує ролі `1–5` між окремими Lua VM (більше ніяких Chaos Knight `pos 4` чи Shadow Demon `pos 3`; ручні `!pos X` збережені).
- **Справжній порядок піку Доти:** вилучено `ShufflePickOrder`, пофікшено передчасне кешування `IsHumanPlayerInTeam` (`utils.lua`), боти пікають по черзі `pos 5 → 4 → 3 → 1 → 2`.
- **Перебалансовані ваги й композиція команди (`hero_pos_weights.lua`, `hero_selection.lua`, `hard_counters.lua`):** чисті пули ролей, адитивний скоринг ваг, посилений фронтлейн для `pos 3`, квота дізейблів, заборона стакати 2–3 пасивних хілерів, синергії та контрпіки для Bane, Shadow Demon, Abaddon, Omniknight, Mirana, Disruptor, Snapfire, Skywrath.

## [v0.1.0] - 2026-12-10

Початковий незалежний реліз **OHA — Megas Fork** (на базі Open Hyper AI `0.7.41`), винесений у `game/dota/scripts/vscripts/bots` окремо від Steam Workshop.

### 🧠 Розумний драфт, піки та бани
- Очікування піку гравця (включно з Turbo), авто-визначення ролі гравця по піку, заборона `melee + melee` ліній, союзні синергії (`Synergies`), виправлений баг `-1 * aU` і база жорстких контрпіків (`Counters`), бот-бани в AP/Turbo та розумні бани в Captain's Mode.

### 🇺🇦 Мова, трешток і ніки
- Повна українізація (`-ru / +uk`), активний токсичний трешток (`Trash_Talk_Level = 2`), 80 реальних ніків із EU лідерборду Dota 2 + `Ашот Камшот` без суфікса `.OHA`.

### ⚖️ Баланс, камбеки та командна гра
- Механіка «двіжу на мувіки» (`Showoff_When_Ahead = true`), гра з відставання (`IsTeamBehind`: дефенсивні варди, смоки, анти-соло-фід), нуль прихованих чит-бонусів у FretBots/Buff, фокус беклайну (Drow/Sniper), деф Т2/ХГ без дедлоку фарму, пінги тільки від живих гравців, захист кріпів від спелів сапорта `< 10` хв, прибрано сміттєві ТП на фонтан.
