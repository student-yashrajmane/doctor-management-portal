<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Confirm Deletion</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&display=swap" rel="stylesheet">
    <style>
        :root {
            --danger: #ef4444;
            --danger-hover: #dc2626;
            --bg: #fdf2f2; /* Light red tint for warning feel */
            --text-main: #111827;
        }

        body {
            font-family: 'Inter', sans-serif;
            background-color: var(--bg);
            margin: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
        }

        .confirm-card {
            background: white;
            padding: 40px;
            border-radius: 20px;
            box-shadow: 0 20px 25px -5px rgba(0, 0, 0, 0.1);
            text-align: center;
            max-width: 400px;
            width: 90%;
        }

        .icon-box {
            width: 64px;
            height: 64px;
            background: #fee2e2;
            color: var(--danger);
            border-radius: 50%;
            display: flex;
            justify-content: center;
            align-items: center;
            font-size: 32px;
            margin: 0 auto 20px auto;
        }

        h1 {
            font-size: 1.4rem;
            font-weight: 700;
            color: var(--text-main);
            margin-bottom: 12px;
        }

        p {
            color: #6b7280;
            font-size: 0.95rem;
            line-height: 1.5;
            margin-bottom: 30px;
        }

        .button-stack {
            display: flex;
            flex-direction: column;
            gap: 12px;
        }

        .btn {
            padding: 14px;
            border-radius: 10px;
            font-weight: 600;
            text-decoration: none;
            font-size: 0.95rem;
            transition: all 0.2s ease;
        }

        .btn-confirm {
            background-color: var(--danger);
            color: white;
        }

        .btn-confirm:hover {
            background-color: var(--danger-hover);
            transform: scale(1.02);
        }

        .btn-cancel {
            background-color: #f3f4f6;
            color: #374151;
        }

        .btn-cancel:hover {
            background-color: #e5e7eb;
        }

        .id-badge {
            background: #f3f4f6;
            padding: 2px 8px;
            border-radius: 4px;
            font-family: monospace;
            color: #1f2937;
        }
    </style>
</head>
<body>

<div class="confirm-card">
  
    <h1>Confirm Deletion</h1>
    <p>Are you sure you want to remove doctor record <span class="id-badge">#${msg}</span>? This action cannot be undone.</p>

    <div class="button-stack">
        <a href="${pageContext.request.contextPath}/confirm?id=${msg}" class="btn btn-confirm">
            Yes, Delete Record
        </a>
        <a href="${pageContext.request.contextPath}/report" class="btn btn-cancel">
            No, Keep Record
        </a>
    </div>
</div>

</body>
</html>