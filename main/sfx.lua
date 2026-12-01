local state = require "main.state"
local random = require "utilities.random"

local M = {}

local url = {}

local sounds = {}

sounds.explosion = {
    "explosion1",
    "explosion2",
    "explosion3",
    "explosion4",
}

sounds.gunshot = {
    "meatyrifle1",
    "meatyrifle2",
    "meatyrifle3",
}

sounds.cycle = {
    "pistol_cock1",
    "pistol_cock2",
    "pistol_cock3",
}

sounds.empty = {
    "pistol_nobullets"
}

sounds.step = {
    "step1",
    "step2",
    "step3",
    "step4",
    "step5",
    "step6",
    "step7",
    "step8",
    "step9",
    "step10",
    "step11",
    "step12",
    "step13",
    "step14",
    "step15",
    "step16",
    "step17",
    "step18",
}

sounds.hit_person = {
    "bodyhit1",
    "bodyhit2",
    "bodyhit3",
    "bodyhit4",
}

sounds.hit_wall = {
    "wallhit1",
    "wallhit2",
    "wallhit3",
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
    local pan = v.x / (math.abs(v.x) + math.abs(v.y) + 100)
    sound.play(url, { gain = gain, pan = pan, speed = random.range(0.95, 1.05) })
end

return M
