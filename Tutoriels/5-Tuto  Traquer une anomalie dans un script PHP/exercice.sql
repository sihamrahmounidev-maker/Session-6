use restaurant;

select commande.numCommande, client.nomClient
from client
join commande
on client.idClient = commande.idClient
where client.nomClient = 'Amina Benali';

SELECT SUM(plat.prixPlat * comporte.quantite) AS totalCommande
FROM comporte
JOIN commande
    ON comporte.numCommande = commande.numCommande
JOIN plat
    ON comporte.idPlat = plat.idPlat
WHERE commande.numCommande = 101;
use restaurant;

select commande.numCommande, client.nomClient
from client
join commande
on client.idClient = commande.idClient
where client.nomClient = 'Amina Benali';

select commande.numCommande, plat.nomPlat, comporte.quantite
from comporte
join commande
on comporte.numCommande = commande.numCommande
join plat
on comporte.idPlat = plat.idPlat
where commande.numCommande = 101;

SELECT SUM(plat.prixPlat * comporte.quantite) AS totalCommande
FROM comporte
JOIN commande
    ON comporte.numCommande = commande.numCommande
JOIN plat
    ON comporte.idPlat = plat.idPlat
WHERE commande.numCommande = 101;

SELECT count(*) AS totalHarira 
FROM Plat
INNER JOIN Comporte 
ON Plat.idPlat = Comporte.idPlat
WHERE nomPlat = 'Harira';