<%@page contentType="text/html" pageEncoding="UTF-8"%> <%@ taglib prefix="c"
uri="http://java.sun.com/jsp/jstl/core"%> <%@taglib
uri="http://www.springframework.org/tags/form" prefix="form"%>

<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Home Page</title>
    <link rel="stylesheet" href="/css/style.css" />
  </head>
  <body>
    <div class="main-content">
      <!-- header start -->
      <jsp:include page="../layout/header.jsp" />
      <!-- header end -->
      <!-- SIGN UP PAGE -->
      <main class="auth-page">
        <div class="auth-card">
          <h1 class="auth-title">Sign Up</h1>
          <form:form
            method="post"
            action="/register"
            modelAttribute="registerDTO"
          >
            <c:set var="errorPassword">
              <form:errors path="password" />
            </c:set>
            <c:set var="errorEmail">
              <form:errors path="email" />
            </c:set>
            <c:set var="errorConfirmPassword">
              <form:errors path="confirmPassword" />
            </c:set>
            <c:set var="errorFullname">
              <form:errors path="fullname" />
            </c:set>
            <!-- Full name -->
            <div class="auth-field">
              <label for="fullname">Full Name</label>
              <form:input
                id="fullname"
                type="text"
                placeholder="Enter your full name"
                path="fullname"
              />
            </div>
            ${errorFullname}
            <!-- Email -->
            <div class="auth-field">
              <label for="email">Email</label>
              <form:input
                id="email"
                type="email"
                placeholder="Enter your email"
                path="email"
              />
            </div>
            ${errorEmail}
            <!-- Password -->
            <div class="auth-field">
              <label for="password">Password</label>
              <div class="auth-input-with-icon">
                <form:input
                  id="password"
                  type="password"
                  placeholder="Create a password"
                  class="password"
                  path="password"
                />
                <button
                  class="auth-eye-btn"
                  type="button"
                  aria-label="Toggle password"
                >
                  👁
                </button>
              </div>
            </div>
            ${errorPassword}
            <!-- Confirm password -->
            <div class="auth-field">
              <label for="confirmPassword">Confirm Password</label>
              <div class="auth-input-with-icon">
                <form:input
                  id="confirmPassword"
                  type="password"
                  placeholder="Confirm your password"
                  class="password"
                  path="confirmPassword"
                />
                <button
                  class="auth-eye-btn"
                  type="button"
                  aria-label="Toggle password"
                >
                  👁
                </button>
              </div>
            </div>
            ${errorConfirmPassword}

            <!-- Create account button -->
            <button class="auth-submit-btn" type="submit">
              Create account
            </button>
          </form:form>
          <!-- Divider -->
          <div class="auth-divider">
            <span></span>
            <p>or</p>
            <span></span>
          </div>

          <!-- Bottom text -->
          <p class="auth-bottom-text">
            Already have an account?
            <a href="/login" class="auth-link">Log in</a>
          </p>
        </div>
      </main>
    </div>
    <!-- footer start -->
    <jsp:include page="../layout/footer.jsp" />
    <!-- footer end -->
  </body>
</html>
