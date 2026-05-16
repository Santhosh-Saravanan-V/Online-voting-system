<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:include page="../common/header.jsp">
    <jsp:param name="pageTitle" value="Voter Dashboard"/>
</jsp:include>

<div class="container">
    <div class="page-header fade-in-up">
        <h1>&#128499; Welcome, ${voter.fullName}</h1>
        <p>Browse active elections and cast your vote securely</p>
    </div>

    <!-- Alerts -->
    <c:if test="${success != null}">
        <div class="alert alert-success">&#10004; ${success}</div>
    </c:if>
    <c:if test="${error != null}">
        <div class="alert alert-danger">&#9888; ${error}</div>
    </c:if>
    <c:if test="${info != null}">
        <div class="alert alert-info">&#128712; ${info}</div>
    </c:if>

    <!-- Active Elections -->
    <div class="section-header">
        <h2>Active Elections</h2>
        <span style="color: var(--text-muted); font-size: 0.9rem;">${elections.size()} election(s) available</span>
    </div>

    <c:choose>
        <c:when test="${not empty elections}">
            <div class="elections-grid">
                <c:forEach var="election" items="${elections}">
                    <div class="election-card">
                        <div class="election-status">
                            <c:set var="voted" value="${requestScope['hasVoted_'.concat(election.id)]}"/>
                            <c:choose>
                                <c:when test="${voted}">
                                    <span class="badge badge-voted">&#10004; Voted</span>
                                </c:when>
                                <c:when test="${election.votingOpen}">
                                    <span class="badge badge-active">&#9679; Open</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="badge badge-inactive">&#128338; Scheduled</span>
                                </c:otherwise>
                            </c:choose>
                        </div>

                        <h3>${election.title}</h3>
                        <p>${election.description}</p>

                        <div class="election-meta">
                            <span>&#128197; Start: ${election.startDate}</span>
                            <span>&#128198; End: ${election.endDate}</span>
                        </div>

                        <div class="election-actions">
                            <c:choose>
                                <c:when test="${voted}">
                                    <a href="${pageContext.request.contextPath}/voter/elections/${election.id}/results"
                                       class="btn btn-sm btn-outline" id="view-results-${election.id}">
                                        &#128202; View Results
                                    </a>
                                </c:when>
                                <c:when test="${election.votingOpen}">
                                    <a href="${pageContext.request.contextPath}/voter/elections/${election.id}/vote"
                                       class="btn btn-sm btn-success" id="vote-now-${election.id}">
                                        &#128499; Vote Now
                                    </a>
                                </c:when>
                                <c:otherwise>
                                    <span class="btn btn-sm btn-outline" style="cursor: default; opacity: 0.5;">
                                        &#128338; Not Yet Open
                                    </span>
                                </c:otherwise>
                            </c:choose>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </c:when>
        <c:otherwise>
            <div class="empty-state fade-in-up">
                <div class="empty-icon">&#127891;</div>
                <h3>No Active Elections</h3>
                <p>There are currently no active elections. Check back later!</p>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<jsp:include page="../common/footer.jsp"/>
