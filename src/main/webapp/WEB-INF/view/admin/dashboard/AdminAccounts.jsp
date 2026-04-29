<%@page contentType="text/html" pageEncoding="UTF-8"%> <%@ taglib prefix="c"
uri="http://java.sun.com/jsp/jstl/core"%> <%@taglib
uri="http://www.springframework.org/tags/form" prefix="form"%><%@ taglib
uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Accounts - Admin - EduLearn</title>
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
              <h1>Accounts</h1>
              <p>Manage user accounts and permissions.</p>
            </div>
          </div>

          <section class="admin-panel">
            <div class="admin-table-wrapper">
              <table class="admin-table">
                <thead>
                  <tr>
                    <th>User</th>
                    <th>User ID</th>
                    <th>Status</th>
                    <th>Created</th>
                    <th class="center">Lock/Unlock</th>
                    <th class="right">Action</th>
                  </tr>
                </thead>
                <tbody>
                  <c:forEach var="account" items="${list}">
                    <tr>
                      <td>
                        <div class="admin-cell-user">
                          <div class="admin-avatar">
                            <img
                              src="/images/userHeader/user_avt.svg"
                              alt="Avatar"
                            />
                          </div>
                          <div class="admin-user-meta">
                            <b>${account.fullname}</b>
                            <span>${account.email}</span>
                          </div>
                        </div>
                      </td>
                      <td>${account.id}</td>
                      <td>
                        <span
                          class="status-badge ${account.status ? 'status-active' : 'status-locked'}"
                          >${account.status ? 'active' : 'locked'}</span
                        >
                      </td>
                      <td>${account.created_date}</td>
                      <td class="center">
                        <c:choose>
                          <c:when test="${account.status}">
                            <form
                              action="/admin/account/lock/${account.id}"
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
                                class="admin-btn"
                                onclick="return confirm('Lock this user?')"
                              >
                                Lock
                              </button>
                            </form>
                          </c:when>
                          <c:otherwise>
                            <form
                              action="/admin/account/unlock/${account.id}"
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
                                onclick="return confirm('Unlock this user?')"
                              >
                                Unlock
                              </button>
                            </form>
                          </c:otherwise>
                        </c:choose>
                      </td>
                      <td class="right">
                        <a
                          class="admin-btn"
                          href="/admin/account/profile/${account.id}"
                          >View profile</a
                        >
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
