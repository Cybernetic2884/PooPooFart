SMODS.Joker{ --Want To Paint????
    key = "wanttopaint",
    config = {
        extra = {
            paint = 0,
            want = 0
        }
    },
    loc_txt = {
        ['name'] = 'Want To Paint????',
        ['text'] = {
            [1] = 'do {C:hearts}NOT{}, under {C:hearts}ANY{} circumstances, stare at panting\'s for too long,',
            [2] = 'if you hear the bells, it\'s already {C:hearts}too late{}'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 1,
        y = 5
    },
    display_size = {
        w = 71 * 1, 
        h = 95 * 1
    },
    cost = 28842884,
    rarity = "poopoofa_demise_of_mankind",
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CustomJokers',

    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play  then
            if context.other_card:is_suit("Hearts") or context.other_card:is_suit("Diamonds") then
                card.ability.extra.paint = (card.ability.extra.paint) + 2884
            end
        end
        if context.discard  then
            if (function()
    local suitFound = false
    for i, c in ipairs(context.full_hand) do
        if c:is_suit("Spades") or c:is_suit("Clubs") then
            suitFound = true
            break
        end
    end
    
    return suitFound
end)() then
                return {
                    func = function()
                    card.ability.extra.want = (card.ability.extra.want) + 28842884
                    return true
                end
                }
            end
        end
        if context.using_consumeable  then
                return {
                    func = function()
                    card.ability.extra.paint = (card.ability.extra.paint) + 2884
                    return true
                end
                }
        end
        if context.starting_shop  then
                return {
                    dollars = card.ability.extra.want
                }
        end
        if context.cardarea == G.jokers and context.joker_main  then
                return {
                    e_mult = card.ability.extra.paint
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