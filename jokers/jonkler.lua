SMODS.Joker{ --Jonkler
    key = "jonkler",
    config = {
        extra = {
            mult = -4
        }
    },
    loc_txt = {
        ['name'] = 'Jonkler',
        ['text'] = {
            [1] = '{C:red}-4{} Mult'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 9,
        y = 2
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
                return {
                    mult = card.ability.extra.mult
                }
        end
    end
}