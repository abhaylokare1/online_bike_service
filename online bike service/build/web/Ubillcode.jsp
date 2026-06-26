<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Billing Receipt</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
        }
        .receipt-container {
            width: 500px;
            margin: 50px auto;
            border: 1px solid #ddd;
            padding: 20px;
            box-shadow: 0px 0px 10px rgba(0,0,0,0.1);
        }
        .header {
            text-align: center;
            margin-bottom: 20px;
        }
        .header h1 {
            margin: 0;
        }
        .receipt-details {
            margin-bottom: 20px;
        }
        .receipt-details table {
            width: 100%;
            border-collapse: collapse;
        }
        .receipt-details table, th, td {
            border: 1px solid #ddd;
        }
        th, td {
            padding: 8px;
            text-align: left;
        }
        .total {
            text-align: right;
            font-size: 18px;
            margin-top: 20px;
        }
        .footer {
            text-align: center;
            font-size: 12px;
            margin-top: 30px;
        }
    </style>
</head>
<body>

<div class="receipt-container">
    <div class="header">
        <h1>Billing Receipt</h1>
        <p>Receipt #12345</p>
    </div>

    <div class="receipt-details">
        <p><strong>Customer Name:</strong> <%= request.getParameter("customerName") != null ? request.getParameter("customerName") : "John Doe" %></p>
        <p><strong>Billing Date:</strong> <%= new java.util.Date() %></p>

        <table>
            <thead>
                <tr>
                    <th>Item</th>
                    <th>Quantity</th>
                    <th>Unit Price</th>
                    <th>Total</th>
                </tr>
            </thead>
            <tbody>
                <tr>
                    <td>Product 1</td>
                    <td>2</td>
                    <td>$20.00</td>
                    <td>$40.00</td>
                </tr>
                <tr>
                    <td>Product 2</td>
                    <td>1</td>
                    <td>$15.00</td>
                    <td>$15.00</td>
                </tr>
                <tr>
                    <td>Product 3</td>
                    <td>3</td>
                    <td>$10.00</td>
                    <td>$30.00</td>
                </tr>
            </tbody>
        </table>
    </div>

    <div class="total">
        <p><strong>Total Amount:</strong> $85.00</p>
    </div>

    <div class="footer">
        <p>Thank you for your purchase!</p>
        <p>XYZ Company | Address: 123 Main St, City, Country</p>
    </div>
</div>

</body>
</html>