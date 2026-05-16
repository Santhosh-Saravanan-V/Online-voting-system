<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="Register to vote on VoteSecure - Secure Online Voting System">
    <title>Register | VoteSecure</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="auth-page">
    <div class="auth-card">
        <div class="auth-header">
            <div class="auth-icon">&#128100;</div>
            <h1>Create Account</h1>
            <p>Register as a voter to participate in elections</p>
        </div>

        <!-- Registration Error -->
        <c:if test="${registrationError != null}">
            <div class="alert alert-danger" id="reg-error">
                &#9888; ${registrationError}
            </div>
        </c:if>

        <!-- Registration Form -->
        <form:form action="${pageContext.request.contextPath}/register" method="post"
                   modelAttribute="user" id="register-form">

            <div class="form-group">
                <label for="fullName">Full Name</label>
                <form:input path="fullName" cssClass="form-control" id="fullName"
                            placeholder="Enter your full name" required="required"/>
                <form:errors path="fullName" cssClass="field-error"/>
            </div>

            <div class="form-group">
                <label for="email">Email Address</label>
                <form:input path="email" type="email" cssClass="form-control" id="email"
                            placeholder="Enter your email" required="required"/>
                <form:errors path="email" cssClass="field-error"/>
            </div>

            <div class="form-group">
                <label for="reg-username">Username</label>
                <form:input path="username" cssClass="form-control" id="reg-username"
                            placeholder="Choose a username" required="required"/>
                <form:errors path="username" cssClass="field-error"/>
            </div>

            <div class="form-group">
                <label for="reg-password">Password</label>
                <form:password path="password" cssClass="form-control" id="reg-password"
                               placeholder="Choose a password (min. 6 characters)" required="required"/>
                <form:errors path="password" cssClass="field-error"/>
            </div>

            <div class="form-group">
                <label for="confirmPassword">Confirm Password</label>
                <form:password path="confirmPassword" cssClass="form-control" id="confirmPassword"
                               placeholder="Repeat your password" required="required"/>
            </div>

            <button type="submit" class="btn btn-primary btn-full btn-lg" id="register-btn">
                &#128100; Create Account
            </button>
        </form:form>

        <div style="text-align: center; margin-top: 1.5rem; color: var(--text-secondary); font-size: 0.9rem;">
            Already have an account?
            <a href="${pageContext.request.contextPath}/login" style="font-weight: 600;" id="login-link">Sign In</a>
        </div>
    </div>
</div>

<script src="${pageContext.request.contextPath}/js/app.js"></script>
</body>
</html>
