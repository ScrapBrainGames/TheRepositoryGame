local state = require "main.state"

local M = {}

local url = {}

local sounds = {}

sounds.explosion = {
    "explosion1",
    "explosion2",
    "explosion3",
    "explosion4",
}

function M.register(id)
    local base = msg.url(".")
    for name, ids in pairs(sounds) do
        url[name] = {}
        for i, id in ipairs(ids) do
            url[name][i] = msg.url(base.socket, base.path, id)
        end
    end
end

function M.play(name, position)
    local list = url[name]
    local url = list[math.random(#list)]
    local v = (position - state.player.position)
    local d = vmath.length_sqr(v)
    local gain = 100000 / (d + 100000)
    local pan = v.x / (math.abs(v.x) + math.abs(v.y) + 1)
    sound.play(url, { gain = gain, pan = pan })
end

return M
