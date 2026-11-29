-- Corne: workspaces on the QWERTY row (Q = 1 ... P = 10)
local mainMod = "SUPER"
local row = { "Q", "W", "E", "R", "T", "Y", "U", "I", "O", "P" }

for i, k in ipairs(row) do
    hl.bind(mainMod .. " + " .. k,           hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. k,   hl.dsp.window.move({ workspace = i }))
end
