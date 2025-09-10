SMODS.Joker{ --me when no wash balls in Baja Blast
    key = "mewhennowashballsinbajablast",
    config = {
        extra = {
            house = 1,
            otherhouse = 1
        }
    },
    loc_txt = {
        ['name'] = 'me when no wash balls in Baja Blast',
        ['text'] = {
            [1] = 'gains {X:red,C:white}X1{} Mult when',
            [2] = '{C:attention}Fullhouse{} or {C:attention}Flushhouse{} is played',
            [3] = '{X:red,C:white}XMult{} goes up by {X:red,C:white}X1{} per every {C:attention}Fullhouse{} or {C:attention}Flushhouse{} played',
            [4] = '{C:inactive}(currently{} {X:red,C:white}X#1#{} {C:inactive}Mult){}'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 3,
        y = 3
    },
    display_size = {
        w = 71 * 1, 
        h = 95 * 1
    },
    cost = 20,
    rarity = 4,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CustomJokers',
    pools = { ["poopoofa_poopoofa_jokers"] = true },
    in_pool = function(self, args)
          return (
          not args 
          or args.source ~= 'sho' 
          or args.source == 'buf' or args.source == 'jud' or args.source == 'rif' or args.source == 'rta' or args.source == 'sou' or args.source == 'uta' or args.source == 'wra'
          )
          and true
      end,

    loc_vars = function(self, info_queue, card)
        return {vars = {card.ability.extra.house}}
    end,

    calculate = function(self, card, context)
        if context.cardarea == G.jokers and context.joker_main  then
            if (next(context.poker_hands["Full House"]) or next(context.poker_hands["Flush House"])) then
                local otherhouse_value = card.ability.extra.otherhouse
                card.ability.extra.house = (card.ability.extra.house) + card.ability.extra.otherhouse
                card.ability.extra.otherhouse = (card.ability.extra.otherhouse) + 1
                return {
                    Xmult = card.ability.extra.house
                }
            else
                return {
                    Xmult = card.ability.extra.house
                }
            end
        end
    end
}