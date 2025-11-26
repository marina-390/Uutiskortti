<?php
session_start();
include "connect.php";
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Uutiset</title>
    <link rel="stylesheet" href="uutinen.css">
</head>
<body class="light-theme">
    <br><br><br>
    
    <ul>
        <li class="active"><a href="div.php">Uutiset</a></li>
        <li><a href="urheilu.php">Urheilu</a></li>
       
        <li><button class="btn">Tumma teema</button></li>
        
        <?php 

        if (isset($_SESSION['tunnus'])) {

            echo "<li><a href='logout.php'>Kirjaudu ulos</a></li>";

        if (!empty($_SESSION['admin']) && $_SESSION['admin'] == 1) {
            
            echo "<li><a class='admin-welcome' href='#'>Tervetuloa admin!</a></li>";

    
        }


        } else {
            echo '<li><a href="login.php">Kirjaudu sisään</a></li>';
        }

        ?>

    </ul>
    
    <?php

    $sql = "SELECT * FROM uutiset ORDER BY id DESC";
    $result = $conn->query($sql);
    
    if ($result->num_rows > 0) {
        while ($row = $result->fetch_assoc()) {
            echo "
            <a href='#'>
            <div class='uutinen'>
            <img src='images/";
            echo $row['kuva'];
            echo "' width='500' height='280'>
            <h2>";
            echo $row['otsikko']; 
            echo "</h2>";
            echo "<p>";
            echo $row['teksti'];
            echo "</p>";
            echo "</div></a>";
        }
    } else {
        echo "Ei uutisia";
    }
    ?>
    
    <?php
    if (isset($_SESSION['tunnus'])) {
    ?>
    

    <script src="app.js"></script>
    <noscript>You need to enable JavaScript to view the full site.</noscript>
    
    <?php
    }
    ?>
    
</body>
</html>