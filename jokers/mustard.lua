SMODS.Joker{ --Mustard
    key = "mustard",
    config = {
        extra = {
            Xmult = 6,
            xchips = 7
        }
    },
    loc_txt = {
        ['name'] = 'Mustard',
        ['text'] = {
            [1] = 'played {C:enhanced}Enhanced{} cards give {X:red,C:white}X6{} Mult and {X:blue,C:white}X7{} Chips'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 5,
        y = 3
    },
    display_size = {
        w = 71 * 1, 
        h = 95 * 1
    },
    cost = 10,
    rarity = "poopoofa_brainrot",
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CustomJokers',

    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play  then
            if (function()
        local enhancements = SMODS.get_enhancements(context.other_card)
        for k, v in pairs(enhancements) do
            if v then
                return true
            end
        end
        return false
    end)() then
                return {
                    Xmult = card.ability.extra.Xmult,
                    message = "MUSTARD",
                    extra = {
                        x_chips = card.ability.extra.xchips,
                            message = "MANGO",
                        colour = G.C.DARK_EDITION
                        }
                }
            end
        end
    end
}