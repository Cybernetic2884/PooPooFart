SMODS.Joker{ --StankBob
    key = "stankbob",
    config = {
        extra = {
            odds = 5,
            odds2 = 10,
            dollars = 50,
            dollars2 = -100
        }
    },
    loc_txt = {
        ['name'] = 'StankBob',
        ['text'] = {
            [1] = 'played flushes either give {C:uncommon}$$$${}, or {C:hearts}take{} {C:uncommon}$$$${}'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 3,
        y = 4
    },
    display_size = {
        w = 71 * 1, 
        h = 95 * 1
    },
    cost = 6,
    rarity = 3,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CustomJokers',

    calculate = function(self, card, context)
        if context.cardarea == G.jokers and context.joker_main  then
            if next(context.poker_hands["Flush"]) then
                if SMODS.pseudorandom_probability(card, 'group_0_1ef232c1', 1, card.ability.extra.odds, 'j_poopoofa_stankbob', false) then
              SMODS.calculate_effect({dollars = card.ability.extra.dollars}, card)
                        card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = "IM READY!!!!", colour = G.C.MONEY})
          end
                if SMODS.pseudorandom_probability(card, 'group_1_e406c8d3', 1, card.ability.extra.odds2, 'j_poopoofa_stankbob', false) then
              SMODS.calculate_effect({dollars = card.ability.extra.dollars2}, card)
                        card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = "im no longer ready", colour = G.C.MONEY})
          end
            end
        end
    end
}