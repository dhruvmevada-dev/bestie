import { KHUSHBOO_DATA } from "../data/khushboo_data.js";

const $ = (sel, root = document) => root.querySelector(sel);
const $$ = (sel, root = document) => [...root.querySelectorAll(sel)];

// Toast helper
let toastTimer;
function showToast(msg) {
  const el = $("#toast");
  el.textContent = msg;
  el.classList.add("show");
  clearTimeout(toastTimer);
  toastTimer = setTimeout(() => el.classList.remove("show"), 2600);
}

// 1. Theme Toggle (Daylight Cream vs 1 AM Starlight)
function initTheme() {
  const saved = localStorage.getItem("khushboo_theme") || "daylight";
  applyTheme(saved);
  $("#theme-toggle").addEventListener("click", () => {
    const next = document.documentElement.getAttribute("data-theme") === "daylight" ? "starlight" : "daylight";
    applyTheme(next);
    localStorage.setItem("khushboo_theme", next);
    showToast(next === "starlight" ? "🌙 1 AM Starlight Mode activated" : "☀️ Daylight Cream Mode activated");
  });
}

function applyTheme(theme) {
  document.documentElement.setAttribute("data-theme", theme);
  $("#theme-icon").textContent = theme === "starlight" ? "🌙" : "☀️";
  $("#theme-label").textContent = theme === "starlight" ? "1 AM Mode" : "Daylight";
}

// Mobile Nav
function initNav() {
  const btn = $("#mobile-menu-btn");
  const links = $("#nav-links");
  btn.addEventListener("click", () => links.classList.toggle("open"));
  $$("a", links).forEach((a) => a.addEventListener("click", () => links.classList.remove("open")));
}

// 2. Hero & 3D Parallax Stage
function initHero() {
  $("#hero-subtitle").textContent = KHUSHBOO_DATA.profile.tagline;

  const strip = $("#currently-strip");
  strip.innerHTML = KHUSHBOO_DATA.profile.currently
    .map(
      (c) => `
      <div class="currently-pill">
        <span>${c.icon}</span>
        <div><strong>${c.label}</strong><span>${c.value}</span></div>
      </div>`
    )
    .join("");

  const stage = $("#hero-3d-stage");
  const wrap = $(".hero-stage-wrap");
  wrap.addEventListener("mousemove", (e) => {
    const r = wrap.getBoundingClientRect();
    const x = (e.clientX - r.left) / r.width - 0.5;
    const y = (e.clientY - r.top) / r.height - 0.5;
    stage.style.transform = `rotateY(${x * 16}deg) rotateX(${-y * 16}deg)`;
  });
  wrap.addEventListener("mouseleave", () => {
    stage.style.transform = "rotateY(0deg) rotateX(0deg)";
  });

  // Pose switcher
  $$(".pose-chip").forEach((chip) => {
    chip.addEventListener("click", () => {
      $$(".pose-chip").forEach((c) => c.classList.remove("active"));
      chip.classList.add("active");
      const img = $("#hero-pose-img");
      img.style.opacity = "0";
      img.style.transform = "scale(0.94)";
      setTimeout(() => {
        img.src = chip.dataset.pose;
        $("#hero-pose-label").textContent = chip.dataset.label;
        img.style.opacity = "1";
        img.style.transform = "scale(1)";
      }, 180);
    });
  });
}

// 3. About Section
function initAbout() {
  $("#about-bio").innerHTML = KHUSHBOO_DATA.profile.bio.map((p) => `<p>${p}</p>`).join("");
  $("#about-traits").innerHTML = KHUSHBOO_DATA.profile.traits
    .map(
      (t) => `
      <div class="trait-card">
        <span class="trait-emoji">${t.emoji}</span>
        <h3>${t.title}</h3>
        <p>${t.desc}</p>
      </div>`
    )
    .join("");
}

// 4. Portfolio & Skills
function initPortfolio() {
  const filterBar = $("#portfolio-filters");
  filterBar.innerHTML = KHUSHBOO_DATA.portfolio.filters
    .map((f, i) => `<button class="filter-chip ${i === 0 ? "active" : ""}" data-filter="${f}">${f}</button>`)
    .join("");

  const renderGrid = (filter) => {
    const items =
      filter === "All"
        ? KHUSHBOO_DATA.portfolio.items
        : KHUSHBOO_DATA.portfolio.items.filter((x) => x.category === filter);

    $("#portfolio-grid").innerHTML = items
      .map(
        (item) => `
        <article class="project-card" data-id="${item.id}">
          <img src="${item.doodle}" alt="" class="project-doodle" />
          <span class="project-badge" style="border-left: 4px solid ${item.accent}">${item.badge} • ${item.year}</span>
          <h3>${item.title}</h3>
          <p>${item.summary}</p>
          <div class="tag-row">
            ${item.tags.map((t) => `<span class="tag-pill">${t}</span>`).join("")}
          </div>
        </article>`
      )
      .join("");

    $$(".project-card").forEach((card) => {
      card.addEventListener("click", () => openProjectModal(card.dataset.id));
    });
  };

  renderGrid("All");
  $$(".filter-chip", filterBar).forEach((btn) => {
    btn.addEventListener("click", () => {
      $$(".filter-chip", filterBar).forEach((b) => b.classList.remove("active"));
      btn.classList.add("active");
      renderGrid(btn.dataset.filter);
    });
  });

  // Skills
  $("#skills-bars").innerHTML = KHUSHBOO_DATA.portfolio.skills
    .map(
      (s) => `
      <div class="skill-item">
        <div class="skill-meta"><span>${s.name}</span><span>${s.level}%</span></div>
        <div class="skill-track"><div class="skill-fill" data-level="${s.level}"></div></div>
      </div>`
    )
    .join("");
}

function openProjectModal(id) {
  const item = KHUSHBOO_DATA.portfolio.items.find((x) => x.id === id);
  if (!item) return;
  $("#modal-badge").textContent = `${item.badge} • ${item.year}`;
  $("#modal-title").textContent = item.title;
  $("#modal-details").textContent = item.details;
  $("#modal-tags").innerHTML = item.tags.map((t) => `<span class="tag-pill">${t}</span>`).join("");
  $("#project-modal").hidden = false;
}

function initModal() {
  const modal = $("#project-modal");
  $("#modal-close").addEventListener("click", () => (modal.hidden = true));
  modal.addEventListener("click", (e) => {
    if (e.target === modal) modal.hidden = true;
  });
}

// 5. Journal & Shayari
function initJournal() {
  const render = (type) => {
    const list =
      type === "all"
        ? KHUSHBOO_DATA.journal.shayaris
        : KHUSHBOO_DATA.journal.shayaris.filter((s) => s.type === type);

    $("#journal-grid").innerHTML = list
      .map(
        (s) => `
        <article class="shayari-card">
          <p class="shayari-text">${s.text}</p>
          <span class="shayari-author">— ${s.author}</span>
        </article>`
      )
      .join("");
  };
  render("all");

  $$("#journal-filters .filter-chip").forEach((btn) => {
    btn.addEventListener("click", () => {
      $$("#journal-filters .filter-chip").forEach((b) => b.classList.remove("active"));
      btn.classList.add("active");
      render(btn.dataset.jfilter);
    });
  });
}

// 6. Playlist & Web Audio Ambient Synth
function initPlaylist() {
  let idx = 0;
  let playing = false;
  let audioCtx = null;
  let loopTimer = null;

  const renderTracks = () => {
    const t = KHUSHBOO_DATA.playlist[idx];
    $("#np-title").textContent = t.title;
    $("#np-artist").textContent = t.artist;
    $("#np-mood").textContent = t.mood;

    $("#track-list").innerHTML = KHUSHBOO_DATA.playlist
      .map(
        (tr, i) => `
        <div class="track-row ${i === idx ? "active" : ""}" data-idx="${i}">
          <div>
            <strong>${i === idx && playing ? "🔊 " : ""}${tr.title}</strong><br />
            <small>${tr.artist}</small>
          </div>
          <span>${tr.duration}</span>
        </div>`
      )
      .join("");

    $$(".track-row").forEach((row) => {
      row.addEventListener("click", () => {
        idx = Number(row.dataset.idx);
        if (!playing) togglePlay();
        else renderTracks();
      });
    });
  };

  function playChordNote() {
    if (!playing) return;
    if (!audioCtx) audioCtx = new (window.AudioContext || window.webkitAudioContext)();
    const notes = KHUSHBOO_DATA.playlist[idx].notes;
    const freq = notes[Math.floor(Math.random() * notes.length)];
    const osc = audioCtx.createOscillator();
    const gain = audioCtx.createGain();
    osc.type = "sine";
    osc.frequency.setValueAtTime(freq, audioCtx.currentTime);
    gain.gain.setValueAtTime(0.001, audioCtx.currentTime);
    gain.gain.exponentialRampToValueAtTime(0.055, audioCtx.currentTime + 0.15);
    gain.gain.exponentialRampToValueAtTime(0.0008, audioCtx.currentTime + 2.1);
    osc.connect(gain);
    gain.connect(audioCtx.destination);
    osc.start();
    osc.stop(audioCtx.currentTime + 2.2);
  }

  function togglePlay() {
    playing = !playing;
    $("#play-toggle").textContent = playing ? "⏸ Pause Vibe" : "▶ Play Vibe";
    $("#vinyl-disc").classList.toggle("spinning", playing);
    $("#equalizer").classList.toggle("active", playing);
    clearInterval(loopTimer);
    if (playing) {
      playChordNote();
      loopTimer = setInterval(playChordNote, 1300);
    }
    renderTracks();
  }

  $("#play-toggle").addEventListener("click", togglePlay);
  $("#prev-track").addEventListener("click", () => {
    idx = (idx - 1 + KHUSHBOO_DATA.playlist.length) % KHUSHBOO_DATA.playlist.length;
    renderTracks();
  });
  $("#next-track").addEventListener("click", () => {
    idx = (idx + 1) % KHUSHBOO_DATA.playlist.length;
    renderTracks();
  });

  renderTracks();
}

// 7. Polaroid 3D Flip Gallery
function initGallery() {
  $("#polaroid-grid").innerHTML = KHUSHBOO_DATA.memories
    .map(
      (m) => `
      <div class="polaroid-scene">
        <div class="polaroid-card">
          <div class="polaroid-face">
            <div class="polaroid-photo">
              <span class="polaroid-vibe">${m.emoji} ${m.vibe}</span>
              <img src="${m.pose}" alt="${m.title}" />
            </div>
            <p class="handwritten polaroid-caption">${m.caption}</p>
          </div>
          <div class="polaroid-face polaroid-back">
            <span class="polaroid-vibe">${m.date}</span>
            <h3>${m.title}</h3>
            <p>${m.story}</p>
            <small class="handwritten">Tap to flip back ↺</small>
          </div>
        </div>
      </div>`
    )
    .join("");

  $$(".polaroid-scene").forEach((scene) => {
    scene.addEventListener("click", () => {
      $(".polaroid-card", scene).classList.toggle("flipped");
    });
  });
}

// 8. Keepsakes Shelf
function initKeepsakes() {
  const stage = $("#keepsake-stage");
  const renderTab = (tab) => {
    if (tab === "certificate") {
      const c = KHUSHBOO_DATA.keepsakes.certificate;
      stage.innerHTML = `
        <div class="certificate-card" id="cert-card">
          <div class="cert-foil"></div>
          <span class="section-kicker">${c.institution}</span>
          <h3>${c.title}</h3>
          <p class="cert-recipient">${c.recipient}</p>
          <p class="cert-body">${c.body}</p>
          <div class="cert-footer">
            <span>Awarded by: <strong>${c.awardedBy}</strong></span>
            <span>Date: <strong>${c.date}</strong></span>
          </div>
        </div>`;
      const cert = $("#cert-card");
      cert.addEventListener("mousemove", (e) => {
        const r = cert.getBoundingClientRect();
        cert.style.setProperty("--mx", `${((e.clientX - r.left) / r.width) * 100}%`);
        cert.style.setProperty("--my", `${((e.clientY - r.top) / r.height) * 100}%`);
      });
    } else if (tab === "report-card") {
      const rc = KHUSHBOO_DATA.keepsakes.reportCard;
      stage.innerHTML = `
        <div class="skills-panel">
          <h3>${rc.title} — Overall: ${rc.overall}</h3>
          <p class="section-lead" style="margin-bottom:18px">${rc.remark}</p>
          <div class="report-grid">
            ${rc.grades
              .map(
                (g) => `
              <div class="grade-row">
                <div><strong>${g.subject}</strong><br /><small>${g.marks}</small></div>
                <span class="grade-pill">${g.grade}</span>
              </div>`
              )
              .join("")}
          </div>
        </div>`;
    } else {
      stage.innerHTML = `
        <div class="traits-grid">
          ${KHUSHBOO_DATA.keepsakes.reasons
            .map(
              (r) => `
            <div class="trait-card">
              <span class="trait-emoji">${r.emoji}</span>
              <h3>${r.title}</h3>
              <p>${r.detail}</p>
            </div>`
            )
            .join("")}
        </div>`;
    }
  };

  renderTab("certificate");
  $$(".ks-tab").forEach((btn) => {
    btn.addEventListener("click", () => {
      $$(".ks-tab").forEach((b) => b.classList.remove("active"));
      btn.classList.add("active");
      renderTab(btn.dataset.kstab);
    });
  });
}

// 9. Stickers & Guestbook
function initStickersAndGuestbook() {
  const counts = JSON.parse(localStorage.getItem("khushboo_stickers") || "{}");
  const grid = $("#sticker-grid");

  const renderStickers = () => {
    grid.innerHTML = KHUSHBOO_DATA.stickers
      .map(
        (s) => `
        <button class="sticker-btn" type="button" data-id="${s.id}" title="${s.label}">
          <img src="${s.img}" alt="${s.label}" />
          <span class="sticker-count">${counts[s.id] || 0}</span>
        </button>`
      )
      .join("");

    $$(".sticker-btn", grid).forEach((btn) => {
      btn.addEventListener("click", () => {
        const id = btn.dataset.id;
        counts[id] = (counts[id] || 0) + 1;
        localStorage.setItem("khushboo_stickers", JSON.stringify(counts));
        const st = KHUSHBOO_DATA.stickers.find((x) => x.id === id);
        showToast(st.toast);
        renderStickers();
      });
    });
  };
  renderStickers();

  // Guestbook
  const defaultNotes = [
    { name: "Dhruv", msg: "From 21 research papers to 1 AM conversations — always rooting for you! 💫" }
  ];
  const notes = JSON.parse(localStorage.getItem("khushboo_guestbook") || JSON.stringify(defaultNotes));

  const renderNotes = () => {
    $("#guestbook-notes").innerHTML = notes
      .slice(0, 4)
      .map((n) => `<div class="gb-note"><strong>${n.name}:</strong> ${n.msg}</div>`)
      .join("");
  };
  renderNotes();

  $("#guestbook-form").addEventListener("submit", (e) => {
    e.preventDefault();
    const name = $("#gb-name").value.trim();
    const msg = $("#gb-msg").value.trim();
    if (!name || !msg) return;
    notes.unshift({ name, msg });
    localStorage.setItem("khushboo_guestbook", JSON.stringify(notes));
    e.target.reset();
    renderNotes();
    showToast("💌 Note pinned to Khushboo's board!");
  });
}

// 10. Scroll Reveal + Skill Bar Fill + Ambient Sparkle Canvas
function initScrollAndCanvas() {
  const obs = new IntersectionObserver(
    (entries) => {
      entries.forEach((entry) => {
        if (entry.isIntersecting) {
          entry.target.classList.add("visible");
          $$(".skill-fill", entry.target).forEach((bar) => {
            bar.style.width = `${bar.dataset.level}%`;
          });
        }
      });
    },
    { threshold: 0.14 }
  );
  $$(".reveal").forEach((el) => obs.observe(el));

  // Ambient Canvas Particles
  const canvas = $("#ambient-canvas");
  const ctx = canvas.getContext("2d");
  const resize = () => {
    canvas.width = window.innerWidth;
    canvas.height = window.innerHeight;
  };
  resize();
  window.addEventListener("resize", resize);

  const dots = Array.from({ length: 26 }, () => ({
    x: Math.random() * canvas.width,
    y: Math.random() * canvas.height,
    r: Math.random() * 2.4 + 1,
    vy: Math.random() * 0.3 + 0.12,
    alpha: Math.random() * 0.4 + 0.15
  }));

  function tick() {
    ctx.clearRect(0, 0, canvas.width, canvas.height);
    const isStar = document.documentElement.getAttribute("data-theme") === "starlight";
    dots.forEach((d) => {
      d.y -= d.vy;
      if (d.y < -10) {
        d.y = canvas.height + 10;
        d.x = Math.random() * canvas.width;
      }
      ctx.beginPath();
      ctx.arc(d.x, d.y, d.r, 0, Math.PI * 2);
      ctx.fillStyle = isStar ? `rgba(244, 184, 114, ${d.alpha})` : `rgba(232, 141, 158, ${d.alpha})`;
      ctx.fill();
    });
    requestAnimationFrame(tick);
  }
  tick();
}

// Boot
document.addEventListener("DOMContentLoaded", () => {
  initTheme();
  initNav();
  initHero();
  initAbout();
  initPortfolio();
  initModal();
  initJournal();
  initPlaylist();
  initGallery();
  initKeepsakes();
  initStickersAndGuestbook();
  initScrollAndCanvas();
});
