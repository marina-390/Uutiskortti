<?php 
session_start();
$servername = "localhost";
$username = "root";
$password = "";
$database = "uutinen";

$conn = new mysqli($servername, $username, $password, $database);
$conn->set_charset("utf8mb4");

if ($conn->connect_error) {
    die("Tietokanta virhe: " . $conn->connect_error);


}
 //echo "Tietokanta yhteys toimii :) "; 
?>