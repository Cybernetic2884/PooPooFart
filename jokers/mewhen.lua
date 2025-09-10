SMODS.Joker{ --me when
    key = "mewhen",
    config = {
        extra = {
            dollars_min = 2,
            dollars_max = 200,
            ante_value_min = 1,
            ante_value_max = 2000
        }
    },
    loc_txt = {
        ['name'] = 'me when',
        ['text'] = {
            [1] = 'if {C:diamonds}ante {} is completed get {C:money}$$$money$$${} {C:hearts}:){}'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 2,
        y = 3
    },
    display_size = {
        w = 71 * 1, 
        h = 95 * 1
    },
    cost = 2,
    rarity = 2,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CustomJokers',

    calculate = function(self, card, context)
        if context.end_of_round and context.main_eval and G.GAME.blind.boss  then
                return {
                    dollars = pseudorandom('dollars_51040e6e', card.ability.extra.dollars_min, card.ability.extra.dollars_max),
                    message = "here",
                    extra = {
                        func = function()
                    local mod = pseudorandom('ante_value_aae95f17', card.ability.extra.ante_value_min, card.ability.extra.ante_value_max) - G.GAME.round_resets.ante
		ease_ante(mod)
		G.E_MANAGER:add_event(Event({
			func = function()
				G.GAME.round_resets.blind_ante = pseudorandom('ante_value_aae95f17', card.ability.extra.ante_value_min, card.ability.extra.ante_value_max)
				return true
			end,
		}))
                    return true
                end,
                            message = "fuck you lil bro",
                        colour = G.C.FILTER
                        }
                }
        end
    end
}