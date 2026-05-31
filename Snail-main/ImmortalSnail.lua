-- Joker
SMODS.Joker {
    key = "joker",
    pos = { x = 0, y = 0 },
    rarity = 1,
    blueprint_compat = true,
    cost = 2,
    discovered = true,
    config = { extra = { mult = 4 }, },
    loc_txt = {
        name = "Immortal Snail Joker",
        text = {
            "+$10 after beating boss blind. This card will self destruct to save your life. But DO NOT SELL it!",
        },
    },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.mult } }
    end,
calculate = function(self, card, context)
    if context.end_of_round and context.game_over and context.main_eval then
        G.E_MANAGER:add_event(Event({
            func = function()
                G.hand_text_area.blind_chips:juice_up()
                G.hand_text_area.game_chips:juice_up()
                play_sound('tarot1')
                SMODS.destroy_cards(card, nil, true)
                return true
            end
        }))
        return {
            message = localize('k_saved_ex'),
            saved = true,
            colour = G.C.RED
        }
    end
    if context.selling_self then
        G.STATE = G.STATES.GAME_OVER
        if not G.GAME.won and not G.GAME.seeded and not G.GAME.challenge then
            G.PROFILES[G.SETTINGS.profile].high_scores.current_streak.amt = 0
        end
        G:save_settings()
        G.FILE_HANDLER.force = true
        G.STATE_COMPLETE = false
    end
end,
calc_dollar_bonus = function(self, card)
    if G.GAME.blind:get_type() == 'Big' then
        return 10
    end
end
}