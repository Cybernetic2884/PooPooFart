SMODS.Joker{ --Jarvis, joke it a little
    key = "jarvisjokeitalittle",
    config = {
        extra = {
            xmultbar = 1
        }
    },
    loc_txt = {
        ['name'] = 'Jarvis, joke it a little',
        ['text'] = {
            [1] = 'This joker gains {X:red,C:white}X1{} Mult per {C:attention}scored{} cum card',
            [2] = '{C:inactive}(currently {X:red,C:white}X#1#{} {C:inactive}mult)'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 5,
        y = 2
    },
    display_size = {
        w = 71 * 1, 
        h = 95 * 1
    },
    cost = 3,
    rarity = 2,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CustomJokers',

    loc_vars = function(self, info_queue, card)
        return {vars = {card.ability.extra.xmultbar}}
    end,

    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play  and not context.blueprint then
            if SMODS.get_enhancements(context.other_card)["m_poopoofa_cumrock"] == true then
                card.ability.extra.xmultbar = (card.ability.extra.xmultbar) + 1
                return {
                    message = "i came"
                }
            end
        end
        if context.cardarea == G.jokers and context.joker_main  then
                return {
                    Xmult = card.ability.extra.xmultbar
                }
        end
    end
}