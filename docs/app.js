/* ============================================================
   Nokia X2 OS 2.5 Update 1 — Interactive 480x800 Metro Simulator
   Pure JS · Zero Dependencies
   ============================================================ */
(function () {
  "use strict";

  // SVG icon helpers (crisp monochrome WP 8.1 glyphs)
  const ICONS = {
    phone: `<svg viewBox="0 0 24 24" fill="currentColor"><path d="M6.6 10.8a15.1 15.1 0 006.6 6.6l2.2-2.2a1 1 0 011-.25 11.4 11.4 0 003.6.57 1 1 0 011 1V20a1 1 0 01-1 1A17 17 0 013 4a1 1 0 011-1h3.5a1 1 0 011 1c0 1.25.2 2.45.57 3.6a1 1 0 01-.25 1z"/></svg>`,
    msg: `<svg viewBox="0 0 24 24" fill="currentColor"><path d="M4 4h16a1 1 0 011 1v11a1 1 0 01-1 1H7l-4 4V5a1 1 0 011-1z"/></svg>`,
    camera: `<svg viewBox="0 0 24 24" fill="currentColor"><path d="M9 3l-1.8 2H4a2 2 0 00-2 2v11a2 2 0 002 2h16a2 2 0 002-2V7a2 2 0 00-2-2h-3.2L15 3H9zm3 14a4.5 4.5 0 110-9 4.5 4.5 0 010 9z"/></svg>`,
    gallery: `<svg viewBox="0 0 24 24" fill="currentColor"><path d="M3 4h18v16H3V4zm2 13l4.5-6 3.5 4.5 2.5-3L19 17H5zm3-9a1.8 1.8 0 100 3.6A1.8 1.8 0 008 8z"/></svg>`,
    music: `<svg viewBox="0 0 24 24" fill="currentColor"><path d="M12 3v10.55A4 4 0 1014 17V7h4V3h-6z"/></svg>`,
    browser: `<svg viewBox="0 0 24 24" fill="currentColor"><path d="M12 2a10 10 0 100 20 10 10 0 000-20zm7.9 9h-3a15 15 0 00-1.2-5 8 8 0 014.2 5zM12 4.1A13 13 0 0114.8 11H9.2A13 13 0 0112 4.1zM8.3 6A15 15 0 007.1 11h-3A8 8 0 018.3 6zM4.1 13h3a15 15 0 001.2 5 8 8 0 01-4.2-5zM12 19.9A13 13 0 019.2 13h5.6A13 13 0 0112 19.9zm3.7-1.9a15 15 0 001.2-5h3a8 8 0 01-4.2 5z"/></svg>`,
    settings: `<svg viewBox="0 0 24 24" fill="currentColor"><path d="M19.4 13a7.8 7.8 0 000-2l2-1.5-2-3.4-2.4.9a7.7 7.7 0 00-1.7-1L15 3.4h-4l-.4 2.6a7.7 7.7 0 00-1.7 1l-2.4-.9-2 3.4L6.6 11a7.8 7.8 0 000 2l-2 1.5 2 3.4 2.4-.9a7.7 7.7 0 001.7 1l.4 2.6h4l.4-2.6a7.7 7.7 0 001.7-1l2.4.9 2-3.4-2.2-1.5zM13 15a3 3 0 110-6 3 3 0 010 6z"/></svg>`,
    store: `<svg viewBox="0 0 24 24" fill="currentColor"><path d="M6 7V6a6 6 0 1112 0v1h3v14H3V7h3zm2 0h8V6a4 4 0 10-8 0v1z"/></svg>`,
    map: `<svg viewBox="0 0 24 24" fill="currentColor"><path d="M12 2a7 7 0 00-7 7c0 5.2 7 13 7 13s7-7.8 7-13a7 7 0 00-7-7zm0 9.5A2.5 2.5 0 1112 6.5a2.5 2.5 0 010 5z"/></svg>`,
    weather: `<svg viewBox="0 0 24 24" fill="currentColor"><path d="M6.5 19h11a4.5 4.5 0 00.9-8.9A5.5 5.5 0 007.8 8.4 4 4 0 006.5 19z"/></svg>`,
    calc: `<svg viewBox="0 0 24 24" fill="currentColor"><path d="M5 3h14a1 1 0 011 1v16a1 1 0 01-1 1H5a1 1 0 01-1-1V4a1 1 0 011-1zm2 3v4h10V6H7zm0 6v2h2v-2H7zm4 0v2h2v-2h-2zm4 0v6h2v-6h-2zm-8 4v2h2v-2H7zm4 0v2h2v-2h-2z"/></svg>`,
    clock: `<svg viewBox="0 0 24 24" fill="currentColor"><path d="M12 2a10 10 0 100 20 10 10 0 000-20zm1 10.6l4.2 2.5-1 1.6L11 13.7V6h2v6.6z"/></svg>`,
    radio: `<svg viewBox="0 0 24 24" fill="currentColor"><path d="M3 8h18v12H3V8zm12 6a2.5 2.5 0 100 5 2.5 2.5 0 000-5zM6 11v2h5v-2H6zm0 4v2h5v-2H6zM5.6 7L16.5 3l.7 1.9L9.8 7H5.6z"/></svg>`,
    files: `<svg viewBox="0 0 24 24" fill="currentColor"><path d="M10 4l2 2h9v14H3V4h7z"/></svg>`,
    mail: `<svg viewBox="0 0 24 24" fill="currentColor"><path d="M3 5h18v14H3V5zm9 7L5 7v10h14V7l-7 5z"/></svg>`
  };

  function defaultTiles() {
    return [
      { kind: "app", id: "phone", name: "Điện thoại", color: "#00b85c", icon: "phone", span: 1 },
      { kind: "app", id: "msg", name: "Tin nhắn", color: "#00bce4", icon: "msg", span: 1 },
      { kind: "app", id: "weather", name: "TP. HCM · 30°", sub: "Nắng nhẹ · WP 8.1", color: "#0050ef", icon: "weather", span: 2 },
      { kind: "app", id: "camera", name: "Máy ảnh", color: "#fa6800", icon: "camera", span: 1 },
      { kind: "app", id: "gallery", name: "Ảnh", color: "#6a00ff", icon: "gallery", span: 1 },
      { kind: "app", id: "music", name: "Nhạc", color: "#e51400", icon: "music", span: 1 },
      { kind: "app", id: "browser", name: "Trình duyệt", color: "#1ba1e2", icon: "browser", span: 1 },
      { kind: "app", id: "store", name: "Cửa hàng", color: "#107c10", icon: "store", span: 1 },
      { kind: "app", id: "map", name: "Bản đồ", color: "#008a45", icon: "map", span: 1 },
      { kind: "app", id: "mail", name: "Thư", color: "#00bce4", icon: "mail", span: 1 },
      { kind: "app", id: "settings", name: "Cài đặt", color: "#4b5563", icon: "settings", span: 1 },
      { kind: "app", id: "calc", name: "Máy tính", color: "#334155", icon: "calc", span: 1 },
      { kind: "app", id: "clock", name: "Đồng hồ", color: "#0f766e", icon: "clock", span: 1 },
      { kind: "app", id: "radio", name: "FM Radio", color: "#9333ea", icon: "radio", span: 1 },
      { kind: "app", id: "files", name: "Tệp tin", color: "#ca8a04", icon: "files", span: 1 }
    ];
  }

  function defaultRecents() {
    return [
      { id: "r_browser", name: "Trình duyệt", mem: 148, color: "#1ba1e2", icon: "browser" },
      { id: "r_msg", name: "Tin nhắn", mem: 64, color: "#00bce4", icon: "msg" },
      { id: "r_music", name: "Nhạc MixRadio", mem: 92, color: "#e51400", icon: "music" },
      { id: "r_settings", name: "Cài đặt", mem: 54, color: "#4b5563", icon: "settings" }
    ];
  }

  const TOTAL_RAM = 1024;
  const BASE_FREE_RAM = 368;

  const state = {
    sim1: true,
    sim2: true,
    wifi: true,
    charging: false,
    tiles: defaultTiles(),
    mergeMode: false,
    selectedMergeId: null,
    openFolderId: null,
    folderSeq: 1,
    recentsOpen: false,
    recents: defaultRecents()
  };

  // DOM refs
  const el = {
    menuToggle: document.getElementById("menuToggle"),
    navLinks: document.getElementById("navLinks"),
    sbSim1: document.getElementById("sbSim1"),
    sbSim2: document.getElementById("sbSim2"),
    sbWifi: document.getElementById("sbWifi"),
    sbBatt: document.getElementById("sbBatt"),
    sbClock: document.getElementById("sbClock"),
    tileGrid: document.getElementById("tileGrid"),
    homeRecentsBtn: document.getElementById("homeRecentsBtn"),
    folderPopup: document.getElementById("folderPopup"),
    folderPopupTitle: document.getElementById("folderPopupTitle"),
    folderGrid: document.getElementById("folderGrid"),
    folderCloseBtn: document.getElementById("folderCloseBtn"),
    folderUngroupBtn: document.getElementById("folderUngroupBtn"),
    recentsOverlay: document.getElementById("recentsOverlay"),
    recentsClose: document.getElementById("recentsClose"),
    recentsList: document.getElementById("recentsList"),
    recentsRam: document.getElementById("recentsRam"),
    recentsClearBtn: document.getElementById("recentsClearBtn"),
    phoneToast: document.getElementById("phoneToast"),
    togSim1: document.getElementById("togSim1"),
    togSim2: document.getElementById("togSim2"),
    togWifi: document.getElementById("togWifi"),
    togBatt: document.getElementById("togBatt"),
    btnMergeMode: document.getElementById("btnMergeMode"),
    btnQuickDemoFolder: document.getElementById("btnQuickDemoFolder"),
    btnResetGrid: document.getElementById("btnResetGrid"),
    btnOpenRecents: document.getElementById("btnOpenRecents")
  };

  let toastTimer = null;
  function showToast(msg) {
    el.phoneToast.textContent = msg;
    el.phoneToast.classList.add("show");
    clearTimeout(toastTimer);
    toastTimer = setTimeout(() => el.phoneToast.classList.remove("show"), 2200);
  }

  // ---------- Status Bar SVGs matching WP 8.1 script ----------
  function renderSignalSvg(simIdx, hasSim, level) {
    const dim = "rgba(255,255,255,0.4)";
    const white = "#ffffff";
    const barHeights = [5, 8, 11, 14];
    let bars = "";
    for (let i = 0; i < 4; i++) {
      const h = barHeights[i];
      const x = 13 + i * 4;
      const y = 16 - h;
      const fill = hasSim && i < level ? white : dim;
      bars += `<rect x="${x}" y="${y}" width="3" height="${h}" fill="${fill}"/>`;
    }
    if (!hasSim) {
      // Crisp white X + subtle SIM index (no ugly SIM frame)
      return `<svg width="29" height="17" viewBox="0 0 29 17" aria-label="SIM ${simIdx} không có SIM">
        ${bars}
        <path d="M2 3 L7.5 8.5 M7.5 3 L2 8.5" stroke="#ffffff" stroke-width="1.8" stroke-linecap="round"/>
        <text x="9.5" y="7.5" fill="rgba(255,255,255,0.9)" font-size="6.8" font-weight="700" font-family="Open Sans,sans-serif">${simIdx}</text>
      </svg>`;
    }
    return `<svg width="29" height="17" viewBox="0 0 29 17" aria-label="SIM ${simIdx} có sóng">
      ${bars}
      <text x="12" y="7.2" fill="#ffffff" font-size="6.8" font-weight="700" text-anchor="end" font-family="Open Sans,sans-serif">${simIdx}</text>
    </svg>`;
  }

  function renderWifiSvg(on) {
    const active = on ? "#ffffff" : "rgba(255,255,255,0.38)";
    return `<svg width="17" height="15" viewBox="0 0 24 20" aria-label="Wi-Fi">
      <circle cx="12" cy="17" r="2.1" fill="${active}"/>
      <path d="M7.6 13.2a6.2 6.2 0 018.8 0" fill="none" stroke="${active}" stroke-width="2.1" stroke-linecap="round"/>
      <path d="M4.6 9.8a10.4 10.4 0 0114.8 0" fill="none" stroke="${active}" stroke-width="2.1" stroke-linecap="round"/>
      <path d="M1.8 6.4a14.4 14.4 0 0120.4 0" fill="none" stroke="${active}" stroke-width="2.1" stroke-linecap="round"/>
    </svg>`;
  }

  function renderBatterySvg(charging) {
    const fill = charging ? "#00bce4" : "#ffffff";
    const bolt = charging
      ? `<path d="M12.5 2L8 8.5h3.5L10.5 14 15.5 7.2H12L12.5 2z" fill="#00bce4" stroke="#000" stroke-width="1"/>`
      : "";
    return `<svg width="24" height="14" viewBox="0 0 26 16" aria-label="Pin WP 8.1">
      <rect x="1" y="2.5" width="21" height="11" fill="none" stroke="rgba(255,255,255,0.85)" stroke-width="1.3"/>
      <rect x="22.5" y="5.5" width="2.2" height="5" fill="rgba(255,255,255,0.85)"/>
      <rect x="3" y="4.5" width="14" height="7" fill="${fill}"/>
      ${bolt}
    </svg>`;
  }

  function renderStatusBar() {
    el.sbSim1.innerHTML = renderSignalSvg(1, state.sim1, 4);
    el.sbSim2.innerHTML = renderSignalSvg(2, state.sim2, 3);
    el.sbWifi.innerHTML = renderWifiSvg(state.wifi);
    el.sbBatt.innerHTML = renderBatterySvg(state.charging);

    const setTog = (btn, on, onText, offText) => {
      btn.classList.toggle("is-on", on);
      btn.querySelector(".toggle-pill").textContent = on ? onText : offText;
    };
    setTog(el.togSim1, state.sim1, "CÓ SIM", "KHÔNG SIM ×");
    setTog(el.togSim2, state.sim2, "CÓ SIM", "KHÔNG SIM ×");
    setTog(el.togWifi, state.wifi, "BẬT", "TẮT");
    setTog(el.togBatt, state.charging, "ĐANG SẠC", "BÌNH THƯỜNG");
  }

  function updateClock() {
    const d = new Date();
    const hh = String(d.getHours()).padStart(2, "0");
    const mm = String(d.getMinutes()).padStart(2, "0");
    el.sbClock.textContent = `${hh}:${mm}`;
  }

  // ---------- Merge / Folder Logic (mirrors Launcher DB behavior) ----------
  function findTileIndex(id) {
    return state.tiles.findIndex((t) => t.id === id);
  }

  function mergeTiles(dragId, targetId) {
    if (!dragId || !targetId || dragId === targetId) return;
    const di = findTileIndex(dragId);
    const ti = findTileIndex(targetId);
    if (di === -1 || ti === -1) return;

    const dragTile = state.tiles[di];
    const targetTile = state.tiles[ti];
    if (dragTile.kind !== "app" || dragTile.span > 1) {
      showToast("Chỉ hỗ trợ gộp ô ứng dụng 1×1");
      return;
    }

    if (targetTile.kind === "folder") {
      targetTile.items.push(dragTile);
      state.tiles.splice(di, 1);
      showToast(`Đã thêm "${dragTile.name}" vào ${targetTile.name}`);
    } else if (targetTile.kind === "app" && targetTile.span === 1) {
      const folder = {
        kind: "folder",
        id: `folder_${state.folderSeq++}`,
        name: `Thư mục ${state.folderSeq - 1}`,
        color: targetTile.color,
        items: [targetTile, dragTile],
        span: 1
      };
      state.tiles[ti] = folder;
      state.tiles.splice(di, 1);
      showToast(`Đã tạo "${folder.name}" (${folder.items.length} app)`);
    } else {
      showToast("Không thể gộp vào ô Live Tile 2×1");
      return;
    }

    state.selectedMergeId = null;
    renderTiles();
  }

  function openFolder(folderId) {
    const folder = state.tiles.find((t) => t.id === folderId && t.kind === "folder");
    if (!folder) return;
    state.openFolderId = folderId;
    el.folderPopupTitle.textContent = folder.name;
    el.folderGrid.innerHTML = folder.items
      .map(
        (app) => `
        <button type="button" class="tile" style="background:${app.color}" data-app-launch="${app.name}">
          <span class="tile-icon">${ICONS[app.icon] || ""}</span>
          <span class="tile-label">${app.name}</span>
        </button>`
      )
      .join("");
    el.folderGrid.querySelectorAll("[data-app-launch]").forEach((b) => {
      b.addEventListener("click", () => showToast(`Đang mở ${b.dataset.appLaunch}…`));
    });
    el.folderPopup.classList.add("open");
  }

  function closeFolder() {
    state.openFolderId = null;
    el.folderPopup.classList.remove("open");
  }

  function ungroupOpenFolder() {
    const fi = findTileIndex(state.openFolderId);
    if (fi === -1) return;
    const folder = state.tiles[fi];
    state.tiles.splice(fi, 1, ...folder.items);
    closeFolder();
    renderTiles();
    showToast(`Đã bung "${folder.name}" về lưới 4 cột`);
  }

  let dragId = null;
  function renderTiles() {
    el.tileGrid.innerHTML = "";
    state.tiles.forEach((tile) => {
      const btn = document.createElement("button");
      btn.type = "button";
      btn.className = "tile" + (tile.span === 2 ? " span-2" : "");
      btn.style.background = tile.color;
      btn.dataset.id = tile.id;

      if (tile.span === 1) {
        btn.draggable = true;
      }
      if (state.selectedMergeId === tile.id) {
        btn.classList.add("merge-armed");
      }

      if (tile.kind === "folder") {
        const minis = tile.items
          .slice(0, 4)
          .map((a) => `<span class="folder-mini" style="background:${a.color}">${ICONS[a.icon] || ""}</span>`)
          .join("");
        btn.innerHTML = `
          <div class="folder-preview">${minis}</div>
          <span class="tile-label">${tile.name}</span>`;
      } else if (tile.span === 2) {
        btn.innerHTML = `
          <span class="tile-icon">${ICONS[tile.icon] || ""}</span>
          <span class="tile-label">${tile.name}</span>
          <span class="tile-live-sub">${tile.sub || ""}</span>`;
      } else {
        btn.innerHTML = `
          <span class="tile-icon">${ICONS[tile.icon] || ""}</span>
          <span class="tile-label">${tile.name}</span>`;
      }

      // Click handler: Merge mode OR open folder / app toast
      btn.addEventListener("click", () => {
        if (state.mergeMode) {
          if (tile.span > 1) {
            showToast("Chọn 2 ô ứng dụng 1×1 để gộp nhóm");
            return;
          }
          if (!state.selectedMergeId) {
            if (tile.kind === "folder") {
              openFolder(tile.id);
              return;
            }
            state.selectedMergeId = tile.id;
            renderTiles();
            showToast(`Chọn ô đích để gộp "${tile.name}" vào`);
          } else if (state.selectedMergeId === tile.id) {
            state.selectedMergeId = null;
            renderTiles();
          } else {
            mergeTiles(state.selectedMergeId, tile.id);
          }
          return;
        }

        if (tile.kind === "folder") {
          openFolder(tile.id);
        } else {
          showToast(`Đang mở ${tile.name}…`);
        }
      });

      // Desktop HTML5 Drag-and-Drop onto center of another tile
      btn.addEventListener("dragstart", (e) => {
        if (tile.kind !== "app" || tile.span > 1) {
          e.preventDefault();
          return;
        }
        dragId = tile.id;
        btn.classList.add("drag-source");
        e.dataTransfer.effectAllowed = "move";
        e.dataTransfer.setData("text/plain", tile.id);
      });

      btn.addEventListener("dragend", () => {
        dragId = null;
        el.tileGrid.querySelectorAll(".tile").forEach((t) => t.classList.remove("drag-source", "drag-over"));
      });

      btn.addEventListener("dragover", (e) => {
        if (!dragId || dragId === tile.id || tile.span > 1) return;
        e.preventDefault();
        btn.classList.add("drag-over");
      });

      btn.addEventListener("dragleave", () => {
        btn.classList.remove("drag-over");
      });

      btn.addEventListener("drop", (e) => {
        e.preventDefault();
        btn.classList.remove("drag-over");
        const src = e.dataTransfer.getData("text/plain") || dragId;
        if (src && src !== tile.id) {
          mergeTiles(src, tile.id);
        }
      });

      el.tileGrid.appendChild(btn);
    });
  }

  // ---------- Recents Multitasking Overlay ----------
  function calcFreeRam() {
    const used = state.recents.reduce((sum, r) => sum + r.mem, 0);
    return Math.min(TOTAL_RAM - 160, BASE_FREE_RAM + (358 - used));
  }

  function renderRecents() {
    const free = calcFreeRam();
    el.recentsRam.innerHTML = `RAM trống: <strong>${free} MB</strong><br>Tổng: ${TOTAL_RAM} MB`;

    if (state.recents.length === 0) {
      el.recentsList.innerHTML = `
        <div class="recents-empty">
          <span>Không có ứng dụng chạy nền.</span>
          <button type="button" class="recents-restore-btn" id="restoreRecentsBtn">Khôi phục demo</button>
        </div>`;
      const rb = document.getElementById("restoreRecentsBtn");
      if (rb) {
        rb.addEventListener("click", () => {
          state.recents = defaultRecents();
          renderRecents();
        });
      }
      return;
    }

    el.recentsList.innerHTML = "";
    state.recents.forEach((app) => {
      const card = document.createElement("div");
      card.className = "recent-card";
      card.style.borderLeftColor = app.color;
      card.innerHTML = `
        <div class="recent-card-left">
          <div class="recent-app-badge" style="background:${app.color}">${ICONS[app.icon] || ""}</div>
          <div>
            <div class="recent-name">${app.name}</div>
            <div class="recent-mem">${app.mem} MB · Vuốt ngang để đóng</div>
          </div>
        </div>
        <button type="button" class="recent-dismiss-x" aria-label="Đóng ${app.name}">×</button>`;

      const dismiss = () => {
        card.classList.add("dismissing");
        setTimeout(() => {
          state.recents = state.recents.filter((r) => r.id !== app.id);
          renderRecents();
        }, 145);
      };

      card.querySelector(".recent-dismiss-x").addEventListener("click", (e) => {
        e.stopPropagation();
        dismiss();
      });

      // Pointer swipe-to-dismiss gesture
      let startX = null;
      let dx = 0;
      card.addEventListener("pointerdown", (e) => {
        if (e.target.closest(".recent-dismiss-x")) return;
        startX = e.clientX;
        dx = 0;
        card.setPointerCapture(e.pointerId);
      });
      card.addEventListener("pointermove", (e) => {
        if (startX === null) return;
        dx = e.clientX - startX;
        card.style.transition = "none";
        card.style.transform = `translateX(${dx}px)`;
        card.style.opacity = String(Math.max(0.2, 1 - Math.abs(dx) / 170));
      });
      card.addEventListener("pointerup", () => {
        if (startX === null) return;
        card.style.transition = "";
        if (Math.abs(dx) > 58) {
          card.style.transform = `translateX(${dx > 0 ? 120 : -120}%)`;
          card.style.opacity = "0";
          setTimeout(() => {
            state.recents = state.recents.filter((r) => r.id !== app.id);
            renderRecents();
          }, 140);
        } else {
          card.style.transform = "";
          card.style.opacity = "";
        }
        startX = null;
      });

      el.recentsList.appendChild(card);
    });
  }

  function openRecents() {
    closeFolder();
    state.recentsOpen = true;
    renderRecents();
    el.recentsOverlay.classList.add("open");
  }

  function closeRecents() {
    state.recentsOpen = false;
    el.recentsOverlay.classList.remove("open");
  }

  function clearAllRecents() {
    if (state.recents.length === 0) {
      showToast("Đã sạch ứng dụng nền");
      return;
    }
    const freed = state.recents.reduce((s, r) => s + r.mem, 0);
    state.recents = [];
    renderRecents();
    const freeAfter = calcFreeRam();
    showToast(`Đã giải phóng ${freed} MB RAM (Trống: ${freeAfter} MB)`);
    setTimeout(closeRecents, 650);
  }

  // ---------- Wire Events ----------
  el.menuToggle.addEventListener("click", () => {
    el.navLinks.classList.toggle("open");
  });
  el.navLinks.querySelectorAll("a").forEach((a) => {
    a.addEventListener("click", () => el.navLinks.classList.remove("open"));
  });

  el.togSim1.addEventListener("click", () => { state.sim1 = !state.sim1; renderStatusBar(); });
  el.togSim2.addEventListener("click", () => { state.sim2 = !state.sim2; renderStatusBar(); });
  el.togWifi.addEventListener("click", () => { state.wifi = !state.wifi; renderStatusBar(); });
  el.togBatt.addEventListener("click", () => { state.charging = !state.charging; renderStatusBar(); });

  el.btnMergeMode.addEventListener("click", () => {
    state.mergeMode = !state.mergeMode;
    state.selectedMergeId = null;
    el.btnMergeMode.classList.toggle("active", state.mergeMode);
    el.btnMergeMode.textContent = state.mergeMode ? "Đang bật chế độ Gộp (Bấm 2 ô)" : "Bật chế độ chạm để gộp nhóm";
    renderTiles();
    if (state.mergeMode) showToast("Chạm ô 1 rồi chạm ô 2 để tạo nhóm");
  });

  el.btnQuickDemoFolder.addEventListener("click", () => {
    const firstApp = state.tiles.find((t) => t.kind === "app" && t.span === 1);
    const secondApp = state.tiles.find((t) => t.kind === "app" && t.span === 1 && t.id !== (firstApp && firstApp.id));
    if (firstApp && secondApp) {
      mergeTiles(secondApp.id, firstApp.id);
    } else {
      showToast("Hãy reset lưới để tạo lại nhóm demo");
    }
  });

  el.btnResetGrid.addEventListener("click", () => {
    closeFolder();
    state.tiles = defaultTiles();
    state.selectedMergeId = null;
    state.folderSeq = 1;
    renderTiles();
    showToast("Đã đặt lại lưới 4 cột mặc định");
  });

  el.btnOpenRecents.addEventListener("click", openRecents);
  el.homeRecentsBtn.addEventListener("click", openRecents);
  el.recentsClose.addEventListener("click", closeRecents);
  el.recentsClearBtn.addEventListener("click", clearAllRecents);
  el.folderCloseBtn.addEventListener("click", closeFolder);
  el.folderUngroupBtn.addEventListener("click", ungroupOpenFolder);

  // Capacitive back/home buttons
  document.getElementById("capBack").addEventListener("click", () => {
    if (state.recentsOpen) closeRecents();
    else if (state.openFolderId) closeFolder();
    else showToast("Phím Quay lại");
  });
  document.getElementById("capHome").addEventListener("click", () => {
    closeRecents();
    closeFolder();
  });

  // Flash Guide tabs
  document.querySelectorAll(".flash-tab").forEach((tab) => {
    tab.addEventListener("click", () => {
      const target = tab.dataset.tab;
      document.querySelectorAll(".flash-tab").forEach((t) => t.classList.toggle("active", t === tab));
      document.querySelectorAll(".flash-panel").forEach((p) => p.classList.toggle("active", p.id === target));
    });
  });

  // Boot
  updateClock();
  setInterval(updateClock, 30000);
  renderStatusBar();
  renderTiles();
  renderRecents();
})();
