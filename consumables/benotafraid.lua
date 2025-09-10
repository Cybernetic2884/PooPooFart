SMODS.Consumable {
    key = 'benotafraid',
    set = 'orphans',
    pos = { x = 2, y = 0 },
    config = { extra = {
        
        consumable_count = 1
    } },
    loc_txt = {
        name = 'Be Not Afraid',
        text = {
        [1] = 'Creates a random {C:tarot}Tarot{} and',
        [2] = '{C:spectral}Spectral{} card {C:inactive}(must have room){}'
    }
    },
    cost = 4,
    unlocked = true,
    discovered = true,
    hidden = false,
    can_repeat_soul = false,
    atlas = 'CustomConsumables',
    use = function(self, card, area, copier)
        local used_card = copier or card
            for i = 1, math.min(1, G.consumeables.config.card_limit - #G.consumeables.cards) do
            G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
            play_sound('timpani')
            SMODS.add_card({ set = Tarot, })                            
            used_card:juice_up(0.3, 0.5)
            return true
        end
        }))
    end
    delay(0.6)
            for i = 1, math.min(1, G.consumeables.config.card_limit - #G.consumeables.cards) do
            G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
            play_sound('timpani')
            SMODS.add_card({ set = Spectral, })                            
            used_card:juice_up(0.3, 0.5)
            return true
        end
        }))
    end
    delay(0.6)
    end,
    can_use = function(self, card)
        return true
    end
}