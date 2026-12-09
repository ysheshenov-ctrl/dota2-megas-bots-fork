-- Curated Dota 2 hard-counter table and smart ban pool for Open Hyper AI (OHA)
local M = {}

-- Key = enemy hero picked, Value = list of strong counterpicks (ordered from hardest counter)
M.Counters = {
    -- Illusion & zoo heroes
    npc_dota_hero_phantom_lancer = {
        'npc_dota_hero_earthshaker', 'npc_dota_hero_leshrac', 'npc_dota_hero_sven',
        'npc_dota_hero_axe', 'npc_dota_hero_sand_king', 'npc_dota_hero_ember_spirit',
        'npc_dota_hero_shredder', 'npc_dota_hero_grimstroke', 'npc_dota_hero_magnataur',
        'npc_dota_hero_dazzle', 'npc_dota_hero_dragon_knight',
    },
    npc_dota_hero_naga_siren = {
        'npc_dota_hero_earthshaker', 'npc_dota_hero_leshrac', 'npc_dota_hero_sven',
        'npc_dota_hero_axe', 'npc_dota_hero_sand_king', 'npc_dota_hero_lion',
        'npc_dota_hero_dazzle', 'npc_dota_hero_shredder',
    },
    npc_dota_hero_chaos_knight = {
        'npc_dota_hero_earthshaker', 'npc_dota_hero_sven', 'npc_dota_hero_axe',
        'npc_dota_hero_winter_wyvern', 'npc_dota_hero_sand_king', 'npc_dota_hero_lion',
        'npc_dota_hero_shredder', 'npc_dota_hero_medusa',
    },
    npc_dota_hero_meepo = {
        'npc_dota_hero_earthshaker', 'npc_dota_hero_winter_wyvern', 'npc_dota_hero_sven',
        'npc_dota_hero_axe', 'npc_dota_hero_lich', 'npc_dota_hero_leshrac',
        'npc_dota_hero_elder_titan', 'npc_dota_hero_sand_king',
    },
    npc_dota_hero_broodmother = {
        'npc_dota_hero_earthshaker', 'npc_dota_hero_axe', 'npc_dota_hero_sven',
        'npc_dota_hero_sand_king', 'npc_dota_hero_legion_commander', 'npc_dota_hero_kunkka',
        'npc_dota_hero_leshrac', 'npc_dota_hero_grimstroke',
    },
    npc_dota_hero_terrorblade = {
        'npc_dota_hero_axe', 'npc_dota_hero_earthshaker', 'npc_dota_hero_zuus', 'npc_dota_hero_lina', 'npc_dota_hero_lion',
        'npc_dota_hero_leshrac', 'npc_dota_hero_winter_wyvern', 'npc_dota_hero_necrolyte',
    },
    npc_dota_hero_furion = {
        'npc_dota_hero_spirit_breaker', 'npc_dota_hero_storm_spirit', 'npc_dota_hero_spectre',
        'npc_dota_hero_shredder', 'npc_dota_hero_nyx_assassin', 'npc_dota_hero_mars',
    },

    -- Backline glass cannons
    npc_dota_hero_drow_ranger = {
        'npc_dota_hero_spirit_breaker', 'npc_dota_hero_phantom_assassin', 'npc_dota_hero_spectre',
        'npc_dota_hero_mars', 'npc_dota_hero_axe', 'npc_dota_hero_centaur',
        'npc_dota_hero_slardar', 'npc_dota_hero_rattletrap', 'npc_dota_hero_storm_spirit',
        'npc_dota_hero_lycan', 'npc_dota_hero_phantom_lancer', 'npc_dota_hero_tusk',
    },
    npc_dota_hero_sniper = {
        'npc_dota_hero_spirit_breaker', 'npc_dota_hero_spectre', 'npc_dota_hero_phantom_assassin',
        'npc_dota_hero_storm_spirit', 'npc_dota_hero_mars', 'npc_dota_hero_centaur',
        'npc_dota_hero_rattletrap', 'npc_dota_hero_nyx_assassin', 'npc_dota_hero_axe',
        'npc_dota_hero_pudge', 'npc_dota_hero_lycan',
    },
    npc_dota_hero_tinker = {
        'npc_dota_hero_nyx_assassin', 'npc_dota_hero_spirit_breaker', 'npc_dota_hero_storm_spirit',
        'npc_dota_hero_spectre', 'npc_dota_hero_night_stalker', 'npc_dota_hero_rattletrap',
        'npc_dota_hero_zuus', 'npc_dota_hero_silencer', 'npc_dota_hero_pugna',
    },
    npc_dota_hero_arc_warden = {
        'npc_dota_hero_phantom_lancer', 'npc_dota_hero_spirit_breaker', 'npc_dota_hero_broodmother',
        'npc_dota_hero_lycan', 'npc_dota_hero_phantom_assassin', 'npc_dota_hero_axe',
        'npc_dota_hero_storm_spirit',
    },

    -- High regen / tanky / passive-reliant heroes
    npc_dota_hero_huskar = {
        'npc_dota_hero_ancient_apparition', 'npc_dota_hero_necrolyte', 'npc_dota_hero_viper',
        'npc_dota_hero_axe', 'npc_dota_hero_chaos_knight', 'npc_dota_hero_phantom_lancer',
        'npc_dota_hero_doom_bringer', 'npc_dota_hero_ursa',
    },
    npc_dota_hero_alchemist = {
        'npc_dota_hero_ancient_apparition', 'npc_dota_hero_ursa', 'npc_dota_hero_slark',
        'npc_dota_hero_necrolyte', 'npc_dota_hero_life_stealer',
        'npc_dota_hero_viper', 'npc_dota_hero_doom_bringer',
    },
    npc_dota_hero_necrolyte = {
        'npc_dota_hero_ancient_apparition', 'npc_dota_hero_doom_bringer', 'npc_dota_hero_pugna',
        'npc_dota_hero_silencer', 'npc_dota_hero_viper', 'npc_dota_hero_nyx_assassin',
        'npc_dota_hero_oracle', 'npc_dota_hero_drow_ranger',
    },
    npc_dota_hero_morphling = {
        'npc_dota_hero_ancient_apparition', 'npc_dota_hero_lion', 'npc_dota_hero_nyx_assassin',
        'npc_dota_hero_doom_bringer', 'npc_dota_hero_axe', 'npc_dota_hero_drow_ranger',
        'npc_dota_hero_skywrath_mage', 'npc_dota_hero_antimage',
    },
    npc_dota_hero_bristleback = {
        'npc_dota_hero_viper', 'npc_dota_hero_slardar', 'npc_dota_hero_necrolyte',
        'npc_dota_hero_legion_commander', 'npc_dota_hero_doom_bringer', 'npc_dota_hero_shadow_demon',
        'npc_dota_hero_drow_ranger', 'npc_dota_hero_silencer',
    },
    npc_dota_hero_shredder = {
        'npc_dota_hero_bloodseeker', 'npc_dota_hero_viper', 'npc_dota_hero_silencer',
        'npc_dota_hero_obsidian_destroyer', 'npc_dota_hero_doom_bringer', 'npc_dota_hero_skywrath_mage',
        'npc_dota_hero_pugna',
    },
    npc_dota_hero_pudge = {
        'npc_dota_hero_life_stealer', 'npc_dota_hero_ursa', 'npc_dota_hero_necrolyte',
        'npc_dota_hero_slardar', 'npc_dota_hero_viper', 'npc_dota_hero_abaddon',
        'npc_dota_hero_dazzle', 'npc_dota_hero_shredder',
    },
    npc_dota_hero_dragon_knight = {
        'npc_dota_hero_viper', 'npc_dota_hero_slardar', 'npc_dota_hero_necrolyte',
        'npc_dota_hero_drow_ranger', 'npc_dota_hero_shredder', 'npc_dota_hero_obsidian_destroyer',
    },
    npc_dota_hero_life_stealer = {
        'npc_dota_hero_razor', 'npc_dota_hero_ursa', 'npc_dota_hero_slardar',
        'npc_dota_hero_viper', 'npc_dota_hero_bane', 'npc_dota_hero_winter_wyvern',
        'npc_dota_hero_axe', 'npc_dota_hero_drow_ranger',
    },

    -- Mana-dependent / mobility / elusive heroes
    npc_dota_hero_medusa = {
        'npc_dota_hero_antimage', 'npc_dota_hero_phantom_lancer', 'npc_dota_hero_nyx_assassin',
        'npc_dota_hero_lion', 'npc_dota_hero_invoker', 'npc_dota_hero_slark',
        'npc_dota_hero_drow_ranger', 'npc_dota_hero_sniper',
    },
    npc_dota_hero_skeleton_king = {
        'npc_dota_hero_antimage', 'npc_dota_hero_phantom_lancer', 'npc_dota_hero_lion',
        'npc_dota_hero_invoker', 'npc_dota_hero_slark', 'npc_dota_hero_necrolyte',
        'npc_dota_hero_undying',
    },
    npc_dota_hero_antimage = {
        'npc_dota_hero_axe', 'npc_dota_hero_legion_commander', 'npc_dota_hero_bloodseeker',
        'npc_dota_hero_shadow_demon', 'npc_dota_hero_phantom_assassin', 'npc_dota_hero_slardar',
        'npc_dota_hero_doom_bringer', 'npc_dota_hero_disruptor', 'npc_dota_hero_meepo',
    },
    npc_dota_hero_storm_spirit = {
        'npc_dota_hero_antimage', 'npc_dota_hero_silencer', 'npc_dota_hero_doom_bringer',
        'npc_dota_hero_disruptor', 'npc_dota_hero_lion', 'npc_dota_hero_shadow_shaman',
        'npc_dota_hero_nyx_assassin', 'npc_dota_hero_skywrath_mage', 'npc_dota_hero_night_stalker',
    },
    npc_dota_hero_ember_spirit = {
        'npc_dota_hero_silencer', 'npc_dota_hero_doom_bringer', 'npc_dota_hero_lion',
        'npc_dota_hero_shadow_shaman', 'npc_dota_hero_huskar', 'npc_dota_hero_monkey_king',
        'npc_dota_hero_skywrath_mage', 'npc_dota_hero_night_stalker',
    },
    npc_dota_hero_void_spirit = {
        'npc_dota_hero_silencer', 'npc_dota_hero_doom_bringer', 'npc_dota_hero_night_stalker',
        'npc_dota_hero_disruptor', 'npc_dota_hero_lion', 'npc_dota_hero_axe',
    },
    npc_dota_hero_puck = {
        'npc_dota_hero_night_stalker', 'npc_dota_hero_silencer', 'npc_dota_hero_doom_bringer',
        'npc_dota_hero_disruptor', 'npc_dota_hero_skywrath_mage', 'npc_dota_hero_bloodseeker',
        'npc_dota_hero_riki',
    },
    npc_dota_hero_queenofpain = {
        'npc_dota_hero_silencer', 'npc_dota_hero_nyx_assassin', 'npc_dota_hero_skywrath_mage',
        'npc_dota_hero_night_stalker', 'npc_dota_hero_bloodseeker', 'npc_dota_hero_puck',
        'npc_dota_hero_lion',
    },
    npc_dota_hero_slark = {
        'npc_dota_hero_bloodseeker', 'npc_dota_hero_axe', 'npc_dota_hero_disruptor',
        'npc_dota_hero_leshrac', 'npc_dota_hero_earthshaker', 'npc_dota_hero_faceless_void',
        'npc_dota_hero_doom_bringer', 'npc_dota_hero_grimstroke',
    },
    npc_dota_hero_weaver = {
        'npc_dota_hero_bloodseeker', 'npc_dota_hero_axe', 'npc_dota_hero_faceless_void',
        'npc_dota_hero_disruptor', 'npc_dota_hero_lion', 'npc_dota_hero_shadow_shaman',
        'npc_dota_hero_slardar', 'npc_dota_hero_bounty_hunter',
    },
    npc_dota_hero_riki = {
        'npc_dota_hero_slardar', 'npc_dota_hero_bounty_hunter', 'npc_dota_hero_bloodseeker',
        'npc_dota_hero_axe', 'npc_dota_hero_bristleback', 'npc_dota_hero_zuus',
    },
    npc_dota_hero_clinkz = {
        'npc_dota_hero_slardar', 'npc_dota_hero_bounty_hunter', 'npc_dota_hero_spirit_breaker',
        'npc_dota_hero_axe', 'npc_dota_hero_centaur', 'npc_dota_hero_zuus',
    },

    -- Hard right-click carries
    npc_dota_hero_phantom_assassin = {
        'npc_dota_hero_axe', 'npc_dota_hero_viper', 'npc_dota_hero_razor',
        'npc_dota_hero_centaur', 'npc_dota_hero_lion', 'npc_dota_hero_lina',
        'npc_dota_hero_necrolyte', 'npc_dota_hero_pugna', 'npc_dota_hero_winter_wyvern',
        'npc_dota_hero_dragon_knight',
    },
    npc_dota_hero_juggernaut = {
        'npc_dota_hero_axe', 'npc_dota_hero_ursa', 'npc_dota_hero_slardar',
        'npc_dota_hero_bane', 'npc_dota_hero_winter_wyvern', 'npc_dota_hero_shadow_demon',
        'npc_dota_hero_doom_bringer', 'npc_dota_hero_razor', 'npc_dota_hero_pugna',
    },
    npc_dota_hero_ursa = {
        'npc_dota_hero_viper', 'npc_dota_hero_razor', 'npc_dota_hero_venomancer',
        'npc_dota_hero_windrunner', 'npc_dota_hero_phantom_lancer', 'npc_dota_hero_bane',
        'npc_dota_hero_shadow_demon', 'npc_dota_hero_drow_ranger', 'npc_dota_hero_troll_warlord',
    },
    npc_dota_hero_troll_warlord = {
        'npc_dota_hero_axe', 'npc_dota_hero_winter_wyvern', 'npc_dota_hero_bane',
        'npc_dota_hero_razor', 'npc_dota_hero_oracle', 'npc_dota_hero_shadow_demon',
        'npc_dota_hero_dazzle', 'npc_dota_hero_pugna',
    },
    npc_dota_hero_sven = {
        'npc_dota_hero_winter_wyvern', 'npc_dota_hero_viper', 'npc_dota_hero_venomancer',
        'npc_dota_hero_bane', 'npc_dota_hero_razor', 'npc_dota_hero_shadow_demon',
        'npc_dota_hero_troll_warlord', 'npc_dota_hero_drow_ranger',
    },
    npc_dota_hero_faceless_void = {
        'npc_dota_hero_vengefulspirit', 'npc_dota_hero_winter_wyvern', 'npc_dota_hero_dazzle',
        'npc_dota_hero_oracle', 'npc_dota_hero_shadow_demon', 'npc_dota_hero_silencer',
        'npc_dota_hero_pugna', 'npc_dota_hero_abaddon',
    },
    npc_dota_hero_spectre = {
        'npc_dota_hero_viper', 'npc_dota_hero_necrolyte', 'npc_dota_hero_undying',
        'npc_dota_hero_life_stealer', 'npc_dota_hero_slark', 'npc_dota_hero_shadow_demon',
        'npc_dota_hero_drow_ranger',
    },
    npc_dota_hero_luna = {
        'npc_dota_hero_sniper', 'npc_dota_hero_drow_ranger', 'npc_dota_hero_phantom_lancer',
        'npc_dota_hero_shadow_demon', 'npc_dota_hero_axe', 'npc_dota_hero_slark',
    },
    npc_dota_hero_templar_assassin = {
        'npc_dota_hero_viper', 'npc_dota_hero_venomancer', 'npc_dota_hero_huskar',
        'npc_dota_hero_jakiro', 'npc_dota_hero_axe', 'npc_dota_hero_batrider',
        'npc_dota_hero_slark', 'npc_dota_hero_phantom_lancer',
    },

    -- Casters & initiators
    npc_dota_hero_invoker = {
        'npc_dota_hero_nyx_assassin', 'npc_dota_hero_antimage', 'npc_dota_hero_silencer',
        'npc_dota_hero_spirit_breaker', 'npc_dota_hero_night_stalker', 'npc_dota_hero_faceless_void',
        'npc_dota_hero_templar_assassin',
    },
    npc_dota_hero_zuus = {
        'npc_dota_hero_nyx_assassin', 'npc_dota_hero_antimage', 'npc_dota_hero_spirit_breaker',
        'npc_dota_hero_storm_spirit', 'npc_dota_hero_spectre', 'npc_dota_hero_centaur',
        'npc_dota_hero_life_stealer',
    },
    npc_dota_hero_leshrac = {
        'npc_dota_hero_antimage', 'npc_dota_hero_nyx_assassin', 'npc_dota_hero_pugna',
        'npc_dota_hero_silencer', 'npc_dota_hero_drow_ranger', 'npc_dota_hero_sniper',
        'npc_dota_hero_life_stealer',
    },
    npc_dota_hero_lina = {
        'npc_dota_hero_nyx_assassin', 'npc_dota_hero_spectre', 'npc_dota_hero_spirit_breaker',
        'npc_dota_hero_storm_spirit', 'npc_dota_hero_centaur', 'npc_dota_hero_faceless_void',
    },
    npc_dota_hero_nevermore = {
        'npc_dota_hero_spirit_breaker', 'npc_dota_hero_bounty_hunter', 'npc_dota_hero_sniper',
        'npc_dota_hero_lina', 'npc_dota_hero_zuus',
        'npc_dota_hero_earthshaker', 'npc_dota_hero_pudge',
    },
    npc_dota_hero_enigma = {
        'npc_dota_hero_rubick', 'npc_dota_hero_silencer', 'npc_dota_hero_vengefulspirit',
        'npc_dota_hero_warlock', 'npc_dota_hero_rattletrap', 'npc_dota_hero_winter_wyvern',
        'npc_dota_hero_nyx_assassin',
    },
    npc_dota_hero_axe = {
        'npc_dota_hero_viper', 'npc_dota_hero_venomancer', 'npc_dota_hero_necrolyte',
        'npc_dota_hero_ursa', 'npc_dota_hero_shredder', 'npc_dota_hero_drow_ranger',
        'npc_dota_hero_life_stealer', 'npc_dota_hero_shadow_demon',
    },
    npc_dota_hero_legion_commander = {
        'npc_dota_hero_dazzle', 'npc_dota_hero_oracle', 'npc_dota_hero_winter_wyvern',
        'npc_dota_hero_abaddon', 'npc_dota_hero_shadow_demon', 'npc_dota_hero_vengefulspirit',
        'npc_dota_hero_ursa', 'npc_dota_hero_monkey_king',
    },
    npc_dota_hero_skywrath_mage = {
        'npc_dota_hero_nyx_assassin', 'npc_dota_hero_pugna', 'npc_dota_hero_antimage',
        'npc_dota_hero_spirit_breaker', 'npc_dota_hero_phantom_lancer', 'npc_dota_hero_abaddon',
    },

    -- Supports & utility heroes (so enemies counterpick human supports too!)
    npc_dota_hero_crystal_maiden = {
        'npc_dota_hero_juggernaut', 'npc_dota_hero_life_stealer', 'npc_dota_hero_silencer',
        'npc_dota_hero_rattletrap', 'npc_dota_hero_nyx_assassin', 'npc_dota_hero_spirit_breaker',
        'npc_dota_hero_earthshaker', 'npc_dota_hero_pudge', 'npc_dota_hero_rubick',
        'npc_dota_hero_night_stalker', 'npc_dota_hero_storm_spirit', 'npc_dota_hero_phantom_assassin',
    },
    npc_dota_hero_witch_doctor = {
        'npc_dota_hero_silencer', 'npc_dota_hero_rubick', 'npc_dota_hero_rattletrap',
        'npc_dota_hero_nyx_assassin', 'npc_dota_hero_spirit_breaker', 'npc_dota_hero_earthshaker',
        'npc_dota_hero_pudge', 'npc_dota_hero_sniper', 'npc_dota_hero_drow_ranger',
        'npc_dota_hero_juggernaut', 'npc_dota_hero_life_stealer', 'npc_dota_hero_oracle',
    },
    npc_dota_hero_dazzle = {
        'npc_dota_hero_axe', 'npc_dota_hero_ancient_apparition', 'npc_dota_hero_silencer',
        'npc_dota_hero_doom_bringer', 'npc_dota_hero_shadow_demon', 'npc_dota_hero_obsidian_destroyer',
    },
    npc_dota_hero_oracle = {
        'npc_dota_hero_axe', 'npc_dota_hero_silencer', 'npc_dota_hero_night_stalker',
        'npc_dota_hero_spirit_breaker', 'npc_dota_hero_nyx_assassin', 'npc_dota_hero_phantom_assassin',
        'npc_dota_hero_slark',
    },
    npc_dota_hero_warlock = {
        'npc_dota_hero_silencer', 'npc_dota_hero_rubick', 'npc_dota_hero_spirit_breaker',
        'npc_dota_hero_night_stalker', 'npc_dota_hero_sniper', 'npc_dota_hero_drow_ranger',
        'npc_dota_hero_nyx_assassin', 'npc_dota_hero_storm_spirit',
    },
    npc_dota_hero_shadow_shaman = {
        'npc_dota_hero_life_stealer', 'npc_dota_hero_juggernaut', 'npc_dota_hero_abaddon',
        'npc_dota_hero_oracle', 'npc_dota_hero_slark', 'npc_dota_hero_silencer',
        'npc_dota_hero_spirit_breaker',
    },
    npc_dota_hero_lion = {
        'npc_dota_hero_life_stealer', 'npc_dota_hero_juggernaut', 'npc_dota_hero_abaddon',
        'npc_dota_hero_slark', 'npc_dota_hero_nyx_assassin', 'npc_dota_hero_antimage',
        'npc_dota_hero_silencer',
    },
    npc_dota_hero_lich = {
        'npc_dota_hero_life_stealer', 'npc_dota_hero_juggernaut', 'npc_dota_hero_antimage',
        'npc_dota_hero_abaddon', 'npc_dota_hero_oracle', 'npc_dota_hero_slark',
        'npc_dota_hero_phantom_assassin',
    },
    npc_dota_hero_jakiro = {
        'npc_dota_hero_life_stealer', 'npc_dota_hero_juggernaut', 'npc_dota_hero_oracle',
        'npc_dota_hero_abaddon', 'npc_dota_hero_antimage', 'npc_dota_hero_rubick',
    },
    npc_dota_hero_disruptor = {
        'npc_dota_hero_life_stealer', 'npc_dota_hero_juggernaut', 'npc_dota_hero_abaddon',
        'npc_dota_hero_oracle', 'npc_dota_hero_omniknight', 'npc_dota_hero_nyx_assassin',
    },
    npc_dota_hero_silencer = {
        'npc_dota_hero_abaddon', 'npc_dota_hero_slark', 'npc_dota_hero_life_stealer',
        'npc_dota_hero_juggernaut', 'npc_dota_hero_phantom_lancer', 'npc_dota_hero_phantom_assassin',
        'npc_dota_hero_spirit_breaker',
    },
    npc_dota_hero_earthshaker = {
        'npc_dota_hero_life_stealer', 'npc_dota_hero_juggernaut', 'npc_dota_hero_viper',
        'npc_dota_hero_silencer', 'npc_dota_hero_rattletrap', 'npc_dota_hero_skywrath_mage',
        'npc_dota_hero_zuus',
    },
    npc_dota_hero_tidehunter = {
        'npc_dota_hero_ursa', 'npc_dota_hero_slark', 'npc_dota_hero_viper',
        'npc_dota_hero_razor', 'npc_dota_hero_life_stealer', 'npc_dota_hero_rubick',
        'npc_dota_hero_silencer',
    },
    npc_dota_hero_ogre_magi = {
        'npc_dota_hero_phantom_lancer', 'npc_dota_hero_chaos_knight', 'npc_dota_hero_life_stealer',
        'npc_dota_hero_slark', 'npc_dota_hero_oracle', 'npc_dota_hero_abaddon',
    },
    npc_dota_hero_vengefulspirit = {
        'npc_dota_hero_phantom_lancer', 'npc_dota_hero_chaos_knight', 'npc_dota_hero_slark',
        'npc_dota_hero_life_stealer', 'npc_dota_hero_juggernaut',
    },
    npc_dota_hero_bane = {
        'npc_dota_hero_abaddon', 'npc_dota_hero_slark', 'npc_dota_hero_oracle',
        'npc_dota_hero_silencer', 'npc_dota_hero_phantom_lancer', 'npc_dota_hero_chaos_knight',
        'npc_dota_hero_naga_siren', 'npc_dota_hero_juggernaut', 'npc_dota_hero_life_stealer',
        'npc_dota_hero_rubick',
    },
    npc_dota_hero_shadow_demon = {
        'npc_dota_hero_silencer', 'npc_dota_hero_phantom_lancer', 'npc_dota_hero_naga_siren',
        'npc_dota_hero_slark', 'npc_dota_hero_life_stealer', 'npc_dota_hero_juggernaut',
        'npc_dota_hero_nyx_assassin',
    },
    npc_dota_hero_abaddon = {
        'npc_dota_hero_ancient_apparition', 'npc_dota_hero_shadow_demon', 'npc_dota_hero_outworld_destroyer',
        'npc_dota_hero_doom_bringer', 'npc_dota_hero_ursa', 'npc_dota_hero_slark',
        'npc_dota_hero_viper',
    },
    npc_dota_hero_omniknight = {
        'npc_dota_hero_shadow_demon', 'npc_dota_hero_oracle', 'npc_dota_hero_invoker',
        'npc_dota_hero_silencer', 'npc_dota_hero_doom_bringer', 'npc_dota_hero_sven',
    },
}

-- Curated ally lane & teamfight combo synergies (bidirectional)
M.Synergies = {
    npc_dota_hero_crystal_maiden = {
        'npc_dota_hero_juggernaut', 'npc_dota_hero_ursa', 'npc_dota_hero_sven',
        'npc_dota_hero_phantom_assassin', 'npc_dota_hero_chaos_knight', 'npc_dota_hero_slark',
        'npc_dota_hero_faceless_void', 'npc_dota_hero_mars', 'npc_dota_hero_bristleback',
        'npc_dota_hero_storm_spirit', 'npc_dota_hero_zuus', 'npc_dota_hero_lina',
        'npc_dota_hero_tiny', 'npc_dota_hero_spectre',
    },
    npc_dota_hero_witch_doctor = {
        'npc_dota_hero_faceless_void', 'npc_dota_hero_juggernaut', 'npc_dota_hero_ursa',
        'npc_dota_hero_sven', 'npc_dota_hero_chaos_knight', 'npc_dota_hero_mars',
        'npc_dota_hero_axe', 'npc_dota_hero_legion_commander', 'npc_dota_hero_magnataur',
        'npc_dota_hero_enigma', 'npc_dota_hero_tidehunter', 'npc_dota_hero_slark',
    },
    npc_dota_hero_juggernaut = {
        'npc_dota_hero_crystal_maiden', 'npc_dota_hero_shadow_shaman', 'npc_dota_hero_lion',
        'npc_dota_hero_witch_doctor', 'npc_dota_hero_jakiro', 'npc_dota_hero_lich',
        'npc_dota_hero_grimstroke', 'npc_dota_hero_vengefulspirit', 'npc_dota_hero_disruptor',
        'npc_dota_hero_venomancer',
    },
    npc_dota_hero_drow_ranger = {
        'npc_dota_hero_vengefulspirit', 'npc_dota_hero_jakiro', 'npc_dota_hero_lich',
        'npc_dota_hero_crystal_maiden', 'npc_dota_hero_dazzle', 'npc_dota_hero_centaur',
        'npc_dota_hero_axe', 'npc_dota_hero_tidehunter', 'npc_dota_hero_mars',
        'npc_dota_hero_abyssal_underlord', 'npc_dota_hero_dragon_knight',
    },
    npc_dota_hero_sniper = {
        'npc_dota_hero_centaur', 'npc_dota_hero_axe', 'npc_dota_hero_tidehunter',
        'npc_dota_hero_mars', 'npc_dota_hero_abyssal_underlord', 'npc_dota_hero_ogre_magi',
        'npc_dota_hero_jakiro', 'npc_dota_hero_lich', 'npc_dota_hero_dazzle',
        'npc_dota_hero_vengefulspirit',
    },
    npc_dota_hero_faceless_void = {
        'npc_dota_hero_witch_doctor', 'npc_dota_hero_invoker', 'npc_dota_hero_jakiro',
        'npc_dota_hero_lich', 'npc_dota_hero_skywrath_mage', 'npc_dota_hero_snapfire',
        'npc_dota_hero_phoenix', 'npc_dota_hero_crystal_maiden', 'npc_dota_hero_warlock',
        'npc_dota_hero_lina', 'npc_dota_hero_zuus',
    },
    npc_dota_hero_ursa = {
        'npc_dota_hero_shadow_shaman', 'npc_dota_hero_crystal_maiden', 'npc_dota_hero_lion',
        'npc_dota_hero_witch_doctor', 'npc_dota_hero_venomancer', 'npc_dota_hero_lich',
        'npc_dota_hero_jakiro', 'npc_dota_hero_dazzle', 'npc_dota_hero_grimstroke',
    },
    npc_dota_hero_sven = {
        'npc_dota_hero_crystal_maiden', 'npc_dota_hero_witch_doctor', 'npc_dota_hero_lion',
        'npc_dota_hero_shadow_shaman', 'npc_dota_hero_magnataur', 'npc_dota_hero_dark_seer',
        'npc_dota_hero_enigma', 'npc_dota_hero_vengefulspirit', 'npc_dota_hero_dazzle',
        'npc_dota_hero_grimstroke',
    },
    npc_dota_hero_phantom_assassin = {
        'npc_dota_hero_magnataur', 'npc_dota_hero_dazzle', 'npc_dota_hero_oracle',
        'npc_dota_hero_crystal_maiden', 'npc_dota_hero_vengefulspirit', 'npc_dota_hero_ogre_magi',
        'npc_dota_hero_slardar', 'npc_dota_hero_grimstroke', 'npc_dota_hero_lich',
    },
    npc_dota_hero_phantom_lancer = {
        'npc_dota_hero_crystal_maiden', 'npc_dota_hero_dazzle', 'npc_dota_hero_oracle',
        'npc_dota_hero_lich', 'npc_dota_hero_jakiro', 'npc_dota_hero_keeper_of_the_light',
        'npc_dota_hero_vengefulspirit', 'npc_dota_hero_disruptor',
    },
    npc_dota_hero_huskar = {
        'npc_dota_hero_dazzle', 'npc_dota_hero_oracle', 'npc_dota_hero_omniknight',
        'npc_dota_hero_abaddon', 'npc_dota_hero_vengefulspirit', 'npc_dota_hero_lich',
    },
    npc_dota_hero_slark = {
        'npc_dota_hero_crystal_maiden', 'npc_dota_hero_lich', 'npc_dota_hero_jakiro',
        'npc_dota_hero_witch_doctor', 'npc_dota_hero_lion', 'npc_dota_hero_shadow_shaman',
        'npc_dota_hero_disruptor', 'npc_dota_hero_grimstroke', 'npc_dota_hero_vengefulspirit',
    },
    npc_dota_hero_life_stealer = {
        'npc_dota_hero_spirit_breaker', 'npc_dota_hero_storm_spirit', 'npc_dota_hero_puck',
        'npc_dota_hero_slardar', 'npc_dota_hero_centaur', 'npc_dota_hero_axe',
        'npc_dota_hero_magnataur', 'npc_dota_hero_crystal_maiden', 'npc_dota_hero_jakiro',
        'npc_dota_hero_lich',
    },
    npc_dota_hero_shadow_shaman = {
        'npc_dota_hero_juggernaut', 'npc_dota_hero_ursa', 'npc_dota_hero_sven',
        'npc_dota_hero_chaos_knight', 'npc_dota_hero_slark', 'npc_dota_hero_phantom_assassin',
        'npc_dota_hero_troll_warlord', 'npc_dota_hero_lina', 'npc_dota_hero_drow_ranger',
    },
    npc_dota_hero_lion = {
        'npc_dota_hero_juggernaut', 'npc_dota_hero_ursa', 'npc_dota_hero_sven',
        'npc_dota_hero_chaos_knight', 'npc_dota_hero_slark', 'npc_dota_hero_phantom_assassin',
        'npc_dota_hero_lina', 'npc_dota_hero_luna', 'npc_dota_hero_mars', 'npc_dota_hero_axe',
    },
    npc_dota_hero_dazzle = {
        'npc_dota_hero_huskar', 'npc_dota_hero_phantom_assassin', 'npc_dota_hero_axe',
        'npc_dota_hero_sven', 'npc_dota_hero_slardar', 'npc_dota_hero_phantom_lancer',
        'npc_dota_hero_terrorblade', 'npc_dota_hero_legion_commander', 'npc_dota_hero_chaos_knight',
    },
    npc_dota_hero_oracle = {
        'npc_dota_hero_huskar', 'npc_dota_hero_phantom_assassin', 'npc_dota_hero_slark',
        'npc_dota_hero_terrorblade', 'npc_dota_hero_troll_warlord', 'npc_dota_hero_drow_ranger',
        'npc_dota_hero_sniper', 'npc_dota_hero_morphling',
    },
    npc_dota_hero_jakiro = {
        'npc_dota_hero_faceless_void', 'npc_dota_hero_juggernaut', 'npc_dota_hero_drow_ranger',
        'npc_dota_hero_sven', 'npc_dota_hero_mars', 'npc_dota_hero_axe',
        'npc_dota_hero_magnataur', 'npc_dota_hero_tidehunter', 'npc_dota_hero_slark',
    },
    npc_dota_hero_lich = {
        'npc_dota_hero_juggernaut', 'npc_dota_hero_ursa', 'npc_dota_hero_sven',
        'npc_dota_hero_slark', 'npc_dota_hero_faceless_void', 'npc_dota_hero_drow_ranger',
        'npc_dota_hero_phantom_assassin', 'npc_dota_hero_mars', 'npc_dota_hero_axe',
        'npc_dota_hero_chaos_knight',
    },
    npc_dota_hero_vengefulspirit = {
        'npc_dota_hero_drow_ranger', 'npc_dota_hero_sniper', 'npc_dota_hero_luna',
        'npc_dota_hero_juggernaut', 'npc_dota_hero_phantom_assassin', 'npc_dota_hero_sven',
        'npc_dota_hero_medusa', 'npc_dota_hero_slardar',
    },
    npc_dota_hero_warlock = {
        'npc_dota_hero_faceless_void', 'npc_dota_hero_enigma', 'npc_dota_hero_tidehunter',
        'npc_dota_hero_mars', 'npc_dota_hero_magnataur', 'npc_dota_hero_axe',
        'npc_dota_hero_sven', 'npc_dota_hero_spectre', 'npc_dota_hero_gyrocopter',
    },
    npc_dota_hero_grimstroke = {
        'npc_dota_hero_juggernaut', 'npc_dota_hero_ursa', 'npc_dota_hero_sven',
        'npc_dota_hero_slark', 'npc_dota_hero_phantom_assassin', 'npc_dota_hero_axe',
        'npc_dota_hero_mars', 'npc_dota_hero_doom_bringer', 'npc_dota_hero_legion_commander',
        'npc_dota_hero_lich',
    },
    npc_dota_hero_tidehunter = {
        'npc_dota_hero_drow_ranger', 'npc_dota_hero_sniper', 'npc_dota_hero_witch_doctor',
        'npc_dota_hero_invoker', 'npc_dota_hero_jakiro', 'npc_dota_hero_lina',
        'npc_dota_hero_zuus', 'npc_dota_hero_gyrocopter', 'npc_dota_hero_luna',
        'npc_dota_hero_snapfire',
    },
    npc_dota_hero_axe = {
        'npc_dota_hero_dazzle', 'npc_dota_hero_skywrath_mage', 'npc_dota_hero_invoker',
        'npc_dota_hero_witch_doctor', 'npc_dota_hero_jakiro', 'npc_dota_hero_lich',
        'npc_dota_hero_drow_ranger', 'npc_dota_hero_sniper', 'npc_dota_hero_grimstroke',
    },
    npc_dota_hero_magnataur = {
        'npc_dota_hero_phantom_assassin', 'npc_dota_hero_sven', 'npc_dota_hero_juggernaut',
        'npc_dota_hero_troll_warlord', 'npc_dota_hero_ursa', 'npc_dota_hero_faceless_void',
        'npc_dota_hero_witch_doctor', 'npc_dota_hero_invoker',
    },
    npc_dota_hero_bane = {
        'npc_dota_hero_mirana', 'npc_dota_hero_juggernaut', 'npc_dota_hero_phantom_assassin',
        'npc_dota_hero_ursa', 'npc_dota_hero_sven', 'npc_dota_hero_chaos_knight',
        'npc_dota_hero_slark', 'npc_dota_hero_lina', 'npc_dota_hero_invoker',
        'npc_dota_hero_razor', 'npc_dota_hero_mars', 'npc_dota_hero_axe',
        'npc_dota_hero_nevermore',
    },
    npc_dota_hero_mirana = {
        'npc_dota_hero_bane', 'npc_dota_hero_shadow_demon', 'npc_dota_hero_centaur',
        'npc_dota_hero_mars', 'npc_dota_hero_axe', 'npc_dota_hero_slardar',
        'npc_dota_hero_sand_king', 'npc_dota_hero_tidehunter',
    },
    npc_dota_hero_shadow_demon = {
        'npc_dota_hero_mirana', 'npc_dota_hero_lina', 'npc_dota_hero_leshrac',
        'npc_dota_hero_luna', 'npc_dota_hero_chaos_knight', 'npc_dota_hero_mars',
        'npc_dota_hero_centaur',
    },
    npc_dota_hero_disruptor = {
        'npc_dota_hero_juggernaut', 'npc_dota_hero_sven', 'npc_dota_hero_ursa',
        'npc_dota_hero_faceless_void', 'npc_dota_hero_mars', 'npc_dota_hero_axe',
        'npc_dota_hero_tidehunter', 'npc_dota_hero_phantom_assassin',
    },
    npc_dota_hero_snapfire = {
        'npc_dota_hero_mars', 'npc_dota_hero_centaur', 'npc_dota_hero_axe',
        'npc_dota_hero_tidehunter', 'npc_dota_hero_faceless_void', 'npc_dota_hero_slardar',
        'npc_dota_hero_magnataur',
    },
    npc_dota_hero_skywrath_mage = {
        'npc_dota_hero_legion_commander', 'npc_dota_hero_axe', 'npc_dota_hero_mars',
        'npc_dota_hero_centaur', 'npc_dota_hero_faceless_void', 'npc_dota_hero_slardar',
        'npc_dota_hero_tidehunter',
    },
}

-- Common high-impact / annoying pub heroes for bot ban nominations & Captain's Mode bans
M.MetaBans = {
    'npc_dota_hero_drow_ranger',
    'npc_dota_hero_sniper',
    'npc_dota_hero_phantom_lancer',
    'npc_dota_hero_phantom_assassin',
    'npc_dota_hero_pudge',
    'npc_dota_hero_huskar',
    'npc_dota_hero_bristleback',
    'npc_dota_hero_medusa',
    'npc_dota_hero_axe',
    'npc_dota_hero_antimage',
    'npc_dota_hero_spirit_breaker',
    'npc_dota_hero_necrolyte',
    'npc_dota_hero_slark',
    'npc_dota_hero_faceless_void',
    'npc_dota_hero_ursa',
    'npc_dota_hero_lina',
    'npc_dota_hero_invoker',
    'npc_dota_hero_zuus',
    'npc_dota_hero_viper',
    'npc_dota_hero_riki',
    'npc_dota_hero_sven',
    'npc_dota_hero_skeleton_king',
    'npc_dota_hero_earthshaker',
    'npc_dota_hero_legion_commander',
    'npc_dota_hero_spectre',
    'npc_dota_hero_troll_warlord',
    'npc_dota_hero_chaos_knight',
    'npc_dota_hero_juggernaut',
    'npc_dota_hero_storm_spirit',
    'npc_dota_hero_tinker',
}

-- Check if candidate is a curated hard counter to enemyHero; returns bonus weight (0 if not)
function M.GetHardCounterBonus(candidate, enemyHero)
    local list = M.Counters[enemyHero]
    if not list then return 0 end
    for idx, h in ipairs(list) do
        if h == candidate then
            -- Top counters (indices 1..3) get highest bonus, tapering gently
            if idx <= 2 then return 8.0
            elseif idx <= 5 then return 6.0
            else return 4.0 end
        end
    end
    return 0
end

-- Bidirectional matchup score: POSITIVE means candidate beats enemyHero
function M.GetMatchupScore(candidate, enemyHero, matchupsData, isHumanEnemy)
    local score = 0
    local hardBonus = M.GetHardCounterBonus(candidate, enemyHero)
    if hardBonus > 0 then
        score = score + (isHumanEnemy and hardBonus * 1.35 or hardBonus)
    end

    if matchupsData then
        local adv1 = matchupsData[candidate] and matchupsData[candidate][enemyHero]
        local adv2 = matchupsData[enemyHero] and matchupsData[enemyHero][candidate]
        local adv = nil
        if adv1 ~= nil and adv2 ~= nil then
            adv = (adv1 - adv2) * 0.5
        elseif adv1 ~= nil then
            adv = adv1
        elseif adv2 ~= nil then
            adv = -adv2
        end
        if adv ~= nil then
            local mult = isHumanEnemy and 1.25 or 1.0
            if adv >= 0 then
                score = score + math.sqrt(adv) * mult
            else
                score = score - math.sqrt(math.abs(adv)) * mult
            end
        end
    end

    return score
end

-- Curated ally combo synergy score (bidirectional)
function M.GetSynergyBonus(candidate, allyHero, isHumanAlly)
    local bonus = 0
    local list1 = M.Synergies[allyHero]
    if list1 then
        for idx, h in ipairs(list1) do
            if h == candidate then
                bonus = (idx <= 3) and 5.5 or ((idx <= 6) and 4.0 or 2.8)
                break
            end
        end
    end
    if bonus == 0 then
        local list2 = M.Synergies[candidate]
        if list2 then
            for idx, h in ipairs(list2) do
                if h == allyHero then
                    bonus = (idx <= 3) and 4.5 or 3.0
                    break
                end
            end
        end
    end
    if bonus > 0 and isHumanAlly then
        bonus = bonus * 1.4
    end
    return bonus
end

return M
