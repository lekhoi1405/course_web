<%@page contentType="text/html" pageEncoding="UTF-8"%> <%@ taglib prefix="c"
uri="http://java.sun.com/jsp/jstl/core"%> <%@taglib
uri="http://www.springframework.org/tags/form" prefix="form"%><%@ taglib
uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Thanh toán - EduLearn</title>
    <link rel="stylesheet" href="/css/style.css" />
  </head>
  <body>
    <!-- header start -->
    <jsp:include page="../layout/header.jsp" />
    <!-- header end -->

    <div class="main-content">
      <div class="checkout-page">
        <!-- Header -->
        <div class="checkout-header-wrapper">
          <div class="checkout-header">
            <a href="MyCart.html" class="back-link">
              <img src="/images/myCart/icon_back.svg" alt="Back" />
            </a>
            <h1 class="checkout-title">Thanh toán</h1>
          </div>
        </div>

        <div class="checkout-container">
          <div class="checkout-content">
            <!-- Left Column -->
            <div class="checkout-left">
              <!-- Selected Courses -->
              <div class="checkout-courses-card">
                <h3 class="checkout-section-title">Khóa học đã chọn</h3>

                <c:forEach var="tutor" items="${list}">
                  <!-- Instructor Group -->
                  <div class="instructor-group">
                    <div class="instructor-info">
                      <img
                        src="/images/myCart/container_avt.svg"
                        alt="Avatar"
                        class="instructor-avatar"
                      />
                      <span class="instructor-name">${tutor.key}</span>
                    </div>
                    <c:forEach var="course" items="${tutor.value}">
                      <div class="checkout-course-item">
                        <div class="checkout-course-thumbnail">
                          <div class="checkout-thumbnail-placeholder">
                            <img style="width: 100%;height: 100%; object-fit: fill;
                            display:block;border-radius: 6px;"
                            src="/images/courseThumbnail/${course.thumbnailUrl}"
                            alt="">
                          </div>
                        </div>
                        <div class="checkout-course-info">
                          <h4 class="checkout-course-title">
                            ${course.courseTitle}
                          </h4>
                          <div class="checkout-course-price">
                            <span class="checkout-current-price"
                              ><fmt:formatNumber
                                value="${course.originalPrice}"
                                type="number"
                              />đ</span
                            >
                          </div>
                        </div>
                      </div>
                    </c:forEach>
                  </div>
                </c:forEach>
                <!-- Subtotal -->
                <div class="checkout-subtotal">
                  <span class="subtotal-label">Tạm tính:</span>
                  <span class="subtotal-value"
                    ><fmt:formatNumber value="${total}" type="number" />đ</span
                  >
                </div>
              </div>

              <!-- Voucher Section -->
              <div class="checkout-voucher-card">
                <div class="voucher-header">
                  <img
                    src="/images/myCart/container_voucher.svg"
                    alt="Voucher"
                    class="voucher-icon"
                  />
                  <span class="voucher-title">Mã giảm giá</span>
                </div>

                <!-- Voucher Input -->
  
            <c:if test="${total == totalAfterDiscount}">
                <form
                    action="/client/apply/promotion"
                    method="post"
                    style="display: block"
                  ><div class="voucher-input-group" id="voucherInputGroup">
                  <input
                    type="text"
                    class="voucher-input"
                    id="voucherInput"
                    placeholder="Nhập mã voucher"
                    name ="code"
                  />
                    <input
                      type="hidden"
                      name="${_csrf.parameterName}"
                      value="${_csrf.token}"
                    />
                  <button class="voucher-apply-btn" id="voucherApplyBtn">
                    Áp dụng
                  </button>
                  </div>
                </form>         
            </c:if>
                <c:if test="${total > totalAfterDiscount}">
                  <!-- Voucher Applied (hidden by default) -->
                  <div
                    class="voucher-applied"
                    id="voucherApplied"
                  >
                    <div class="voucher-applied-header">
                      <div class="voucher-applied-info">
                        <span class="voucher-status">
                          <svg
                            class="voucher-status-icon"
                            viewBox="0 0 24 24"
                            fill="none"
                            stroke="currentColor"
                            stroke-width="2"
                          >
                            <path d="M20 6L9 17l-5-5" />
                          </svg>
                          Đã áp dụng
                        </span>
                      </div>
                    </div>
                    <p
                      class="voucher-applied-discount"
                      id="appliedVoucherDiscount"
                    >
                      Giảm <fmt:formatNumber value="${discount}" type="number" />đ 
                    </p>
                  </div>
                </c:if>
              </div>

            </div>

            <!-- Right Column - Payment Summary -->
            <div class="checkout-right">
              <div class="checkout-summary-card">
                <h3 class="summary-title">Chi tiết thanh toán</h3>

                <div class="summary-row">
                  <span class="summary-label">Tổng tiền:</span>
                  <span class="summary-value" id="summarySubtotal"><fmt:formatNumber value="${total}" type="number" />đ</span>
                </div>

                <div class="summary-row">
                  <span class="summary-label">Giảm giá:</span>
                  <span class="summary-value discount" id="summaryDiscount"
                    ><fmt:formatNumber value="${discount}" type="number" />đ</span
                  >
                </div>

                <div class="summary-divider"></div>

                <div class="summary-row total">
                  <span class="summary-label">Tổng thanh toán:</span>
                  <span class="summary-value total-price" id="summaryTotal"
                    ><fmt:formatNumber value="${totalAfterDiscount}" type="number" />đ</span
                  >
                </div>

              <form action="/client/payment/pay" method="POST">
              <button class="btn-pay">Thanh toán</button>
              <input
                  type="hidden"
                  name="${_csrf.parameterName}"
                  value="${_csrf.token}"
                />
              </form>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- footer start -->
    <jsp:include page="../layout/footer.jsp" />
    <!-- footer end -->
  </body>
</html>
<c:if test="${not empty error}">
  <script>
    alert("${error}");
  </script>
</c:if>

<c:if test="${not empty message}">
  <script>
    alert("voucher valid");
  </script>
</c:if>