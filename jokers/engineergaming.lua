SMODS.Joker{ --engineer gaming
    key = "engineergaming",
    config = {
        extra = {
            emult = 69
        }
    },
    loc_txt = {
        ['name'] = 'engineer gaming',
        ['text'] = {
            [1] = 'played {C:attention}aces{} gives {X:red,C:white}^69{} Mult'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 7,
        y = 1
    },
    display_size = {
        w = 71 * 1, 
        h = 95 * 1
    },
    cost = 1000,
    rarity = "poopoofa_alcoholic",
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CustomJokers',
    soul_pos = {
        x = 8,
        y = 1
    },

    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play  then
            if context.other_card:get_id() == 14 then
                return {
                    e_mult = card.ability.extra.emult,
                    message = "howdy the engineers in the field"
                }
            end
        end
    end
}