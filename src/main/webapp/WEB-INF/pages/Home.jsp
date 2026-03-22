<%@ page isELIgnored="false" %>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="frm" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CarePoint | Healthcare Portal</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary-staff: #2ecc71;
            --primary-staff-hover: #27ae60;
            --primary-patient: #6366f1;
            --primary-patient-hover: #4f46e5;
            --bg-color: #f8fafc;
            --text-dark: #1e293b;
            --card-shadow: 0 20px 25px -5px rgba(0, 0, 0, 0.1);
        }

        body {
            margin: 0;
            font-family: 'Inter', sans-serif;
            background-color: var(--bg-color);
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            padding: 20px;
        }

        .portal-container {
            background: white;
            width: 100%;
            max-width: 450px;
            padding: 2.5rem;
            border-radius: 24px;
            box-shadow: var(--card-shadow);
            border: 1px solid #f1f5f9;
        }

        .header { text-align: center; margin-bottom: 2rem; }
        .header h1 { font-size: 1.6rem; font-weight: 700; color: var(--text-dark); margin: 0; }

        .role-tabs { display: flex; background: #f1f5f9; padding: 5px; border-radius: 14px; margin-bottom: 2.5rem; }
        .tab { flex: 1; padding: 12px; text-align: center; cursor: pointer; font-size: 0.9rem; font-weight: 600; border-radius: 10px; transition: 0.3s; color: #64748b; }
        .tab.active { background: white; color: var(--text-dark); box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1); }

        .content-view { display: none; animation: fadeIn 0.4s ease; }
        .content-view.active { display: block; }

        @keyframes fadeIn { from { opacity: 0; transform: translateY(8px); } to { opacity: 1; transform: translateY(0); } }

        .form-group { margin-bottom: 1.25rem; }
        label { display: block; font-size: 0.8rem; font-weight: 600; margin-bottom: 8px; color: #475569; text-transform: uppercase; }

        .spring-input {
            width: 100%;
            padding: 12px 16px;
            border: 1px solid #e2e8f0;
            border-radius: 12px;
            font-size: 1rem;
            box-sizing: border-box;
            transition: all 0.2s;
        }

        .spring-input:focus {
            outline: none;
            border-color: var(--primary-staff);
            box-shadow: 0 0 0 4px rgba(46, 204, 113, 0.1);
        }

        .btn {
            display: flex; align-items: center; justify-content: center; gap: 10px;
            width: 100%; padding: 16px; border-radius: 12px; font-weight: 600;
            font-size: 1rem; cursor: pointer; border: none; text-decoration: none; transition: 0.2s;
        }

        .btn-staff { background-color: var(--primary-staff); color: white; }
        .btn-staff:hover { background-color: var(--primary-staff-hover); transform: translateY(-1px); }

        .btn-patient { background-color: var(--primary-patient); color: white; }
        .btn-patient:hover { background-color: var(--primary-patient-hover); }

        .patient-card { text-align: center; padding: 10px 0; }
        .patient-card p { color: #64748b; margin-bottom: 2rem; font-size: 0.95rem; }
    </style>
</head>
<body>

    <div class="portal-container">
        <div class="header">
            <h1>Healthcare Portal</h1>
        </div>

        <div class="role-tabs">
            <div class="tab active" onclick="toggleView('staff', this)">Staff Access</div>
            <div class="tab" onclick="toggleView('patient', this)">Patient Care</div>
        </div>

        <div id="staff-view" class="content-view active">
            <frm:form action="staffLogin" method="POST" modelAttribute="staffdetails">
                <div class="form-group">
                    <label>Admin Username</label>
                    <frm:input path="username" cssClass="spring-input" placeholder="Enter username" />
                </div>
                <div class="form-group">
                    <label>Password</label>
                    <frm:password path="password" cssClass="spring-input" placeholder="Enter Password" />
                </div>
                <button type="submit" class="btn btn-staff">
                    Sign In to Dashboard
                </button>
            </frm:form>
        </div>

        <div id="patient-view" class="content-view">
            <div class="patient-card">
                <p>Access world-class healthcare from the comfort of your home.</p>
                <a href="${pageContext.request.contextPath}/bookAppointment" class="btn btn-patient">
                    <span></span> Book Appointment Now
                </a>
            </div>
        </div>
    </div>

    <script>
        function toggleView(role, element) {
            document.querySelectorAll('.tab').forEach(t => t.classList.remove('active'));
            element.classList.add('active');
            document.querySelectorAll('.content-view').forEach(v => v.classList.remove('active'));
            
            if (role === 'staff') {
                document.getElementById('staff-view').classList.add('active');
            } else {
                document.getElementById('patient-view').classList.add('active');
            }
        }
    </script>

</body>
</html>