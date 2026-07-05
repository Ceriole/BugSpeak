local BugSpeak = require('BugSpeak')

-- Note how the speech objects are created with BugSpeak.Speech:new() instead of BugSpeak:new().
-- This is because we want to create multiple speech objects, each with their own settings and sounds.
-- Using BugSpeak.Speech:new() does NOT activate the speech object. 
-- If you want to create a single speech object, you can use BugSpeak:new() instead.


-- The following two speech objects assume you have the following structure in the voice folder:
-- /voice
--   /happy
--     talk0.ogg
--     talk1.ogg
--     talkAnything.ogg
--     ... etc.
--     vowel0.ogg
--     vowel1.ogg
--     vowelTwo.ogg
--     ... etc.
--   /sad
--     talk0.ogg
--     talk1.ogg
--     talkCanBeWhatever.ogg
--     ... etc.
--     vowel0.ogg
--     vowel1.ogg
--     vowelBigOSound.ogg
--     ... etc.


local voice_happy = BugSpeak.Speech.new()
  :addSoundSet('voice.happy.talk')
  :addSoundSet('voice.happy.vowel', 'aeiou')
  :setSubtitleVerb('cheers')

local voice_sad = BugSpeak.Speech.new()
  :addSoundSet('voice.sad.talk')
  :addSoundSet('voice.sad.vowel', 'aeiou')
  :setSubtitleVerb('sighs')

-- It may be a good idea to keep a table of your speech objects, so you can easily switch between them.
local voices = {
  voice_happy,
  voice_sad,
}

-- If you want to activate a speech object, you must use the activate() function.
-- This will deactivate any other speech objects that are currently active.

local current_voice = 0

-- Be sure to activate the a voice, or else no speech will be played until the hotkey is pressed.
BugSpeak.activate(voices[current_voice])

-- You can trigger the voice change any way you want, but to sync across clients it should almost always be done with a ping.
-- A different voice at low health?
-- Voice change on a totem death?
-- Voice change when a specific player is nearby?
-- Have fun!


-- Voice change hotkey example:

---@param voice_idx integer
function pings.change_voice(voice_idx)
    current_voice = voice_idx
    BugSpeak.activate(voices[voice_idx])
end

local voice_hotkey = keybinds:newKeybind('Change Voice', 'key.keyboard.v')
    :onPress(function()
        local next_voice = current_voice + 1
        if next_voice > #voices then next_voice = 1 end
        pings.change_voice(next_voice)
    end)

