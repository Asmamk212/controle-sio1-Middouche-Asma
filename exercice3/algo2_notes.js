
const notes = [12, 8.5, 15, 10, 17, 6];).

let somme = 0;
let minNote = notes[0];
let maxNote = notes[0];
let nbSupEgal10 = 0;

for (let i = 0; i < notes.length; i++) {
    const note = notes[i];
    somme += note;
    
    if (note < minNote) {
        minNote = note;
    }
    if (note > maxNote) {
        maxNote = note;
    }
    if (note >= 10) {
        nbSupEgal10++;
    }
}

const moyenne = somme / notes.length;

console.log(`Moyenne : ${moyenne.toFixed(2)}`);
console.log(`Note la plus basse : ${minNote}`);
console.log(`Note la plus haute : ${maxNote}`);
console.log(`Nombre de notes supérieures ou égales à 10 : ${nbSupEgal10}`);