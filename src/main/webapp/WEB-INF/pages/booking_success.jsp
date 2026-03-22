<%@ page isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
    <title>Booking Confirmed</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600&display=swap" rel="stylesheet">
    <style>
        body { font-family: 'Inter', sans-serif; background: #f3f4f6; display: flex; justify-content: center; padding-top: 50px; }
        .success-card { background: white; padding: 40px; border-radius: 12px; text-align: center; box-shadow: 0 4px 6px rgba(0,0,0,0.1); max-width: 400px; }
        .icon { font-size: 50px; color: #10b981; margin-bottom: 20px; }
        h2 { color: #111827; margin: 0 0 10px 0; }
        p { color: #6b7280; line-height: 1.5; }
        .details { background: #f9fafb; padding: 15px; border-radius: 8px; margin: 20px 0; text-align: left; font-size: 0.9rem; }
        .btn { display: inline-block; background: #4f46e5; color: white; padding: 10px 20px; border-radius: 6px; text-decoration: none; font-weight: 600; }
    </style>
</head>
<body>
    <div class="success-card">
        
        <h2>Confirmed!</h2>
        <p>${msg}</p>
        
        <div class="details">
            <strong>Patient:</strong> ${pName}<br>
            <strong>Doctor:</strong> Dr. ${dName}<br>
            <strong>Date:</strong> ${appDate}
        </div>

        <a href="./" class="btn">Back to Directory</a>
    </div>
</body>
</html>