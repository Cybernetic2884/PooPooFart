SMODS.Seal {
    key = 'shitsplatter',
    pos = { x = 1, y = 0 },
    config = {
        extra = {
            odds = 2,
            odds2 = 4
        }
    },
    badge_colour = HEX('000000'),
   loc_txt = {
        name = 'Shit Splatter',
        label = 'Shit Splatter',
        text = {
        [1] = 'when card is discarded 1 in 2 chance of giving a {C:tarot}Tarot{} card,',
        [2] = '1 in 2 chance of giving a {C:planet}Planet{} card,',
        [3] = 'and 1 in 4 chance of giving a {C:spectral}Spectral{} card'
    }
    },
    atlas = 'CustomSeals',
    unlocked = true,
    discovered = true,
    no_collection = false,
    calculate = function(self, card, context)
        if context.discard and context.other_card == card then
            if SMODS.pseudorandom_probability(card, 'group_0_855a7dd4', 1, card.ability.seal.extra.odds, 'm_poopoofa_shitsplatter') then
                SMODS.calculate_effect({func = function()local created_consumable = false
                if #G.consumeables.cards + G.GAME.consumeable_buffer < G.consumeables.config.card_limit then
                    created_consumable = true
                    G.GAME.consumeable_buffer = G.GAME.consumeable_buffer + 1
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            SMODS.add_card{set = 'Tarot', key_append = 'enhanced_card_tarot'}
                            G.GAME.consumeable_buffer = 0
                            return true
                        end
                    }))
                end
                    if created_consumable then
                        card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = "+1 Consumable!", colour = G.C.PURPLE})
                    end
                    return true
                end}, card)
            end
            if SMODS.pseudorandom_probability(card, 'group_1_8ea5ec94', 1, card.ability.seal.extra.odds, 'm_poopoofa_shitsplatter') then
                SMODS.calculate_effect({func = function()local created_consumable = false
                if #G.consumeables.cards + G.GAME.consumeable_buffer < G.consumeables.config.card_limit then
                    created_consumable = true
                    G.GAME.consumeable_buffer = G.GAME.consumeable_buffer + 1
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            SMODS.add_card{set = 'Planet', key_append = 'enhanced_card_planet'}
                            G.GAME.consumeable_buffer = 0
                            return true
                        end
                    }))
                end
                    if created_consumable then
                        card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = "+1 Consumable!", colour = G.C.SECONDARY_SET.Planet})
                    end
                    return true
                end}, card)
            end
            if SMODS.pseudorandom_probability(card, 'group_2_e5828805', 1, card.ability.seal.extra.odds2, 'm_poopoofa_shitsplatter') then
                SMODS.calculate_effect({func = function()local created_consumable = false
                if #G.consumeables.cards + G.GAME.consumeable_buffer < G.consumeables.config.card_limit then
                    created_consumable = true
                    G.GAME.consumeable_buffer = G.GAME.consumeable_buffer + 1
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            SMODS.add_card{set = 'Spectral', key_append = 'enhanced_card_spectral'}
                            G.GAME.consumeable_buffer = 0
                            return true
                        end
                    }))
                end
                    if created_consumable then
                        card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = "+1 Consumable!", colour = G.C.SECONDARY_SET.Spectral})
                    end
                    return true
                end}, card)
            end
        end
    end
}