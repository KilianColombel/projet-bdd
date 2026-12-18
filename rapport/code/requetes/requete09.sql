SELECT 
    e1.num_carte_pro AS carte_entraineur_1,
    ent1.nom || ' ' || ent1.prenom AS entraineur_1,
    e2.num_carte_pro AS carte_entraineur_2,
    ent2.nom || ' ' || ent2.prenom AS entraineur_2,
    e1.id_equipe
FROM encadre e1
JOIN encadre e2 
    ON e1.id_equipe = e2.id_equipe 
    AND e1.num_carte_pro < e2.num_carte_pro
JOIN entraineur ent1 
    ON e1.num_carte_pro = ent1.num_carte_pro
JOIN entraineur ent2 
    ON e2.num_carte_pro = ent2.num_carte_pro
ORDER BY e1.id_equipe, carte_entraineur_1, carte_entraineur_2;