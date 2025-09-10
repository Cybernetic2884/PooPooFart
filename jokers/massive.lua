SMODS.Joker{ --Massive
    key = "massive",
    config = {
        extra = {
            odds = 2,
            dollars = 67
        }
    },
    loc_txt = {
        ['name'] = 'Massive',
        ['text'] = {
            [1] = '1 in 2 chance to give you {C:money}$67{} when the round ends'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 1,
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
        if context.end_of_round and context.game_over == false and context.main_eval  then
            if true then
                if SMODS.pseudorandom_probability(card, 'group_0_4827e1d4', 1, card.ability.extra.odds, 'j_poopoofa_massive', false) then
              SMODS.calculate_effect({dollars = card.ability.extra.dollars}, card)
          end
            end
        end
    end
}