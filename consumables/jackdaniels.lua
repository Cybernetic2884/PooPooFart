SMODS.Consumable {
    key = 'jackdaniels',
    set = 'hammered',
    pos = { x = 9, y = 0 },
    config = { extra = {
        odds = 4
    } },
    loc_txt = {
        name = 'Jack Daniels',
        text = {
        [1] = '1 in 4 chance to create an {C:green}Alcoholic {}'
    }
    },
    cost = 10,
    unlocked = true,
    discovered = true,
    hidden = false,
    can_repeat_soul = false,
    atlas = 'CustomConsumables',
    use = function(self, card, area, copier)
        local used_card = copier or card
            if SMODS.pseudorandom_probability(card, 'group_0_8fe207fb', 1, card.ability.extra.odds, 'c_poopoofa_jackdaniels', false) then
                
                G.E_MANAGER:add_event(Event({
                  trigger = 'after',
                  delay = 0.4,
                  func = function()
                      play_sound('timpani')
                      if #G.jokers.cards + G.GAME.joker_buffer < G.jokers.config.card_limit then
                          G.GAME.joker_buffer = G.GAME.joker_buffer + 1
                      local new_joker = SMODS.add_card({ set = 'Joker', rarity = 'poopoofa_alcoholic' })
                      if new_joker then
                      end
                          G.GAME.joker_buffer = 0
                      end
                      used_card:juice_up(0.3, 0.5)
                      return true
                  end
              }))
              delay(0.6)
            end
    end,
    can_use = function(self, card)
        return true
    end
}