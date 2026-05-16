<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<jsp:include page="../common/header.jsp">
    <jsp:param name="pageTitle" value="Election Results"/>
</jsp:include>

<div class="container-md">
    <div class="section-header fade-in-up">
        <div>
            <h1 style="font-size:1.8rem; font-weight:800; margin-bottom:0.25rem;">
                &#128202; Results &mdash; ${election.title}
            </h1>
            <p style="color: var(--text-secondary);">Live election results and vote distribution</p>
        </div>
        <a href="${pageContext.request.contextPath}/admin/elections" class="btn btn-outline">
            &#8592; Back to Elections
        </a>
    </div>

    <!-- Results -->
    <c:choose>
        <c:when test="${election.votingOpen}">
            <div class="empty-state fade-in-up" style="margin-top: 2rem;">
                <div class="empty-icon">&#128373;</div>
                <h3>Anonymous Voting Ongoing</h3>
                <p>Live results are hidden to ensure election integrity. The final breakdown will be revealed upon completion.</p>
                <a href="${pageContext.request.contextPath}/admin/elections" class="btn btn-outline" style="margin-top: 1rem;">
                    &#8592; Back to Elections
                </a>
            </div>
        </c:when>
        <c:otherwise>
            <!-- Total Votes Summary -->
            <div class="total-votes-summary fade-in-up">
                <h3 class="stat-counter" data-target="${totalVotes}">${totalVotes}</h3>
                <p>Total Votes Cast</p>
            </div>

            <c:choose>
                <c:when test="${not empty results}">
                    <div class="results-container">
                        <c:forEach var="row" items="${results}" varStatus="loop">
                            <c:set var="candidateId" value="${row[0]}"/>
                            <c:set var="candidateName" value="${row[1]}"/>
                            <c:set var="partyName" value="${row[2]}"/>
                            <c:set var="voteCount" value="${row[3]}"/>
                            <c:set var="percentage" value="${totalVotes > 0 ? (voteCount * 100 / totalVotes) : 0}"/>

                            <div class="result-item ${loop.index == 0 ? 'result-winner' : ''}" id="result-${candidateId}">
                                <div class="result-header">
                                    <div>
                                        <h4>
                                            ${candidateName}
                                            <c:if test="${loop.index == 0 && totalVotes > 0}">
                                                <span class="winner-badge">&#127942; Winner</span>
                                            </c:if>
                                        </h4>
                                        <span class="party-name">${partyName}</span>
                                    </div>
                                    <span class="vote-count">${voteCount} votes</span>
                                </div>
                                <div class="result-bar-container">
                                    <div class="result-bar ${loop.index == 0 ? 'winner' : ''}"
                                         data-width="${percentage}"
                                         style="width: 0%;"></div>
                                </div>
                                <div class="result-percentage">
                                    <fmt:formatNumber value="${percentage}" maxFractionDigits="1"/>%
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="empty-state fade-in-up">
                        <div class="empty-icon">&#128499;</div>
                        <h3>No Votes Yet</h3>
                        <p>This election ended with no votes cast.</p>
                    </div>
                </c:otherwise>
            </c:choose>
        </c:otherwise>
    </c:choose>
</div>

<jsp:include page="../common/footer.jsp"/>
