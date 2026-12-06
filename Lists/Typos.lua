-- Common typos, fixed on every line you send (IC or OOC) before any accent.
-- Only words that are never right as typed: "its", "were", "ill", "lets",
-- "id", "cant" (thieves' cant), "wont" (as was his wont) and "defiantly" are
-- real words, so they're left alone. Fixes use NZ/British spelling,
-- and spelling variants (colour/color, realise/realize) are never changed.
-- Lower case; the typed case is kept (Dont -> Don't, DONT -> DON'T).
local _, ns = ...

ns.TYPOS = {
    -- missing apostrophes
    ["i"] = "I", ["im"] = "I'm", ["ive"] = "I've", ["i'm"] = "I'm", ["i've"] = "I've",
    ["i'll"] = "I'll", ["i'd"] = "I'd",
    ["dont"] = "don't", ["doesnt"] = "doesn't", ["dosent"] = "doesn't", ["didnt"] = "didn't",
    ["couldnt"] = "couldn't", ["wouldnt"] = "wouldn't",
    ["shouldnt"] = "shouldn't", ["isnt"] = "isn't", ["wasnt"] = "wasn't", ["arent"] = "aren't",
    ["werent"] = "weren't", ["havent"] = "haven't", ["hasnt"] = "hasn't", ["hadnt"] = "hadn't",
    ["mustnt"] = "mustn't", ["aint"] = "ain't",
    ["youre"] = "you're", ["youve"] = "you've", ["youll"] = "you'll", ["youd"] = "you'd",
    ["theyre"] = "they're", ["theyve"] = "they've", ["theyll"] = "they'll",
    ["weve"] = "we've", ["thats"] = "that's", ["whats"] = "what's", ["theres"] = "there's",
    ["wheres"] = "where's", ["heres"] = "here's", ["whos"] = "who's", ["hes"] = "he's",
    ["shes"] = "she's", ["itll"] = "it'll", ["wouldve"] = "would've", ["couldve"] = "could've",
    ["shouldve"] = "should've", ["mightve"] = "might've",

    -- swapped and missing letters
    ["teh"] = "the", ["hte"] = "the", ["adn"] = "and", ["nad"] = "and", ["taht"] = "that",
    ["waht"] = "what", ["wiht"] = "with", ["wich"] = "which", ["whcih"] = "which",
    ["thier"] = "their", ["shoudl"] = "should", ["woudl"] = "would", ["coudl"] = "could",
    ["jsut"] = "just", ["konw"] = "know", ["knwo"] = "know", ["becuase"] = "because",
    ["becasue"] = "because", ["beacuse"] = "because", ["bcause"] = "because",
    ["realy"] = "really", ["probaly"] = "probably", ["porbably"] = "probably",
    ["somthing"] = "something", ["someting"] = "something", ["nothign"] = "nothing",
    ["anythign"] = "anything", ["eveyrthing"] = "everything", ["thign"] = "thing",
    ["thnigs"] = "things", ["tihnk"] = "think", ["thikn"] = "think",
    ["agian"] = "again", ["aigan"] = "again", ["abotu"] = "about", ["baout"] = "about",
    ["yuo"] = "you", ["yoru"] = "your",
    ["tnak"] = "thank", ["thnak"] = "thank", ["thakn"] = "thank", ["tahnk"] = "thank",
    ["tnaks"] = "thanks", ["thnaks"] = "thanks", ["thakns"] = "thanks", ["tahnks"] = "thanks",

    -- common misspellings
    ["alot"] = "a lot", ["noone"] = "no one", ["eachother"] = "each other",
    ["everytime"] = "every time", ["infront"] = "in front",
    ["recieve"] = "receive", ["recieved"] = "received", ["beleive"] = "believe",
    ["belive"] = "believe", ["beleived"] = "believed", ["definately"] = "definitely",
    ["definatly"] = "definitely", ["seperate"] = "separate",
    ["seperated"] = "separated", ["occured"] = "occurred", ["occurence"] = "occurrence",
    ["untill"] = "until", ["wierd"] = "weird", ["freind"] = "friend", ["freinds"] = "friends",
    ["tommorow"] = "tomorrow", ["tomorow"] = "tomorrow", ["tommorrow"] = "tomorrow",
    ["begining"] = "beginning", ["beautifull"] = "beautiful", ["accross"] = "across",
    ["apparantly"] = "apparently", ["arguement"] = "argument", ["basicly"] = "basically",
    ["comming"] = "coming", ["commited"] = "committed", ["concious"] = "conscious",
    ["dissapoint"] = "disappoint", ["dissapointed"] = "disappointed",
    ["dissapear"] = "disappear", ["dissapeared"] = "disappeared",
    ["embarassed"] = "embarrassed", ["existance"] = "existence", ["finaly"] = "finally",
    ["foriegn"] = "foreign", ["fourty"] = "forty", ["gaurd"] = "guard", ["gaurds"] = "guards",
    ["gaurdian"] = "guardian", ["happend"] = "happened", ["immediatly"] = "immediately",
    ["imediately"] = "immediately", ["independant"] = "independent", ["knowlege"] = "knowledge",
    ["lenght"] = "length", ["neccessary"] = "necessary", ["necesary"] = "necessary",
    ["noticable"] = "noticeable", ["persue"] = "pursue", ["posession"] = "possession",
    ["prefered"] = "preferred", ["reccomend"] = "recommend", ["recomend"] = "recommend",
    ["relize"] = "realise", ["rember"] = "remember", ["remeber"] = "remember",
    ["similiar"] = "similar", ["sincerly"] = "sincerely", ["speach"] = "speech",
    ["succesful"] = "successful", ["sucess"] = "success", ["suprise"] = "surprise",
    ["suprised"] = "surprised", ["tounge"] = "tongue", ["truely"] = "truly",
    ["unfortunatly"] = "unfortunately", ["usualy"] = "usually", ["writting"] = "writing",
    ["acheive"] = "achieve", ["acheived"] = "achieved", ["ammount"] = "amount",
    ["anoying"] = "annoying", ["aquire"] = "acquire", ["buisness"] = "business",
    ["cemetary"] = "cemetery", ["completly"] = "completely", ["desparate"] = "desperate",
    ["diffrent"] = "different", ["diferent"] = "different", ["familar"] = "familiar",
    ["grammer"] = "grammar", ["greatful"] = "grateful", ["gratefull"] = "grateful",
    ["hieght"] = "height", ["interupt"] = "interrupt", ["neice"] = "niece",
    ["peice"] = "piece", ["percieve"] = "perceive", ["persistant"] = "persistent",
    ["posible"] = "possible", ["privelege"] = "privilege", ["sentance"] = "sentence",
    ["tendancy"] = "tendency", ["threshhold"] = "threshold", ["visable"] = "visible",
    ["wellcome"] = "welcome", ["acutally"] = "actually", ["actualy"] = "actually",
    ["beggining"] = "beginning", ["calender"] = "calendar", ["enviroment"] = "environment",
    ["goverment"] = "government", ["mispell"] = "misspell", ["ocasion"] = "occasion",
    ["occassion"] = "occasion",

    -- RP and fantasy words
    ["theif"] = "thief", ["theives"] = "thieves", ["sheild"] = "shield", ["sheilds"] = "shields",
    ["seige"] = "siege", ["ressurect"] = "resurrect", ["ressurection"] = "resurrection",
    ["ancester"] = "ancestor", ["ancesters"] = "ancestors", ["spirtual"] = "spiritual",
    ["spirts"] = "spirits", ["elemntal"] = "elemental", ["elementel"] = "elemental",
    ["sargeant"] = "sergeant", ["sargent"] = "sergeant", ["leutenant"] = "lieutenant",
    ["bretheren"] = "brethren", ["mysterous"] = "mysterious", ["mideval"] = "medieval",
    ["wizzard"] = "wizard", ["potoin"] = "potion",
}

-- Several words.
ns.TYPO_PHRASES = {
    ["could of"] = "could have", ["should of"] = "should have",
    ["would of"] = "would have", ["must of"] = "must have", ["might of"] = "might have",
}
