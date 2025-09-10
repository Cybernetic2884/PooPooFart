SMODS.Joker{ --Bubble Ass
    key = "bubbleass",
    config = {
        extra = {
            hand_size = 1,
            play_size = 1,
            play_size2 = 1,
            ante_value = 1,
            consumable_slots = 1,
            voucher_slots = 1,
            booster_slots = 1,
            joker_slots = 1,
            dollars = 5
        }
    },
    loc_txt = {
        ['name'] = 'Bubble Ass',
        ['text'] = {
            [1] = 'YOU {C:hearts}FORGOT {}THE {C:uncommon}PICKLES!!!!!{}'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 8,
        y = 0
    },
    display_size = {
        w = 71 * 1, 
        h = 95 * 1
    },
    cost = 1,
    rarity = "poopoofa_sweaty_turtle_balls",
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CustomJokers',

    calculate = function(self, card, context)
        if context.cardarea == G.jokers and context.joker_main  then
                local mod = card.ability.extra.ante_value - G.GAME.round_resets.ante
		ease_ante(mod)
		G.E_MANAGER:add_event(Event({
			func = function()
				G.GAME.round_resets.blind_ante = card.ability.extra.ante_value
				return true
			end,
		}))
                return {
                    func = function()
                local current_hand_size = G.hand.config.card_limit
                local target_hand_size = card.ability.extra.hand_size
                local difference = target_hand_size - current_hand_size
                card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = "Hand Size set to "..tostring(card.ability.extra.hand_size), colour = G.C.BLUE})
                G.hand:change_size(difference)
                return true
            end,
                    extra = {
                        func = function()
                local current_play_size = G.GAME.starting_params.play_limit
                local target_play_size = card.ability.extra.play_size
                local difference = target_play_size - current_play_size
                card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = "Play Size set to "..tostring(card.ability.extra.play_size), colour = G.C.BLUE})
                SMODS.change_play_limit(difference)
                return true
            end,
                        colour = G.C.BLUE,
                        extra = {
                            func = function()
                local current_play_size = G.GAME.starting_params.discard_limit
                local target_play_size = card.ability.extra.play_size
                local difference = target_play_size - current_play_size
                card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = "Play Size set to "..tostring(card.ability.extra.play_size), colour = G.C.BLUE})
                SMODS.change_discard_limit(difference)
                return true
            end,
                            colour = G.C.BLUE,
                        extra = {
                            message = "Ante set to " .. card.ability.extra.ante_value .. "!",
                            colour = G.C.FILTER,
                        extra = {
                            func = function()
                G.E_MANAGER:add_event(Event({func = function()
                    G.consumeables.config.card_limit = card.ability.extra.consumable_slots
                    return true
                end }))
                card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = "Set to "..tostring(card.ability.extra.consumable_slots).." Consumable Slots", colour = G.C.BLUE})
                return true
            end,
                            colour = G.C.GREEN,
                        extra = {
                            func = function()
                local current_voucher_slots = G.GAME.modifiers.extra_vouchers or 0
                local target_voucher_slots = card.ability.extra.voucher_slots
                local difference = target_voucher_slots - current_voucher_slots
                card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = "Voucher Slots set to "..tostring(card.ability.extra.voucher_slots), colour = G.C.BLUE})
                SMODS.change_voucher_limit(difference)
                return true
            end,
                            colour = G.C.ORANGE,
                        extra = {
                            func = function()
                local current_booster_slots = G.GAME.modifiers.extra_boosters
                local target_booster_slots = card.ability.extra.booster_slots
                local difference = target_booster_slots - current_booster_slots
                card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = "Booster Slots set to "..tostring(card.ability.extra.booster_slots), colour = G.C.BLUE})
                SMODS.change_booster_limit(difference)
                return true
            end,
                            colour = G.C.ORANGE,
                        extra = {
                            func = function()
                card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = "Joker Slots set to "..tostring(card.ability.extra.joker_slots), colour = G.C.BLUE})
                G.jokers.config.card_limit = card.ability.extra.joker_slots
                return true
            end,
                            colour = G.C.DARK_EDITION,
                        extra = {
                            dollars = card.ability.extra.dollars,
                            colour = G.C.MONEY
                        }
                        }
                        }
                        }
                        }
                        }
                        }
                        }
                }
        end
    end
}