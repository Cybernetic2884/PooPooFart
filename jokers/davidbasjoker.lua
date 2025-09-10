SMODS.Joker{ --David BasJoker
    key = "davidbasjoker",
    config = {
        extra = {
            dollars = 12000000000,
            dollars2 = 12000000000
        }
    },
    loc_txt = {
        ['name'] = 'David BasJoker',
        ['text'] = {
            [1] = 'when {C:uncommon}Jeffery Joke{} is owned give {C:money}$12000000000{},',
            [2] = 'but when {C:diamonds}Schlep{} is owned take away {C:money}$12000000000{}'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 4,
        y = 1
    },
    display_size = {
        w = 71 * 1, 
        h = 95 * 1
    },
    cost = 10,
    rarity = 3,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CustomJokers',

    calculate = function(self, card, context)
        if context.other_joker  then
            if (function()
        return context.other_joker.config.center.key == "j_poopoofa_jefferyjoke"
    end)() then
                return {
                    dollars = card.ability.extra.dollars
                }
            elseif (function()
        return context.other_joker.config.center.key == "j_poopoofa_schlep"
    end)() then
                return {
                    dollars = -card.ability.extra.dollars2
                }
            end
        end
    end
}