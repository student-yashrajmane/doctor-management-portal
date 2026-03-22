<%@ page isELIgnored="false"%>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="frm"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Update Doctor Records</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary: #4f46e5;
            --primary-hover: #4338ca;
            --bg: #f3f4f6;
            --border: #d1d5db;
            --text-main: #111827;
            --readonly-bg: #f9fafb;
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
            border-radius: 12px;
            box-shadow: 0 20px 25px -5px rgba(0, 0, 0, 0.1), 0 10px 10px -5px rgba(0, 0, 0, 0.04);
            width: 100%;
            max-width: 450px;
        }

        .badge {
            display: inline-block;
            background: #eef2ff;
            color: var(--primary);
            padding: 4px 12px;
            border-radius: 99px;
            font-size: 0.75rem;
            font-weight: 600;
            margin-bottom: 12px;
            text-transform: uppercase;
        }

        h1 {
            font-size: 1.5rem;
            font-weight: 700;
            color: var(--text-main);
            margin: 0 0 25px 0;
        }

        .form-group {
            margin-bottom: 18px;
        }

        label {
            display: block;
            font-size: 0.85rem;
            font-weight: 600;
            color: #4b5563;
            margin-bottom: 6px;
        }

        input[type="text"] {
            width: 100%;
            padding: 10px 14px;
            border: 1px solid var(--border);
            border-radius: 6px;
            font-size: 0.95rem;
            transition: border-color 0.2s, box-shadow 0.2s;
            box-sizing: border-box;
        }

        input[type="text"]:focus {
            outline: none;
            border-color: var(--primary);
            box-shadow: 0 0 0 3px rgba(79, 70, 229, 0.1);
        }

        /* Read-only styling for ID */
        input[readonly] {
            background-color: var(--readonly-bg);
            color: #9ca3af;
            cursor: not-allowed;
            border-style: dashed;
        }

        .button-group {
            display: flex;
            gap: 10px;
            margin-top: 25px;
        }

        .btn {
            flex: 1;
            padding: 12px;
            border-radius: 6px;
            font-weight: 600;
            cursor: pointer;
            font-size: 0.9rem;
            border: none;
            text-align: center;
            transition: opacity 0.2s;
        }

        .btn-update {
            background-color: var(--primary);
            color: white;
        }

        .btn-update:hover { opacity: 0.9; }

        .btn-cancel {
            background-color: #ffffff;
            color: #374151;
            border: 1px solid #d1d5db;
            text-decoration: none;
        }

        .btn-cancel:hover { background-color: #f9fafb; }

    </style>
</head>
<body>

<div class="form-card">
    <span class="badge">Editor Mode</span>
    <h1>Update Records</h1>

    <frm:form modelAttribute="editdoctor" method="POST">
        <div class="form-group">
            <label>Doctor ID (System Generated)</label>
            <frm:input path="id" readonly="true" />
        </div>

        <div class="form-group">
            <label>Full Name</label>
            <frm:input path="name" />
        </div>

        <div class="form-group">
            <label>Address</label>
            <frm:input path="addrs" />
        </div>

        <div class="form-group">
            <label>Specialization</label>
            <frm:input path="specialization" />
        </div>

        <div class="form-group">
            <label>Consultation Fee</label>
            <frm:input path="fee" />
        </div>

        <div class="button-group">
            <button type="submit" class="btn btn-update">Save Changes</button>
            <a href="report" class="btn btn-cancel">Cancel</a>
        </div>
    </frm:form>
</div>

</body>
</html>