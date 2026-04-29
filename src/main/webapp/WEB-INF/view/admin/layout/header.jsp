<header class="header">
  <div class="container header-inner no-textAlign">
    <div class="brand">
      <a
        href="/admin"
        style="
          display: flex;
          align-items: center;
          text-decoration: none;
          color: inherit;
          gap: 10px;
        "
      >
        <div class="logo">
          <img src="/images/logo.svg" alt="EduLearn" />
        </div>
        <div class="name-brand">EduLearn</div>
      </a>
    </div>

    <div class="actions">
      <div class="user-menu">
        <div class="user-profile-wrapper">
          <button
            class="user-profile"
            id="userMenuBtn"
            aria-expanded="false"
            aria-haspopup="true"
          >
            <img
              src="/images/userHeader/user_avt.svg"
              alt="User Avatar"
              class="user-avatar-img"
            />
            <img
              src="/images/userHeader/icon_down.svg"
              alt="Dropdown"
              class="user-dropdown-icon"
            />
          </button>

          <div class="user-menu-dropdown" id="userMenuDropdown">
            <ul class="user-menu-list">
              <li class="user-menu-item">
                <a href="/client/profile" class="user-menu-link">
                  <img
                    src="/images/userMenu/icon_profile.svg"
                    alt="Profile"
                    class="user-menu-icon"
                  />
                  <div class="user-menu-text">
                    <span class="user-menu-label">My Profile</span>
                    <span class="user-menu-desc">View and edit profile</span>
                  </div>
                </a>
              </li>

              <li class="user-menu-item">
                <form
                  action="/logout"
                  method="post"
                  style="margin: 0; width: 100%"
                >
                  <input
                    type="hidden"
                    name="${_csrf.parameterName}"
                    value="${_csrf.token}"
                  />

                  <button
                    type="submit"
                    class="user-menu-link btn-logout-reset"
                    style="
                      width: 100%;
                      text-align: left;
                      background: none;
                      border: none;
                      cursor: pointer;
                    "
                  >
                    <img
                      src="/images/userMenu/icon_logOut.svg"
                      alt="Logout"
                      class="user-menu-icon"
                    />
                    <div class="user-menu-text">
                      <span class="user-menu-label" style="color: #dc3545"
                        >Logout</span
                      >
                      <span class="user-menu-desc"
                        >Sign out of your account</span
                      >
                    </div>
                  </button>
                </form>
              </li>
            </ul>
          </div>
        </div>
      </div>
    </div>
  </div>
</header>
<script>
  document.addEventListener("DOMContentLoaded", function () {
    // --- 1. NOTIFICATION LOGIC ---
    const openBtn = document.getElementById("openNotiBtn");
    const closeBtn = document.getElementById("closeNotiBtn");
    const overlay = document.getElementById("notiOverlay");
    const panel = document.getElementById("notiPanel");

    function openPanel() {
      if (panel) panel.classList.add("show");
      if (overlay) overlay.classList.add("show");
      if (openBtn) openBtn.setAttribute("aria-expanded", "true");
    }

    function closePanel() {
      if (panel) panel.classList.remove("show");
      if (overlay) overlay.classList.remove("show");
      if (openBtn) openBtn.setAttribute("aria-expanded", "false");
    }

    // Kiểm tra tồn tại trước khi addEventListener
    if (openBtn && panel) {
      openBtn.addEventListener("click", (e) => {
        e.stopPropagation();
        panel.classList.contains("show") ? closePanel() : openPanel();
      });
    }

    if (closeBtn) closeBtn.addEventListener("click", closePanel);
    if (overlay) overlay.addEventListener("click", closePanel);

    document.addEventListener("keydown", (e) => {
      if (e.key === "Escape") closePanel();
    });

    if (panel) {
      panel.addEventListener("click", (e) => {
        const item = e.target.closest(".noti-item.unread");
        if (!item) return;
        item.classList.remove("unread");
        item.querySelector(".noti-dot")?.remove();
      });
    }

    // --- 2. USER MENU DROPDOWN LOGIC ---
    const userMenuBtn = document.getElementById("userMenuBtn");
    const userMenuDropdown = document.getElementById("userMenuDropdown");

    if (userMenuBtn && userMenuDropdown) {
      userMenuBtn.addEventListener("click", (e) => {
        e.stopPropagation();
        const isOpen = userMenuDropdown.classList.contains("show");
        userMenuDropdown.classList.toggle("show");
        userMenuBtn.setAttribute("aria-expanded", !isOpen);
      });

      document.addEventListener("click", (e) => {
        if (
          !userMenuDropdown.contains(e.target) &&
          !userMenuBtn.contains(e.target)
        ) {
          userMenuDropdown.classList.remove("show");
          userMenuBtn.setAttribute("aria-expanded", "false");
        }
      });

      document.addEventListener("keydown", (e) => {
        if (e.key === "Escape" && userMenuDropdown.classList.contains("show")) {
          userMenuDropdown.classList.remove("show");
          userMenuBtn.setAttribute("aria-expanded", "false");
        }
      });
    }
  });
</script>
