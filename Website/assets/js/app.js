// Donor data loaded from Django API
let donorDirectory = [];
const DONOR_RESULTS_PAGE_SIZE = 10;
fetch("/api/donors/")
  .then(res => res.json())
  .then(data => {
    donorDirectory = data.donors || [];
    // Re-run any active donor search after data loads
    document.querySelectorAll("[data-donor-search]").forEach(form => {
      if (form.dataset.autoload === "true") {
        const targetId = form.dataset.results;
        const target = targetId ? document.getElementById(targetId) : null;
        if (target) {
          renderDonorResults(target, donorDirectory);
        }
      }
    });
  })
  .catch(() => { donorDirectory = []; });


const navigation = {
  public: [
    { page: "home", label: "Home", href: "/" },
    { page: "about", label: "About", href: "/about" },
    { page: "login", label: "Login", href: "/login" },
    { page: "register", label: "Register", href: "/register" }
  ],
  admin: [
    { page: "admin-dashboard", label: "Dashboard", href: "/admin/dashboard/", icon: "fa-chart-line" },
    { page: "admin-users", label: "Users", href: "/admin/users/", icon: "fa-users" },
    { page: "admin-banks", label: "Blood Banks", href: "/admin/blood-banks/", icon: "fa-hospital" },
    { page: "admin-stock", label: "Stock", href: "/admin/stock/", icon: "fa-droplet" },
    { page: "admin-requests", label: "Requests", href: "/admin/requests/", icon: "fa-triangle-exclamation" }
  ],
  donor: [
    { page: "donor-dashboard", label: "Dashboard", href: "/donor/dashboard/", icon: "fa-house-medical" },
    { page: "donor-profile", label: "Profile", href: "/donor/profile/", icon: "fa-id-card" },
    { page: "donor-history", label: "Donation History", href: "/donor/donation-history/", icon: "fa-hand-holding-droplet" }
  ],
  finder: [
    { page: "finder-dashboard", label: "Dashboard", href: "/finder/dashboard/", icon: "fa-gauge-high" },
    { page: "finder-create", label: "Create Request", href: "/finder/create-request/", icon: "fa-file-medical" },
    { page: "finder-track", label: "Track Request", href: "/finder/track-request/", icon: "fa-route" }
  ]
};

const sidebarNotes = {
  admin: {
    title: "Emergency coordination",
    text: "Keep O- and AB- units visible for overnight shortages and cross-city routing.",
    image:
      "https://images.unsplash.com/photo-1579684385127-1ef15d508118?auto=format&fit=crop&w=900&q=80"
  },
  donor: {
    title: "You are saving lives",
    text: "Update your health profile often so matching hospitals can respond faster.",
    image:
      "https://images.unsplash.com/photo-1584515933487-779824d29309?auto=format&fit=crop&w=900&q=80"
  },
  finder: {
    title: "Urgent support line",
    text: "Use verified hospital contacts and donor matching for time-sensitive transfusions.",
    image:
      "https://images.unsplash.com/photo-1628771065518-0d82f1938462?auto=format&fit=crop&w=900&q=80"
  }
};

const notifications = window.LifeDropData?.notifications || [];

const roleProfiles = {
  admin: { name: "Admin User", role: "LifeDrop Admin", avatar: "https://api.dicebear.com/9.x/initials/svg?seed=Admin" },
  donor: { name: "Donor User", role: "LifeDrop Donor", avatar: "https://api.dicebear.com/9.x/initials/svg?seed=Donor" },
  finder: { name: "Finder User", role: "LifeDrop Finder", avatar: "https://api.dicebear.com/9.x/initials/svg?seed=Finder" }
};

document.addEventListener("DOMContentLoaded", () => {
  const theme = localStorage.getItem("theme") || "dark";
  if (theme === "light") {
    document.documentElement.classList.add("light-theme");
  } else {
    document.documentElement.classList.remove("light-theme");
  }

  renderPublicNav();
  renderSiteFooter();
  renderSidebar();
  renderTopbar();
  wireMobileNavigation();
  wireSidebarToggle();
  wireDropdowns();
  wireModals();
  wireValidation();
  wireStatusFilters();
  wireDonorSearch();
  wireRegistrationRoleFields();
  wireAvailabilityToggles();
  wireImagePreviews();
  wireTrackBoard();
  renderCharts();
  setCurrentYear();
  initScrollAnimations();
  initGlobal3D();
  wireUserDetails();
});

function rootPath() {
  return document.body.dataset.root || ".";
}

function linkTo(path) {
  const cleanRoot = rootPath().replace(/\/+$/, "");
  const cleanPath = String(path || "").replace(/^\/+/, "");
  return `/${[cleanRoot, cleanPath].filter(Boolean).join("/")}`.replace(/\/{2,}/g, "/");
}

function currentPage() {
  return document.body.dataset.page || "";
}

function getDashboardUrl(role) {
  const r = (role || "").trim().toLowerCase();
  if (r === 'admin') return '/admin/dashboard/';
  if (r === 'donor') return '/donor/dashboard/';
  if (r === 'finder') return '/finder/dashboard/';
  return '/';
}

window.toggleThemeGlobal = function() {
  const currentTheme = localStorage.getItem("theme") || "dark";
  const newTheme = currentTheme === "light" ? "dark" : "light";
  localStorage.setItem("theme", newTheme);
  
  if (newTheme === "light") {
    document.documentElement.classList.add("light-theme");
  } else {
    document.documentElement.classList.remove("light-theme");
  }
  
  renderPublicNav();
  renderTopbar();
};

function renderPublicNav() {
  const target = document.querySelector("[data-public-nav]");
  if (!target) {
    return;
  }

  const page = currentPage();
  const isAuthenticated = document.body.dataset.userAuthenticated === "true";
  const userRole = document.body.dataset.userRole || "";
  const userName = document.body.dataset.userName || "";

  const theme = localStorage.getItem("theme") || "dark";
  const themeIcon = theme === "light" ? "fa-moon" : "fa-sun";
  const themeTitle = theme === "light" ? "Switch to Dark Theme" : "Switch to Light Theme";

  const themeToggleHtml = `
    <button class="icon-button theme-toggle-btn" type="button" aria-label="Toggle theme" title="${themeTitle}" onclick="toggleThemeGlobal()">
      <i class="fa-solid ${themeIcon}"></i>
    </button>
  `;

  let linksToRender = [...navigation.public];
  let navActionsHtml = "";

  if (isAuthenticated) {
    linksToRender = linksToRender.filter(item => item.page !== "login" && item.page !== "register");

    navActionsHtml = `
      <span class="nav-user-greeting" style="margin-right: 1rem; font-size: 0.9rem; color: rgba(255,255,255,0.76); align-self: center;">
        Hello, <strong style="color: #ffffff;">${userName}</strong>
      </span>
      <a class="btn btn-secondary btn-small" href="${getDashboardUrl(userRole)}">
        <i class="fa-solid fa-gauge-high"></i> Dashboard
      </a>
      ${themeToggleHtml}
      <a class="btn btn-primary btn-small" href="${linkTo("/logout")}">Sign out</a>
    `;
  } else {
    navActionsHtml = `
      <a class="btn btn-secondary btn-small" href="${linkTo("/login")}">Secure Login</a>
      <a class="btn btn-primary btn-small" href="${linkTo("/register")}">Join as Donor/Finder</a>
      ${themeToggleHtml}
    `;
  }

  const navLinks = linksToRender
    .map(
      (item) => `
        <a class="nav-link ${item.page === page ? "active" : ""}" href="${linkTo(item.href)}">
          ${item.label}
        </a>
      `
    )
    .join("");

  target.innerHTML = `
    <nav class="public-nav">
      <div class="container nav-inner">
        <a class="brand" href="${linkTo("/")}">
          <span class="brand-mark"><i class="fa-solid fa-droplet"></i></span>
          <span class="brand-copy">
            LifeDrop — Every Drop Gives Hope.
            <small>Hospital-grade donor coordination</small>
          </span>
        </a>
        <button class="mobile-nav-toggle" type="button" data-mobile-nav-toggle aria-label="Open navigation">
          <i class="fa-solid fa-bars"></i>
        </button>
        <div class="nav-links" data-mobile-nav>
          ${navLinks}
        </div>
        <div class="nav-actions" style="display: flex; gap: 0.75rem; align-items: center;">
          ${navActionsHtml}
        </div>
      </div>
    </nav>
  `;
}

function renderSiteFooter() {
  const target = document.querySelector("[data-site-footer]");
  if (!target) {
    return;
  }

  target.innerHTML = `
    <footer class="site-footer">
      <div class="container footer-grid">
        <div>
          <a class="brand" href="${linkTo("/")}">
            <span class="brand-mark"><i class="fa-solid fa-heart-pulse"></i></span>
            <span class="brand-copy">
              LifeDrop — Every Drop Gives Hope.
              <small>Responsive care coordination platform</small>
            </span>
          </a>
          <p class="muted" style="margin-top: 1rem;">
            Designed for hospitals, volunteer donors, and families who need a fast, trusted blood request workflow.
          </p>
        </div>
        <div>
          <h4>Quick Links</h4>
          <ul class="footer-links">
            <li><a href="${linkTo("/about")}">About LifeDrop</a></li>
            <li><a href="${linkTo("/register")}">Become a donor</a></li>
            <li><a href="${linkTo("/finder/create-request/")}">Create blood request</a></li>
            <li><a href="${linkTo("/login")}">Account login</a></li>
          </ul>
        </div>
        <div>
          <h4>Support</h4>
          <ul class="contact-list">
            <li><i class="fa-solid fa-phone-volume"></i> +92 300 111 2024</li>
            <li><i class="fa-solid fa-location-dot"></i> Central Blood Coordination Desk</li>
            <li><i class="fa-solid fa-clock"></i> 24/7 emergency request support</li>
            <li><i class="fa-solid fa-calendar-check"></i> <span data-current-year></span> LifeDrop network</li>
          </ul>
        </div>
      </div>
    </footer>
  `;
}

function renderSidebar() {
  const target = document.querySelector("[data-dashboard-sidebar]");
  const role = document.body.dataset.role;

  if (!target || !role || !navigation[role]) {
    return;
  }

  const page = currentPage();
  const links = navigation[role]
    .map(
      (item) => `
        <a class="sidebar-link ${item.page === page ? "active" : ""}" href="${linkTo(item.href)}">
          <i class="fa-solid ${item.icon}"></i>
          <span>${item.label}</span>
        </a>
      `
    )
    .join("");

  const note = sidebarNotes[role];

  target.innerHTML = `
    <div class="sidebar-brand">
      <a class="brand" href="/">
        <span class="brand-mark"><i class="fa-solid fa-droplet"></i></span>
        <span class="brand-copy">
          LifeDrop
          <small>${role.charAt(0).toUpperCase() + role.slice(1)} portal</small>
        </span>
      </a>
    </div>
    <nav class="sidebar-nav">
      ${links}
    </nav>
    <div class="sidebar-note">
      <img src="${note.image}" alt="${note.title}" />
      <strong>${note.title}</strong>
      <p style="margin: 0.35rem 0 0; color: rgba(255,255,255,0.76);">${note.text}</p>
    </div>
  `;
}

function renderTopbar() {
  const target = document.querySelector("[data-dashboard-topbar]");
  const role = document.body.dataset.role;

  if (!target || !role) {
    return;
  }

  const profile = {
    ...(roleProfiles[role] || roleProfiles.donor),
    name: document.body.dataset.userName || roleProfiles[role]?.name || "LifeDrop User",
    role: role === "admin" ? "LifeDrop Admin" : role === "finder" ? "Request Finder" : "Blood Donor",
    avatar: `https://api.dicebear.com/9.x/initials/svg?seed=${encodeURIComponent(document.body.dataset.userName || role || "LifeDrop")}`,
  };
  const title = document.body.dataset.pageTitle || "Dashboard";
  const description = document.body.dataset.pageDescription || "Monitor operations in real time.";
  const notificationItems = notifications.length
    ? notifications.map(
        (item) => `
        <div class="dropdown-item">
          <i class="fa-solid fa-bell"></i>
          <div>
            <strong>${item.title}</strong>
            <div class="muted">${item.text}</div>
          </div>
        </div>
      `
      ).join("")
    : `
        <div class="dropdown-item">
          <i class="fa-solid fa-database"></i>
          <div>
            <strong>No new alerts</strong>
            <div class="muted">Important request and stock updates will appear here.</div>
          </div>
        </div>
      `;

  const theme = localStorage.getItem("theme") || "dark";
  const themeIcon = theme === "light" ? "fa-moon" : "fa-sun";
  const themeTitle = theme === "light" ? "Switch to Dark Theme" : "Switch to Light Theme";

  const themeToggleHtml = `
    <button class="icon-button theme-toggle-btn" type="button" aria-label="Toggle theme" title="${themeTitle}" onclick="toggleThemeGlobal()">
      <i class="fa-solid ${themeIcon}"></i>
    </button>
  `;

  target.innerHTML = `
    <div class="topbar">
      <div class="topbar-inner">
        <div class="topbar-copy">
          <button class="sidebar-toggle" type="button" data-sidebar-toggle aria-label="Open sidebar">
            <i class="fa-solid fa-bars-staggered"></i>
          </button>
          <h1>${title}</h1>
          <p>${description}</p>
        </div>
        <div class="topbar-actions">
          <div class="topbar-search">
            <i class="fa-solid fa-magnifying-glass"></i>
            <input type="search" placeholder="Search donors, requests, or hospitals" />
          </div>
          ${themeToggleHtml}
          <div class="dropdown" data-dropdown>
            <button class="icon-button" type="button" data-dropdown-trigger aria-label="Notifications">
              <i class="fa-solid fa-bell"></i>
              ${notifications.length ? '<span class="dot"></span>' : ""}
            </button>
            <div class="dropdown-menu">
              ${notificationItems}
            </div>
          </div>
          <div class="dropdown" data-dropdown>
            <button class="user-pill" type="button" data-dropdown-trigger aria-label="User menu">
              <img src="${profile.avatar}" alt="${profile.name}" />
              <span>
                <strong>${profile.name}</strong>
                <small style="display:block; color: var(--muted);">${profile.role}</small>
              </span>
            </button>
            <div class="dropdown-menu">
              <a class="dropdown-item" href="${linkTo("/logout")}">
                <i class="fa-solid fa-arrow-right-to-bracket"></i>
                <div>
                  <strong>Sign out</strong>
                  <div class="muted">Sign out of your account</div>
                </div>
              </a>
              <a class="dropdown-item" href="${linkTo("/")}">
                <i class="fa-solid fa-house-medical"></i>
                <div>
                  <strong>Return to website</strong>
                  <div class="muted">Open the public landing page</div>
                </div>
              </a>
            </div>
          </div>
        </div>
      </div>
    </div>
  `;
}

function wireMobileNavigation() {
  const button = document.querySelector("[data-mobile-nav-toggle]");
  const nav = document.querySelector("[data-mobile-nav]");

  if (!button || !nav) {
    return;
  }

  button.addEventListener("click", () => {
    nav.classList.toggle("is-open");
  });
}

function wireSidebarToggle() {
  const button = document.querySelector("[data-sidebar-toggle]");

  if (!button) {
    return;
  }

  button.addEventListener("click", () => {
    document.body.classList.toggle("sidebar-open");
  });
}

function wireDropdowns() {
  document.querySelectorAll("[data-dropdown]").forEach((dropdown) => {
    const trigger = dropdown.querySelector("[data-dropdown-trigger]");
    if (!trigger) {
      return;
    }

    trigger.addEventListener("click", (event) => {
      event.stopPropagation();
      document.querySelectorAll("[data-dropdown].is-open").forEach((openDropdown) => {
        if (openDropdown !== dropdown) {
          openDropdown.classList.remove("is-open");
        }
      });
      dropdown.classList.toggle("is-open");
    });
  });

  document.addEventListener("click", (event) => {
    if (!event.target.closest("[data-dropdown]")) {
      document.querySelectorAll("[data-dropdown].is-open").forEach((dropdown) => {
        dropdown.classList.remove("is-open");
      });
    }
  });
}

function wireModals() {
  document.querySelectorAll("[data-modal-open]").forEach((button) => {
    button.addEventListener("click", () => {
      const modal = document.getElementById(button.dataset.modalOpen);
      if (modal) {
        modal.classList.add("is-open");
      }
    });
  });

  document.querySelectorAll("[data-modal-close]").forEach((button) => {
    button.addEventListener("click", () => {
      const modal = button.closest(".modal");
      if (modal) {
        modal.classList.remove("is-open");
      }
    });
  });

  document.querySelectorAll(".modal").forEach((modal) => {
    modal.addEventListener("click", (event) => {
      if (event.target === modal) {
        modal.classList.remove("is-open");
      }
    });
  });
}

function wireValidation() {
  document.querySelectorAll("[data-validate]").forEach((form) => {
    form.addEventListener("submit", (event) => {
      event.preventDefault();
      let valid = true;

      form.querySelectorAll("input, select, textarea").forEach((field) => {
        if (field.type === "submit" || field.type === "button" || field.disabled) {
          return;
        }

        clearFieldError(field);

        const value = field.type === "checkbox" ? field.checked : field.value.trim();

        if (field.hasAttribute("required")) {
          if ((field.type === "checkbox" && !field.checked) || (!value && field.type !== "checkbox")) {
            setFieldError(field, "This field is required.");
            valid = false;
            return;
          }
        }

        if (field.type === "email" && value && !/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(value)) {
          setFieldError(field, "Enter a valid email address.");
          valid = false;
        }

        if (field.type === "tel" && value && !/^[\d+\-\s]{7,}$/.test(value)) {
          setFieldError(field, "Enter a valid phone number.");
          valid = false;
        }

        if (field.dataset.minlength && value && value.length < Number(field.dataset.minlength)) {
          setFieldError(field, `Use at least ${field.dataset.minlength} characters.`);
          valid = false;
        }

        if (field.dataset.match) {
          const target = form.querySelector(field.dataset.match);
          if (target && value !== target.value.trim()) {
            setFieldError(field, "Values do not match.");
            valid = false;
          }
        }
      });

      if (!valid) {
        showToast("Please review the highlighted fields.", "danger");
        return;
      }

      handleFormSubmit(form);
    });
  });
}

function setFieldError(field, message) {
  field.classList.add("is-invalid");
  const wrapper = field.closest(".field-group");
  if (!wrapper) {
    return;
  }

  let error = wrapper.querySelector(".field-error");
  if (!error) {
    error = document.createElement("div");
    error.className = "field-error";
    wrapper.appendChild(error);
  }
  error.textContent = message;
}

function clearFieldError(field) {
  field.classList.remove("is-invalid");
  const wrapper = field.closest(".field-group");
  const error = wrapper ? wrapper.querySelector(".field-error") : null;
  if (error) {
    error.textContent = "";
  }
}

function handleFormSubmit(form) {
  // Always submit POST forms natively so Django receives the data
  if (form.getAttribute("method")?.toUpperCase() === "POST") {
    form.submit();
    return;
  }

  // Below only runs for non-POST (frontend-only) forms
  const type = form.dataset.formType || "default";

  if (type === "auth") {
    const role = form.querySelector("[name='role']")?.value;
    const redirects = {
      admin: "/admin/dashboard/",
      donor: "/donor/dashboard/",
      finder: "/finder/dashboard/"
    };

    showToast("Login validation passed. Database authentication can be connected next.", "success");
    setTimeout(() => {
      window.location.href = linkTo(redirects[role] || "/");
    }, 700);
    return;
  }

  showToast(form.dataset.successMessage || "Form validated successfully.", "success");

  if (form.hasAttribute("data-reset-on-success")) {
    form.reset();
  }
}

function wireRegistrationRoleFields() {
  const roleField = document.getElementById("register-role");
  const form = roleField?.closest("form");
  if (!roleField || !form) {
    return;
  }

  const updateRoleFields = () => {
    const role = roleField.value;
    form.querySelectorAll("[data-role-field]").forEach((group) => {
      const visible = group.dataset.roleField.split(/\s+/).includes(role);
      group.hidden = !visible;

      group.querySelectorAll("input, select, textarea").forEach((field) => {
        const requiredForRole = field.dataset.requiredFor?.split(/\s+/).includes(role);
        field.disabled = !visible;
        field.required = Boolean(visible && requiredForRole);
        if (!visible) {
          clearFieldError(field);
        }
      });
    });
  };

  roleField.addEventListener("change", updateRoleFields);
  updateRoleFields();
}

function wireStatusFilters() {
  document.querySelectorAll("[data-status-filter]").forEach((filter) => {
    const targetSelector = filter.dataset.target;
    const items = document.querySelectorAll(targetSelector);

    const applyFilter = () => {
      const value = filter.value;
      items.forEach((item) => {
        item.classList.toggle("hide", !(value === "all" || item.dataset.status === value));
      });
    };

    filter.addEventListener("change", applyFilter);
    applyFilter();
  });
}

function wireDonorSearch() {
  document.querySelectorAll("[data-donor-search]").forEach((form) => {
    const targetId = form.dataset.results;
    const target = targetId ? document.getElementById(targetId) : null;
    if (!target) {
      return;
    }

    const runSearch = () => {
      target.dataset.visibleCount = DONOR_RESULTS_PAGE_SIZE;
      const bloodGroup = form.querySelector("[name='bloodGroup']")?.value || "";
      const city = form.querySelector("[name='city']")?.value.trim().toLowerCase() || "";
      const availability = form.querySelector("[name='availability']")?.value || "";

      const results = donorDirectory.filter((donor) => {
        const groupMatch = !bloodGroup || donor.group === bloodGroup;
        const cityMatch = !city || donor.city.toLowerCase().includes(city);
        const availabilityMatch = !availability || donor.availability === availability;
        return groupMatch && cityMatch && availabilityMatch;
      });

      renderDonorResults(target, results);
    };

    form.addEventListener("submit", (event) => {
      event.preventDefault();
      runSearch();
      showToast("Donor directory updated.", "success");
    });

    if (form.dataset.autoload === "true") {
      runSearch();
    }
  });
}

function renderDonorResults(target, results) {
  const visibleCount = Number(target.dataset.visibleCount || DONOR_RESULTS_PAGE_SIZE);
  const visibleResults = results.slice(0, visibleCount);
  const remainingCount = Math.max(results.length - visibleResults.length, 0);

  if (!results.length) {
    target.innerHTML = `
      <div class="empty-state">
        <i class="fa-solid fa-circle-xmark"></i>
        <h3>No matching donors right now</h3>
        <p class="muted">Try a nearby city, a different blood group, or broaden the availability filter.</p>
      </div>
    `;
    return;
  }

  target.innerHTML = `
    ${visibleResults
    .map(
      (donor) => `
        <article class="result-card fade-up" data-user-id="${donor.id}" style="cursor: pointer;">
          <div class="result-card-head">
            <img class="avatar" src="${donor.avatar}" alt="${donor.name}" />
            <div>
              <strong>${donor.name}</strong>
              <span class="status-badge ${donor.availability === "available" ? "success" : "warning"}">
                <i class="fa-solid ${donor.availability === "available" ? "fa-circle-check" : "fa-clock"}"></i>
                ${donor.availability === "available" ? "Available now" : "Cooling period"}
              </span>
            </div>
          </div>
          <div class="result-meta">
            <span><i class="fa-solid fa-droplet"></i> ${donor.group} donor</span>
            <span><i class="fa-solid fa-location-dot"></i> ${donor.city} | ${donor.distance}</span>
            <span><i class="fa-solid fa-calendar-heart"></i> Last donation ${donor.lastDonation}</span>
          </div>
        </article>
      `
    )
    .join("")}
    ${remainingCount ? `
      <div class="result-actions">
        <button class="btn btn-secondary btn-small" type="button" data-see-more-donors>
          <i class="fa-solid fa-chevron-down"></i>
          See more (${remainingCount} left)
        </button>
      </div>
    ` : ""}
  `;

  const seeMoreButton = target.querySelector("[data-see-more-donors]");
  if (seeMoreButton) {
    seeMoreButton.addEventListener("click", () => {
      target.dataset.visibleCount = visibleCount + DONOR_RESULTS_PAGE_SIZE;
      renderDonorResults(target, results);
    });
  }
}

function wireAvailabilityToggles() {
  document.querySelectorAll("[data-availability-toggle]").forEach((toggle) => {
    const target = document.getElementById(toggle.dataset.target);
    const applyState = () => {
      if (!target) {
        return;
      }

      const available = toggle.checked;
      target.className = `status-badge ${available ? "success" : "danger"}`;
      target.innerHTML = `
        <i class="fa-solid ${available ? "fa-circle-check" : "fa-circle-xmark"}"></i>
        ${available ? "Available for donation" : "Temporarily unavailable"}
      `;
    };

    toggle.addEventListener("change", () => {
      applyState();
      fetch("/api/update-availability/", {
        method: "POST",
        headers: {
          "Content-Type": "application/json"
        },
        body: JSON.stringify({ available: toggle.checked })
      })
      .then(res => res.json())
      .then(data => {
        if (data.success) {
          showToast("Availability preference updated in database.", "success");
        } else {
          showToast("Failed to update database: " + data.error, "warning");
        }
      })
      .catch(() => {
        showToast("Availability preference updated.", "success");
      });
    });

    applyState();
  });
}

function wireImagePreviews() {
  document.querySelectorAll("[data-image-upload]").forEach((input) => {
    const preview = document.getElementById(input.dataset.previewTarget);
    if (!preview) {
      return;
    }

    input.addEventListener("change", () => {
      const file = input.files?.[0];
      if (!file) {
        return;
      }

      const reader = new FileReader();
      reader.onload = (event) => {
        preview.src = event.target?.result;
      };
      reader.readAsDataURL(file);
    });
  });
}

function wireTrackBoard() {
  const board = document.querySelector("[data-track-board]");
  if (!board) {
    return;
  }

  const steps = [...board.querySelectorAll(".timeline-step")];
  const stageButtons = board.querySelectorAll("[data-stage-value]");
  const badge = board.querySelector("[data-stage-badge]");

  const applyStage = (stageIndex) => {
    steps.forEach((step, index) => {
      step.classList.toggle("is-complete", index < stageIndex);
      step.classList.toggle("is-active", index === stageIndex);
    });

    stageButtons.forEach((button) => {
      button.classList.toggle("is-active", Number(button.dataset.stageValue) === stageIndex);
    });

    if (badge) {
      const states = [
        { className: "warning", label: "Pending triage" },
        { className: "warning", label: "Screening in progress" },
        { className: "neutral", label: "Matching donor" },
        { className: "success", label: "Fulfilled" }
      ];
      const current = states[stageIndex] || states[0];
      badge.className = `status-badge ${current.className}`;
      badge.innerHTML = `<i class="fa-solid fa-signal"></i>${current.label}`;
    }
  };

  stageButtons.forEach((button) => {
    button.addEventListener("click", () => {
      applyStage(Number(button.dataset.stageValue));
    });
  });

  applyStage(Number(board.dataset.initialStage || 0));
}

function renderCharts() {
  if (typeof window.Chart === "undefined") {
    return;
  }

  const stockCanvas = document.getElementById("adminStockChart");
  if (stockCanvas) {
    const stockLabels = JSON.parse(stockCanvas.dataset.labels || '["No stock"]');
    const stockValues = JSON.parse(stockCanvas.dataset.values || "[0]");
    new Chart(stockCanvas, {
      type: "bar",
      data: {
        labels: stockLabels,
        datasets: [
          {
            label: "Units in stock",
            data: stockValues,
            borderColor: "#c31737",
            backgroundColor: "rgba(195, 23, 55, 0.12)",
            borderWidth: 1
          }
        ]
      },
      options: {
        maintainAspectRatio: false,
        plugins: {
          legend: { display: false }
        },
        scales: {
          y: { beginAtZero: true, grid: { color: "rgba(32, 56, 95, 0.08)" } },
          x: { grid: { display: false } }
        }
      }
    });
  }

  const mixCanvas = document.getElementById("adminRequestChart");
  if (mixCanvas) {
    const requestLabels = JSON.parse(mixCanvas.dataset.labels || '["No requests"]');
    const requestValues = JSON.parse(mixCanvas.dataset.values || "[0]");
    new Chart(mixCanvas, {
      type: "doughnut",
      data: {
        labels: requestLabels,
        datasets: [
          {
            data: requestValues,
            backgroundColor: ["#c31737", "#20385f", "#f4b400"],
            borderWidth: 0
          }
        ]
      },
      options: {
        maintainAspectRatio: false,
        cutout: "72%",
        plugins: {
          legend: {
            position: "bottom",
            labels: {
              boxWidth: 12,
              usePointStyle: true
            }
          }
        }
      }
    });
  }
}

function setCurrentYear() {
  const target = document.querySelector("[data-current-year]");
  if (target) {
    target.textContent = new Date().getFullYear();
  }
}

function initGlobal3D() {
  // Inject background div if it doesn't exist
  if (!document.getElementById("vanta-bg")) {
    const bg = document.createElement("div");
    bg.id = "vanta-bg";
    bg.style.cssText = "position: fixed; top: 0; left: 0; width: 100%; height: 100%; z-index: -2;";
    document.body.prepend(bg);
  }

  // Load scripts sequentially
  const loadScript = (src) => new Promise((resolve) => {
    if (document.querySelector(`script[src="${src}"]`)) {
      resolve(); return;
    }
    const script = document.createElement("script");
    script.src = src;
    script.onload = resolve;
    document.head.appendChild(script);
  });

  Promise.all([
    loadScript("https://cdnjs.cloudflare.com/ajax/libs/three.js/r134/three.min.js"),
    loadScript("https://cdnjs.cloudflare.com/ajax/libs/vanilla-tilt/1.8.1/vanilla-tilt.min.js")
  ]).then(() => {
    loadScript("https://cdn.jsdelivr.net/npm/vanta@latest/dist/vanta.net.min.js").then(() => {
      // Init Vanta
      if (window.VANTA && !window.vantaEffect) {
        window.vantaEffect = window.VANTA.NET({
          el: "#vanta-bg",
          mouseControls: true,
          touchControls: true,
          gyroControls: false,
          minHeight: 200.00,
          minWidth: 200.00,
          scale: 1.00,
          scaleMobile: 1.00,
          color: 0xef4444, /* Bright Glowing Red */
          backgroundColor: 0x050505, /* Pure Deep Black */
          points: 15.00,
          maxDistance: 25.00,
          spacing: 16.00
        });
      }
      
      // Init VanillaTilt on all elements
      initTilt();
      
      // Re-init tilt when DOM changes (for dynamic sections like search results)
      const observer = new MutationObserver((mutations) => {
        let shouldReinit = false;
        mutations.forEach(m => {
          if (m.addedNodes.length > 0) shouldReinit = true;
        });
        if (shouldReinit) {
          clearTimeout(window.tiltTimeout);
          window.tiltTimeout = setTimeout(initTilt, 100);
        }
      });
      observer.observe(document.body, { childList: true, subtree: true });
    });
  });
}

function initTilt() {
  if (!window.VanillaTilt) return;
  
  // Exclude elements that already have VanillaTilt to prevent double-initialization bugs
  const cards = document.querySelectorAll(".panel, .glass-card, .info-card, .stat-card, .request-card, .bank-card, .inventory-card, .profile-card, .quick-search-card, .hero-side-card, .floating-card, .metric-card, .hospital-tile, .result-card");
  const uninitializedCards = Array.from(cards).filter(c => !c.vanillaTilt);
  
  if (uninitializedCards.length > 0) {
    VanillaTilt.init(uninitializedCards, {
      max: 12, speed: 400, glare: true, "max-glare": 0.15, perspective: 1000, scale: 1.03
    });
  }
  
  const btns = document.querySelectorAll(".btn");
  const uninitializedBtns = Array.from(btns).filter(b => !b.vanillaTilt);
  if (uninitializedBtns.length > 0) {
    VanillaTilt.init(uninitializedBtns, { max: 20, speed: 300, scale: 1.05 });
  }
  
  const imgs = document.querySelectorAll(".hero-media img, .image-card img, .hospital-tile img, .auth-media img, .bank-card img, .hero-banner-media img, .about-media img, .image-stack img, .profile-card img, .drive-card img");
  const uninitializedImgs = Array.from(imgs).filter(i => !i.vanillaTilt);
  if (uninitializedImgs.length > 0) {
    VanillaTilt.init(uninitializedImgs, {
      max: 15, speed: 400, glare: true, "max-glare": 0.2, scale: 1.02, perspective: 1000
    });
  }
}

function ensureToastWrap() {
  let wrap = document.querySelector(".toast-wrap");
  if (!wrap) {
    wrap = document.createElement("div");
    wrap.className = "toast-wrap";
    document.body.appendChild(wrap);
  }
  return wrap;
}

function showToast(message, variant = "success") {
  const wrap = ensureToastWrap();
  const toast = document.createElement("div");
  toast.className = `toast ${variant}`;
  toast.innerHTML = `
    <i class="fa-solid ${variant === "danger" ? "fa-circle-xmark" : variant === "warning" ? "fa-triangle-exclamation" : "fa-circle-check"}"></i>
    <span>${message}</span>
  `;
  wrap.appendChild(toast);

  setTimeout(() => {
    toast.remove();
  }, 2800);
}

/* ============================================================
   SCROLL-TRIGGERED FADE-UP ANIMATIONS (Intersection Observer)
   ============================================================ */
function initScrollAnimations() {
  const observer = new IntersectionObserver(
    (entries) => {
      entries.forEach((entry, i) => {
        if (entry.isIntersecting) {
          // Stagger each element slightly
          setTimeout(() => {
            entry.target.classList.add("is-visible");
          }, i * 80);
          observer.unobserve(entry.target);
        }
      });
    },
    { threshold: 0.1, rootMargin: "0px 0px -40px 0px" }
  );

  document.querySelectorAll(".fade-up").forEach((el) => {
    observer.observe(el);
  });

  // Also observe card grids for stagger
  document.querySelectorAll(".card-grid, .stats-grid, .info-card, .stat-card, .result-card").forEach((el, i) => {
    el.style.transitionDelay = `${i * 0.07}s`;
    el.classList.add("fade-up");
    observer.observe(el);
  });
}


/* ============================================================
   USER PROFILE DETAILS MODAL (FETCH & RENDER)
   ============================================================ */
function wireUserDetails() {
  document.body.addEventListener("click", (event) => {
    const target = event.target.closest("[data-user-id]");
    if (!target) return;
    
    // Ignore clicks on buttons/actions unless it's explicitly the view icon or user details request
    const actionElement = event.target.closest("button, a");
    if (actionElement && !actionElement.hasAttribute("data-user-id") && !actionElement.querySelector(".fa-eye")) {
      return; 
    }
    
    const userId = target.dataset.userId;
    if (userId) {
      event.preventDefault();
      openUserDetailsModal(userId);
    }
  });
}

function openUserDetailsModal(userId) {
  let modal = document.getElementById("user-details-modal");
  if (!modal) {
    modal = document.createElement("div");
    modal.className = "modal";
    modal.id = "user-details-modal";
    document.body.appendChild(modal);
    
    modal.addEventListener("click", (event) => {
      if (event.target === modal) {
        modal.classList.remove("is-open");
      }
    });
  }
  
  modal.innerHTML = `
    <div class="modal-panel user-details-panel" style="position: relative; width: min(840px, 95vw); max-height: 90vh; background: var(--ld-bg-2, #10131c); border: 1px solid var(--ld-border, rgba(255,255,255,0.14)); color: var(--ld-ink, #f9fafb);">
      <button class="modal-close" type="button" onclick="document.getElementById('user-details-modal').classList.remove('is-open')" style="position: absolute; right: 1.5rem; top: 1.5rem; cursor: pointer; z-index: 10; background: none; border: none; color: var(--ld-muted, #b7c0ce); font-size: 1.25rem;">
        <i class="fa-solid fa-xmark"></i>
      </button>
      <div style="display: flex; flex-direction: column; align-items: center; justify-content: center; min-height: 250px; gap: 1rem;">
        <i class="fa-solid fa-circle-notch fa-spin" style="font-size: 2.2rem; color: var(--ld-red, #ff3b55);"></i>
        <p class="muted" style="color: var(--ld-muted, #b7c0ce); font-weight: 500;">Loading user profile details...</p>
      </div>
    </div>
  `;
  
  modal.classList.add("is-open");
  
  fetch(`/api/users/${userId}/`)
    .then(res => {
      if (res.status === 401) {
        modal.classList.remove("is-open");
        showToast("Please log in to view user details.", "danger");
        return null;
      }
      if (res.status === 403) {
        modal.classList.remove("is-open");
        showToast("You are not authorised to view this user's profile.", "danger");
        return null;
      }
      if (!res.ok) throw new Error("Server error " + res.status);
      return res.json();
    })
    .then(data => {
      if (!data) return;  // already handled above
      if (!data.success) {
        showToast("Error: " + data.error, "danger");
        modal.classList.remove("is-open");
        return;
      }
      renderUserDetails(modal, data.user);
    })
    .catch(err => {
      showToast("Could not retrieve user info: " + err.message, "danger");
      modal.classList.remove("is-open");
    });
}

function renderUserDetails(modal, user) {
  if (user.is_restricted) {
    modal.innerHTML = `
      <div class="modal-panel user-details-panel" style="position: relative; width: min(600px, 95vw); max-height: 90vh; background: var(--ld-bg-2, #10131c); border: 1px solid var(--ld-border, rgba(255,255,255,0.14)); color: var(--ld-ink, #f9fafb); padding: 2rem; border-radius: 20px; overflow-y: auto;">
        <button class="modal-close" type="button" onclick="document.getElementById('user-details-modal').classList.remove('is-open')" style="position: absolute; right: 1.5rem; top: 1.5rem; cursor: pointer; z-index: 10; background: none; border: none; color: var(--ld-muted, #b7c0ce); font-size: 1.25rem;">
          <i class="fa-solid fa-xmark"></i>
        </button>
        
        <div class="user-details-header" style="display: flex; align-items: center; gap: 1.25rem; margin-bottom: 1.5rem; border-bottom: 1px solid rgba(255,255,255,0.1); padding-bottom: 1rem;">
          <img src="https://api.dicebear.com/9.x/initials/svg?seed=${user.name}" alt="${user.name}" style="width: 64px; height: 64px; border-radius: 16px; border: 2px solid var(--ld-red, #ff3b55); object-fit: cover;" />
          <div>
            <h2 style="margin: 0; font-family: 'Sora', sans-serif; font-size: 1.35rem; color: #fff;">${user.name}</h2>
            <span class="badge badge-donor" style="text-transform: uppercase; font-size: 0.7rem; font-weight: 700; padding: 0.15rem 0.5rem; border-radius: 999px; background: rgba(255, 59, 85, 0.1); color: var(--ld-red, #ff3b55); border: 1px solid rgba(255, 59, 85, 0.2);">Donor</span>
          </div>
        </div>

        <div class="details-grid" style="display: grid; grid-template-columns: repeat(auto-fill, minmax(220px, 1fr)); gap: 1rem; margin-bottom: 1.5rem;">
          <div class="detail-item glass-card" style="padding: 0.85rem 1.1rem; border-radius: 14px; background: rgba(255,255,255,0.02); border: 1px solid rgba(255,255,255,0.06);">
            <small class="muted" style="display: block; text-transform: uppercase; font-size: 0.72rem; letter-spacing: 0.05em; color: var(--ld-muted, #b7c0ce); margin-bottom: 0.2rem;">Phone Number</small>
            <strong style="color: #fff; font-size: 0.95rem;">${user.phone}</strong>
          </div>
          
          <div class="detail-item glass-card" style="padding: 0.85rem 1.1rem; border-radius: 14px; background: rgba(255,255,255,0.02); border: 1px solid rgba(255,255,255,0.06);">
            <small class="muted" style="display: block; text-transform: uppercase; font-size: 0.72rem; letter-spacing: 0.05em; color: var(--ld-muted, #b7c0ce); margin-bottom: 0.2rem;">Blood Group</small>
            <strong style="color: var(--ld-red, #ff3b55); font-size: 1.25rem; display: flex; align-items: center; gap: 0.45rem;">
              <i class="fa-solid fa-droplet"></i> ${user.blood_group}
            </strong>
          </div>

          <div class="detail-item glass-card" style="padding: 0.85rem 1.1rem; border-radius: 14px; background: rgba(255,255,255,0.02); border: 1px solid rgba(255,255,255,0.06);">
            <small class="muted" style="display: block; text-transform: uppercase; font-size: 0.72rem; letter-spacing: 0.05em; color: var(--ld-muted, #b7c0ce); margin-bottom: 0.2rem;">City / Location</small>
            <strong style="color: #fff; font-size: 0.95rem;">${user.city}</strong>
          </div>

          <div class="detail-item glass-card" style="padding: 0.85rem 1.1rem; border-radius: 14px; background: rgba(255,255,255,0.02); border: 1px solid rgba(255,255,255,0.06);">
            <small class="muted" style="display: block; text-transform: uppercase; font-size: 0.72rem; letter-spacing: 0.05em; color: var(--ld-muted, #b7c0ce); margin-bottom: 0.2rem;">Last Donation Date</small>
            <strong style="color: #fff; font-size: 0.95rem;">${user.last_donation_date}</strong>
          </div>
        </div>

        <div class="medical-alerts-section" style="margin-bottom: 1.5rem;">
          <h3 style="font-family: 'Sora', sans-serif; font-size: 1.05rem; color: #fff; margin-bottom: 0.8rem; display: flex; align-items: center; gap: 0.5rem;">
            <i class="fa-solid fa-triangle-exclamation" style="color: var(--ld-red, #ff3b55);"></i> Medical Conditions & Health Notes
          </h3>
          <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(220px, 1fr)); gap: 0.85rem; margin-bottom: 1rem;">
            <div class="glass-card" style="padding: 0.85rem; border-radius: 12px; background: rgba(255, 59, 85, 0.03); border: 1px solid rgba(255, 59, 85, 0.12);">
              <strong style="display:block; font-size:0.75rem; text-transform:uppercase; color: var(--ld-red, #ff3b55); margin-bottom: 0.45rem; letter-spacing: 0.04em;">Diseases</strong>
              ${user.diseases && user.diseases.length ? user.diseases.map(d => `<span class="badge badge-danger" style="margin: 0.15rem 0.15rem 0.15rem 0; display:inline-block; font-size: 0.72rem;">${d}</span>`).join('') : '<span class="muted" style="font-size:0.85rem; color:var(--ld-muted);">None reported</span>'}
            </div>
            <div class="glass-card" style="padding: 0.85rem; border-radius: 12px; background: rgba(255, 59, 85, 0.03); border: 1px solid rgba(255, 59, 85, 0.12);">
              <strong style="display:block; font-size:0.75rem; text-transform:uppercase; color: var(--ld-red, #ff3b55); margin-bottom: 0.45rem; letter-spacing: 0.04em;">Allergies</strong>
              ${user.allergies && user.allergies.length ? user.allergies.map(a => `<span class="badge badge-danger" style="margin: 0.15rem 0.15rem 0.15rem 0; display:inline-block; font-size: 0.72rem;">${a}</span>`).join('') : '<span class="muted" style="font-size:0.85rem; color:var(--ld-muted);">None reported</span>'}
            </div>
          </div>
          <div class="glass-card" style="padding: 0.85rem 1.1rem; border-radius: 12px; background: rgba(255,255,255,0.02); border: 1px solid rgba(255,255,255,0.06);">
            <small class="muted" style="display: block; text-transform: uppercase; font-size: 0.72rem; letter-spacing: 0.05em; color: var(--ld-muted, #b7c0ce); margin-bottom: 0.25rem;">General Health Status / Medical Notes</small>
            <strong style="color: #fff; font-size: 0.95rem; font-weight: normal; line-height: 1.4;">${user.health_status}</strong>
          </div>
        </div>
      </div>
    `;
    return;
  }

  const isDonor = user.role === 'donor';
  
  let headerHtml = `
    <div class="user-details-header" style="display: flex; align-items: center; gap: 1.5rem; margin-bottom: 1.5rem; border-bottom: 1px solid rgba(255,255,255,0.1); padding-bottom: 1.2rem;">
      <img src="${user.profile_picture}" alt="${user.name}" style="width: 72px; height: 72px; border-radius: 20px; border: 2px solid var(--ld-red, #ff3b55); object-fit: cover; background: rgba(255,255,255,0.05);" />
      <div style="flex: 1; min-width: 0;">
        <div style="display: flex; align-items: center; gap: 0.75rem; flex-wrap: wrap;">
          <h2 style="margin: 0; font-family: 'Sora', sans-serif; font-size: 1.5rem; color: #fff; overflow: hidden; text-overflow: ellipsis; white-space: nowrap; max-width: 320px;">${user.name}</h2>
          <span class="badge badge-${user.role}" style="text-transform: uppercase; font-size: 0.72rem; font-weight: 700; padding: 0.2rem 0.65rem; border-radius: 999px;">${user.role_display}</span>
        </div>
        <p class="muted" style="margin: 0.25rem 0 0; font-size: 0.88rem; color: var(--ld-muted, #b7c0ce);">Registered on ${user.registration_date}</p>
      </div>
    </div>
  `;

  let tabsHtml = `
    <div class="modal-tabs" style="display: flex; gap: 1.5rem; border-bottom: 1px solid rgba(255,255,255,0.1); margin-bottom: 1.2rem;">
      <button class="tab-btn active" data-tab="basic" style="background: none; border: none; padding: 0.6rem 0.2rem; color: #fff; border-bottom: 2px solid var(--ld-red, #ff3b55); font-weight: 700; cursor: pointer; font-size: 0.95rem; display: flex; align-items: center; gap: 0.5rem; transition: all 0.2s;">
        <i class="fa-solid fa-address-card"></i> Profile Info
      </button>
      <button class="tab-btn" data-tab="role-specific" style="background: none; border: none; padding: 0.6rem 0.2rem; color: var(--ld-muted, #b7c0ce); border-bottom: 2px solid transparent; font-weight: 700; cursor: pointer; font-size: 0.95rem; display: flex; align-items: center; gap: 0.5rem; transition: all 0.2s;">
        <i class="fa-solid ${isDonor ? 'fa-notes-medical' : 'fa-list-check'}"></i> ${isDonor ? 'Medical & History' : 'Requests History'}
      </button>
    </div>
  `;

  let basicContent = `
    <div class="tab-panel active" id="tab-basic">
      <div class="details-grid" style="display: grid; grid-template-columns: repeat(auto-fill, minmax(240px, 1fr)); gap: 1rem;">
        
        <div class="detail-item glass-card" style="padding: 0.85rem 1.1rem; border-radius: 14px; background: rgba(255,255,255,0.02); border: 1px solid rgba(255,255,255,0.06); transition: all 0.3s;">
          <small class="muted" style="display: block; text-transform: uppercase; font-size: 0.72rem; letter-spacing: 0.05em; color: var(--ld-muted, #b7c0ce); margin-bottom: 0.2rem;">Email Address</small>
          <strong style="color: #fff; font-size: 0.95rem; word-break: break-all;">${user.email}</strong>
        </div>
        
        <div class="detail-item glass-card" style="padding: 0.85rem 1.1rem; border-radius: 14px; background: rgba(255,255,255,0.02); border: 1px solid rgba(255,255,255,0.06); transition: all 0.3s;">
          <small class="muted" style="display: block; text-transform: uppercase; font-size: 0.72rem; letter-spacing: 0.05em; color: var(--ld-muted, #b7c0ce); margin-bottom: 0.2rem;">Phone Number</small>
          <strong style="color: #fff; font-size: 0.95rem;">${user.phone}</strong>
        </div>

        <div class="detail-item glass-card" style="padding: 0.85rem 1.1rem; border-radius: 14px; background: rgba(255,255,255,0.02); border: 1px solid rgba(255,255,255,0.06); transition: all 0.3s;">
          <small class="muted" style="display: block; text-transform: uppercase; font-size: 0.72rem; letter-spacing: 0.05em; color: var(--ld-muted, #b7c0ce); margin-bottom: 0.2rem;">Gender</small>
          <strong style="color: #fff; font-size: 0.95rem;">${user.gender}</strong>
        </div>

        <div class="detail-item glass-card" style="padding: 0.85rem 1.1rem; border-radius: 14px; background: rgba(255,255,255,0.02); border: 1px solid rgba(255,255,255,0.06); transition: all 0.3s;">
          <small class="muted" style="display: block; text-transform: uppercase; font-size: 0.72rem; letter-spacing: 0.05em; color: var(--ld-muted, #b7c0ce); margin-bottom: 0.2rem;">Date of Birth</small>
          <strong style="color: #fff; font-size: 0.95rem;">${user.date_of_birth}</strong>
        </div>

        <div class="detail-item glass-card" style="padding: 0.85rem 1.1rem; border-radius: 14px; background: rgba(255,255,255,0.02); border: 1px solid rgba(255,255,255,0.06); transition: all 0.3s; grid-column: 1 / -1;">
          <small class="muted" style="display: block; text-transform: uppercase; font-size: 0.72rem; letter-spacing: 0.05em; color: var(--ld-muted, #b7c0ce); margin-bottom: 0.2rem;">Address</small>
          <strong style="color: #fff; font-size: 0.95rem; font-weight: 500;">${user.address}</strong>
        </div>
  `;

  if (isDonor) {
    basicContent += `
        <div class="detail-item glass-card" style="padding: 0.85rem 1.1rem; border-radius: 14px; background: rgba(255,255,255,0.02); border: 1px solid rgba(255,255,255,0.06); transition: all 0.3s;">
          <small class="muted" style="display: block; text-transform: uppercase; font-size: 0.72rem; letter-spacing: 0.05em; color: var(--ld-muted, #b7c0ce); margin-bottom: 0.2rem;">Blood Group</small>
          <strong style="color: var(--ld-red, #ff3b55); font-size: 1.25rem; display: flex; align-items: center; gap: 0.45rem;">
            <i class="fa-solid fa-droplet"></i> ${user.blood_group}
          </strong>
        </div>

        <div class="detail-item glass-card" style="padding: 0.85rem 1.1rem; border-radius: 14px; background: rgba(255,255,255,0.02); border: 1px solid rgba(255,255,255,0.06); transition: all 0.3s;">
          <small class="muted" style="display: block; text-transform: uppercase; font-size: 0.72rem; letter-spacing: 0.05em; color: var(--ld-muted, #b7c0ce); margin-bottom: 0.2rem;">City / Location</small>
          <strong style="color: #fff; font-size: 0.95rem;">
            ${user.city_details.name}, ${user.city_details.state}<br/>
            <small style="color: var(--ld-muted, #b7c0ce); font-size:0.8rem; font-weight: normal;">${user.city_details.country} (${user.city_details.postal_code})</small>
          </strong>
        </div>

        <div class="detail-item glass-card" style="padding: 0.85rem 1.1rem; border-radius: 14px; background: rgba(255,255,255,0.02); border: 1px solid rgba(255,255,255,0.06); transition: all 0.3s;">
          <small class="muted" style="display: block; text-transform: uppercase; font-size: 0.72rem; letter-spacing: 0.05em; color: var(--ld-muted, #b7c0ce); margin-bottom: 0.2rem;">Availability</small>
          <span class="status-badge ${user.availability_raw === 'yes' ? 'success' : 'danger'}" style="margin-top: 0.25rem; display: inline-flex; align-items: center; gap: 0.35rem; padding: 0.25rem 0.6rem; border-radius: 6px; font-size: 0.83rem; font-weight: 700;">
            <i class="fa-solid ${user.availability_raw === 'yes' ? 'fa-circle-check' : 'fa-circle-xmark'}"></i>
            ${user.availability}
          </span>
        </div>

        <div class="detail-item glass-card" style="padding: 0.85rem 1.1rem; border-radius: 14px; background: rgba(255,255,255,0.02); border: 1px solid rgba(255,255,255,0.06); transition: all 0.3s;">
          <small class="muted" style="display: block; text-transform: uppercase; font-size: 0.72rem; letter-spacing: 0.05em; color: var(--ld-muted, #b7c0ce); margin-bottom: 0.2rem;">Donations Record</small>
          <strong style="color: #fff; font-size: 1.1rem;">${user.donation_count} times</strong>
        </div>

        <div class="detail-item glass-card" style="padding: 0.85rem 1.1rem; border-radius: 14px; background: rgba(255,255,255,0.02); border: 1px solid rgba(255,255,255,0.06); transition: all 0.3s;">
          <small class="muted" style="display: block; text-transform: uppercase; font-size: 0.72rem; letter-spacing: 0.05em; color: var(--ld-muted, #b7c0ce); margin-bottom: 0.2rem;">Weight & Age</small>
          <strong style="color: #fff; font-size: 0.95rem;">${user.weight} kg | ${user.age} yrs</strong>
        </div>

        <div class="detail-item glass-card" style="padding: 0.85rem 1.1rem; border-radius: 14px; background: rgba(255,255,255,0.02); border: 1px solid rgba(255,255,255,0.06); transition: all 0.3s;">
          <small class="muted" style="display: block; text-transform: uppercase; font-size: 0.72rem; letter-spacing: 0.05em; color: var(--ld-muted, #b7c0ce); margin-bottom: 0.2rem;">Last Donation Date</small>
          <strong style="color: #fff; font-size: 0.95rem;">${user.last_donation_date}</strong>
        </div>
    `;
  } else {
    basicContent += `
        <div class="detail-item glass-card" style="padding: 0.85rem 1.1rem; border-radius: 14px; background: rgba(255,255,255,0.02); border: 1px solid rgba(255,255,255,0.06); transition: all 0.3s;">
          <small class="muted" style="display: block; text-transform: uppercase; font-size: 0.72rem; letter-spacing: 0.05em; color: var(--ld-muted, #b7c0ce); margin-bottom: 0.2rem;">Emergency Contact</small>
          <strong style="color: #fff; font-size: 0.95rem;">
            ${user.emergency_contact_name}<br/>
            <small style="color: var(--ld-muted, #b7c0ce); font-weight: normal;">${user.emergency_contact_phone}</small>
          </strong>
        </div>
        
        <div class="detail-item glass-card" style="padding: 0.85rem 1.1rem; border-radius: 14px; background: rgba(255,255,255,0.02); border: 1px solid rgba(255,255,255,0.06); transition: all 0.3s; grid-column: 1 / -1;">
          <small class="muted" style="display: block; text-transform: uppercase; font-size: 0.72rem; letter-spacing: 0.05em; color: var(--ld-muted, #b7c0ce); margin-bottom: 0.2rem;">Purpose of Request</small>
          <strong style="color: #fff; font-size: 0.95rem; font-weight: normal; font-style: italic;">"${user.purpose_of_request}"</strong>
        </div>
    `;
  }

  basicContent += `
      </div>
    </div>
  `;

  let roleSpecificContent = `
    <div class="tab-panel" id="tab-role-specific" style="display: none;">
  `;

  if (isDonor) {
    roleSpecificContent += `
      <div class="medical-alerts-section" style="margin-bottom: 1.5rem;">
        <h3 style="font-family: 'Sora', sans-serif; font-size: 1.05rem; color: #fff; margin-bottom: 0.8rem; display: flex; align-items: center; gap: 0.5rem;">
          <i class="fa-solid fa-triangle-exclamation" style="color: var(--ld-red, #ff3b55);"></i> Medical Conditions & Health Notes
        </h3>
        <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(220px, 1fr)); gap: 0.85rem; margin-bottom: 1rem;">
          <div class="glass-card" style="padding: 0.85rem; border-radius: 12px; background: rgba(255, 59, 85, 0.03); border: 1px solid rgba(255, 59, 85, 0.12);">
            <strong style="display:block; font-size:0.75rem; text-transform:uppercase; color: var(--ld-red, #ff3b55); margin-bottom: 0.45rem; letter-spacing: 0.04em;">Diseases</strong>
            ${user.diseases.length ? user.diseases.map(d => `<span class="badge badge-danger" style="margin: 0.15rem 0.15rem 0.15rem 0; display:inline-block; font-size: 0.72rem;">${d}</span>`).join('') : '<span class="muted" style="font-size:0.85rem; color:var(--ld-muted);">None reported</span>'}
          </div>
          <div class="glass-card" style="padding: 0.85rem; border-radius: 12px; background: rgba(255, 59, 85, 0.03); border: 1px solid rgba(255, 59, 85, 0.12);">
            <strong style="display:block; font-size:0.75rem; text-transform:uppercase; color: var(--ld-red, #ff3b55); margin-bottom: 0.45rem; letter-spacing: 0.04em;">Allergies</strong>
            ${user.allergies.length ? user.allergies.map(a => `<span class="badge badge-danger" style="margin: 0.15rem 0.15rem 0.15rem 0; display:inline-block; font-size: 0.72rem;">${a}</span>`).join('') : '<span class="muted" style="font-size:0.85rem; color:var(--ld-muted);">None reported</span>'}
          </div>
          <div class="glass-card" style="padding: 0.85rem; border-radius: 12px; background: rgba(255, 255, 255, 0.02); border: 1px solid rgba(255, 255, 255, 0.06);">
            <strong style="display:block; font-size:0.75rem; text-transform:uppercase; color: #fff; margin-bottom: 0.45rem; letter-spacing: 0.04em;">Chronic Conditions</strong>
            ${user.chronic_conditions.length ? user.chronic_conditions.map(c => `<span class="badge" style="margin: 0.15rem 0.15rem 0.15rem 0; display:inline-block; font-size: 0.72rem; background: rgba(255,255,255,0.08); color:#fff; border: 1px solid rgba(255,255,255,0.1);">${c}</span>`).join('') : '<span class="muted" style="font-size:0.85rem; color:var(--ld-muted);">None reported</span>'}
          </div>
        </div>
        <div class="glass-card" style="padding: 0.85rem 1.1rem; border-radius: 12px; background: rgba(255,255,255,0.02); border: 1px solid rgba(255,255,255,0.06);">
          <small class="muted" style="display: block; text-transform: uppercase; font-size: 0.72rem; letter-spacing: 0.05em; color: var(--ld-muted, #b7c0ce); margin-bottom: 0.25rem;">General Health Status / Medical Notes</small>
          <strong style="color: #fff; font-size: 0.95rem; font-weight: normal; line-height: 1.4;">${user.health_status}</strong>
        </div>
      </div>

      <div class="donation-history-section">
        <h3 style="font-family: 'Sora', sans-serif; font-size: 1.05rem; color: #fff; margin-bottom: 0.8rem; display: flex; align-items: center; gap: 0.5rem;">
          <i class="fa-solid fa-clock-rotate-left" style="color: var(--ld-red, #ff3b55);"></i> Past Donations Log
        </h3>
        ${user.donation_history.length ? `
          <div class="table-wrap" style="max-height: 240px; overflow-y: auto; border: 1px solid rgba(255,255,255,0.1);">
            <table style="min-width: 100%; border-collapse: collapse;">
              <thead>
                <tr>
                  <th style="padding: 0.75rem; font-size: 0.75rem; border-bottom: 1px solid rgba(255,255,255,0.1);">Date</th>
                  <th style="padding: 0.75rem; font-size: 0.75rem; border-bottom: 1px solid rgba(255,255,255,0.1);">Quantity</th>
                  <th style="padding: 0.75rem; font-size: 0.75rem; border-bottom: 1px solid rgba(255,255,255,0.1);">Donation Type</th>
                  <th style="padding: 0.75rem; font-size: 0.75rem; border-bottom: 1px solid rgba(255,255,255,0.1);">Blood Bank Center</th>
                </tr>
              </thead>
              <tbody>
                ${user.donation_history.map(dh => `
                  <tr>
                    <td style="padding: 0.75rem; font-size: 0.88rem; border-bottom: 1px solid rgba(255,255,255,0.06);">${dh.date}</td>
                    <td style="padding: 0.75rem; font-size: 0.88rem; border-bottom: 1px solid rgba(255,255,255,0.06);"><strong style="color: #fff;">${dh.quantity} ml</strong></td>
                    <td style="padding: 0.75rem; font-size: 0.88rem; border-bottom: 1px solid rgba(255,255,255,0.06);">${dh.type}</td>
                    <td style="padding: 0.75rem; font-size: 0.88rem; border-bottom: 1px solid rgba(255,255,255,0.06);">${dh.blood_bank}</td>
                  </tr>
                `).join('')}
              </tbody>
            </table>
          </div>
        ` : `
          <div class="empty-state compact-empty" style="background: rgba(255,255,255,0.01); border-radius: 12px; border: 1px dashed rgba(255,255,255,0.08); padding: 1.5rem; text-align: center;">
            <i class="fa-solid fa-droplet-slash" style="font-size: 1.5rem; color: var(--ld-muted, #b7c0ce); margin-bottom: 0.5rem; display: block;"></i>
            <p class="muted" style="font-size: 0.88rem; color: var(--ld-muted, #b7c0ce); margin:0;">No donation history recorded in LifeDrop system yet.</p>
          </div>
        `}
      </div>
    `;
  } else {
    roleSpecificContent += `
      <div class="requests-history-section">
        <h3 style="font-family: 'Sora', sans-serif; font-size: 1.05rem; color: #fff; margin-bottom: 0.8rem; display: flex; align-items: center; gap: 0.5rem;">
          <i class="fa-solid fa-list-check" style="color: var(--ld-red, #ff3b55);"></i> Created Blood Requests List
        </h3>
        ${user.requests.length ? `
          <div class="table-wrap" style="max-height: 260px; overflow-y: auto; border: 1px solid rgba(255,255,255,0.1);">
            <table style="min-width: 100%; border-collapse: collapse;">
              <thead>
                <tr>
                  <th style="padding: 0.75rem; font-size: 0.75rem; border-bottom: 1px solid rgba(255,255,255,0.1);">Request ID & Date</th>
                  <th style="padding: 0.75rem; font-size: 0.75rem; border-bottom: 1px solid rgba(255,255,255,0.1);">Required Blood</th>
                  <th style="padding: 0.75rem; font-size: 0.75rem; border-bottom: 1px solid rgba(255,255,255,0.1);">Location City</th>
                  <th style="padding: 0.75rem; font-size: 0.75rem; border-bottom: 1px solid rgba(255,255,255,0.1);">Priority</th>
                  <th style="padding: 0.75rem; font-size: 0.75rem; border-bottom: 1px solid rgba(255,255,255,0.1);">Status</th>
                </tr>
              </thead>
              <tbody>
                ${user.requests.map(br => `
                  <tr title="Request message: ${br.message}">
                    <td style="padding: 0.75rem; font-size: 0.88rem; border-bottom: 1px solid rgba(255,255,255,0.06);">
                      <strong>#${br.id}</strong><br/>
                      <small class="muted" style="font-size:0.75rem; color:var(--ld-muted);">${br.date}</small>
                    </td>
                    <td style="padding: 0.75rem; font-size: 0.88rem; border-bottom: 1px solid rgba(255,255,255,0.06);"><strong style="color: var(--ld-red, #ff3b55);"><i class="fa-solid fa-droplet" style="margin-right: 0.2rem;"></i>${br.blood_group}</strong></td>
                    <td style="padding: 0.75rem; font-size: 0.88rem; border-bottom: 1px solid rgba(255,255,255,0.06);">${br.city}</td>
                    <td style="padding: 0.75rem; font-size: 0.88rem; border-bottom: 1px solid rgba(255,255,255,0.06);">
                      <span class="badge ${br.urgency_raw === 'high' ? 'badge-danger' : br.urgency_raw === 'medium' ? 'badge-warning' : 'badge-neutral'}" style="font-size: 0.72rem; padding: 0.15rem 0.45rem; border-radius: 4px;">
                        ${br.urgency}
                      </span>
                    </td>
                    <td style="padding: 0.75rem; font-size: 0.88rem; border-bottom: 1px solid rgba(255,255,255,0.06);">
                      <span class="status-badge ${br.status_raw === 'fulfilled' ? 'success' : br.status_raw === 'pending' ? 'warning' : 'danger'}" style="font-size: 0.72rem; padding: 0.15rem 0.45rem; border-radius: 4px;">
                        ${br.status}
                      </span>
                    </td>
                  </tr>
                `).join('')}
              </tbody>
            </table>
          </div>
        ` : `
          <div class="empty-state compact-empty" style="background: rgba(255,255,255,0.01); border-radius: 12px; border: 1px dashed rgba(255,255,255,0.08); padding: 1.5rem; text-align: center;">
            <i class="fa-solid fa-file-circle-exclamation" style="font-size: 1.5rem; color: var(--ld-muted, #b7c0ce); margin-bottom: 0.5rem; display: block;"></i>
            <p class="muted" style="font-size: 0.88rem; color: var(--ld-muted, #b7c0ce); margin:0;">No blood requests have been raised by this coordinator.</p>
          </div>
        `}
      </div>
    `;
  }

  roleSpecificContent += `
    </div>
  `;

  // Update modal content
  modal.innerHTML = `
    <div class="modal-panel user-details-panel fade-up" style="position: relative; width: min(840px, 95vw); max-height: 90vh; overflow-y: auto; background: var(--ld-bg-2, #10131c); border: 1px solid var(--ld-border, rgba(255,255,255,0.14)); color: var(--ld-ink, #f9fafb); padding: 1.75rem; border-radius: 24px; box-shadow: var(--ld-shadow); backdrop-filter: blur(24px);">
      <button class="modal-close" type="button" onclick="document.getElementById('user-details-modal').classList.remove('is-open')" style="position: absolute; right: 1.5rem; top: 1.5rem; cursor: pointer; z-index: 10; background: none; border: none; color: var(--ld-muted, #b7c0ce); font-size: 1.25rem; transition: color 0.2s;">
        <i class="fa-solid fa-xmark"></i>
      </button>
      
      ${headerHtml}
      ${tabsHtml}
      ${basicContent}
      ${roleSpecificContent}
    </div>
  `;

  // Attach tab switching events
  const tabButtons = modal.querySelectorAll('.tab-btn');
  tabButtons.forEach(btn => {
    btn.addEventListener('click', () => {
      tabButtons.forEach(b => {
        b.classList.remove('active');
        b.style.color = 'var(--ld-muted, #b7c0ce)';
        b.style.borderBottom = '2px solid transparent';
      });
      btn.classList.add('active');
      btn.style.color = '#fff';
      btn.style.borderBottom = '2px solid var(--ld-red, #ff3b55)';

      const targetTab = btn.dataset.tab;
      const panels = modal.querySelectorAll('.tab-panel');
      panels.forEach(p => {
        p.style.display = 'none';
        p.classList.remove('active');
      });
      
      const activePanel = modal.querySelector(`#tab-${targetTab === 'basic' ? 'basic' : 'role-specific'}`);
      if (activePanel) {
        activePanel.style.display = 'block';
        activePanel.classList.add('active');
      }
    });
  });

  // Re-initialize VanillaTilt if available
  if (window.VanillaTilt) {
    const detailItems = modal.querySelectorAll('.detail-item');
    window.VanillaTilt.init(detailItems, { max: 8, speed: 400, scale: 1.02 });
  }
}

