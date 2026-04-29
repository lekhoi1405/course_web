<%@page contentType="text/html" pageEncoding="UTF-8"%> <%@ taglib prefix="c"
uri="http://java.sun.com/jsp/jstl/core"%> <%@taglib
uri="http://www.springframework.org/tags/form" prefix="form"%><%@ taglib
uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Create Voucher - Admin - EduLearn</title>
    <link rel="stylesheet" href="/css/style.css" />
  </head>

  <body>
    <!-- header start -->
    <jsp:include page="../layout/header.jsp" />
    <!-- header end -->

    <div class="admin-shell">
      <div class="admin-layout">
        <!-- header start -->
        <jsp:include page="../layout/sidebar.jsp" />
        <!-- header end -->
        <form:form
          action="/admin/promotion/create"
          method="post"
          modelAttribute="coupon"
        >
          <main class="admin-main">
            <div class="admin-page-head">
              <div class="title-wrap">
                <h1>Create New Voucher</h1>
                <p>Create and manage discount vouchers for your platform.</p>
              </div>
            </div>

            <section class="admin-panel">
              <div class="top-actions">
                <a class="admin-btn" href="/admin/promotion">Back</a>
                <button class="admin-btn primary" id="btnCreate" type="submit">
                  Create Voucher
                </button>
              </div>
              <div class="voucher-wrap">
                <!-- LEFT: form -->
                <div class="voucher-card">
                  <div class="voucher-section-title">
                    <span class="dot">📌</span> Basic Information
                  </div>

                  <div class="voucher-grid">
                    <div class="field">
                      <label for="vName">Voucher Name</label>
                      <form:input
                        id="vName"
                        type="text"
                        placeholder="e.g.
                      Welcome Discount"
                        path="couponName"
                      />
                    </div>
                  </div>

                  <div class="voucher-grid">
                    <div class="field">
                      <label for="vCode">Voucher Code</label>
                      <form:input
                        id="vCode"
                        type="text"
                        placeholder="e.g. WELCOME10"
                        path="couponUniqueCode"
                      />
                      <div class="helper">Use uppercase letters & numbers.</div>
                    </div>
                  </div>

                  <div class="voucher-grid one" style="margin-top: 10px">
                    <div class="field">
                      <label for="vDesc">Description</label>
                      <form:textarea
                        id="vDesc"
                        placeholder="Optional description..."
                        path="coupon_des"
                      />
                    </div>
                  </div>

                  <div style="height: 14px"></div>

                  <div class="voucher-section-title">
                    <span class="dot">💸</span> Discount Details
                  </div>

                  <div class="voucher-grid">
                    <div class="field">
                      <label for="vPercent">Discount Percentage</label>
                      <form:input
                        id="vPercent"
                        type="number"
                        min="1"
                        max="100"
                        value="10"
                        path="discountPercent"
                      />
                    </div>
                    <div class="field">
                      <label for="vMin">Minimum Purchase</label>
                      <form:input
                        id="vMin"
                        type="number"
                        min="0"
                        value="0"
                        path="minPurchase"
                      />
                    </div>
                  </div>

                  <div class="voucher-grid">
                    <div class="field">
                      <label for="vMaxDiscount">Maximum Discount</label>
                      <form:input
                        id="vMaxDiscount"
                        type="number"
                        min="0"
                        value="0"
                        path="maxDiscount"
                      />
                    </div>
                    <div class="field">
                      <label for="vLimit">Maximum Uses</label>
                      <form:input
                        id="vLimit"
                        type="number"
                        min="1"
                        value="200"
                        path="maxUser"
                      />
                    </div>
                  </div>

                  <div style="height: 14px"></div>

                  <div class="voucher-section-title">
                    <span class="dot">🗓</span> Validity Period
                  </div>

                  <div class="voucher-grid">
                    <div class="field">
                      <label for="vStart">Start Date</label>
                      <form:input id="vStart" type="date" path="start_date" />
                    </div>
                    <div class="field">
                      <label for="vEnd">End Date</label>
                      <form:input id="vEnd" type="date" path="end_date" />
                    </div>
                  </div>
                </div>
              </div>
            </section>
          </main>
        </form:form>
      </div>
    </div>
  </body>
</html>
