SELECT  id_athlete,
        nom, 
        prenom, 
        date_naissance, 
        sexe, 
        poids, 
        nationalite

FROM ATHLETE

WHERE prenom LIKE '_a%'
;
