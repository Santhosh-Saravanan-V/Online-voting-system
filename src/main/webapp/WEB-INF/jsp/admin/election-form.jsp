<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<jsp:include page="../common/header.jsp">
    <jsp:param name="pageTitle" value="${isEdit ? 'Edit Election' : 'Create Election'}"/>
</jsp:include>

<div class="container-md">
    <div class="page-header fade-in-up">
        <h1>${isEdit ? '&#9998; Edit Election' : '&#10133; Create Election'}</h1>
        <p>${isEdit ? 'Update election details' : 'Set up a new election event'}</p>
    </div>

    <div class="card fade-in-up" style="cursor: default;">
        <form:form action="${pageContext.request.contextPath}/admin/elections/save" method="post"
                   modelAttribute="election" id="election-form">

            <c:if test="${isEdit}">
                <form:hidden path="id"/>
                <form:hidden path="active"/>
            </c:if>

            <div class="form-group">
                <label for="title">Election Title</label>
                <form:input path="title" cssClass="form-control" id="title"
                            placeholder="e.g., Student Council President 2026" required="required"/>
                <form:errors path="title" cssClass="field-error"/>
            </div>

            <div class="form-group">
                <label for="description">Description</label>
                <form:textarea path="description" cssClass="form-control" id="description"
                               placeholder="Describe the purpose and scope of this election..." rows="4"/>
            </div>

            <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 1rem;">
                <div class="form-group">
                    <label for="startDate">Start Date & Time</label>
                    <form:input path="startDate" type="datetime-local" cssClass="form-control"
                                id="startDate" required="required"/>
                    <form:errors path="startDate" cssClass="field-error"/>
                </div>

                <div class="form-group">
                    <label for="endDate">End Date & Time</label>
                    <form:input path="endDate" type="datetime-local" cssClass="form-control"
                                id="endDate" required="required"/>
                    <form:errors path="endDate" cssClass="field-error"/>
                </div>
            </div>

            <div class="btn-group" style="margin-top: 1rem;">
                <button type="submit" class="btn btn-primary btn-lg" id="save-election-btn">
                    ${isEdit ? '&#128190; Update Election' : '&#10133; Create Election'}
                </button>
                <a href="${pageContext.request.contextPath}/admin/elections" class="btn btn-outline btn-lg">
                    &#10006; Cancel
                </a>
            </div>
        </form:form>
    </div>
</div>

<jsp:include page="../common/footer.jsp"/>
