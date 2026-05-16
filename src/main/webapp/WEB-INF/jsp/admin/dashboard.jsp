<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:include page="../common/header.jsp">
    <jsp:param name="pageTitle" value="Admin Dashboard"/>
</jsp:include>

<div class="container">
    <div class="page-header fade-in-up">
        <h1>&#128202; Admin Dashboard</h1>
        <p>System overview and quick actions</p>
    </div>

    <!-- Stats Grid -->
    <div class="stats-grid">
        <div class="stat-card blue fade-in-up">
            <div class="stat-icon">&#127891;</div>
            <div class="stat-info">
                <h3 class="stat-counter" data-target="${totalElections}">${totalElections}</h3>
                <p>Total Elections</p>
            </div>
        </div>
        <div class="stat-card green fade-in-up">
            <div class="stat-icon">&#9989;</div>
            <div class="stat-info">
                <h3 class="stat-counter" data-target="${activeElections}">${activeElections}</h3>
                <p>Active Elections</p>
            </div>
        </div>
        <div class="stat-card purple fade-in-up">
            <div class="stat-icon">&#128101;</div>
            <div class="stat-info">
                <h3 class="stat-counter" data-target="${totalVoters}">${totalVoters}</h3>
                <p>Registered Voters</p>
            </div>
        </div>
        <div class="stat-card gold fade-in-up">
            <div class="stat-icon">&#128499;</div>
            <div class="stat-info">
                <h3 class="stat-counter" data-target="${totalVotes}">${totalVotes}</h3>
                <p>Total Votes Cast</p>
            </div>
        </div>
    </div>

    <!-- Quick Actions -->
    <div class="section-header">
        <h2>Recent Elections</h2>
        <a href="${pageContext.request.contextPath}/admin/elections/new" class="btn btn-primary" id="create-election-btn">
            &#10133; Create Election
        </a>
    </div>

    <!-- Elections Table -->
    <c:choose>
        <c:when test="${not empty elections}">
            <div class="table-wrapper fade-in-up">
                <table class="data-table" id="elections-table">
                    <thead>
                        <tr>
                            <th>#</th>
                            <th>Title</th>
                            <th>Start Date</th>
                            <th>End Date</th>
                            <th>Status</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="election" items="${elections}" varStatus="loop">
                            <tr>
                                <td>${loop.index + 1}</td>
                                <td><strong>${election.title}</strong></td>
                                <td>${election.startDate}</td>
                                <td>${election.endDate}</td>
                                <td>
                                    <c:choose>
                                        <c:when test="${election.active}">
                                            <span class="badge badge-active">&#9679; Active</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge badge-inactive">&#9679; Inactive</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td>
                                    <div class="btn-group">
                                        <a href="${pageContext.request.contextPath}/admin/elections/${election.id}/candidates"
                                           class="btn btn-sm btn-outline">&#128101; Candidates</a>
                                        <a href="${pageContext.request.contextPath}/admin/elections/${election.id}/results"
                                           class="btn btn-sm btn-outline">&#128202; Results</a>
                                    </div>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </c:when>
        <c:otherwise>
            <div class="empty-state fade-in-up">
                <div class="empty-icon">&#127891;</div>
                <h3>No Elections Yet</h3>
                <p>Create your first election to get started.</p>
                <a href="${pageContext.request.contextPath}/admin/elections/new" class="btn btn-primary">
                    &#10133; Create Election
                </a>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<jsp:include page="../common/footer.jsp"/>
