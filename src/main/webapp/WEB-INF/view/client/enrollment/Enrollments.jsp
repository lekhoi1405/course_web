<%@page contentType="text/html" pageEncoding="UTF-8"%> <%@ taglib prefix="c"
uri="http://java.sun.com/jsp/jstl/core"%> <%@taglib
uri="http://www.springframework.org/tags/form" prefix="form"%><%@ taglib
uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>My Learning - EduLearn</title>
    <link rel="stylesheet" href="/css/style.css" />
  </head>
  <body>
    <!-- header start -->
    <jsp:include page="../layout/header.jsp" />
    <!-- header end -->

    <div class="main-content">
      <div class="enrollments-page">
        <div class="content">
          <!-- Page Header -->
          <div class="enrollments-header">
            <h1 class="enrollments-title">My Learning</h1>
            <p class="enrollments-subtitle">
              Continue your learning journey and track your progress
            </p>
          </div>

          <!-- Filter Tabs -->

          <!-- Course List -->
          <div class="enrollments-list">
            <!-- Course 1: In Progress -->
            <c:forEach var="course" items="${list}">
              <div class="enrollment-card">
                <div class="enrollment-thumbnail">
                  <div class="enrollment-thumbnail-placeholder">
                    <img style="width: 100%;height: 100%; object-fit: fill;
                      display:block;border-radius: 6px;"
                      src="/images/courseThumbnail/${course.thumbnailUrl}"
                      alt="">
                    </div>
                </div>
                <div class="enrollment-content">
                  <h3 class="enrollment-course-title">${course.courseTitle}</h3>
                  <p class="enrollment-instructor">
                    by ${course.account.fullname}
                  </p>
                  <p class="enrollment-description">${course.courseDesc}</p>

                  <form action="/client/enrollment/continue" method="POST">
                  <input type="hidden" name="courseId" value="${course.id}" />
                  <div class="enrollment-actions">
                    <button class="btn-continue-learning"
                      >Continue Learning</button
                    >
                  </div>
                  <input
                      type="hidden"
                      name="${_csrf.parameterName}"
                      value="${_csrf.token}"
                    />
                  </form>

                  
                </div>
              </div>
            </c:forEach>
          </div>

        </div>
      </div>
    </div>

    <!-- footer start -->
    <jsp:include page="../layout/footer.jsp" />
    <!-- footer end -->

  </body>
</html>
<c:if test="${not empty message}">
  <script>
    alert("${message}");
  </script>
</c:if>
