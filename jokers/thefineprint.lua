SMODS.Joker{ --The FINE PRINT
    key = "thefineprint",
    config = {
        extra = {
            odds = 5,
            emult = 10,
            emult2 = -10,
            odds2 = 5,
            odds3 = 5,
            dollars = 200,
            dollars2 = 200,
            odds4 = 5,
            levels = 20,
            levels2 = -20,
            odds5 = 5,
            joker_slots = 10,
            joker_slots2 = 10,
            respect = 0,
            no = 0,
            var1 = 0,
            most = 0
        }
    },
    loc_txt = {
        ['name'] = 'The FINE PRINT',
        ['text'] = {
            [1] = 'I can do that because the {C:hearts}FINE PRINT SAYS SO{}'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 5,
        y = 4
    },
    display_size = {
        w = 71 * 1, 
        h = 95 * 1
    },
    cost = 10,
    rarity = "poopoofa_inside_joker",
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CustomJokers',

    calculate = function(self, card, context)
        if context.cardarea == G.jokers and context.joker_main  then
            if true then
                if SMODS.pseudorandom_probability(card, 'group_0_24fb1577', 1, card.ability.extra.odds, 'j_poopoofa_thefineprint', false) then
              SMODS.calculate_effect({e_mult = card.ability.extra.emult}, card)
          end
                if SMODS.pseudorandom_probability(card, 'group_1_546b3bcc', 1, card.ability.extra.odds, 'j_poopoofa_thefineprint', false) then
              SMODS.calculate_effect({e_mult = card.ability.extra.emult2}, card)
          end
            end
        end
        if context.pre_discard  then
            if true then
                if SMODS.pseudorandom_probability(card, 'group_0_d989fd9f', 1, card.ability.extra.odds, 'j_poopoofa_thefineprint', false) then
              SMODS.calculate_effect({func = function()
            local created_joker = true
            G.E_MANAGER:add_event(Event({
                func = function()
                    local joker_card = SMODS.add_card({ set = 'Joker', rarity = 'Legendary' })
                    if joker_card then
                        joker_card:set_edition("e_negative", true)
                        
                    end
                    
                    return true
                end
            }))
            
            if created_joker then
                card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = localize('k_plus_joker'), colour = G.C.BLUE})
            end
            return true
        end}, card)
          end
                if SMODS.pseudorandom_probability(card, 'group_1_1f526c12', 1, card.ability.extra.odds, 'j_poopoofa_thefineprint', false) then
              SMODS.calculate_effect({func = function()
                local destructable_jokers = {}
                for i, joker in ipairs(G.jokers.cards) do
                    if joker ~= card and not joker.ability.eternal and not joker.getting_sliced then
                        table.insert(destructable_jokers, joker)
                    end
                end
                local target_joker = #destructable_jokers > 0 and pseudorandom_element(destructable_jokers, pseudoseed('destroy_joker')) or nil
                
                if target_joker then
                    target_joker.getting_sliced = true
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            target_joker:start_dissolve({G.C.RED}, nil, 1.6)
                            return true
                        end
                    }))
                    card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = "Destroyed!", colour = G.C.RED})
                end
                    return true
                end}, card)
          end
            end
        end
        if context.using_consumeable  then
            if true then
                if SMODS.pseudorandom_probability(card, 'group_0_fc54c2e8', 1, card.ability.extra.odds, 'j_poopoofa_thefineprint', false) then
              SMODS.calculate_effect({dollars = card.ability.extra.dollars}, card)
          end
                if SMODS.pseudorandom_probability(card, 'group_1_4847e847', 1, card.ability.extra.odds, 'j_poopoofa_thefineprint', false) then
              SMODS.calculate_effect({dollars = -card.ability.extra.dollars2}, card)
          end
            end
        end
        if context.end_of_round and context.game_over == false and context.main_eval  then
            if true then
                if SMODS.pseudorandom_probability(card, 'group_0_ce4a8a6d', 1, card.ability.extra.odds, 'j_poopoofa_thefineprint', false) then
              temp_played = 0
        temp_order = math.huge
        for hand, value in pairs(G.GAME.hands) do 
          if value.played > temp_played and value.visible then
            temp_played = value.played
            temp_order = value.order
            target_hand = hand
          else if value.played == temp_played and value.visible then
            if value.order < temp_order then
              temp_order = value.order
              target_hand = hand
            end
          end
          end
        end
                        SMODS.calculate_effect({level_up = card.ability.extra.levels,
      level_up_hand = target_hand}, card)
                        card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = localize('k_level_up_ex'), colour = G.C.RED})
          end
                if SMODS.pseudorandom_probability(card, 'group_1_95f3ebf8', 1, card.ability.extra.odds, 'j_poopoofa_thefineprint', false) then
              temp_played = 0
        temp_order = math.huge
        for hand, value in pairs(G.GAME.hands) do 
          if value.played > temp_played and value.visible then
            temp_played = value.played
            temp_order = value.order
            target_hand2 = hand
          else if value.played == temp_played and value.visible then
            if value.order < temp_order then
              temp_order = value.order
              target_hand2 = hand
            end
          end
          end
        end
                        SMODS.calculate_effect({level_up = card.ability.extra.levels2,
      level_up_hand = target_hand2}, card)
                        card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = localize('k_level_up_ex'), colour = G.C.RED})
          end
            end
        end
        if context.starting_shop  then
            if true then
                if SMODS.pseudorandom_probability(card, 'group_0_0f69be02', 1, card.ability.extra.odds, 'j_poopoofa_thefineprint', false) then
              SMODS.calculate_effect({func = function()
                card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = "+"..tostring(card.ability.extra.joker_slots).." Joker Slot", colour = G.C.DARK_EDITION})
                G.jokers.config.card_limit = G.jokers.config.card_limit + card.ability.extra.joker_slots
                return true
            end}, card)
          end
                if SMODS.pseudorandom_probability(card, 'group_1_245419bd', 1, card.ability.extra.odds, 'j_poopoofa_thefineprint', false) then
              SMODS.calculate_effect({func = function()
                card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = "-"..tostring(card.ability.extra.joker_slots2).." Joker Slot", colour = G.C.RED})
                G.jokers.config.card_limit = math.max(1, G.jokers.config.card_limit - card.ability.extra.joker_slots2)
                return true
            end}, card)
          end
            end
        end
    end
}