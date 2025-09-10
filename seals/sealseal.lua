SMODS.Seal {
    key = 'sealseal',
    pos = { x = 0, y = 0 },
    badge_colour = HEX('000000'),
   loc_txt = {
        name = 'Seal Seal',
        label = 'Seal Seal',
        text = {
        [1] = 'gives random joker when discarded'
    }
    },
    atlas = 'CustomSeals',
    unlocked = true,
    discovered = true,
    no_collection = false,
    calculate = function(self, card, context)
        if context.discard and context.other_card == card then
            local created_joker = false
                if #G.jokers.cards + G.GAME.joker_buffer < G.jokers.config.card_limit then
                    created_joker = true
                    G.GAME.joker_buffer = G.GAME.joker_buffer + 1
                G.E_MANAGER:add_event(Event({
                    func = function()
                        local joker_card = SMODS.add_card({ set = 'Joker' })
                        if joker_card then
                            
                            
                        end
                        G.GAME.joker_buffer = 0
                        return true
                    end
                }))
                end
            card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = "woof", colour = G.C.BLUE})
        end
    end
}