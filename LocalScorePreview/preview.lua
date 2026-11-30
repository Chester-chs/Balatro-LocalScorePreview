-- Local Score Preview, GPL-3.0. See LICENSE and THIRD_PARTY_NOTICES.md.

if VERSION == '1.0.1o-FULL' then
    local values = {hand = '-', total = '-'}
    local elapsed, last_selection = 0, nil
    local original_hud = create_UIBox_HUD
    local original_update = Game.update

    local function find_node(node, id)
        if node.config and node.config.id == id then return node end
        for _, child in ipairs(node.nodes or {}) do
            local found = find_node(child, id)
            if found then return found end
        end
    end

    local function labels()
        if G.SETTINGS.language == 'zh_CN' then return '本次出牌得分', '出牌后总分' end
        if G.SETTINGS.language == 'zh_TW' then return '本次出牌得分', '出牌後總分' end
        return 'Hand score', 'Total after play'
    end

    local function clear_preview()
        values.hand, values.total = '-', '-'
        last_selection = nil
    end

    local function score_line(key, title)
        return {
            n = G.UIT.R,
            config = {align = 'cm', minh = 0.39, padding = 0.02},
            nodes = {
                {
                    n = G.UIT.C,
                    config = {align = 'cl', minw = 2.15},
                    nodes = {{
                        n = G.UIT.T,
                        config = {
                            id = 'local_score_preview_' .. key .. '_label',
                            text = title, scale = 0.32, maxw = 2.15,
                            colour = G.C.UI.TEXT_LIGHT, shadow = true,
                        },
                    }},
                },
                {
                    n = G.UIT.C,
                    config = {align = 'cr', minw = 2.08},
                    nodes = {{
                        n = G.UIT.O,
                        config = {
                            id = 'local_score_preview_' .. key .. '_value',
                            object = DynaText({
                                string = {{ref_table = values, ref_value = key}},
                                colours = {G.C.UI.TEXT_LIGHT},
                                font = G.LANGUAGES['en-us'].font,
                                scale = 0.42, shadow = true, silent = true,
                            }),
                        },
                    }},
                },
            },
        }
    end

    function create_UIBox_HUD()
        local hud = original_hud()
        local hand_area = find_node(hud, 'hand_text_area')
        if not hand_area then return hud end
        clear_preview()

        local rows = hand_area.nodes[1].nodes
        local hand_label, total_label = labels()
        rows[#rows + 1] = {
            n = G.UIT.R,
            config = {align = 'cm', padding = 0.035},
            nodes = {{
                n = G.UIT.C,
                config = {
                    id = 'local_score_preview', align = 'cm', minw = 4.6,
                    r = 0.1, colour = G.C.DYN_UI.BOSS_DARK, padding = 0.025,
                },
                nodes = {
                    score_line('hand', hand_label),
                    score_line('total', total_label),
                },
            }},
        }
        return hud
    end

    local function selection_key()
        local key = {tostring(G.GAME.chips)}
        for _, area in ipairs({G.hand, G.jokers, G.consumeables}) do
            key[#key + 1] = '|'
            for _, card in ipairs(area.cards) do
                if card.facing == 'back' then return nil end
                key[#key + 1] = tostring(card.sort_id)
                key[#key + 1] = card.highlighted and 'h' or '-'
                key[#key + 1] = card.debuff and 'd' or '-'
            end
        end
        return table.concat(key, ':')
    end

    local function refresh()
        if G.STAGE ~= G.STAGES.RUN or G.STATE ~= G.STATES.SELECTING_HAND
            or G.OVERLAY_MENU or not G.hand or #G.hand.highlighted == 0
            or not G.jokers or not G.consumeables then
            clear_preview()
            return
        end

        local key = selection_key()
        if not key then
            clear_preview()
            return
        end
        if key == last_selection then return end
        last_selection = key

        local ok, result = pcall(DV.SIM.run)
        if not ok then
            values.hand, values.total = '-', '-'
            print('[Local Score Preview] ' .. tostring(result))
            return
        end
        local score = DV.SIM.to_number(result.score.exact)
        values.hand = tostring(number_format(score))
        values.total = tostring(number_format(G.GAME.chips + score))
    end

    function Game:update(dt)
        local result = original_update(self, dt)
        elapsed = elapsed + dt
        if elapsed >= 0.08 then
            elapsed = 0
            refresh()
        end
        return result
    end
end
