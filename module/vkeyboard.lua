local gc = love.graphics
local max, min, sin = math.max, math.min, math.sin

local VKB = {
    cx = 800,
    cy = 710,
    panelW = 814,
    panelH = 274,
    expertMode = false,
    hoverKey = nil,
    lastAlpha = 0,
    softShift = false,
    keys = {},
    map = {},
}

local keyW, gap = 60, 7

local function addKey(id, label, x, y, w, h)
    local k = {
        id = id,
        label = label,
        x = x,
        y = y,
        w = w,
        h = h,
        held = false,
        press = 0,
        flash = 0,
        flashMode = nil,
    }
    VKB.keys[#VKB.keys + 1] = k
    VKB.map[id] = k
end

function VKB.setExpertLayout(enabled)
    enabled = not not enabled
    VKB.expertMode = enabled
    VKB.hoverKey = nil
    VKB.softShift = false
    VKB.keys = {}
    VKB.map = {}

    if enabled then
        VKB.cx = 800
        VKB.cy = 705
        VKB.panelW = 814
        VKB.panelH = 316

        -- Row 0: 1..9, 0 (centered within 766px)
        local row0 = { '1', '2', '3', '4', '5', '6', '7', '8', '9', '0' }
        local row0W = #row0 * keyW + (#row0 - 1) * gap
        local x0 = -row0W / 2
        for i = 1, #row0 do
            local d = row0[i]
            addKey(d, d, x0 + keyW / 2, -114, keyW, 38)
            x0 = x0 + keyW + gap
        end

        -- Row 1: Q..P + BKSP
        local row1 = { 'q', 'w', 'e', 'r', 't', 'y', 'u', 'i', 'o', 'p' }
        local x1 = -766 / 2
        for i = 1, #row1 do
            local ch = row1[i]
            addKey(ch, ch:upper(), x1 + keyW / 2, -62, keyW, 48)
            x1 = x1 + keyW + gap
        end
        addKey('backspace', 'BKSP', x1 + 96 / 2, -62, 96, 48)

        -- Row 2: A..L + ENTER (shifted +14px right)
        local row2 = { 'a', 's', 'd', 'f', 'g', 'h', 'j', 'k', 'l' }
        local x2 = -766 / 2 + 14
        for i = 1, #row2 do
            local ch = row2[i]
            addKey(ch, ch:upper(), x2 + keyW / 2, -7, keyW, 48)
            x2 = x2 + keyW + gap
        end
        addKey('return', 'ENTER', x2 + 108 / 2, -7, 108, 48)

        -- Row 3: SHIFT + Z..M
        local x3 = -766 / 2
        addKey('shift', 'SHIFT', x3 + 96 / 2, 48, 96, 48)
        x3 = x3 + 96 + gap
        local row3 = { 'z', 'x', 'c', 'v', 'b', 'n', 'm' }
        for i = 1, #row3 do
            local ch = row3[i]
            addKey(ch, ch:upper(), x3 + keyW / 2, 48, keyW, 48)
            x3 = x3 + keyW + gap
        end

        -- Row 4: SPACE (centered)
        addKey('space', 'SPACE - COMMIT', 0, 103, 340, 44)
    else
        VKB.cx = 800
        VKB.cy = 710
        VKB.panelW = 814
        VKB.panelH = 274

        local keyH = 52
        -- Row 1: Q..P + BKSP (total width = 10*60 + 9*7 + 7 + 96 = 766)
        local row1 = { 'q', 'w', 'e', 'r', 't', 'y', 'u', 'i', 'o', 'p' }
        local x = -766 / 2
        for i = 1, #row1 do
            local ch = row1[i]
            addKey(ch, ch:upper(), x + keyW / 2, -87, keyW, keyH)
            x = x + keyW + gap
        end
        addKey('backspace', 'BKSP', x + 96 / 2, -87, 96, keyH)

        -- Row 2: A..L + ENTER (shifted +14px right)
        local row2 = { 'a', 's', 'd', 'f', 'g', 'h', 'j', 'k', 'l' }
        x = -766 / 2 + 14
        for i = 1, #row2 do
            local ch = row2[i]
            addKey(ch, ch:upper(), x + keyW / 2, -28, keyW, keyH)
            x = x + keyW + gap
        end
        addKey('return', 'ENTER', x + 108 / 2, -28, 108, keyH)

        -- Row 3: Z..M (shifted +42px right)
        local row3 = { 'z', 'x', 'c', 'v', 'b', 'n', 'm' }
        x = -766 / 2 + 42
        for i = 1, #row3 do
            local ch = row3[i]
            addKey(ch, ch:upper(), x + keyW / 2, 31, keyW, keyH)
            x = x + keyW + gap
        end

        -- Row 4: SPACE (centered)
        addKey('space', 'SPACE - COMMIT', 0, 90, 340, 46)
    end
end

-- Build default standard layout
VKB.setExpertLayout(false)

local function normId(keyId)
    if keyId == 'kpenter' then return 'return' end
    if keyId == 'lshift' or keyId == 'rshift' then return 'shift' end
    if keyId == 'delete' then return 'backspace' end
    if type(keyId) == 'string' and #keyId == 3 and keyId:sub(1, 2) == 'kp' then
        local d = keyId:sub(3, 3)
        if d:match('^[0-9]$') then return d end
    end
    return keyId
end

function VKB.press(keyId, mode)
    if type(keyId) == 'string' and #keyId == 1 and keyId:match('^[A-Z]$') then
        local sk = VKB.map.shift
        if sk then
            sk.flash = max(sk.flash, 0.85)
            sk.flashMode = mode or 'ok'
        end
        keyId = keyId:lower()
    end
    local k = VKB.map[normId(keyId)]
    if not k then return end
    k.held = true
    k.press = 1
    k.flash = 1
    k.flashMode = mode or 'ok'
end

function VKB.release(keyId)
    if type(keyId) == 'string' and #keyId == 1 and keyId:match('^[A-Z]$') then
        keyId = keyId:lower()
    end
    local k = VKB.map[normId(keyId)]
    if not k then return end
    k.held = false
end

function VKB.reset()
    VKB.hoverKey = nil
    VKB.softShift = false
    for i = 1, #VKB.keys do
        local k = VKB.keys[i]
        k.held = false
        k.press = 0
        k.flash = 0
        k.flashMode = nil
    end
end

function VKB.update(dt)
    for i = 1, #VKB.keys do
        local k = VKB.keys[i]
        if k.held then
            k.press = max(k.press - dt * 3, 0.7)
        elseif k.press > 0 then
            k.press = max(k.press - dt * 8, 0)
        end
        if k.flash > 0 then
            k.flash = max(k.flash - dt * 4.5, 0)
            if k.flash == 0 then k.flashMode = nil end
        end
    end
end

local function currentOffsetY(alpha)
    local a = alpha or VKB.lastAlpha
    local deckPress = GAME and GAME.deckPress or 0
    return (1 - a) * 42 + deckPress
end

function VKB.hitTest(x, y, alpha)
    local a = alpha or VKB.lastAlpha
    if a <= 0.15 then return nil end
    local lx = x - VKB.cx
    local ly = y - (VKB.cy + currentOffsetY(a))
    for i = 1, #VKB.keys do
        local k = VKB.keys[i]
        if lx >= k.x - k.w / 2 and lx <= k.x + k.w / 2 and
            ly >= k.y - k.h / 2 and ly <= k.y + k.h / 2 then
            return k.id
        end
    end
    return nil
end

local flashColors = {
    ok = { 0.42, 1.0, 0.58 },
    err = { 1.0, 0.25, 0.25 },
    commit = { 1.0, 0.92, 0.52 },
    del = { 1.0, 0.62, 0.28 },
}

function VKB.draw(alpha, nextKey, readyToCommit, hasTypo, opts)
    VKB.lastAlpha = alpha
    if alpha <= 0.01 then return end

    local autoCommit = opts and opts.autoCommit or false
    local asDelNeed = opts and opts.asDelNeed or 0
    local invisible = opts and opts.invisible or false
    local noHold = opts and opts.noHold or false
    local nextKey2 = opts and opts.nextKey2 or nil
    local lockDel = asDelNeed > 0
    if invisible then
        nextKey = nil
        nextKey2 = nil
        readyToCommit = false
    end
    local needShift = (not lockDel and not hasTypo and not readyToCommit and nextKey and #nextKey == 1 and nextKey:match('^[A-Z]$') ~= nil) or false
    local targetLower = needShift and nextKey:lower() or nextKey
    local needShift2 = (not lockDel and not hasTypo and not readyToCommit and nextKey2 and #nextKey2 == 1 and nextKey2:match('^[A-Z]$') ~= nil) or false
    local targetLower2 = needShift2 and nextKey2:lower() or nextKey2

    local shadeC = GAME and GAME.clr_shade or { 0.3, 0.15, 0 }
    local textC = GAME and GAME.clr_text or { 0.7, 0.5, 0.3 }
    local boardC = GAME and GAME.clr_board or { 1, 1, 1 }
    local t = love.timer and love.timer.getTime and love.timer.getTime() or 0
    local pulse = 0.5 + 0.5 * sin(t * 9)

    gc.push()
    gc.translate(VKB.cx, VKB.cy + currentOffsetY(alpha))

    -- Deck Panel
    local pw, ph = VKB.panelW, VKB.panelH
    gc.setColor(shadeC[1] * 0.45, shadeC[2] * 0.45, shadeC[3] * 0.45, 0.78 * alpha)
    GC.mRect('fill', 0, 0, pw, ph, 10)

    -- Deck Bevel
    gc.setLineWidth(3)
    gc.setColor(textC[1] * 0.42, textC[2] * 0.42, textC[3] * 0.42, 0.72 * alpha)
    gc.line(-pw / 2, ph / 2, pw / 2, ph / 2, pw / 2, -ph / 2 - 1.5)
    gc.setColor(min(textC[1] * 0.9 + 0.15, 1), min(textC[2] * 0.9 + 0.15, 1), min(textC[3] * 0.9 + 0.15, 1), 0.72 * alpha)
    gc.line(-pw / 2, ph / 2 + 1.5, -pw / 2, -ph / 2, pw / 2 - 1.5, -ph / 2)

    -- Subtle inner line accent
    gc.setLineWidth(1)
    gc.setColor(boardC[1], boardC[2], boardC[3], 0.22 * alpha)
    GC.mRect('line', 0, 0, pw - 10, ph - 10, 7)

    FONT.set(30)
    local font = gc.getFont()
    local fh = font and font:getHeight() or 30

    for i = 1, #VKB.keys do
        local k = VKB.keys[i]
        local isNext = (not lockDel and not hasTypo and not readyToCommit and (targetLower == k.id or (needShift and k.id == 'shift')))
        local isNext2 = (not isNext and not lockDel and not hasTypo and not readyToCommit and nextKey2 and (targetLower2 == k.id or (needShift2 and k.id == 'shift')))
        local isLockedBksp = (noHold and not lockDel and k.id == 'backspace')
        local isCommitHint = (not lockDel and not autoCommit and not hasTypo and readyToCommit and k.id == 'space')
        local isTypoHint = ((hasTypo or lockDel) and k.id == 'backspace' and (lockDel or not noHold))
        local isSoftShift = (k.id == 'shift' and VKB.softShift)
        local isHover = (VKB.hoverKey == k.id)
        local keyAlpha = isLockedBksp and (alpha * 0.35) or ((autoCommit and k.id == 'space') and (alpha * 0.5) or alpha)

        local fillR, fillG, fillB = shadeC[1] * 0.65 + 0.06, shadeC[2] * 0.65 + 0.06, shadeC[3] * 0.65 + 0.06
        local frameR, frameG, frameB = textC[1], textC[2], textC[3]
        local labelR, labelG, labelB = textC[1] * 0.85 + 0.15, textC[2] * 0.85 + 0.15, textC[3] * 0.85 + 0.15

        if isTypoHint then
            local p = lockDel and (0.28 * pulse) or (0.18 * pulse)
            fillR, fillG, fillB = (lockDel and 0.52 or 0.42) + p, 0.10, 0.08
            frameR, frameG, frameB = 1.0, lockDel and (0.28 + 0.30 * pulse) or (0.48 + 0.2 * pulse), lockDel and 0.14 or 0.26
            labelR, labelG, labelB = 1.0, 0.90, 0.80
        elseif isCommitHint then
            fillR, fillG, fillB = 0.14, 0.36 + 0.12 * pulse, 0.20
            frameR, frameG, frameB = 0.42, 1.0, 0.58
            labelR, labelG, labelB = 0.86, 1.0, 0.88
        elseif isNext or isSoftShift then
            fillR = fillR * 0.55 + boardC[1] * 0.22 + 0.12
            fillG = fillG * 0.55 + boardC[2] * 0.22 + 0.10
            fillB = fillB * 0.55 + boardC[3] * 0.22 + 0.05
            frameR = min(textC[1] * 0.5 + boardC[1] * 0.5 + 0.22, 1)
            frameG = min(textC[2] * 0.5 + boardC[2] * 0.5 + 0.22, 1)
            frameB = min(textC[3] * 0.5 + boardC[3] * 0.5 + 0.22, 1)
            labelR, labelG, labelB = 1, 1, 1
        elseif isNext2 then
            fillR = fillR * 0.60 + 0.22
            fillG = fillG * 0.60 + 0.08
            fillB = fillB * 0.60 + 0.14
            frameR, frameG, frameB = 1.0, 0.55, 0.72
            labelR, labelG, labelB = 1.0, 0.90, 0.94
        end

        local shakeX = 0
        if k.flashMode == 'err' and k.flash > 0 then
            shakeX = sin(k.flash * 48) * 3.5 * k.flash
        end

        gc.push()
        gc.translate(k.x + shakeX, k.y)
        if k.press > 0 then
            local s = 1 - k.press * 0.07
            gc.scale(s)
        end

        local w, h = k.w, k.h
        -- Fill
        gc.setColor(fillR, fillG, fillB, 0.90 * keyAlpha)
        GC.mRect('fill', 0, 0, w, h, 4)

        -- Zenith-style 3D bevel frame
        gc.setLineWidth((isNext or isNext2 or isCommitHint or isTypoHint or isSoftShift) and 2.5 or 2)
        gc.setColor(frameR * 0.42, frameG * 0.42, frameB * 0.42, keyAlpha)
        gc.line(-w / 2, h / 2, w / 2, h / 2, w / 2, -h / 2 - 1)
        gc.setColor(min(0.2 + frameR * 0.8, 1), min(0.2 + frameG * 0.8, 1), min(0.2 + frameB * 0.8, 1), keyAlpha)
        gc.line(-w / 2, h / 2 + 1, -w / 2, -h / 2, w / 2 - 1, -h / 2)

        -- Hover highlight
        if isHover then
            gc.setColor(1, 1, 1, 0.10 * keyAlpha)
            GC.mRect('fill', 0, 0, w - 3, h - 3, 3)
        end

        -- Keystroke additive flash
        if k.flash > 0 and k.flashMode then
            local fc = flashColors[k.flashMode] or flashColors.ok
            GC.setBlendMode('add', 'alphamultiply')
            gc.setColor(fc[1], fc[2], fc[3], k.flash * 0.55 * keyAlpha)
            GC.mRect('fill', 0, 0, w - 2, h - 2, 3)
            GC.setBlendMode('alpha')
        end

        -- Label (pure ASCII)
        local label = k.label
        if k.id == 'backspace' and lockDel then
            label = 'DEL ' .. asDelNeed
        elseif k.id == 'backspace' and isLockedBksp then
            label = 'LOCKED'
        elseif k.id == 'space' then
            if autoCommit then
                label = 'AUTO COMMIT'
            elseif readyToCommit and not hasTypo then
                label = 'COMMIT'
            end
        end
        local isSpecial = (k.id == 'backspace' or k.id == 'return' or k.id == 'space' or k.id == 'shift')
        local scale = isSpecial and (VKB.expertMode and 0.62 or 0.68) or (VKB.expertMode and 0.78 or 0.82)
        gc.setColor(labelR, labelG, labelB, keyAlpha)
        gc.printf(label, -w / 2 / scale, 0, w / scale, 'center', 0, scale, scale, 0, fh / 2)

        gc.pop()
    end

    gc.pop()
end

return VKB
