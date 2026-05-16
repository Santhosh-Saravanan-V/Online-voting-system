<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:include page="../common/header.jsp">
    <jsp:param name="pageTitle" value="Manage Elections"/>
</jsp:include>

<div class="container">
    <div class="section-header fade-in-up">
        <div>
            <h1 style="font-size:1.8rem; font-weight:800; margin-bottom:0.25rem;">&#127891; Manage Elections</h1>
            <p style="color: var(--text-secondary);">Create, edit, and manage election events</p>
        </div>
        <a href="${pageContext.request.contextPath}/admin/elections/new" class="btn btn-primary" id="new-election-btn">
            &#10133; New Election
        </a>
    </div>

    <!-- Alerts -->
    <c:if test="${success != null}">
        <div class="alert alert-success">&#10004; ${success}</div>
    </c:if>
    <c:if test="${error != null}">
        <div class="alert alert-danger">&#9888; ${error}</div>
    </c:if>

    <!-- Elections List -->
    <c:choose>
        <c:when test="${not empty elections}">
            <div class="elections-grid">
                <c:forEach var="election" items="${elections}">
                    <div class="election-card">
                        <div class="election-status">
                            <c:choose>
                                <c:when test="${election.active}">
                                    <span class="badge badge-active">&#9679; Active</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="badge badge-inactive">&#9679; Inactive</span>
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
                            <a href="${pageContext.request.contextPath}/admin/elections/${election.id}/edit"
                               class="btn btn-sm btn-outline" id="edit-${election.id}">&#9998; Edit</a>
                            <a href="${pageContext.request.contextPath}/admin/elections/${election.id}/candidates"
                               class="btn btn-sm btn-outline" id="candidates-${election.id}">&#128101; Candidates</a>
                            <a href="${pageContext.request.contextPath}/admin/elections/${election.id}/results"
                               class="btn btn-sm btn-outline" id="results-${election.id}">&#128202; Results</a>

                            <form action="${pageContext.request.contextPath}/admin/elections/${election.id}/toggle"
                                  method="post" style="display:inline;">
                                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                                <button type="submit" class="btn btn-sm ${election.active ? 'btn-warning' : 'btn-success'}"
                                        id="toggle-${election.id}">
                                    ${election.active ? '&#9724; Deactivate' : '&#9654; Activate'}
                                </button>
                            </form>

                            <form action="${pageContext.request.contextPath}/admin/elections/${election.id}/delete"
                                  method="post" style="display:inline;" id="delete-form-${election.id}">
                                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                                <button type="button" class="btn btn-sm btn-danger"
                                        onclick="confirmDelete('delete-form-${election.id}', '${election.title}')"
                                        id="delete-${election.id}">&#128465; Delete</button>
                            </form>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </c:when>
        <c:otherwise>
            <div class="empty-state">
                <div class="empty-icon">&#127891;</div>
                <h3>No Elections Created</h3>
                <p>Get started by creating your first election.</p>
                <a href="${pageContext.request.contextPath}/admin/elections/new" class="btn btn-primary">
                    &#10133; Create Election
                </a>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<jsp:include page="../common/footer.jsp"/>
