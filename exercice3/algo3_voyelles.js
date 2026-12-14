JavaScript
const readline = require("readline");
const rl = readline.createInterface({
    input: process.stdin,
    output: process.stdout
});

rl.question("Entrez une phrase : ", (phrase) => {
    const voyelles = "aeiouyAEIOUY";
    let nbVoyelles = 0;
    
    for (let i = 0; i < phrase.length; i++) {
        if (voyelles.includes(phrase[i])) {
            nbVoyelles++;
        }
    }
    
    console.log(`Le nombre de voyelles est : ${nbVoyelles}`);
    rl.close();
});