<?php
session_start();
include "connect.php";



if (isset($_POST['tunnus'])) {
    
    $tunnus = mysqli_real_escape_string($conn,$_POST['tunnus']);
    $salasana = mysqli_real_escape_string($conn,$_POST['salasana']);

    if ($tunnus == NULL OR $salasana == NULL) {
        header("Location:login.php");
        exit();
    } else {
        $sql="SELECT * FROM users WHERE username ='".$tunnus."' LIMIT 1";
        $result = mysqli_query($conn, $sql);
        $row = mysqli_fetch_array($result);
        $hashedPwd = $row['password'];
        if($row && password_verify($salasana, $row['password'])) {
                $_SESSION["tunnus"] = $tunnus;
                $_SESSION['admin'] = $row['admin'];
                
                echo "<h2>Kirjautuminen onnistui!</h2>";
                echo "<p>Tervetuloa, $tunnus</p>";
                
                echo "<a href='div.php'><button>Etusivu</button></a>";

                if ($_SESSION['admin'] == 1) {
                
                echo "<h1>Luo uusi uutinen</h1>";
                echo "<form action='upload.php' method='post' enctype='multipart/form-data'>
                        <p>Otsikko</p><input type='text' name='otsikko'>
                        <p>Teksti</p><input type='text' name='teksti'>
                        
                        <p>Kuva</p><input type='file' name='file'>
                        <input type='submit'>
                      </form>";

                } else {
                    echo "<p>Kirjautuminen epäonnistui</p>";
                    exit();
            }
        }  
    }
}
?>


