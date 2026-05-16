<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:include page="../common/header.jsp">
    <jsp:param name="pageTitle" value="Cast Your Vote"/>
</jsp:include>

<div class="container-md">
    <div class="page-header fade-in-up">
        <h1>&#128499; Cast Your Vote</h1>
        <p>Election: <strong>${election.title}</strong></p>
    </div>

    <c:if test="${not empty election.description}">
        <div class="card fade-in-up" style="margin-bottom: 1.5rem; cursor: default;">
            <p style="color: var(--text-secondary);">${election.description}</p>
        </div>
    </c:if>

    <!-- Alerts -->
    <c:if test="${error != null}">
        <div class="alert alert-danger">&#9888; ${error}</div>
    </c:if>

    <c:choose>
        <c:when test="${not empty candidates}">
            <h2 style="font-size: 1.2rem; font-weight: 600; margin-bottom: 1rem; color: var(--text-secondary);">
                Select your candidate:
            </h2>

            <form action="${pageContext.request.contextPath}/voter/elections/${election.id}/vote"
                  method="post" id="vote-form">
                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>

                <div class="candidates-grid">
                    <c:forEach var="cand" items="${candidates}">
                        <label class="candidate-card" for="candidate-${cand.id}">
                            <input type="radio" name="candidateId" value="${cand.id}"
                                   id="candidate-${cand.id}" required>
                            <div class="check-mark">&#10004;</div>
                            <h4>${cand.name}</h4>
                            <div class="party">${cand.party}</div>
                            <c:if test="${not empty cand.manifesto}">
                                <div class="manifesto">${cand.manifesto}</div>
                            </c:if>
                        </label>
                    </c:forEach>
                </div>

                <div style="text-align: center; margin-top: 1rem;">
                    <button type="submit" class="btn btn-outline btn-lg" id="vote-submit-btn" disabled>
                        &#128499; Submit My Vote
                    </button>
                </div>
            </form>
        </c:when>
        <c:otherwise>
            <div class="empty-state fade-in-up">
                <div class="empty-icon">&#128101;</div>
                <h3>No Candidates</h3>
                <p>There are no candidates registered for this election yet.</p>
                <a href="${pageContext.request.contextPath}/voter/dashboard" class="btn btn-outline">
                    &#8592; Back to Dashboard
                </a>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<!-- Vote Confirmation Modal -->
<div class="modal-overlay" id="vote-modal">
    <div class="modal-box">
        <h3>&#128499; Confirm Your Vote</h3>
        <p>You are about to vote for:<br><span id="modal-candidate-info"></span></p>
        <p style="color: var(--accent-gold-light); font-size: 0.85rem;">
            &#9888; This action cannot be undone. You can only vote once per election.
        </p>
        <div class="btn-group">
            <button class="btn btn-success" id="modal-confirm-btn">&#10004; Confirm Vote</button>
            <button class="btn btn-outline" id="modal-cancel-btn">&#10006; Cancel</button>
        </div>
    </div>
</div>

<jsp:include page="../common/footer.jsp"/>
