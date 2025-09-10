SMODS.Enhancement {
    key = 'piss',
    pos = { x = 1, y = 0 },
    config = {
        extra = {
            odds = 5,
            odds2 = 15,
            dollars = 20,
            x_mult = -1000
        }
    },
    loc_txt = {
        name = 'Piss',
        text = {
        [1] = '1 in 5 chance you get {C:uncommon}$$${}, 1 in 15 chance you get {C:hearts}death{}'
    }
    },
    atlas = 'CustomEnhancements',
    any_suit = false,
    replace_base_card = false,
    no_rank = false,
    no_suit = false,
    always_scores = false,
    unlocked = true,
    discovered = true,
    no_collection = false,
    weight = 5,
    calculate = function(self, card, context)
        if context.main_scoring and context.cardarea == G.play then
            if SMODS.pseudorandom_probability(card, 'group_0_70c579e0', 1, card.ability.extra.odds, 'm_poopoofa_piss') then
                SMODS.calculate_effect({dollars = lenient_bignum(card.ability.extra.dollars)}, card)
            end
            if SMODS.pseudorandom_probability(card, 'group_1_84d6a286', 1, card.ability.extra.odds2, 'm_poopoofa_piss') then
                SMODS.calculate_effect({x_mult = card.ability.extra.x_mult}, card)
            end
        end
    end
}