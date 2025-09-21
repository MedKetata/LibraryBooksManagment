## Execution backend

Il faut executer xampp et accéder à PhpMyAdmin 

suivez les instructions suivantes  par ordre :

1-Créer une nouvelle base de données vide (bouton Nouvelle base → choisir un nom → Créer).

2-Sélectionner cette base dans la colonne de gauche.

3-Cliquer sur l’onglet Importer.

4-Cliquer sur Choisir un fichier et sélectionner le fichier dblibrary.sql.

5-Laisser le format sur SQL.

6- Cliquer sur Exécuter.
 
Pour faire tourner le serveur backend executer cette commande : php artisan serve 
le backend tourne en localhost sur le port 8000

## Execution frontend 

 Installer tout d'abord les dépendances avec la commande : npm install 

 Executer le frontend avec la commande : ng serve 

 le frontend tourne en localhost sur le port 4200 