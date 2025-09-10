SMODS.Joker{ --Comfortable
    key = "comfortable",
    config = {
        extra = {
        }
    },
    loc_txt = {
        ['name'] = 'Comfortable',
        ['text'] = {
            [1] = '{C:hearts}destroys{} scored face cards,',
            [2] = 'creates {C:attention}Lucky{} ace\'s when cards are {C:hearts}destroyed{}'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 2,
        y = 1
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
        if context.destroy_card and context.destroy_card.should_destroy  then
            return { remove = true }
        end
        if context.individual and context.cardarea == G.play  then
            context.other_card.should_destroy = false
            if (function()
    local rankFound = false
    for i, c in ipairs(context.scoring_hand) do
        if c:is_face() then
            rankFound = true
            break
        end
    end
    
    return rankFound
end)() then
                context.other_card.should_destroy = true
                return {
                    message = "Destroyed!"
                }
            end
        end
        if context.remove_playing_cards  then
                return {
                    func = function()
                local card_front = pseudorandom_element({G.P_CARDS.S_A, G.P_CARDS.H_A, G.P_CARDS.D_A, G.P_CARDS.C_A}, pseudoseed('add_card_hand_suit'))
                local new_card = create_playing_card({
                    front = card_front,
                    center = G.P_CENTERS.m_lucky
                }, G.discard, true, false, nil, true)
                
                G.playing_card = (G.playing_card and G.playing_card + 1) or 1
                new_card.playing_card = G.playing_card
                table.insert(G.playing_cards, new_card)
                
                G.E_MANAGER:add_event(Event({
                    func = function()
                        G.hand:emplace(new_card)
                        new_card:start_materialize()
                        SMODS.calculate_context({ playing_card_added = true, cards = { new_card } })
                        return true
                    end
                }))
            end,
                    message = "Added Card to Hand!"
                }
        end
    end
}