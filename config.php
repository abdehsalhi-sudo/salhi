<?php
$host = "localhost";
$port = "3307";
$db   = "mydb";
$user = "root";
$pass = "";
$conn = mysqli_connect($host, $user, $pass, $db, $port);
if (!$conn) {
    die("Erreur de connexion : " . mysqli_connect_error());
}
$message = "";
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $full_name = $_POST['full_name'];
    $email     = $_POST['email_or_phone'];
    $password  = $_POST['password'];
    $hashed_pass = password_hash($password, PASSWORD_DEFAULT);
    $sql = "INSERT INTO users (full_name, email_or_phone, password) 
            VALUES ('$full_name', '$email', '$hashed_pass')";

    if (mysqli_query($conn, $sql)) {
        $message = "<div class='status success'> Inscription valide !</div>";
    } else {
        $message = "<div class='status error'> Erreur : " . mysqli_error($conn) . "</div>";
    }
}
?>
<!DOCTYPE html>
<html lang="ar" dir="rtl">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Facebook - Registration</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f0f2f5;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0; }
        .login-container {
            background: white;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            width: 380px;
            text-align: center;}
        h2 {
            color: #1877f2;
            font-size: 24px;
            margin-bottom: 20px;}
        
        input {
            width: 100%;
            padding: 14px;
            margin: 8px 0;
            border: 1px solid #ddd;
            border-radius: 6px;
            font-size: 15px;
            box-sizing: border-box;}

        
        button {
            width: 100%;
            padding: 12px;
            background-color: #1877f2;
            color: white;
            border: none;
            border-radius: 6px;
            font-size: 18px;
            font-weight: bold;
            cursor: pointer;
            margin-top: 10px; }

        button:hover {
            background-color: #166fe5;
        }
        .alert {
            padding: 10px;
            margin-bottom: 15px;
            border-radius: 5px;
            font-weight: bold;}
        .success { color: green; border: 1px solid green; background: #e8f5e9; }
        .error { color: red; border: 1px solid red; background: #ffebee; }
        
    </style>
</head>
<body>

    <div class="container">
        <h2> LOG IN TO Facebook</h2>
        
        <?php echo $message; ?>

        <form method="POST" action="config.php">
            <input type="text" name="full_name" placeholder="NOM" required>
            <input type="text" name="email_or_phone" placeholder="Email address or nobile number" required>
            <input type="password" name="password" placeholder="Password" required>
            <button type="submit">LOG in</button>
        </form>
    </div>

</body>
</html>