SMODS.Consumable {
    key = 'goldgrills',
    set = 'orphans',
    pos = { x = 7, y = 0 },
    config = { extra = {
        dollars_value = 20,
        dollars_value = 30
    } },
    loc_txt = {
        name = 'Gold Grills',
        text = {
        [1] = 'if {C:red}ante{} level is before 8, give {C:money}$30{},',
        [2] = 'if {C:red}ante{} level is after 8, give {C:money}$20{}'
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
        if G.GAME.round_resets.ante > 8 then
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.4,
                func = function()
                    card_eval_status_text(used_card, 'extra', nil, nil, nil, {message = "+"..tostring(20).." $", colour = G.C.MONEY})
                    ease_dollars(20, true)
                    return true
                end
            }))
            delay(0.6)
        end
        if G.GAME.round_resets.ante < 8 then
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.4,
                func = function()
                    card_eval_status_text(used_card, 'extra', nil, nil, nil, {message = "+"..tostring(30).." $", colour = G.C.MONEY})
                    ease_dollars(30, true)
                    return true
                end
            }))
            delay(0.6)
        end
    end,
    can_use = function(self, card)
        return (G.GAME.round_resets.ante > 8) or (G.GAME.round_resets.ante < 8)
    end
}