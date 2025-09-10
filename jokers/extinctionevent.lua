SMODS.Joker{ --Extinction Event
    key = "extinctionevent",
    config = {
        extra = {
            sixseven = 67,
            hypermult_arrows = 5,
            hyperchips_arrows = 5,
            no = 0,
            var1 = 0
        }
    },
    loc_txt = {
        ['name'] = 'Extinction Event',
        ['text'] = {
            [1] = 'it\'s {C:hearts}over{}, {C:hearts}there\'s nothing we can do{},',
            [2] = 'hold your family close, and{C:hearts} god speed{}'
        },
        ['unlock'] = {
            [1] = ''
        }
    },
    pos = {
        x = 0,
        y = 2
    },
    display_size = {
        w = 71 * 1, 
        h = 95 * 1
    },
    cost = 6767676767676767,
    rarity = "poopoofa_demise_of_mankind",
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
          or args.source ~= 'sho' and args.source ~= 'buf' and args.source ~= 'jud' 
          or args.source == 'rif' or args.source == 'rta' or args.source == 'sou' or args.source == 'uta' or args.source == 'wra'
          )
          and true
      end,

    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play  then
                card.ability.extra.sixseven = (card.ability.extra.sixseven) + 67
        end
        if context.cardarea == G.jokers and context.joker_main  then
                return {
                    hypermult = {
    card.ability.extra.hypermult_arrows,
    card.ability.extra.sixseven
},
                    extra = {
                        hyperchips = {
    card.ability.extra.hyperchips_arrows,
    card.ability.extra.sixseven
},
                        colour = G.C.DARK_EDITION
                        }
                }
        end
        if context.other_joker  then
                return {
                    func = function()
                local destructable_jokers = {}
                for i, joker in ipairs(G.jokers.cards) do
                    if joker ~= card and not joker.ability.eternal and not joker.getting_sliced then
                        table.insert(destructable_jokers, joker)
                    end
                end
                local target_joker = #destructable_jokers > 0 and pseudorandom_element(destructable_jokers, pseudoseed('destroy_joker')) or nil
                
                if target_joker then
                    target_joker.getting_sliced = true
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            target_joker:start_dissolve({G.C.RED}, nil, 1.6)
                            return true
                        end
                    }))
                    card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = "Destroyed!", colour = G.C.RED})
                end
                    return true
                end
                }
        end
    end
}