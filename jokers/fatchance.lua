SMODS.Joker{ --fat chance
    key = "fatchance",
    config = {
        extra = {
            set_probability = 0.01,
            numerator = 0
        }
    },
    loc_txt = {
        ['name'] = 'fat chance',
        ['text'] = {
            [1] = 'makes all probabilities a {C:hearts}0.01%{} chance'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 1,
        y = 2
    },
    display_size = {
        w = 71 * 1, 
        h = 95 * 1
    },
    cost = 10,
    rarity = 2,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CustomJokers',

    calculate = function(self, card, context)
        if context.fix_probability and not context.blueprint then
        local numerator, denominator = context.numerator, context.denominator
                numerator = card.ability.extra.set_probability
      return {
        numerator = numerator, 
        denominator = denominator
      }
        end
    end
}