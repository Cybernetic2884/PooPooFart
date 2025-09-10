SMODS.Joker{ --Jack Off
    key = "jackoff",
    config = {
        extra = {
            Xmult = 25,
            mult = -30,
            dollars = 48,
            mult2 = 57,
            xchips = -22.5
        }
    },
    loc_txt = {
        ['name'] = 'Jack Off',
        ['text'] = {
            [1] = 'im not explaining it, {C:hearts}find out yourself{}'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 4,
        y = 2
    },
    display_size = {
        w = 71 * 1, 
        h = 95 * 1
    },
    cost = 6,
    rarity = 2,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CustomJokers',

    calculate = function(self, card, context)
        if context.destroy_card and context.destroy_card.should_destroy  then
            return { remove = true }
        end
        if context.individual and context.cardarea == G.play  then
            context.other_card.should_destroy = false
            if context.other_card:get_id() == 11 then
                return {
                    Xmult = card.ability.extra.Xmult
                }
            elseif context.other_card:get_id() == 12 then
                return {
                    mult = card.ability.extra.mult
                }
            elseif context.other_card:get_id() == 13 then
                return {
                    dollars = card.ability.extra.dollars
                }
            elseif context.other_card:get_id() == 14 then
                return {
                    mult = card.ability.extra.mult2
                }
            elseif (context.other_card:get_id() == 2 or context.other_card:get_id() == 4 or context.other_card:get_id() == 6 or context.other_card:get_id() == 8 or context.other_card:get_id() == 10) then
                context.other_card.should_destroy = true
                return {
                    message = "Destroyed!"
                }
            elseif context.other_card:get_id() == 7 then
                return {
                    x_chips = card.ability.extra.xchips
                }
            end
        end
    end
}