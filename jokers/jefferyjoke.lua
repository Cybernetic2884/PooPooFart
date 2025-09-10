SMODS.Joker{ --Jeffery Joke
    key = "jefferyjoke",
    config = {
        extra = {
            emult = 6.6,
            emult2 = 6.6,
            emult3 = 6.6,
            emult4 = 6.6
        }
    },
    loc_txt = {
        ['name'] = 'Jeffery Joke',
        ['text'] = {
            [1] = 'when a {C:rare}Rare{} and above joker is owned give {X:red,C:white}^6.6{} Mult',
            [2] = 'and create a {C:dark_edition}negative{} emperor card'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 6,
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
        if context.other_joker  then
            if (function()
    return context.other_joker.config.center.rarity == 3
end)() then
                return {
                    e_mult = card.ability.extra.emult,
                    extra = {
                        func = function()local created_consumable = true
                G.E_MANAGER:add_event(Event({
                    func = function()
                        SMODS.add_card{set = 'Tarot', key = 'c_emperor', edition = 'e_negative', soulable = undefined, key_append = 'joker_forge_tarot'}
                        return true
                    end
                }))
                    if created_consumable then
                        card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = localize('k_plus_tarot'), colour = G.C.PURPLE})
                    end
                    return true
                end,
                        colour = G.C.PURPLE
                        }
                }
            elseif (function()
    return context.other_joker.config.center.rarity == 4
end)() then
                return {
                    e_mult = card.ability.extra.emult2,
                    extra = {
                        func = function()local created_consumable = true
                G.E_MANAGER:add_event(Event({
                    func = function()
                        SMODS.add_card{set = 'Tarot', key = 'c_emperor', edition = 'e_negative', soulable = undefined, key_append = 'joker_forge_tarot'}
                        return true
                    end
                }))
                    if created_consumable then
                        card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = localize('k_plus_tarot'), colour = G.C.PURPLE})
                    end
                    return true
                end,
                        colour = G.C.PURPLE
                        }
                }
            elseif (function()
    return context.other_joker.config.center.rarity == "poopoofa_aborted"
end)() then
                return {
                    e_mult = card.ability.extra.emult3,
                    extra = {
                        func = function()local created_consumable = true
                G.E_MANAGER:add_event(Event({
                    func = function()
                        SMODS.add_card{set = 'Tarot', key = 'c_emperor', edition = 'e_negative', soulable = undefined, key_append = 'joker_forge_tarot'}
                        return true
                    end
                }))
                    if created_consumable then
                        card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = localize('k_plus_tarot'), colour = G.C.PURPLE})
                    end
                    return true
                end,
                        colour = G.C.PURPLE
                        }
                }
            elseif (function()
    return context.other_joker.config.center.rarity == "poopoofa_alcoholic"
end)() then
                return {
                    e_mult = card.ability.extra.emult4,
                    extra = {
                        func = function()local created_consumable = true
                G.E_MANAGER:add_event(Event({
                    func = function()
                        SMODS.add_card{set = 'Tarot', key = 'c_emperor', edition = 'e_negative', soulable = undefined, key_append = 'joker_forge_tarot'}
                        return true
                    end
                }))
                    if created_consumable then
                        card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = localize('k_plus_tarot'), colour = G.C.PURPLE})
                    end
                    return true
                end,
                        colour = G.C.PURPLE
                        }
                }
            end
        end
    end
}