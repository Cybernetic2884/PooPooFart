SMODS.Joker{ --Mango
    key = "mango",
    config = {
        extra = {
            mango = 0
        }
    },
    loc_txt = {
        ['name'] = 'Mango',
        ['text'] = {
            [1] = 'gains{C:red} +67{} Mult when a {C:uncommon}6{} {C:diamonds}or{} {C:red}7{} is played {C:inactive}(currently{} {X:red,C:white}X#1#{} {C:inactive}Mult){}'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 0,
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

    loc_vars = function(self, info_queue, card)
        return {vars = {card.ability.extra.mango}}
    end,

    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play  then
            if (context.other_card:get_id() == 6 or context.other_card:get_id() == 7) then
                card.ability.extra.mango = (card.ability.extra.mango) + 67
            end
        end
        if context.cardarea == G.jokers and context.joker_main  then
                return {
                    mult = card.ability.extra.mango
                }
        end
    end
}