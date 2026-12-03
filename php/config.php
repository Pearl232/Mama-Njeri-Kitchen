<?php
$host = "localhost";
$user = "root";
$password = "";
$database = "mama_njeri_kitchen";

$conn = mysqli_connect($host, $user, $password, $database);

if (!$conn) {
    die(json_encode(["success" => false, "message" => "Could not connect to the database."]));
}
