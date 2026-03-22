<%@ page isELIgnored="false"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Available Doctors | Appointment Booking</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary: #4f46e5;
            --success: #10b981;
            --bg: #f3f4f6;
            --text-dark: #111827;
            --text-light: #6b7280;
            --accent: #4f46e5; 
        }

        body {
            font-family: 'Inter', sans-serif;
            background-color: var(--bg);
            color: var(--text-dark);
            margin: 0;
            padding: 40px 20px;
        }

        .container {
            max-width: 1000px;
            margin: 0 auto;
        }

        .header {
            text-align: center;
            margin-bottom: 40px;
        }

        h1.title {
            font-size: 2rem;
            font-weight: 700;
            color: var(--text-dark);
            margin-bottom: 8px;
        }

        p.subtitle {
            color: var(--text-light);
            font-size: 1.1rem;
        }

        /* Card Container */
        .card {
            background: white;
            border-radius: 16px;
            box-shadow: 0 4px 6px -1px rgba(0,0,0,0.1), 0 2px 4px -1px rgba(0,0,0,0.06);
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
            padding: 18px 24px;
            font-size: 0.8rem;
            text-transform: uppercase;
            letter-spacing: 0.05em;
            color: var(--text-light);
            font-weight: 600;
        }

        td {
            padding: 20px 24px;
            font-size: 0.95rem;
            border-bottom: 1px solid #f3f4f6;
            vertical-align: middle;
        }

        tr:last-child td { border-bottom: none; }

        /* Specialist Badge */
        .badge {
            background: #eef2ff;
            color: #4f46e5;
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 0.85rem;
            font-weight: 500;
            display: inline-block;
        }

        /* Booking Button */
        .btn-book {
            background: var(--primary);
            color: white;
            padding: 10px 20px;
            border-radius: 8px;
            text-decoration: none;
            font-weight: 600;
            font-size: 0.9rem;
            transition: transform 0.2s, background 0.2s;
            display: inline-block;
            box-shadow: 0 4px 12px rgba(79, 70, 229, 0.2);
        }

        .btn-book:hover {
            background: #4338ca;
            transform: translateY(-1px);
        }

        .fee-text {
            font-weight: 700;
            color: var(--success);
            font-size: 1.1rem;
        }

        .no-data {
            text-align: center;
            padding: 60px;
            color: var(--text-light);
        }

        .footer-link {
            display: block;
            margin-top: 30px;
            text-align: center;
            color: var(--text-light);
            text-decoration: none;
            font-size: 0.9rem;
        }

        .footer-link:hover { color: var(--primary); }
    </style>
</head>
<body>

<div class="container">
    
    <div class="header">
        <h1 class="title">Find a Specialist</h1>
        <p class="subtitle">Select a doctor to schedule your consultation</p>
    </div>

    <div class="card">
        <c:choose>
            <c:when test="${not empty doc}">
                <table>
                    <thead>
                        <tr>
                            <th>Doctor Name</th>
                            <th>Specialization</th>
                            <th>Clinic Location</th>
                            <th>Consultation Fee</th>
                            <th style="text-align: center;">Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="list" items="${doc}">
                            <tr>
                                <td>
                                    <div style="font-weight: 600; color: #1f2937;">Dr. ${list.name}</div>
                                </td>
                                <td>
                                    <span class="badge">${list.specialization}</span>
                                </td>
                                <td>
                                    <span style="color: #4b5563;">${list.addrs}</span>
                                </td>
                                <td>
                                    <span class="fee-text">${list.netFee}</span>
                                </td>
                                <td style="text-align: center;">
                                    <a href="book?id=${list.id}" class="btn-book">Book Now</a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </c:when>
            <c:otherwise>
                <div class="no-data">
                    <p>No doctors are currently available for booking.</p>
                </div>
            </c:otherwise>
        </c:choose>
    </div>

    <a href="./" class="footer-link"> Return to Home</a>
</div>

</body>
</html>