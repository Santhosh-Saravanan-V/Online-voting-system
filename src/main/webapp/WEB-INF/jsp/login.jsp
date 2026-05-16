<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="Login to VoteSecure - Secure Online Voting System">
    <title>Login | VoteSecure</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="auth-page">
    <div class="auth-card">
        <div class="auth-header">
            <div class="auth-icon">&#9745;</div>
            <h1>Welcome Back</h1>
            <p>Sign in to VoteSecure to continue</p>
        </div>

        <!-- Alerts -->
        <c:if test="${param.error != null}">
            <div class="alert alert-danger" id="login-error">
                &#9888; Invalid username or password. Please try again.
            </div>
        </c:if>

        <c:if test="${param.logout != null}">
            <div class="alert alert-info" id="logout-msg">
                &#128274; You have been logged out successfully.
            </div>
        </c:if>

        <c:if test="${registrationSuccess != null}">
            <div class="alert alert-success" id="register-msg">
                &#10004; ${registrationSuccess}
            </div>
        </c:if>

        <!-- Login Form -->
        <form action="${pageContext.request.contextPath}/login" method="post" id="login-form">
            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>

            <div class="form-group">
                <label for="username">Username</label>
                <input type="text" class="form-control" id="username" name="username"
                       placeholder="Enter your username" required autofocus>
            </div>

            <div class="form-group">
                <label for="password">Password</label>
                <input type="password" class="form-control" id="password" name="password"
                       placeholder="Enter your password" required>
            </div>

            <button type="submit" class="btn btn-primary btn-full btn-lg" id="login-btn">
                &#128274; Sign In
            </button>
        </form>

        <div style="text-align: center; margin-top: 1.5rem; color: var(--text-secondary); font-size: 0.9rem;">
            Don't have an account?
            <a href="${pageContext.request.contextPath}/register" style="font-weight: 600;" id="register-link">Register as Voter</a>
        </div>
    </div>
</div>

<script src="${pageContext.request.contextPath}/js/app.js"></script>
</body>
</html>
