SMODS.Enhancement {
    key = 'cumrock',
    pos = { x = 0, y = 0 },
    config = {
        extra = {
            x_chips = 2
        }
    },
    loc_txt = {
        name = 'cum rock',
        text = {
        [1] = 'gives x2 Chips, no rank or suit'
    }
    },
    atlas = 'CustomEnhancements',
    any_suit = false,
    replace_base_card = true,
    no_rank = true,
    no_suit = true,
    always_scores = false,
    unlocked = true,
    discovered = true,
    no_collection = false,
    weight = 5,
    calculate = function(self, card, context)
        if context.main_scoring and context.cardarea == G.play then
            return { x_chips = card.ability.extra.x_chips }
        end
    end
}