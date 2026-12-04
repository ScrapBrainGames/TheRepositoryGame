local M = {}

M.empty = {
    -- Interludes
    tutorialA = [[I'm first! I'm first! Nobody else knows where the gold is!]],
    tutorialB = [[Oh, what'll I do with the money? Take a bath! An expensive bath!]],
    tutorialC = [[And then I'll... buy some more gold! And send useless telegrams! The future is mine for the making!]],
    pots = [[Sure are some nice lookin' pots. Be a shame if something were to happen to 'em.]],
    barrels = [[There's nothing here yet...]],
    ending = [[A happy ending!]],
    -- Kills
}

M.sixgun = {
    -- Interludes
    tutorialA = [[Six shots, should be enough for this job.]],
    guitar = [[Mausoleums for the rich, graves for the common, dirt for the poor.]],
    oasis = [[Free water, just sitting there. Charge a dollar a drink out here and you'd make a fortune. Maybe on my way back...]],
    pots = [[Nobody would mind if a few cheap pots got broken.]],
    ending = [[It's... really all mine? And completely non-taxable!]],
    -- Kills
    mook = [[What a waste...]],
    empty = [[Sorry shorty, I'm not one for going halvsies.]],
    default = [[Rest easy, wanderer.]],
    sixgun = [[It was just a test. It was just a test...]],
    shotgun = [[Close your eyes, it's over now.]],
    singlegun = [[Goodbye, stranger.]],
    dynamite = [[Shh... peace now.]],
}

M.default = {
    -- Interludes
    tutorialA = [[Hmph.]],
    pots = [[Looks like target practice for a fool unsure of his aim. Probably dead already.]],
    oasis = [[Dog water. Imagining the fool who drinks from an open spring... it makes me sick.]],
    guitar = [[Not big enough for my liking.]],
    ending = [[Well that's a better use of a coffin than most.]],
    -- Kills
    mook = [[I'm gettin' awful tired of you lot.]],
    empty = [[What a waste of a bullet.]],
    sixgun = [[That's enough outta you.]],
    default = [[...]],
    shotgun = [[I'da killed you slower if I had the time.]],
    singlegun = [[Hmph. That was almost a fair fight.]],
    dynamite = [[Quiet, you.]],
}

M.shotgun = {
    -- Interludes
    tutorialA = [[Wooo-eee, I'mma itchin' for that gold!]],
    guitar = [[Lord grant me another day on this side a' the soil.]],
    oasis = [[Oh lordy, what if some varmint threw the gold in the water? I can't swim... *sniff*]],
    pots = [[The gold's gotta be in one of these pots! I just know it! ]],
    ending = [[THE GOLD!!! IT'S MINE, ALL MINE! I CAN'T WAIT TO, uh... have it?]],
    -- Kills
    mook = [[Tough luck, gettin' between me and my gold!]],
    empty = [[I just shot an unarmed man! Wooo-eee!]],
    default = [[You gotta aim better than that if you wanna be taken seriously!]],
    sixgun = [[Six shots aren't worth a damn if you can't hit 'em!]],
    shotgun = [[Stop lookin' like me!]],
    singlegun = [[How's your "precision" workin' for you now, rifleboy?]],
    dynamite = [[DYNAMITE! Wish I'd thought of that!]],
}

M.singlegun = {
    -- Interludes
    tutorialA = [[...]],
    guitar = [[It's like I can still here their voices on the wind...]],
    oasis = [[Always an oasis right when you don't need one.]],
    pots = [[Reminds me of that scam we used to run, bouncing bullets off pottery. Better days....]],
    ending = [[Now that's a handsome enough haul to justify keeping for yourself.]],
    -- Kills
    mook = [[What a waste.]],
    empty = [[Singlegun killed Empty]],
    default = [[Sorry shorty, but I don't do halvsies.]],
    sixgun = [[At what point are you just wasting bullets?]],
    shotgun = [[What's the point of a scattershot if none of them hit?]],
    singlegun = [[He almost looks like me.]],
    dynamite = [[Dynamite? Now you're just getting lazy.]],
}

M.dynamite = {
    -- Interludes
    tutorialA = [[Howdy y'all!]],
    guitar = [[So much effort to put up these monuments... but how little dynamite to bring it down?]],
    oasis = [[Aw man, I'm not even thirsty. Why couldn't it be a big  pool of gunpowder?]],
    pots = [[Ooh, I wonder if any of these pots are explosive?]],
    ending = [[Wooo-eeee! That'll buy enough dynamite to level the Rockies!]],
    -- Kills
    mook = [[Sorry buddy, but there's gold on the line!]],
    empty = [[lolol git gud]],
    sixgun = [[Well, at least yet already in a graveyard.]],
    default = [[Shoulda ducked, sucker!]],
    shotgun = [[Not enough boom, buddy!]],
    singlegun = [[All that range and you still couldn't hit the dynamite girl?]],
    dynamite = [[Aw man, did I just kill my twin sister?]],
}

M.mook = {
    -- Interludes
    tutorialA = [[Nothin' this way, boss!]],
    guitar = [[Now that's a proper grave. Respectful.]],
    oasis = [[Wow, beautiful. Boss you should come see this place sometime, it's really somethin'.]],
    pots = [[I forget, was the gold in a pot?]],
    --barrels = [[Actually I think the gold was in a barrel. I think?]],
    ending = [[Boss... it's ours all ours!]],
    -- Kills
    mook = [[Finally killed that deserter, boss!]],
    empty = [[Gottem boss! Oh man, he wasn't even armed. I feel a bit bad about that.]],
    default = [[One more drifter down, boss!]],
    sixgun = [[There's a lot more of these guys around than you said there would be, boss!]],
    shotgun = [[Woah! When we get the gold can I get a shotgun, boss?]],
    singlegun = [[Rifles are cool, but six bullets are always gonna be better than two.]],
    dynamite = [[Boss! She was using dynamite as a weapon! You said I couldn't do that!]],
}

local said = {}

function M.get(speaker, context)
    local text = M[speaker] and M[speaker][context]
    if not text then return end
    local key = speaker .. context
    if said[key] then return end
    said[key] = true
    return text
end

function M.reset()
    said = {}
end

return M
