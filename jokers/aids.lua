SMODS.Joker{ --Aids
    key = "aids",
    config = {
        extra = {
            dollars = 30
        }
    },
    loc_txt = {
        ['name'] = 'Aids',
        ['text'] = {
            [1] = 'creates a {C:dark_edition}negative {}{C:spades}orphan card{} when hands are {C:attention}discarded{},',
            [2] = 'when game over {C:attention}destroys{} itself, revives you, and gives {C:money}$30{}'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 3,
        y = 0
    },
    display_size = {
        w = 71 * 1, 
        h = 95 * 1
    },
    cost = 10,
    rarity = "poopoofa_the_boys",
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CustomJokers',

    calculate = function(self, card, context)
        if context.pre_discard  then
                return {
                    func = function()local created_consumable = true
                G.E_MANAGER:add_event(Event({
                    func = function()
                        SMODS.add_card{set = 'orphans', key = nil, edition = 'e_negative', soulable = undefined, key_append = 'joker_forge_orphans'}
                        return true
                    end
                }))
                    if created_consumable then
                        card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = localize('k_plus_consumable'), colour = G.C.PURPLE})
                    end
                    return true
                end
                }
        end
        if context.end_of_round and context.game_over and context.main_eval  then
                return {
                    saved = true,
                    message = localize('k_saved_ex'),
                    extra = {
                        func = function()
                card:undefined()
                return true
            end,
                        colour = G.C.RED,
                        extra = {
                            dollars = card.ability.extra.dollars,
                            colour = G.C.MONEY
                        }
                        }
                }
        end
    end
}