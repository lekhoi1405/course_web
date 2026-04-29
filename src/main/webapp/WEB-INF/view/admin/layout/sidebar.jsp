<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %> <%@page
contentType="text/html" pageEncoding="UTF-8"%>
<aside class="admin-sidebar">
  <nav class="admin-side-nav">
    <a
      class="admin-side-link admin-side-link ${activePage == 'account' ? 'active' : ''}"
      href="/admin"
    >
      <span class="admin-side-icon">
        <svg width="18" height="18" viewBox="0 0 24 24" fill="none">
          <path
            d="M16 11c1.66 0 3-1.34 3-3S17.66 5 16 5s-3 1.34-3 3 1.34 3 3 3Zm-8 0c1.66 0 3-1.34 3-3S9.66 5 8 5 5 6.34 5 8s1.34 3 3 3Zm0 2c-2.33 0-7 1.17-7 3.5V20h14v-3.5C15 14.17 10.33 13 8 13Zm8 0c-.29 0-.62.02-.97.05 1.16.84 1.97 1.95 1.97 3.45V20h6v-3.5c0-2.33-4.67-3.5-7-3.5Z"
            fill="currentColor"
          />
        </svg>
      </span>
      Accounts
    </a>

    <a
      class="admin-side-link admin-side-link ${activePage == 'course' ? 'active' : ''}"
      href="/admin/course"
    >
      <span class="admin-side-icon">
        <svg width="18" height="18" viewBox="0 0 24 24" fill="none">
          <path
            d="M4 6.5V19c0 .55.45 1 1 1h14v-2H6V6.5h13V4H5c-.55 0-1 .45-1 1v1.5Zm16 1H8c-.55 0-1 .45-1 1v11c0 .55.45 1 1 1h12c.55 0 1-.45 1-1v-11c0-.55-.45-1-1-1Zm-1 4h-4v-2h4v2Z"
            fill="currentColor"
          />
        </svg>
      </span>
      Courses
    </a>

    <a
      class="admin-side-link ${activePage == 'promotion' ? 'active' : ''}"
      href="/admin/promotion"
    >
      <span class="admin-side-icon">
        <svg width="18" height="18" viewBox="0 0 24 24" fill="none">
          <path
            d="M12 2l3 7h7l-5.5 4 2 7L12 16l-6.5 4 2-7L2 9h7l3-7Z"
            fill="currentColor"
          />
        </svg>
      </span>
      Promotions
    </a>
  </nav>
</aside>
