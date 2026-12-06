-- Tauren: slow and careful, no shortened words.
local _, ns = ...

ns.Accent{
    key = "tauren",
    title = "Tauren",
    races = { "Tauren" },
    light = {
        words = {
            ["don't"] = "do not", ["doesn't"] = "does not", ["didn't"] = "did not",
            ["can't"] = "cannot", ["won't"] = "will not", ["wouldn't"] = "would not",
            ["shouldn't"] = "should not", ["couldn't"] = "could not",
            ["isn't"] = "is not", ["aren't"] = "are not", ["wasn't"] = "was not", ["weren't"] = "were not",
            ["haven't"] = "have not", ["hasn't"] = "has not",
            ["i'm"] = "I am", ["it's"] = "it is", ["you're"] = "you are", ["we're"] = "we are",
            ["they're"] = "they are", ["i'll"] = "I will", ["you'll"] = "you will", ["we'll"] = "we will",
            ["i've"] = "I have", ["you've"] = "you have", ["i'd"] = "I would",
            ["that's"] = "that is", ["what's"] = "what is", ["there's"] = "there is", ["let's"] = "let us",
        },
    },
    heavy = {
        words = {
            ["hello"] = "greetings", ["hi"] = "greetings", ["hey"] = "greetings",
            ["thanks"] = "my thanks", ["okay"] = "it is well", ["ok"] = "it is well",
        },
        phrases = {
            ["goodbye"] = "Earth Mother guide you", ["bye"] = "Earth Mother guide you",
            ["thank you"] = "you have my thanks",
        },
    },
}
