SMODS.Joker{ --Joe at his calmest
    key = "joeathiscalmest",
    config = {
        extra = {
            emult = 28
        }
    },
    loc_txt = {
        ['name'] = 'Joe at his calmest',
        ['text'] = {
            [1] = 'scored cards give a {C:attention}Glass{} Jack, Jacks give {X:red,C:white}^28{} Mult'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 7,
        y = 2
    },
    display_size = {
        w = 71 * 1, 
        h = 95 * 1
    },
    cost = 1000,
    rarity = "poopoofa_alcoholic",
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CustomJokers',

    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play  then
            if context.other_card:get_id() == 11 then
                return {
                    e_mult = card.ability.extra.emult
                }
            else
                local card_front = pseudorandom_element({G.P_CARDS.S_J, G.P_CARDS.H_J, G.P_CARDS.D_J, G.P_CARDS.C_J}, pseudoseed('add_card_hand_suit'))
                local new_card = create_playing_card({
                    front = card_front,
                    center = G.P_CENTERS.m_glass
                }, G.discard, true, false, nil, true)
                
                G.playing_card = (G.playing_card and G.playing_card + 1) or 1
                new_card.playing_card = G.playing_card
                table.insert(G.playing_cards, new_card)
                
                G.E_MANAGER:add_event(Event({
                    func = function() 
                        G.hand:emplace(new_card)
                        new_card:start_materialize()
                        return true
                    end
                }))
                return {
                    message = "Added Card to Hand!"
                }
            end
        end
    end
}