<%@page contentType="text/html" pageEncoding="UTF-8"%> <%@ taglib prefix="c"
uri="http://java.sun.com/jsp/jstl/core"%> <%@taglib
uri="http://www.springframework.org/tags/form" prefix="form"%><%@ taglib
uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>My Dashboard - EduLearn</title>
    <link rel="stylesheet" href="/css/style.css" />
  </head>
  <body>
    <!-- header start -->
    <jsp:include page="../layout/header.jsp" />
    <!-- header end -->

    <div class="main-content">
      <div class="dashboard-page">
        <div class="content">
          <!-- Welcome Section -->
          <section class="dashboard-welcome">
            <div class="welcome-content">
              <h1 class="heading">Welcome back, ${sessionScope.fullName}</h1>
              <p class="desc">Ready to continue your learning journey?</p>
            </div>
          </section>

          <!-- Continue Learning Section -->
          <c:if test = "${not empty list}">
          <section class="dashboard-section">
            <div class="section-header">
              <h2 class="section-title">Continue Learning</h2>
              <a href="/client/enrollment" class="view-all">
                View All
                <svg
                  width="16"
                  height="16"
                  viewBox="0 0 24 24"
                  fill="none"
                  stroke="currentColor"
                  stroke-width="2"
                >
                  <path d="M5 12h14M12 5l7 7-7 7" />
                </svg>
              </a>
            </div>

            <div class="home-featured__grid">
              <!-- Course Card 1 -->
              <c:forEach var="course" items="${list}">
                <article class="course-card continue-card">
                  <div class="course-card__image-wrapper">
                    <div class="course-card__image-placeholder">
                      <img style="width: 100%;height: 100%; object-fit: fill;
                      display:block;border-radius: 6px;"
                      src="/images/courseThumbnail/${course.thumbnailUrl}"
                      alt=""></div>
                  </div>

                  <div class="course-card__body">
                    <h3 class="course-card__title">${course.courseTitle}</h3>
                    <p class="course-card__instructor">by ${course.account.fullname}</p>

                    <div class="course-progress">
                      <span class="progress-label">Progress</span>
                      <div class="progress-bar">
                        <div class="progress-fill" style="width: 45%"></div>
                      </div>
                      <span class="progress-text">45%</span>
                    </div>

                    <div class="course-next-resume">
                      <p class="course-next">Next: State & Props</p>
                    <form action="/client/enrollment/continue" method="POST">
                    <input type="hidden" name="courseId" value="${course.id}" />
                      <button class="btn-resume">
                        <svg
                          width="14"
                          height="14"
                          viewBox="0 0 24 24"
                          fill="currentColor"
                        >
                          <polygon points="5 3 19 12 5 21 5 3"></polygon>
                        </svg>
                        Resume
                      </button>
                      <input
                      type="hidden"
                      name="${_csrf.parameterName}"
                      value="${_csrf.token}"
                    />
                  </form>
                    </div>
                  </div>
                </article>
              </c:forEach>
            </div>
          </section>
          </c:if>

          <!-- Recommended For You Section -->
          <section class="dashboard-section">
            <div class="section-header">
              <h2 class="section-title">Newest course</h2>
              <a href="explore" class="view-all">
                View All
                <svg
                  width="16"
                  height="16"
                  viewBox="0 0 24 24"
                  fill="none"
                  stroke="currentColor"
                  stroke-width="2"
                >
                  <path d="M5 12h14M12 5l7 7-7 7" />
                </svg>
              </a>
            </div>

            <div class="home-featured__grid home-featured__grid--4">
              <!-- Recommended Course  -->
              <c:forEach var="courseRecommend" items="${recommendList}">
                <article class="course-card recommend-card">
                  <div class="course-card__image-wrapper">
                    <div class="course-card__image-placeholder">
                      <a href="/course/${courseRecommend.id}">
                        <img
                          src="/images/courseThumbnail/${courseRecommend.thumbnailUrl}"
                          alt=""
                        />
                      </a>
                    </div>
                  </div>

                  <div class="course-card__body">
                    <h3 class="course-card__title">
                      ${courseRecommend.courseTitle}
                    </h3>
                    <p class="course-card__instructor">
                      by ${courseRecommend.account.fullname}
                    </p>
                    <div class="course-card__footer">
                      <span class="course-card__price"
                        ><fmt:formatNumber
                          value="${courseRecommend.originalPrice}"
                          type="number"
                        />đ</span
                      >

                      <a
                        style="text-decoration: none"
                        href="/course/${courseRecommend.id}"
                        class="view-course-btn"
                        >View Course</a
                      >
                    </div>
                  </div>
                </article>
              </c:forEach>
            </div>
          </section>
        </div>
      </div>
    </div>

    <!-- footer start -->
    <jsp:include page="../layout/footer.jsp" />
    <!-- footer end -->
  </body>
</html>
