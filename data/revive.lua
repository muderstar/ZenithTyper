---@class Prompt
---@field rank number[]
---@field prompt string
---@field target number
---@field short string
---@field text string
---@field cond? fun():boolean
---@field init? fun(t:Prompt)
---@field _prompt? string for repeating check

local function notRevAS() return GAME.mod.AS < 2 end
local function noGravity() return GAME.mod.GV == 0 end
local function floor4Plus() return math.max(GAME.floor, GAME.negFloor) >= 4 end

---@type Prompt[]
local d = {
    -- Always-eligible fallbacks across all ranks 1..6
    { rank = { 1, 3 }, prompt = 'pass',             target = 5,  short = "Pass 5",          text = "Pass 5 words" },
    { rank = { 3, 5 }, prompt = 'pass',             target = 10, short = "Pass 10",         text = "Pass 10 words" },
    { rank = { 5, 6 }, prompt = 'pass',             target = 16, short = "Pass 16",         text = "Pass 16 words" },

    { rank = { 1, 2 }, prompt = 'type_keys',        target = 24, short = "Type 24 keys",    text = "Type 24 keystrokes" },
    { rank = { 3, 4 }, prompt = 'type_keys',        target = 55, short = "Type 55 keys",    text = "Type 55 keystrokes" },
    { rank = { 5, 6 }, prompt = 'type_keys',        target = 95, short = "Type 95 keys",    text = "Type 95 keystrokes" },

    { rank = { 1, 3 }, prompt = 'pass_perfect',     target = 4,  short = "4x perf",         text = "Get 4 perfect passes" },
    { rank = { 4, 6 }, prompt = 'pass_perfect',     target = 9,  short = "9x perf",         text = "Get 9 perfect passes" },

    { rank = { 2, 4 }, prompt = 'pass_perfect_row', target = 3,  short = "3x chain perf",   text = "Get 3 perfect\npasses in a row" },
    { rank = { 4, 6 }, prompt = 'pass_perfect_row', target = 6,  short = "6x chain perf",   text = "Get 6 perfect\npasses in a row" },

    { rank = { 1, 3 }, prompt = 'pass_second',      target = 3,  short = "2nd word 3x",     text = "Pass the second\nword 3 times" },
    { rank = { 3, 5 }, prompt = 'pass_second',      target = 6,  short = "2nd word 6x",     text = "Pass the second\nword 6 times" },
    { rank = { 5, 6 }, prompt = 'pass_second',      target = 10, short = "2nd word 10x",    text = "Pass the second\nword 10 times" },

    { rank = { 1, 2 }, prompt = 'send',             target = 8,  short = "Send 8",          text = "Send 8 Attack" },
    { rank = { 3, 4 }, prompt = 'send',             target = 22, short = "Send 22",         text = "Send 22 Attack" },
    { rank = { 5, 6 }, prompt = 'send',             target = 40, short = "Send 40",         text = "Send 40 Attack" },

    { rank = { 1, 3 }, prompt = 'heal',             target = 6,  short = "Heal 6 HP",       text = "Heal 6 HP" },
    { rank = { 3, 5 }, prompt = 'heal',             target = 14, short = "Heal 14 HP",      text = "Heal 14 HP" },

    -- Mod-guarded prompts (never impossible under rAS, GV, etc.)
    { rank = { 2, 4 }, prompt = 'pass_imperfect',   target = 4,  short = "4x im-perf",      text = "Get 4 imperfect passes",   cond = notRevAS },
    { rank = { 5, 6 }, prompt = 'pass_imperfect',   target = 8,  short = "8x im-perf",      text = "Get 8 imperfect passes",   cond = notRevAS },
    { rank = { 2, 5 }, prompt = 'b2b_break_4',      target = 1,  short = "Break B2B 4x",    text = "Break B2B chain\nat B2B x4", cond = notRevAS },
    { rank = { 3, 6 }, prompt = 'keep_health_safe', target = 6,  short = "Safe HP 6s",      text = "Keep HP safe\nfor 6 seconds", cond = floor4Plus },
    { rank = { 2, 4 }, prompt = 'keep_no_commit',   target = 5,  short = "No commit 5s",    text = "Don't commit\nfor 5 seconds", cond = noGravity },
}
for i = 1, #d do d[i]._prompt = d[i].prompt end

return d
