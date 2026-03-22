<%@ page isELIgnored="false"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Doctor Directory | Management System</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary: #4f46e5; /* Modern Indigo */
            --danger: #ef4444;
            --success: #10b981;
            --bg: #f9fafb;
            --text-dark: #111827;
            --text-light: #6b7280;
        }

        body {
            font-family: 'Inter', sans-serif;
            background-color: var(--bg);
            color: var(--text-dark);
            margin: 0;
            padding: 40px;
        }

        .container {
            max-width: 1100px;
            margin: 0 auto;
        }

        /* Header Section */
        .header-flex {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
        }

        h1.title {
            font-size: 1.75rem;
            font-weight: 600;
            margin: 0;
            color: var(--text-dark);
        }

        /* Message Toasts */
        .alert {
            padding: 12px 20px;
            background: white;
            border-left: 4px solid var(--success);
            box-shadow: 0 4px 6px -1px rgba(0,0,0,0.1);
            border-radius: 8px;
            margin-bottom: 20px;
            color: var(--success);
            font-weight: 500;
            display: inline-block;
        }

        /* Table Styling */
        .card {
            background: white;
            border-radius: 12px;
            box-shadow: 0 1px 3px rgba(0,0,0,0.1);
            overflow: hidden;
            border: 1px solid #e5e7eb;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            text-align: left;
        }

        thead {
            background-color: #f8fafc;
            border-bottom: 1px solid #e5e7eb;
        }

        th {
            padding: 16px;
            font-size: 0.75rem;
            text-transform: uppercase;
            letter-spacing: 0.05em;
            color: var(--text-light);
            font-weight: 600;
        }

        td {
            padding: 16px;
            font-size: 0.9rem;
            border-bottom: 1px solid #f3f4f6;
            color: #374151;
        }

        tr:hover {
            background-color: #f9fafb;
        }

        /* Buttons & Actions */
        .btn {
            padding: 8px 16px;
            border-radius: 6px;
            text-decoration: none;
            font-size: 0.85rem;
            font-weight: 500;
            transition: all 0.2s;
            display: inline-block;
        }

        .btn-primary {
            background: var(--primary);
            color: white;
        }

        .btn-primary:hover { background: #4338ca; }

        .btn-outline {
            color: var(--text-light);
            border: 1px solid #d1d5db;
            margin-right: 5px;
        }

        .btn-outline:hover {
            background: #f3f4f6;
            color: var(--text-dark);
        }

        .btn-delete {
            color: var(--danger);
            border: 1px solid #fee2e2;
        }

        .btn-delete:hover {
            background: #fef2f2;
        }

        .no-data {
            text-align: center;
            padding: 40px;
            color: var(--text-light);
        }

        .footer-nav {
            margin-top: 30px;
            text-align: center;
        }
        
        .footer-nav a {
            color: var(--text-light);
            text-decoration: none;
            font-size: 0.9rem;
        }
        
        .footer-nav a:hover { text-decoration: underline; }
    </style>
</head>
<body>

<div class="container">
    
    <c:if test="${not empty addMsg or not empty updateMsg or not empty deleteMsg}">
        <div class="alert">
            ${addMsg} ${updateMsg} ${deleteMsg}
        </div>
    </c:if>

    <div class="header-flex">
        <h1 class="title">Doctor Directory</h1>
        <a href="add" class="btn btn-primary">+ Add New Doctor</a>
    </div>

    <div class="card">
        <c:choose>
            <c:when test="${not empty doc}">
                <table>
                    <thead>
                        <tr>
                         
                            <th>Doctor Name</th>
                            <th>Specialization</th>
                            <th>Location</th>
                            <th>Base Fee</th>
                            <th>Net Fee</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="list" items="${doc}">
                            <tr>
                              
                                <td style="font-weight: 600;">${list.name}</td>
                                <td>
                                    <span style="background:#e0e7ff; color:#4338ca; padding:4px 8px; border-radius:4px; font-size:0.8rem;">
                                        ${list.specialization}
                                    </span>
                                </td>
                                <td>${list.addrs}</td>
                                <td>${list.fee}</td>
                                <td style="font-weight: 600; color: var(--success);">${list.netFee}</td>
                                <td>
                                    <a href="edit?id=${list.id}" class="btn btn-outline">Edit</a>
                                    <a href="delete?id=${list.id}" class="btn btn-delete" >Delete</a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </c:when>
            <c:otherwise>
                <div class="no-data">
                    <h3>No records found</h3>
                    <p>Click the "Add New Doctor" button to get started.</p>
                </div>
            </c:otherwise>
        </c:choose>
    </div>

    <div class="footer-nav">
        <a href="./"> Back to Dashboard</a>
    </div>
</div>

</body>
</html>