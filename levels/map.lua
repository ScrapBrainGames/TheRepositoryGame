local M = {}

local map = {
    tutorialA = {
        [1] = "tutorialB",
        [2] = "tutorialA",
    },
    tutorialB = {
        [1] = "tutorialA",
        [2] = "title",
    },
    title = {
        [1] = "tutorialB",
        [2] = "graveyardA",
    },
    graveyardA = {
        [1] = "title",
        [2] = "graveyardB",
    },
    graveyardB = {
        [1] = "graveyardA",
        [2] = "pots",
    },
    pots = {
        [1] = "graveyardB",
        [2] = "mine",
    },
    mine = {
        [1] = "pots",
        [2] = "oasis"
    },
    town = {
        [1] = "pots",
        [2] = "barrels",
        [3] = "graveyard",
    },
    barrels = {
        [1] = "town",
    },
    graveyard = {
        [1] = "town",
        [2] = "tomb",
    },
    tomb = {
        [1] = "graveyard",
        [2] = "mine",
    },

}

-- Convert the map to hashes
local hashed = {}
for key, value in pairs(map) do
    local h = {}
    for index, value in ipairs(value) do
        h[index] = hash(value)
    end
    hashed[hash(key)] = h
end
map = hashed

function M.get(current, index)
    return map[current][index]
end

return M
