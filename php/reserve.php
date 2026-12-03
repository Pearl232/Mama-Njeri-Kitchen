<?php
header("Content-Type: application/json");

include "config.php";

$name = trim($_POST["name"]);
$email = trim($_POST["email"]);
$phone = trim($_POST["phone"]);
$guests = $_POST["guests"];
$date = $_POST["date"];
$time = $_POST["time"];
$meal = $_POST["meal"];
$requests = trim($_POST["requests"]);

if ($name == "" || $email == "" || $phone == "" || $guests == "" || $date == "" || $time == "") {
    echo json_encode(["success" => false, "message" => "Please fill in all the required fields."]);
    exit;
}

if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
    echo json_encode(["success" => false, "message" => "Please enter a valid email address."]);
    exit;
}

if ($date < date("Y-m-d")) {
    echo json_encode(["success" => false, "message" => "The date cannot be in the past."]);
    exit;
}

$stmt = mysqli_prepare($conn, "INSERT INTO reservations (full_name, email, phone, guests, reservation_date, reservation_time, preferred_meal, special_requests) VALUES (?, ?, ?, ?, ?, ?, ?, ?)");
mysqli_stmt_bind_param($stmt, "sssissss", $name, $email, $phone, $guests, $date, $time, $meal, $requests);

if (mysqli_stmt_execute($stmt)) {
    echo json_encode(["success" => true, "message" => "Thank you $name! Your table has been booked. We will contact you to confirm."]);
} else {
    echo json_encode(["success" => false, "message" => "Sorry, your booking could not be saved. Please try again."]);
}

mysqli_stmt_close($stmt);
mysqli_close($conn);
