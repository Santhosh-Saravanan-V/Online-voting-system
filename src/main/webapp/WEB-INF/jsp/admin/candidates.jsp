<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<jsp:include page="../common/header.jsp">
    <jsp:param name="pageTitle" value="Manage Candidates"/>
</jsp:include>

<div class="container">
    <div class="section-header fade-in-up">
        <div>
            <h1 style="font-size:1.8rem; font-weight:800; margin-bottom:0.25rem;">
                &#128101; Candidates &mdash; ${election.title}
            </h1>
            <p style="color: var(--text-secondary);">Add or remove candidates for this election</p>
        </div>
        <a href="${pageContext.request.contextPath}/admin/elections" class="btn btn-outline">
            &#8592; Back to Elections
        </a>
    </div>

    <!-- Alerts -->
    <c:if test="${success != null}">
        <div class="alert alert-success">&#10004; ${success}</div>
    </c:if>
    <c:if test="${error != null}">
        <div class="alert alert-danger">&#9888; ${error}</div>
    </c:if>

    <!-- Add Candidate Form -->
    <div class="card fade-in-up" style="margin-bottom: 2rem; cursor: default;">
        <h3 style="margin-bottom: 1.25rem; font-size: 1.1rem;">&#10133; Add New Candidate</h3>

        <form:form action="${pageContext.request.contextPath}/admin/elections/${election.id}/candidates/add"
                   method="post" modelAttribute="candidate" id="add-candidate-form">

            <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 1rem;">
                <div class="form-group">
                    <label for="name">Candidate Name</label>
                    <form:input path="name" cssClass="form-control" id="name"
                                placeholder="Full name of the candidate" required="required"/>
                    <form:errors path="name" cssClass="field-error"/>
                </div>

                <div class="form-group">
                    <label for="party">Party / Affiliation</label>
                    <form:input path="party" cssClass="form-control" id="party"
                                placeholder="e.g., Independent, Blue Party" required="required"/>
                    <form:errors path="party" cssClass="field-error"/>
                </div>
            </div>

            <div class="form-group">
                <label for="manifesto">Manifesto / Description</label>
                <form:textarea path="manifesto" cssClass="form-control" id="manifesto"
                               placeholder="Brief description of the candidate's platform..."
                               rows="3"/>
            </div>

            <button type="submit" class="btn btn-primary" id="add-candidate-btn">
                &#10133; Add Candidate
            </button>
        </form:form>
    </div>

    <!-- Candidates List -->
    <h2 style="font-size: 1.3rem; font-weight: 700; margin-bottom: 1rem;">
        Current Candidates (${candidates.size()})
    </h2>

    <c:choose>
        <c:when test="${not empty candidates}">
            <div class="table-wrapper fade-in-up">
                <table class="data-table" id="candidates-table">
                    <thead>
                        <tr>
                            <th>#</th>
                            <th>Name</th>
                            <th>Party</th>
                            <th>Manifesto</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="cand" items="${candidates}" varStatus="loop">
                            <tr>
                                <td>${loop.index + 1}</td>
                                <td><strong>${cand.name}</strong></td>
                                <td><span style="color: var(--accent-blue-light);">${cand.party}</span></td>
                                <td style="max-width: 300px; color: var(--text-secondary);">${cand.manifesto}</td>
                                <td>
                                    <form action="${pageContext.request.contextPath}/admin/elections/${election.id}/candidates/${cand.id}/delete"
                                          method="post" style="display:inline;" id="del-cand-${cand.id}">
                                        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                                        <button type="button" class="btn btn-sm btn-danger"
                                                onclick="confirmDelete('del-cand-${cand.id}', '${cand.name}')">
                                            &#128465; Remove
                                        </button>
                                    </form>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </c:when>
        <c:otherwise>
            <div class="empty-state">
                <div class="empty-icon">&#128101;</div>
                <h3>No Candidates Yet</h3>
                <p>Use the form above to add candidates to this election.</p>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<jsp:include page="../common/footer.jsp"/>
