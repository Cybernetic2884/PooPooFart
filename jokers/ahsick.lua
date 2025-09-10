SMODS.Joker{ --ah SICK
    key = "ahsick",
    config = {
        extra = {
            seven = 1
        }
    },
    loc_txt = {
        ['name'] = 'ah SICK',
        ['text'] = {
            [1] = 'gains {X:red,C:white}X0.7{} Mult when a 7 is scored {C:inactive}(currently {X:red,C:white}X#1#{} {C:inactive}mult){}'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 2,
        y = 0
    },
    display_size = {
        w = 71 * 1, 
        h = 95 * 1
    },
    cost = 7,
    rarity = "poopoofa_aborted",
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CustomJokers',

    loc_vars = function(self, info_queue, card)
        return {vars = {card.ability.extra.seven}}
    end,

    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play  then
            if context.other_card:get_id() == 7 then
                card.ability.extra.seven = (card.ability.extra.seven) + 0.7
                return {
                    message = "ah sick"
                }
            end
        end
        if context.cardarea == G.jokers and context.joker_main  then
                return {
                    Xmult = card.ability.extra.seven
                }
        end
    end
}