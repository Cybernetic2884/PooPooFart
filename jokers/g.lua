SMODS.Joker{ --G
    key = "g",
    config = {
        extra = {
            emult = 6,
            dollars = 66
        }
    },
    loc_txt = {
        ['name'] = 'G',
        ['text'] = {
            [1] = '{C:spades}G{}'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 3,
        y = 2
    },
    display_size = {
        w = 71 * 1, 
        h = 95 * 1
    },
    cost = 66,
    rarity = 4,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CustomJokers',
    in_pool = function(self, args)
          return (
          not args 
          or args.source ~= 'sho' 
          or args.source == 'buf' or args.source == 'jud' or args.source == 'rif' or args.source == 'rta' or args.source == 'sou' or args.source == 'uta' or args.source == 'wra'
          )
          and true
      end,

    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play  then
            if context.other_card:get_id() == 6 then
                return {
                    e_mult = card.ability.extra.emult
                }
            elseif context.other_card:get_id() == 14 then
                return {
                    dollars = card.ability.extra.dollars
                }
            end
        end
    end
}