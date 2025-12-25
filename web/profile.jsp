<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>${userProfile.name}'s Digital Profile</title>
    
    <style>
        body {
            font-family: 'Segoe UI', Roboto, sans-serif;
            background-color: #eef2f5; 
            color: #333;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            margin: 0;
            padding: 30px 20px;
        }
        .profile-dashboard {
            background-color: #ffffff;
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
            width: 100%;
            max-width: 850px;
            border-left: 8px solid #00897b;
        }
        .header {
            text-align: center;
            margin-bottom: 30px;
            padding-bottom: 20px;
            border-bottom: 1px solid #eee;
        }
        h1 {
            color: #00897b;
            font-size: 2.2em;
            margin-bottom: 10px;
        }
        .success-badge {
            background-color: #e0f2f1;
            color: #00796b;
            padding: 5px 15px;
            border-radius: 20px;
            font-weight: bold;
            font-size: 0.9em;
            text-transform: uppercase;
        }
        .section-title {
            font-size: 1.3em;
            color: #2c3e50;
            border-bottom: 2px solid #00897b;
            padding-bottom: 5px;
            margin-top: 30px;
            margin-bottom: 20px;
            font-weight: 600;
        }
        .data-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
        }
        .data-card {
            background-color: #fcfcfc;
            padding: 15px;
            border-radius: 8px;
            border: 1px solid #eee;
        }
        .label {
            font-weight: 700;
            color: #00897b;
            display: block;
            margin-bottom: 5px;
            font-size: 0.85em;
            text-transform: uppercase;
        }
        .value {
            font-size: 1.05em;
            color: #444;
        }
        .intro-section {
            margin-top: 30px;
            padding: 25px;
            background-color: #f1f8f7;
            border-radius: 8px;
            border-left: 4px solid #00897b;
        }
        .intro-section p.value {
            line-height: 1.6;
            margin: 0;
        }
        .nav-links {
            margin-top: 30px;
            display: flex;
            gap: 20px;
        }
        .nav-links a {
            color: #00897b;
            text-decoration: none;
            font-weight: bold;
            font-size: 1em;
        }
        .nav-links a:hover { text-decoration: underline; }

        @media (max-width: 600px) {
            .data-grid { grid-template-columns: 1fr; }
        }
    </style>
</head>
<body>
    <div class="profile-dashboard">
        <div class="header">
            <span class="success-badge">Profile Saved Successfully!</span>
            <h1>${userProfile.name}</h1>
            <p style="color: #666;">Digital Student Profile Dashboard</p>
        </div>

        <div class="section-title">Academic Information</div>
        <div class="data-grid">
            <div class="data-card">
                <span class="label">Student ID</span>
                <span class="value">${userProfile.studentID}</span>
            </div>
            <div class="data-card">
                <span class="label">Program</span>
                <span class="value">${userProfile.program}</span>
            </div>
            <div class="data-card">
                <span class="label">Email Address</span>
                <span class="value">${userProfile.email}</span>
            </div>
        </div>

        <div class="section-title">Personal Details</div>
        <div class="data-grid">
            <div class="data-card" style="grid-column: 1 / -1;">
                <span class="label">Interests & Hobbies</span>
                <span class="value">${userProfile.hobbies}</span>
            </div>
        </div>

        <div class="intro-section">
            <span class="label" style="margin-bottom: 10px;">Short Introduction</span>
            <p class="value">${userProfile.introduction}</p>
        </div>

        <div class="nav-links">
            <a href="viewProfile.jsp">← View All Profiles</a>
            <a href="index.html">Register New Profile +</a>
        </div>
    </div>
</body>
</html>