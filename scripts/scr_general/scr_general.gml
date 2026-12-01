//Yo creo que nqv con esto
function players(_username,_score) constructor{
	username =_username	
	score = _score
}




global.user = ""
global.ranking = []
// ---------- Ranking (DATOS DE EJEMPLO, de mayor a menor) ----------
global.globalRanking = [
    { username: "ShadowFox",  score: 4820},
    { username: "NeoBlitz",   score: 4310},
    { username: "LunaStrike", score: 3975},
    { username: "Kraken",     score: 3640},
    { username: "PixelWolf",  score: 3280},
    { username: "Astra",      score: 2950},
    { username: "Zenith",     score: 2610},
    { username: "TurboCat",   score: 2275},
    { username: "Vortex",     score: 1930},
    { username: "Nova",       score: 1540}
];

global.player_data = {score: 0, lastScore:0}