<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Access Denied | VoteSecure</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="auth-page">
    <div class="auth-card" style="text-align: center;">
        <div class="auth-icon" style="background: linear-gradient(135deg, #ef4444, #dc2626); font-size: 2rem;">
            &#128683;
        </div>
        <h1 style="font-size: 2.5rem; font-weight: 800; margin: 1rem 0 0.5rem;">403</h1>
        <h2 style="font-size: 1.3rem; font-weight: 600; margin-bottom: 0.75rem;">Access Denied</h2>
        <p style="color: var(--text-secondary); margin-bottom: 2rem;">
            You don't have permission to access this page. Please contact an administrator if you believe this is an error.
        </p>
        <div class="btn-group" style="justify-content: center;">
            <a href="${pageContext.request.contextPath}/login" class="btn btn-primary">&#128274; Go to Login</a>
            <a href="javascript:history.back()" class="btn btn-outline">&#8592; Go Back</a>
        </div>
    </div>
</div>
</body>
</html>
