<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Order History</title>
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&display=swap" rel="stylesheet">
    <style>
        /* ===== Body & Container ===== */
        body {
            font-family: 'Roboto', sans-serif;
            background: url('https://images.unsplash.com/photo-1604908177525-87c9c3aa0f39?auto=format&fit=crop&w=1470&q=80') no-repeat center center fixed;
            background-size: cover;
            margin: 0;
            padding: 0;
            color: #343a40;
        }

        .container {
            width: 90%;
            max-width: 1000px;
            margin: 40px auto;
            padding: 30px;
            background-color: rgba(255,255,255,0.95);
            border-radius: 15px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.2);
            animation: slideDown 0.7s ease-out;
        }

        @keyframes slideDown {
            0% { transform: translateY(-20px); opacity: 0; }
            100% { transform: translateY(0); opacity: 1; }
        }

        h1 {
            text-align: center;
            margin-bottom: 25px;
            color: #007bff;
        }

        /* ===== Table Styling ===== */
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 10px;
        }

        th, td {
            padding: 12px 15px;
            text-align: center;
        }

        th {
            background-color: #007bff;
            color: white;
            font-weight: 600;
            border-radius: 8px;
        }

        tbody tr:nth-child(even) {
            background-color: #f1f3f5;
        }

        tbody tr:hover {
            background-color: #d0ebff;
            transform: scale(1.02);
            transition: 0.3s;
        }

        /* ===== Status Badges ===== */
        .status {
            padding: 5px 12px;
            border-radius: 20px;
            color: white;
            font-weight: 500;
            font-size: 0.9em;
        }

        .delivered { background-color: #28a745; }
        .pending { background-color: #ffc107; color: #212529; }
        .cancelled { background-color: #dc3545; }

        /* ===== Responsive ===== */
        @media screen and (max-width: 768px) {
            th, td {
                padding: 8px 10px;
                font-size: 0.9em;
            }
            .container {
                padding: 20px;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Order History</h1>
        <table>
            <thead>
                <tr>
                    <th>Order ID</th>
                    <th>Food Item</th>
                    <th>Quantity</th>
                    <th>Price</th>
                    <th>Date</th>
                    <th>Status</th>
                </tr>
            </thead>
            <tbody>
                <tr>
                    <td>101</td>
                    <td>Fried Rice</td>
                    <td>2</td>
                    <td>$8.99</td>
                    <td>2026-04-05</td>
                    <td><span class="status delivered">Delivered</span></td>
                </tr>
                <tr>
                    <td>102</td>
                    <td>Shawarma</td>
                    <td>1</td>
                    <td>$5.50</td>
                    <td>2026-04-04</td>
                    <td><span class="status pending">Pending</span></td>
                </tr>
                <tr>
                    <td>103</td>
                    <td>Ice Cream</td>
                    <td>3</td>
                    <td>$7.20</td>
                    <td>2026-04-03</td>
                    <td><span class="status delivered">Delivered</span></td>
                </tr>
                <tr>
                    <td>104</td>
                    <td>Pizza</td>
                    <td>1</td>
                    <td>$12.00</td>
                    <td>2026-04-02</td>
                    <td><span class="status cancelled">Cancelled</span></td>
                </tr>
            </tbody>
        </table>
    </div>
</body>
</html>
