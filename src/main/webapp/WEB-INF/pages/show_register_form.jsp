<%@ page isELIgnored="false"%>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="frm"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Register New Doctor</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary: #4f46e5;
            --primary-hover: #4338ca;
            --bg: #f9fafb;
            --border: #e5e7eb;
            --text-main: #111827;
            --text-label: #374151;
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

        .form-card {
            background: white;
            padding: 40px;
            border-radius: 16px;
            box-shadow: 0 10px 25px -5px rgba(0, 0, 0, 0.1);
            width: 100%;
            max-width: 450px;
        }

        h1 {
            font-size: 1.5rem;
            font-weight: 600;
            color: var(--text-main);
            margin-bottom: 8px;
            text-align: center;
        }

        p.subtitle {
            text-align: center;
            color: #6b7280;
            font-size: 0.9rem;
            margin-bottom: 30px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        label {
            display: block;
            font-size: 0.875rem;
            font-weight: 500;
            color: var(--text-label);
            margin-bottom: 6px;
        }

        /* Styling the Spring Form Input */
        input[type="text"] {
            width: 100%;
            padding: 12px 16px;
            border: 1px solid var(--border);
            border-radius: 8px;
            font-size: 0.95rem;
            transition: all 0.2s;
            box-sizing: border-box; /* Crucial for width */
        }

        input[type="text"]:focus {
            outline: none;
            border-color: var(--primary);
            box-shadow: 0 0 0 4px rgba(79, 70, 229, 0.1);
        }

        .button-group {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 12px;
            margin-top: 30px;
        }

        .btn {
            padding: 12px;
            border-radius: 8px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.2s;
            font-size: 0.95rem;
            border: none;
            text-align: center;
            text-decoration: none;
        }

        .btn-submit {
            background-color: var(--primary);
            color: white;
        }

        .btn-submit:hover {
            background-color: var(--primary-hover);
        }

        .btn-cancel {
            background-color: #f3f4f6;
            color: #4b5563;
        }

        .btn-cancel:hover {
            background-color: #e5e7eb;
        }

        .back-link {
            display: block;
            text-align: center;
            margin-top: 20px;
            font-size: 0.85rem;
            color: #9ca3af;
            text-decoration: none;
        }

        .back-link:hover { color: var(--primary); }
    </style>
</head>
<body>

<div class="form-card">
    <h1>Register New Doctor</h1>
    <p class="subtitle">Add a professional to the healthcare network</p>

    <frm:form modelAttribute="doctor" method="POST">
        <div class="form-group">
            <label>Full Name</label>
            <frm:input path="name" placeholder="e.g. Dr. John Doe" />
        </div>

        <div class="form-group">
            <label>Clinic/Home Address</label>
            <frm:input path="addrs" placeholder="City, State" />
        </div>

        <div class="form-group">
            <label>Medical Specialization</label>
            <frm:input path="specialization" placeholder="e.g. Cardiology" />
        </div>

        <div class="form-group">
            <label>Consultation Fee (₹)</label>
            <frm:input path="fee" placeholder="500" />
        </div>

        <div class="button-group">
            <input type="submit" value="Add Doctor" class="btn btn-submit" />
            <input type="reset" value="Clear" class="btn btn-cancel" />
        </div>
    </frm:form>

    <a href="report" class="back-link">View All Records</a>
</div>

</body>
</html>