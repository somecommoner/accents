-- Word lists more than one accent uses. Loaded before the accent files.
local _, ns = ...

-- No shortened words: careful, unhurried speech.
ns.FORMAL_WORDS = {
    ["don't"] = "do not", ["doesn't"] = "does not", ["didn't"] = "did not",
    ["can't"] = "cannot", ["won't"] = "will not", ["wouldn't"] = "would not",
    ["shouldn't"] = "should not", ["couldn't"] = "could not",
    ["isn't"] = "is not", ["aren't"] = "are not", ["wasn't"] = "was not", ["weren't"] = "were not",
    ["haven't"] = "have not", ["hasn't"] = "has not",
    ["i'm"] = "I am", ["it's"] = "it is", ["you're"] = "you are", ["we're"] = "we are",
    ["they're"] = "they are", ["i'll"] = "I will", ["you'll"] = "you will", ["we'll"] = "we will",
    ["i've"] = "I have", ["you've"] = "you have", ["i'd"] = "I would",
    ["that's"] = "that is", ["what's"] = "what is", ["there's"] = "there is", ["let's"] = "let us",
}

-- 's and 'd can mean has or had: it's been -> it has been, I'd been -> I had been.
ns.FORMAL_PHRASES = {
    ["it's been"] = "it has been", ["that's been"] = "that has been", ["there's been"] = "there has been",
    ["what's been"] = "what has been", ["he's been"] = "he has been", ["she's been"] = "she has been",
    ["it's got"] = "it has", ["he's got"] = "he has", ["she's got"] = "she has",
    ["i'd been"] = "I had been", ["you'd been"] = "you had been", ["we'd been"] = "we had been",
    ["they'd been"] = "they had been", ["i'd better"] = "I had better", ["you'd better"] = "you had better",
}

-- A copy of the lists given, later ones winning.
function ns.Words(...)
    local out = {}
    for i = 1, select("#", ...) do
        for k, v in pairs((select(i, ...))) do
            out[k] = v
        end
    end
    return out
end
