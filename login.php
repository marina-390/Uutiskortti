<?php
session_start();
include "connect.php";

if (isset($_SESSION['tunnus'])) {
    header("location:div.php");
    exit();
}
?>

<!DOCTYPE html>
<html lang="fi">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <link rel="stylesheet" href="uutinen.css">
  <title>Uutiset</title>
  <a href="div.php"><button>Etusivu</button></a>
  
</head>
<body>

  <h2>Kirjaudu</h2>
  

  
  
    <main>
        <form method="POST" action="actionpage.php">
       <fieldset>
                
                <label for="nimi">Tunnus(pakollinen):</label>
                <input type="text" name="tunnus" id="tunnus" placeholder="tunnus" required>
                <label for="salasana">Salasana(pakollinen):</label>
                <input type="password" name="salasana" id="salasana" required>
              
                <p>

        </fieldset>
            <input type="submit" value="Kirjaudu">
    

    </main>


    
</body>
</html>

