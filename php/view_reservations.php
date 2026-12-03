<?php
include "config.php";

$result = mysqli_query($conn, "SELECT * FROM reservations ORDER BY reservation_date, reservation_time");
?>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Reservations | Mama Njeri's Kitchen</title>
  <link rel="stylesheet" href="../css/style.css">
  <style>
    table { width: 100%; border-collapse: collapse; background: #fff; }
    th { background: #7b1e2b; color: #fff; padding: 12px; text-align: left; }
    td { padding: 12px; border-bottom: 1px solid #e9dfdb; }
  </style>
</head>
<body>
  <section class="section">
    <div class="container">
      <h2>Reservations</h2>
      <table>
        <tr>
          <th>#</th>
          <th>Name</th>
          <th>Email</th>
          <th>Phone</th>
          <th>Guests</th>
          <th>Date</th>
          <th>Time</th>
          <th>Meal</th>
          <th>Requests</th>
        </tr>
        <?php while ($row = mysqli_fetch_assoc($result)) { ?>
        <tr>
          <td><?php echo $row["id"]; ?></td>
          <td><?php echo htmlspecialchars($row["full_name"]); ?></td>
          <td><?php echo htmlspecialchars($row["email"]); ?></td>
          <td><?php echo htmlspecialchars($row["phone"]); ?></td>
          <td><?php echo $row["guests"]; ?></td>
          <td><?php echo $row["reservation_date"]; ?></td>
          <td><?php echo $row["reservation_time"]; ?></td>
          <td><?php echo htmlspecialchars($row["preferred_meal"]); ?></td>
          <td><?php echo htmlspecialchars($row["special_requests"]); ?></td>
        </tr>
        <?php } ?>
      </table>
      <p style="margin-top: 20px"><a href="../html/index.html" class="btn">Back to Website</a></p>
    </div>
  </section>
</body>
</html>
