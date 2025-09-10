SMODS.Joker{ --Double Wide
    key = "doublewide",
    config = {
        extra = {
            coke = 1,
            odds = 2
        }
    },
    loc_txt = {
        ['name'] = 'Double Wide',
        ['text'] = {
            [1] = '1 in 2 chance to create a {C:dark_edition}negative{} Failure when hand is {C:attention}discarded{},',
            [2] = 'gains {X:red,C:white}X4.403{} Mult when {C:attention}aces{} are played {C:inactive}(currently {X:red,C:white}X#1#{} {C:inactive}mult){}'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 5,
        y = 1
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

    loc_vars = function(self, info_queue, card)
        local new_numerator, new_denominator = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, 'j_poopoofa_doublewide') 
        return {vars = {card.ability.extra.coke, new_numerator, new_denominator}}
    end,

    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play  then
            if context.other_card:get_id() == 14 then
                card.ability.extra.coke = (card.ability.extra.coke) + 4.403
            end
        end
        if context.cardarea == G.jokers and context.joker_main  then
                return {
                    Xmult = card.ability.extra.coke
                }
        end
        if context.pre_discard  then
            if true then
                if SMODS.pseudorandom_probability(card, 'group_0_be546516', 1, card.ability.extra.odds, 'j_poopoofa_doublewide', false) then
              SMODS.calculate_effect({func = function()local created_consumable = true
                G.E_MANAGER:add_event(Event({
                    func = function()
                        SMODS.add_card{set = 'orphans', key = 'c_poopoofa_failure', edition = 'e_negative', soulable = undefined, key_append = 'joker_forge_orphans'}
                        return true
                    end
                }))
                    if created_consumable then
                        card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = localize('k_plus_consumable'), colour = G.C.PURPLE})
                    end
                    return true
                end}, card)
          end
            end
        end
    end
}