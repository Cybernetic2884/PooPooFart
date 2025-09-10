SMODS.Joker{ --Carrotastrophe
    key = "carrotastrophe",
    config = {
        extra = {
            sell_value = 3.75,
            all_jokers = 0
        }
    },
    loc_txt = {
        ['name'] = 'Carrotastrophe',
        ['text'] = {
            [1] = 'at the end of round sell value for all {C:attention}jokers{} goes up by {C:money}$3.75{}'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 9,
        y = 0
    },
    display_size = {
        w = 71 * 1, 
        h = 95 * 1
    },
    cost = 7,
    rarity = 2,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CustomJokers',

    calculate = function(self, card, context)
        if context.end_of_round and context.game_over == false and context.main_eval  then
                return {
                    func = function()
            for i, other_card in ipairs(G.jokers.cards) do
                if other_card.set_cost then
                    other_card.ability.extra_value = (other_card.ability.extra_value or 0) + card.ability.extra.sell_value
                    other_card:set_cost()
                end
            end
                    return true
                end,
                    message = "All Jokers +"..tostring(card.ability.extra.sell_value).." Sell Value"
                }
        end
    end
}