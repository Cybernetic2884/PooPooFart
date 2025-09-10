SMODS.Joker{ --Monke
    key = "monke",
    config = {
        extra = {
            emult = 5,
            respect = 0
        }
    },
    loc_txt = {
        ['name'] = 'Monke',
        ['text'] = {
            [1] = 'every scored card creates a {C:dark_edition}negative{}{C:gold} Cavendish{},',
            [2] = '{C:gold}Cavendish\'s{} also give {X:red,C:white}^5{} Mult'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 4,
        y = 3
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
                local created_joker = true
                  G.E_MANAGER:add_event(Event({
                      func = function()
                          local joker_card = SMODS.add_card({ set = 'Joker', key = 'j_cavendish' })
                          if joker_card then
                              joker_card:set_edition("e_negative", true)
                              
                          end
                          
                          return true
                      end
                  }))
                return {
                    message = created_joker and localize('k_plus_joker') or nil
                }
        end
        if context.other_joker  then
            if (function()
        return context.other_joker.config.center.key == "j_cavendish"
    end)() then
                return {
                    e_mult = card.ability.extra.emult
                }
            end
        end
    end
}