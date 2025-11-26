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
        <li><a href="div.php">Uutiset</a></li>
        <li class="active"><a href="urheilu.php">Urheilu</a></li>
        <li><button class="btn">Tumma teema</button></li>
    </ul>
    
    <?php
    include "connect.php";

    $sql = "SELECT * FROM uutiset WHERE kategoria = 1 ORDER BY id DESC";
    $result = $conn->query($sql);
    if ($result->num_rows > 0) {
        while ($row = $result->fetch_assoc()) {
            echo "
            <a href='#'>
            <div class='uutinen'>
            <img src='images/";
            echo $row['kuva'];
            echo "'width='500' height='280'>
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


    <script src="app.js"></script>
    <noscript>You need to enable JavaScript to view the full site.</noscript>
    
    
    
</body>
</html>