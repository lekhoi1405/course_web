<%@page contentType="text/html" pageEncoding="UTF-8"%> <%@ taglib prefix="c"
uri="http://java.sun.com/jsp/jstl/core"%> <%@taglib
uri="http://www.springframework.org/tags/form" prefix="form"%><%@ taglib
uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Promotions - Admin - EduLearn</title>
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

        <!-- Main -->
        <main class="admin-main">
          <div class="admin-page-head">
            <div class="title-wrap">
              <h1>Promotions</h1>
              <p>Manage promotional vouchers and discount codes</p>
            </div>
          </div>

          <section class="admin-panel">
            <!-- Controls -->
            <div class="tutor-controls" style="margin-bottom: 14px">
              <a
                class="admin-btn primary"
                style="margin-left: auto"
                href="/admin/promotion/create"
              >
                Create Voucher
              </a>
            </div>

            <!-- Table -->
            <div class="admin-table-wrapper">
              <table class="admin-table" id="promoTable">
                <thead>
                  <tr>
                    <th>Voucher Code</th>
                    <th>Discount</th>
                    <th>Usage</th>
                    <th>Valid Period</th>
                    <th>Status</th>
                    <th class="right">Actions</th>
                  </tr>
                </thead>

                <tbody id="promoTbody">
                  <c:forEach var="entry" items="${couponMap}">
                    <tr
                      data-code="${entry.key.couponName}"
                      data-status="active"
                    >
                      <td>
                        <b>${entry.key.couponName}</b>
                      </td>
                      <td>${entry.key.discountPercent}%</td>
                      <td>${entry.value} / ${entry.key.maxUser}</td>
                      <td>${entry.key.start_date} → ${entry.key.end_date}</td>
                      <td>
                        <span class="status-badge status-${entry.key.status}"
                          >${entry.key.status}</span
                        >
                      </td>
                      <td class="right">
                        <div class="admin-actions">
                          <form
                            action="/admin/promotion/active/${entry.key.id}"
                            method="post"
                            style="display: inline"
                          >
                            <input
                              type="hidden"
                              name="${_csrf.parameterName}"
                              value="${_csrf.token}"
                            />
                            <button
                              class="admin-icon-btn danger btn-delete"
                              type="submit"
                              title="active"
                            >
                              ✔
                            </button>
                          </form>
                        </div>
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
<c:if test="${not empty error}">
  <script>
    alert("${error}");
  </script>
</c:if>

<c:if test="${not empty success}">
  <script>
    alert("${success}");
  </script>
</c:if>
