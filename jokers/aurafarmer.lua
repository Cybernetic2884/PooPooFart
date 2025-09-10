SMODS.Joker{ --Aura Farmer
    key = "aurafarmer",
    config = {
        extra = {
            hand_size = 1,
            play_size = 1,
            play_size2 = 1
        }
    },
    loc_txt = {
        ['name'] = 'Aura Farmer',
        ['text'] = {
            [1] = 'I am, {C:dark_edition}YOU{}'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 5,
        y = 0
    },
    display_size = {
        w = 71 * 1, 
        h = 95 * 1
    },
    cost = 10,
    rarity = 4,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CustomJokers',
    in_pool = function(self, args)
          return (
          not args 
          or args.source ~= 'sho' 
          or args.source == 'buf' or args.source == 'jud' or args.source == 'rif' or args.source == 'rta' or args.source == 'sou' or args.source == 'uta' or args.source == 'wra'
          )
          and true
      end,

    calculate = function(self, card, context)
        if context.setting_blind  then
                return {
                    func = function()
                card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = "+"..tostring(card.ability.extra.hand_size).." Hand Size", colour = G.C.BLUE})
                G.hand:change_size(card.ability.extra.hand_size)
                return true
            end,
                    extra = {
                        func = function()
                card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = "+"..tostring(card.ability.extra.play_size).." Play Size", colour = G.C.BLUE})
                SMODS.change_discard_limit(card.ability.extra.play_size)
                return true
            end,
                        colour = G.C.BLUE,
                        extra = {
                            func = function()
                card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = "+"..tostring(card.ability.extra.play_size).." Play Size", colour = G.C.BLUE})
                SMODS.change_play_limit(card.ability.extra.play_size)
                return true
            end,
                            colour = G.C.BLUE
                        }
                        }
                }
        end
        
    if G.GAME.blind and G.GAME.blind.boss and not G.GAME.blind.disabled then
        G.GAME.blind:disable()
        play_sound('timpani')
        SMODS.calculate_effect({ message = localize('ph_boss_disabled') }, card)
    end
    end,

    add_to_deck = function(self, card, from_debuff)
        
  if G.GAME.blind and G.GAME.blind.boss and not G.GAME.blind.disabled then
      G.GAME.blind:disable()
      play_sound('timpani')
      SMODS.calculate_effect({ message = localize('ph_boss_disabled') }, card)
  end
  
    end
}