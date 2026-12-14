JavaScript
const readline = require("readline");
const rl = readline.createInterface({
    input: process.stdin,
    output: process.stdout
});

rl.question("Entrez le montant HT : ", (saisie) => {
    const montantHT = parseFloat(saisie);
    
    if (isNaN(montantHT) || montantHT < 0) {
        console.log("Erreur : Veuillez saisir un montant valide.");
        rl.close();
        return;
    }
    
    let remise = 0;
    if (montantHT < 100) {
        remise = 0;
    } else if (montantHT < 500) {
        remise = montantHT * 0.05;
    } else {
        remise = montantHT * 0.10;
    }
    
    const montantNetHT = montantHT - remise;
    const tva = montantNetHT * 0.20;
    const montantTTC = montantNetHT + tva;
    
    console.log(`Remise : ${remise.toFixed(2)} €`);
    console.log(`Montant net HT : ${montantNetHT.toFixed(2)} €`);
    console.log(`TVA (20 %) : ${tva.toFixed(2)} €`);
    console.log(`Montant TTC : ${montantTTC.toFixed(2)} €`);
    
    rl.close();
});