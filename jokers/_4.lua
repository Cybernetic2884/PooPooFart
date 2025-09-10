SMODS.Joker{ --4
    key = "_4",
    config = {
        extra = {
            emult = 4,
            echips = 4
        }
    },
    loc_txt = {
        ['name'] = '4',
        ['text'] = {
            [1] = 'gives {X:red,C:white}^4{} Mult and {X:blue,C:white}^4{} Chips when a {C:dark_edition}4{} of a kind of {C:legendary}4\'s{} is played'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 0,
        y = 0
    },
    display_size = {
        w = 71 * 1, 
        h = 95 * 1
    },
    cost = 4,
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
        if context.cardarea == G.jokers and context.joker_main  then
            if (#context.scoring_hand == 4 and (function()
    local allMatchRank = true
    for i, c in ipairs(context.scoring_hand) do
        if not (c:get_id() == 4) then
            allMatchRank = false
            break
        end
    end
    
    return allMatchRank and #context.scoring_hand > 0
end)()) then
                return {
                    e_mult = card.ability.extra.emult,
                    extra = {
                        e_chips = card.ability.extra.echips,
                        colour = G.C.DARK_EDITION
                        }
                }
            end
        end
    end
}