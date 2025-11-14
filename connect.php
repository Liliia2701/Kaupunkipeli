<?php
$host = "localhost";
$user = "root";
$pass = "";
$dbname = "kaupunkipeli";

$conn = new mysqli($host, $user, $pass, $dbname);

if ($conn->connect_error) {
    die("Tietokantavirhe: " . $conn->connect_error);
}
?>
