# Pseudo-code des Algorithmes

## Algorithme 1 — Prix TTC avec remise

ALGORITHME calculer_prix_ttc
VARIABLES
    montant_ht : REEL
    remise : REEL
    montant_net_ht : REEL
    tva : REEL
    montant_ttc : REEL
DEBUT
    LIRE montant_ht
    
    SI montant_ht < 100 ALORS
        remise <- 0
    SINON SI montant_ht < 500 ALORS
        remise <- montant_ht * 0.05
    SINON
        remise <- montant_ht * 0.10
    FIN SI
    
    montant_net_ht <- montant_ht - remise
    tva <- montant_net_ht * 0.20
    montant_ttc <- montant_net_ht + tva
    
    AFFICHER "Remise : " + remise + " €"
    AFFICHER "Montant net HT : " + montant_net_ht + " €"
    AFFICHER "TVA (20%) : " + tva + " €"
    AFFICHER "Montant TTC : " + montant_ttc + " €"
FIN

---

## Algorithme 2 — Statistiques sur des notes

ALGORITHME statistiques_notes
VARIABLES
    notes : TABLEAU DE REELS <- [12, 8.5, 15, 10, 17, 6]
    somme, moyenne, min_note, max_note : REEL
    nb_sup_egal_10, i : ENTIER
DEBUT
    somme <- 0
    min_note <- notes[0]
    max_note <- notes[0]
    nb_sup_egal_10 <- 0
    
    POUR i ALLANT DE 0 A 5 FAIRE
        somme <- somme + notes[i]
        
        SI notes[i] < min_note ALORS
            min_note <- notes[i]
        FIN SI
        
        SI notes[i] > max_note ALORS
            max_note <- notes[i]
        FIN SI
        
        SI notes[i] >= 10 ALORS
            nb_sup_egal_10 <- nb_sup_egal_10 + 1
        FIN SI
    FIN POUR
    
    moyenne <- somme / 6
    
    AFFICHER "Moyenne : " + moyenne
    AFFICHER "Note la plus basse : " + min_note
    AFFICHER "Note la plus haute : " + max_note
    AFFICHER "Nombre de notes >= 10 : " + nb_sup_egal_10
FIN

---

## Algorithme 3 — Compter les voyelles

ALGORITHME compter_voyelles
VARIABLES
    phrase : CHAINE
    nb_voyelles, i : ENTIER
    caractere : CARACTERE
DEBUT
    LIRE phrase
    nb_voyelles <- 0
    
    POUR i ALLANT DE 0 A LONGUEUR(phrase) - 1 FAIRE
        caractere <- phrase[i]
        SI caractere = 'a' OU caractere = 'e' OU caractere = 'i' OU caractere = 'o' OU caractere = 'u' OU caractere = 'y' OU
           caractere = 'A' OU caractere = 'E' OU caractere = 'I' OU caractere = 'O' OU caractere = 'U' OU caractere = 'Y' ALORS
            nb_voyelles <- nb_voyelles + 1
        FIN SI
    FIN POUR
    
    AFFICHER "Le nombre de voyelles est : " + nb_voyelles
FIN