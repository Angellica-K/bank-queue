<?php
$queueNumber = $_GET['queue'] ?? 'Unknown';
$serviceType = $_GET['service'] ?? 'Unknown';
?>

<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Queue Receive</title>
    <link rel="stylesheet" type="text/css" href="css/bootstrap.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Quicksand:wght@500;700&display=swap" rel="stylesheet">
    <style>
        body {
      font-family: 'Quicksand', sans-serif;
      background: linear-gradient(to right, #363753, #fefefe);
      color: #333;
      margin: 0;
      background-size: 200% 100%;
      animation: moveBackground 5s linear infinite;
    }

    @keyframes moveBackground {
      0% { background-position: 100% 0; }
      25% { background-position: 75% 25%;}
      50% { background-position: 50% 50%;}
      75% { background-position: 25% 75%; }
      100% { background-position: 0 100%; }
    }

        .container {
            margin-top: 80px;
            padding: 40px;
            max-width: 400px;
            margin-left: auto;
            margin-right: auto;
            background-color: rgba(255, 255, 255, 0.9);
            border-radius: 10px;
            box-shadow: 0 0 15px rgba(0, 0, 0, 0.5);
            text-align: center;
        }

        .queue-number {
            font-size: 100px;
            color: #363735;
            margin-bottom: 20px;
            font-family: Arial, sans-serif;
        }

        .info h3 {
            margin: 5px 0;
            font-size: 24px;
            color: rgb(0, 0, 0);
        }

        .info p {
            font-size: 18px;
            color: black;
            margin: 5px 0;
        }

        .h1 {
            color: #363735;  
        }

        .back-button {
            display: block;
            margin: 20px auto;
            padding: 10px 20px;
            background-color: #5cd2c6; 
            color: white; 
            border: none; 
            border-radius: 5px; 
            text-align: center; 
            cursor: pointer; 
            transition: background-color 0.3s; 
            width: 150px; 
            font-family: Arial, sans-serif;
        }

        .back-button:hover {
            background-color:rgb(60, 142, 134); 
        }
    </style>
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <script>
        document.addEventListener("DOMContentLoaded", function() {
            document.getElementById("btnBack").onclick = function() {
                Swal.fire({
                    title: "Back to menu?",
                    icon: "warning",
                    showCancelButton: true,
                    confirmButtonText: "Yes",
                    cancelButtonText: "Wait"
                }).then((result) => {
                    if (result.isConfirmed) {
                        window.location.href = 'customer.php'; 
                    }
                });
            };
        });
    </script>
</head>
<body>

<div class="container">
    <h1 class="h1">BANK INDEPENDENT</h1>
    <hr class="mb-3">
    <h3>Your Queue Number</h3>
    <div class="queue-number"><?php echo htmlspecialchars($queueNumber); ?></div>
    
    <div class="info">
        <h3>Service Type: <?php echo htmlspecialchars($serviceType); ?></h3>
        <hr class="mb-3">
        <p style="font-size: 14px;">Please wait until your queue number is called, thank you for using BANK services.</p>
    </div>
</div>
<button id="btnBack" class="back-button">Back</button>

</body>
</html>