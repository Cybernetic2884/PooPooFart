SMODS.Joker{ --Certified Racist
    key = "certifiedracist",
    config = {
        extra = {
            black = 1,
            odds = 3,
            Xmult2 = 1.5,
            respect = 0
        }
    },
    loc_txt = {
        ['name'] = 'Certified Racist',
        ['text'] = {
            [1] = '{C:attention}discarded{} hands have a 1 in 3 chance to create The FINE PRINT,',
            [2] = '{C:attention}10\'s{} held in hand give {X:red,C:white}X1.5{} mult',
            [3] = 'gains {X:red,C:white}X2{} Mult when {C:spades}Spades{} or {C:clubs}Clubs{} are scored {C:inactive}(currently {X:red,C:white}X#1#{} {C:inactive}mult){}'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 0,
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
        local new_numerator, new_denominator = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, 'j_poopoofa_certifiedracist') 
        return {vars = {card.ability.extra.black, new_numerator, new_denominator}}
    end,

    calculate = function(self, card, context)
        if context.pre_discard  then
            if true then
                if SMODS.pseudorandom_probability(card, 'group_0_8b90dde9', 1, card.ability.extra.odds, 'j_poopoofa_certifiedracist', false) then
              SMODS.calculate_effect({func = function()
            local created_joker = false
    if #G.jokers.cards + G.GAME.joker_buffer < G.jokers.config.card_limit then
        created_joker = true
        G.GAME.joker_buffer = G.GAME.joker_buffer + 1
            G.E_MANAGER:add_event(Event({
                func = function()
                    local joker_card = SMODS.add_card({ set = 'Joker', key = 'j_poopoofa_thefineprint' })
                    if joker_card then
                        
                        
                    end
                    G.GAME.joker_buffer = 0
                    return true
                end
            }))
            end
            if created_joker then
                card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = localize('k_plus_joker'), colour = G.C.BLUE})
            end
            return true
        end}, card)
          end
            end
        end
        if context.individual and context.cardarea == G.play  then
            if context.other_card:is_suit("Spades") or context.other_card:is_suit("Clubs") then
                card.ability.extra.black = (card.ability.extra.black) + 2
            end
        end
        if context.cardarea == G.jokers and context.joker_main  then
                return {
                    Xmult = card.ability.extra.black
                }
        end
        if context.individual and context.cardarea == G.hand and not context.end_of_round  then
            if context.other_card:get_id() == 10 then
                return {
                    Xmult = card.ability.extra.Xmult2
                }
            end
        end
    end
}