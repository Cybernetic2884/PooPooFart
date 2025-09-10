SMODS.Booster {
    key = 'jumbo_orphanage_pack',
    loc_txt = {
        name = "Jumbo Orphanage Pack",
        text = {
            "choose 1 of up to 5 Orphan cards"
        },
        group_name = "Jumbo Orphanage Pack"
    },
    config = { extra = 5, choose = 1 },
    cost = 6,
    atlas = "CustomBoosters",
    pos = { x = 0, y = 0 },
    select_card = "consumeables",
    discovered = true,
    loc_vars = function(self, info_queue, card)
        local cfg = (card and card.ability) or self.config
        return {
            vars = { cfg.choose, cfg.extra }
        }
    end,
    create_card = function(self, card, i)
        local weights = {
            0.8,
            0.1
        }
        local total_weight = 0
        for _, weight in ipairs(weights) do
            total_weight = total_weight + weight
        end
        local random_value = pseudorandom('poopoofa_jumbo_orphanage_pack_card') * total_weight
        local cumulative_weight = 0
        local selected_index = 1
        for j, weight in ipairs(weights) do
            cumulative_weight = cumulative_weight + weight
            if random_value <= cumulative_weight then
                selected_index = j
                break
            end
        end
        if selected_index == 1 then
            return {
            set = "orphans",
                area = G.pack_cards,
                skip_materialize = true,
                soulable = true,
                key_append = "poopoofa_jumbo_orphanage_pack"
            }
        elseif selected_index == 2 then
            return {
            set = "junkies",
                area = G.pack_cards,
                skip_materialize = true,
                soulable = true,
                key_append = "poopoofa_jumbo_orphanage_pack"
            }
        end
    end,
    particles = function(self)
        G.booster_pack_sparkles = Particles(1, 1, 0, 0, {
            timer = 0.015,
            scale = 0.2,
            initialize = true,
            lifespan = 1,
            speed = 1.1,
            padding = -1,
            attach = G.ROOM_ATTACH,
            colours = { G.C.WHITE, lighten(G.C.PURPLE, 0.4), lighten(G.C.PURPLE, 0.2), lighten(G.C.GOLD, 0.2) },
            fill = true
        })
        G.booster_pack_sparkles.fade_alpha = 1
        G.booster_pack_sparkles:fade(1, 0)
    end,
}


SMODS.Booster {
    key = 'mega_orphanage_pack',
    loc_txt = {
        name = "Mega Orphanage Pack",
        text = {
            "choose 2 of up to 5 Orphan cards"
        },
        group_name = "Mega Orphanage Pack"
    },
    config = { extra = 5, choose = 2 },
    cost = 8,
    atlas = "CustomBoosters",
    pos = { x = 1, y = 0 },
    select_card = "consumeables",
    discovered = true,
    loc_vars = function(self, info_queue, card)
        local cfg = (card and card.ability) or self.config
        return {
            vars = { cfg.choose, cfg.extra }
        }
    end,
    create_card = function(self, card, i)
        local weights = {
            0.8,
            0.1
        }
        local total_weight = 0
        for _, weight in ipairs(weights) do
            total_weight = total_weight + weight
        end
        local random_value = pseudorandom('poopoofa_mega_orphanage_pack_card') * total_weight
        local cumulative_weight = 0
        local selected_index = 1
        for j, weight in ipairs(weights) do
            cumulative_weight = cumulative_weight + weight
            if random_value <= cumulative_weight then
                selected_index = j
                break
            end
        end
        if selected_index == 1 then
            return {
            set = "orphans",
                area = G.pack_cards,
                skip_materialize = true,
                soulable = true,
                key_append = "poopoofa_mega_orphanage_pack"
            }
        elseif selected_index == 2 then
            return {
            set = "junkies",
                area = G.pack_cards,
                skip_materialize = true,
                soulable = true,
                key_append = "poopoofa_mega_orphanage_pack"
            }
        end
    end,
    particles = function(self)
        G.booster_pack_sparkles = Particles(1, 1, 0, 0, {
            timer = 0.015,
            scale = 0.2,
            initialize = true,
            lifespan = 1,
            speed = 1.1,
            padding = -1,
            attach = G.ROOM_ATTACH,
            colours = { G.C.WHITE, lighten(G.C.PURPLE, 0.4), lighten(G.C.PURPLE, 0.2), lighten(G.C.GOLD, 0.2) },
            fill = true
        })
        G.booster_pack_sparkles.fade_alpha = 1
        G.booster_pack_sparkles:fade(1, 0)
    end,
}


SMODS.Booster {
    key = 'orphanage_pack',
    loc_txt = {
        name = "Orphanage Pack",
        text = {
            "choose 1 of up to 3 Orphan cards"
        },
        group_name = "Orphanage Pack"
    },
    config = { extra = 3, choose = 1 },
    atlas = "CustomBoosters",
    pos = { x = 2, y = 0 },
    select_card = "consumeables",
    discovered = true,
    loc_vars = function(self, info_queue, card)
        local cfg = (card and card.ability) or self.config
        return {
            vars = { cfg.choose, cfg.extra }
        }
    end,
    create_card = function(self, card, i)
        local weights = {
            0.8,
            0.1
        }
        local total_weight = 0
        for _, weight in ipairs(weights) do
            total_weight = total_weight + weight
        end
        local random_value = pseudorandom('poopoofa_orphanage_pack_card') * total_weight
        local cumulative_weight = 0
        local selected_index = 1
        for j, weight in ipairs(weights) do
            cumulative_weight = cumulative_weight + weight
            if random_value <= cumulative_weight then
                selected_index = j
                break
            end
        end
        if selected_index == 1 then
            return {
            set = "orphans",
                area = G.pack_cards,
                skip_materialize = true,
                soulable = true,
                key_append = "poopoofa_orphanage_pack"
            }
        elseif selected_index == 2 then
            return {
            set = "junkies",
                area = G.pack_cards,
                skip_materialize = true,
                soulable = true,
                key_append = "poopoofa_orphanage_pack"
            }
        end
    end,
    particles = function(self)
        G.booster_pack_sparkles = Particles(1, 1, 0, 0, {
            timer = 0.015,
            scale = 0.2,
            initialize = true,
            lifespan = 1,
            speed = 1.1,
            padding = -1,
            attach = G.ROOM_ATTACH,
            colours = { G.C.WHITE, lighten(G.C.PURPLE, 0.4), lighten(G.C.PURPLE, 0.2), lighten(G.C.GOLD, 0.2) },
            fill = true
        })
        G.booster_pack_sparkles.fade_alpha = 1
        G.booster_pack_sparkles:fade(1, 0)
    end,
}


SMODS.Booster {
    key = 'the_boys',
    loc_txt = {
        name = "THE BOYS",
        text = {
            "choose 1 of THE BOYS"
        },
        group_name = "THE BOYS"
    },
    config = { extra = 4, choose = 1 },
    cost = 15,
    weight = 0.4,
    atlas = "CustomBoosters",
    pos = { x = 3, y = 0 },
    discovered = true,
    loc_vars = function(self, info_queue, card)
        local cfg = (card and card.ability) or self.config
        return {
            vars = { cfg.choose, cfg.extra }
        }
    end,
    create_card = function(self, card, i)
        return {
        set = "Joker",
        rarity = "poopoofa_the_boys",
            area = G.pack_cards,
            skip_materialize = true,
            soulable = true,
            key_append = "poopoofa_the_boys"
        }
    end,
    particles = function(self)
        -- No particles for joker packs
    end,
}
