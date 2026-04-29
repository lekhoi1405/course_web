<%@page contentType="text/html" pageEncoding="UTF-8"%> <%@ taglib prefix="c"
uri="http://java.sun.com/jsp/jstl/core"%> <%@taglib
uri="http://www.springframework.org/tags/form" prefix="form"%><%@ taglib
uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Courses - Admin - EduLearn</title>
    <link rel="stylesheet" href="/css/style.css" />
  </head>

  <body>
    <!-- header start -->
    <jsp:include page="../layout/header.jsp" />
    <!-- header end -->

    <div class="admin-shell">
      <div class="admin-layout">
        <!-- Sidebar start-->
        <jsp:include page="../layout/sidebar.jsp" />
        <!-- Sidebar end-->

        <main class="admin-main">
          <div class="admin-page-head">
            <div class="title-wrap">
              <h1>Courses</h1>
              <p>Review submissions and manage published courses.</p>
            </div>
          </div>

          <!-- Pending Review -->
          <section class="admin-panel">
            <div class="admin-panel-head">
              <h2 class="admin-panel-title">Pending Review</h2>
              <span class="admin-chip gray">${pendingCount} pending</span>
            </div>

            <div class="admin-table-wrapper">
              <table class="admin-table">
                <thead>
                  <tr>
                    <th>Course</th>
                    <th>Category</th>
                    <th>Submitted</th>
                    <th class="right">Actions</th>
                  </tr>
                </thead>
                <tbody>
                  <c:forEach var="pending" items="${pendingCourse}">
                    <tr>
                      <td>
                        <div class="admin-course-cell">
                          <div class="admin-course-thumb">                            
                            <img style="width: 100%;height: 100%; object-fit: fill;
                            display:block;border-radius: 6px;"
                            src="/images/courseThumbnail/${pending.thumbnailUrl}"
                            alt=""></div>
                          <div class="admin-course-name">
                            <b>${pending.courseTitle}</b>
                            <span
                              >${pending.account.fullname} -
                              ${pending.account.email}</span
                            >
                          </div>
                        </div>
                      </td>
                      <td>${pending.category.description}</td>
                      <td>2025-10-02 14:32</td>
                      <td class="right">
                        <a href="/admin/course/view/${pending.id}" class="admin-btn">View</a>
                        <form
                          action="/admin/course/approve/${pending.id}"
                          method="post"
                          style="display: inline"
                        >
                          <input
                            type="hidden"
                            name="${_csrf.parameterName}"
                            value="${_csrf.token}"
                          />
                          <button class="admin-btn primary" type="submit"
                          onclick="return confirm('Approve this course?')">
                            Approve
                          </button>
                        </form>
                        <form
                          action="/admin/course/reject/${pending.id}"
                          method="post"
                          style="display: inline"
                        >
                          <input
                            type="hidden"
                            name="${_csrf.parameterName}"
                            value="${_csrf.token}"
                          />
                        <button class="admin-btn danger" type="submit"
                        onclick="return confirm('Reject this course?')">
                          Reject
                        </button>
                        </form>
                      </td>
                    </tr>
                  </c:forEach>
                </tbody>
              </table>
            </div>
          </section>

          <!-- All Courses -->
          <section class="admin-panel admin-section">
            <h2 class="admin-section-title">All Courses</h2>

            <div class="admin-table-wrapper">
              <table class="admin-table">
                <thead>
                  <tr>
                    <th>Course</th>
                    <th>Course ID</th>
                    <th>Category</th>
                    <th>Flags</th>
                    <th>Status</th>
                    <th class="right">Actions</th>
                  </tr>
                </thead>
                <tbody>
                  <c:forEach var="course" items="${allCourse}">
                  <tr>
                    <td>
                      <div class="admin-course-cell">
                        <div class="admin-course-thumb">
                          <img style="width: 100%;height: 100%; object-fit: fill;
                            display:block;border-radius: 6px;"
                            src="/images/courseThumbnail/${course.thumbnailUrl}"
                            alt="">
                          </div>
                        <div class="admin-course-name">
                          <b>${course.courseTitle}</b>
                          <span>${course.account.fullname}</span>
                        </div>
                      </div>
                    </td>
                    <td>${course.id}</td>
                    <td>${course.category.description}</td>
                    <td><span class="admin-chip gray">None</span></td>
                    <td>
                      <span class="status-badge status-${course.status}"
                        >${course.status}</span
                      >
                    </td>
                    <td class="right">
                      <a href="/admin/course/view/${course.id}" class="admin-btn">View</a>
                      <c:choose>
                          <c:when test="${course.status == 'published'}">
                            <form
                              action="/admin/course/lock/${course.id}"
                              method="post"
                              style="display: inline"
                            >
                              <input
                                type="hidden"
                                name="${_csrf.parameterName}"
                                value="${_csrf.token}"
                              />
                              <button
                                type="submit"
                                class="admin-btn danger"
                                onclick="return confirm('Lock this course?')"
                              >
                                Lock
                              </button>
                            </form>
                          </c:when>
                          <c:otherwise>
                            <form
                              action="/admin/course/approve/${course.id}"
                              method="post"
                              style="display: inline"
                            >
                              <input
                                type="hidden"
                                name="${_csrf.parameterName}"
                                value="${_csrf.token}"
                              />
                              <button
                                type="submit"
                                class="admin-btn primary"
                                onclick="return confirm('Unlock this course?')"
                              >
                                Unlock
                              </button>
                            </form>
                          </c:otherwise>
                        </c:choose>
                    </td>
                  </tr>
                  </c:forEach>
                </tbody>
              </table>
            </div>
          </section>
        </main>
      </div>
    </div>
  </body>
</html>
