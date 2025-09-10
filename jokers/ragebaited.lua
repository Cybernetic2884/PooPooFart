SMODS.Joker{ --Rage Baited
    key = "ragebaited",
    config = {
        extra = {
            baited = 1
        }
    },
    loc_txt = {
        ['name'] = 'Rage Baited',
        ['text'] = {
            [1] = 'gains {X:red,C:white}X1{} Mult when {C:attention}cards{} are {C:attention}destroyed{}{C:inactive} (currently{} {X:red,C:white}X#1#{} {C:inactive}Mult){}'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 7,
        y = 3
    },
    display_size = {
        w = 71 * 1, 
        h = 95 * 1
    },
    cost = 5,
    rarity = 2,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CustomJokers',

    loc_vars = function(self, info_queue, card)
        return {vars = {card.ability.extra.baited}}
    end,

    calculate = function(self, card, context)
        if context.remove_playing_cards  then
                return {
                    func = function()
                    card.ability.extra.baited = (card.ability.extra.baited) + 1
                    return true
                end
                }
        end
        if context.cardarea == G.jokers and context.joker_main  then
                return {
                    Xmult = card.ability.extra.baited
                }
        end
    end
}