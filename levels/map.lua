local M = {}

local map = {
    tutorialA = {
        --[1] = "tutorialB",
        [1] = "ending",
        [2] = "tutorialA",
    },
    tutorialB = {
        [1] = "tutorialA",
        [2] = "tutorialC",
    },
    tutorialC = {
        [1] = "tutorialB",
        [2] = "tutorialD",
    },
    tutorialD = {
        [1] = "tutorialC",
        [2] = "title",
    },
    title = {
        [1] = "tutorialD",
        [2] = "graveyardA",
    },
    graveyardA = {
        [1] = "title",
        [2] = "graveyardB",
    },
    graveyardB = {
        [1] = "graveyardA",
        [2] = "guitar",
    },
    guitar = {
        [1] = "graveyardB",
        [2] = "mine",
    },
    mine = {
        [1] = "guitar",
        [2] = "oasis"
    },
    oasis = {
        [1] = "mine",
        [2] = "townA",
    },
    townA = {
        [1] = "oasis",
        [2] = "townB",
    },
    townB = {
        [1] = "townA",
        [2] = "pots",
    },
    pots = {
        [1] = "townB",
        [2] = "townC",
    },
    townC = {
        [1] = "pots",
        [2] = "ending",
    },
    ending = {
        --[1] = "townC",
        [1] = "tutorialA",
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
