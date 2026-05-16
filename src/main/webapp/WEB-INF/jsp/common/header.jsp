<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="Secure Online Voting System - Cast your vote securely and transparently">
    <title>${param.pageTitle} | Online Voting System</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<sec:authorize access="isAuthenticated()">
<nav class="navbar">
    <div class="navbar-inner">
        <a href="#" class="navbar-brand">
            <span class="brand-icon">&#9745;</span>
            VoteSecure
        </a>
        <ul class="navbar-nav">
            <sec:authorize access="hasRole('ADMIN')">
                <li><a href="${pageContext.request.contextPath}/admin/dashboard" id="nav-dashboard">&#127968; Dashboard</a></li>
                <li><a href="${pageContext.request.contextPath}/admin/elections" id="nav-elections">&#127891; Elections</a></li>
            </sec:authorize>
            <sec:authorize access="hasRole('VOTER')">
                <li><a href="${pageContext.request.contextPath}/voter/dashboard" id="nav-dashboard">&#127968; Dashboard</a></li>
            </sec:authorize>
            <li>
                <a href="#" style="cursor: default; color: var(--text-muted);">
                    &#128100; <sec:authentication property="principal.username"/>
                </a>
            </li>
            <li>
                <form action="${pageContext.request.contextPath}/logout" method="post" style="margin:0;">
                    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                    <button type="submit" class="btn btn-sm nav-logout" style="background:none; border:1px solid rgba(239,68,68,0.3); color:#f87171; font-family:'Inter',sans-serif; cursor:pointer; padding:8px 16px; border-radius:8px;">
                        &#128682; Logout
                    </button>
                </form>
            </li>
        </ul>
    </div>
</nav>
</sec:authorize>

<div class="page-wrapper">
