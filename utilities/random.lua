local M = {}

-- Spin the randomizer
math.randomseed(os.time())

M.choose = function(...)
    local vars = { ... }
    if #vars > 0 then return vars[math.random(#vars)] end
end

M.range = function(a, b)
    return a + math.random() * (b - a)
end

M.coin = function(p)
    p = p or 0.5
    return (math.random() < p)
end

return M
