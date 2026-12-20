/* ============================================================
   Nokia X2 OS 2.5 Update 2 — Interactive 480x800 Metro Simulator
   Pure JS · Zero Dependencies
   Matches real Update 2 layout:
   - Mathematically center-aligned status bar (center_y = 13/26)
   - Instant battery % toggle (PercentObserver simulation)
   - Edge-to-edge 2x2 WP 8.1 Folder tile + drag/tap extract to Home
   - Floating dual circular buttons bottom-right (All Apps + Recents)
   ============================================================ */
(function () {
  "use strict";

  // Crisp monochrome WP 8.1 SVG glyphs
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
    mail: `<svg viewBox="0 0 24 24" fill="currentColor"><path d="M3 5h18v14H3V5zm9 7L5 7v10h14V7l-7 5z"/></svg>`,
    contacts: `<svg viewBox="0 0 24 24" fill="currentColor"><path d="M12 12a4 4 0 100-8 4 4 0 000 8zm0 2c-4.4 0-8 2.2-8 5v1h16v-1c0-2.8-3.6-5-8-5z"/></svg>`,
    calendar: `<svg viewBox="0 0 24 24" fill="currentColor"><path d="M7 2v2H5a2 2 0 00-2 2v14a2 2 0 002 2h14a2 2 0 002-2V6a2 2 0 00-2-2h-2V2h-2v2H9V2H7zm12 8H5v10h14V10z"/></svg>`,
    notes: `<svg viewBox="0 0 24 24" fill="currentColor"><path d="M4 3h16v13l-5 5H4V3zm10 15.5L18.5 14H14v4.5zM7 7v2h10V7H7zm0 4v2h10v-2H7z"/></svg>`,
    recorder: `<svg viewBox="0 0 24 24" fill="currentColor"><path d="M12 14a3 3 0 003-3V6a3 3 0 10-6 0v5a3 3 0 003 3zm5-3a5 5 0 01-10 0H5a7 7 0 006 6.9V21h2v-3.1A7 7 0 0019 11h-2z"/></svg>`
  };

  // Pre-built tiles with a WP 8.1 edge-to-edge 4-item Folder ("Tiện ích") and extra rows
  // so users can scroll all the way down and verify bottom padding clears both circular buttons.
  function defaultTiles() {
    return [
      { kind: "app", id: "phone", name: "Điện thoại", color: "#00b85c", icon: "phone", span: 1 },
      { kind: "app", id: "msg", name: "Tin nhắn", color: "#00bce4", icon: "msg", span: 1 },
      { kind: "app", id: "weather", name: "TP. HCM · 30°", sub: "Nắng nhẹ · Update 2", color: "#0050ef", icon: "weather", span: 2 },
      {
        kind: "folder",
        id: "folder_utils",
        name: "Tiện ích",
        color: "#0f766e",
        span: 1,
        items: [
          { kind: "app", id: "calc", name: "Máy tính", color: "#334155", icon: "calc", span: 1 },
          { kind: "app", id: "clock", name: "Đồng hồ", color: "#0f766e", icon: "clock", span: 1 },
          { kind: "app", id: "radio", name: "FM Radio", color: "#9333ea", icon: "radio", span: 1 },
          { kind: "app", id: "files", name: "Tệp tin", color: "#ca8a04", icon: "files", span: 1 }
        ]
      },
      { kind: "app", id: "camera", name: "Máy ảnh", color: "#fa6800", icon: "camera", span: 1 },
      { kind: "app", id: "gallery", name: "Ảnh", color: "#6a00ff", icon: "gallery", span: 1 },
      { kind: "app", id: "music", name: "Nhạc", color: "#e51400", icon: "music", span: 1 },
      { kind: "app", id: "browser", name: "Trình duyệt", color: "#1ba1e2", icon: "browser", span: 1 },
      { kind: "app", id: "store", name: "Cửa hàng", color: "#107c10", icon: "store", span: 1 },
      { kind: "app", id: "map", name: "Bản đồ", color: "#008a45", icon: "map", span: 1 },
      { kind: "app", id: "mail", name: "Thư", color: "#00bce4", icon: "mail", span: 1 },
      { kind: "app", id: "contacts", name: "Danh bạ", color: "#d83b01", icon: "contacts", span: 1 },
      { kind: "app", id: "calendar", name: "Lịch", color: "#0078d4", icon: "calendar", span: 1 },
      { kind: "app", id: "notes", name: "Ghi chú", color: "#e3a21a", icon: "notes", span: 1 },
      { kind: "app", id: "recorder", name: "Ghi âm", color: "#dc2626", icon: "recorder", span: 1 },
      { kind: "app", id: "settings", name: "Cài đặt", color: "#4b5563", icon: "settings", span: 1 }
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
  const BATTERY_LEVEL = 84;

  const state = {
    sim1: true,
    sim2: true,
    wifi: true,
    charging: false,
    showBattPct: true,
    tiles: defaultTiles(),
    mergeMode: false,
    selectedMergeId: null,
    openFolderId: null,
    folderSeq: 1,
    recentsOpen: false,
    appListOpen: false,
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
    sbBattPct: document.getElementById("sbBattPct"),
    sbClock: document.getElementById("sbClock"),
    tileGrid: document.getElementById("tileGrid"),
    homeAppListBtn: document.getElementById("homeAppListBtn"),
    homeRecentsBtn: document.getElementById("homeRecentsBtn"),
    folderPopup: document.getElementById("folderPopup"),
    folderPopupTitle: document.getElementById("folderPopupTitle"),
    folderGrid: document.getElementById("folderGrid"),
    folderDropOut: document.getElementById("folderDropOut"),
    folderCloseBtn: document.getElementById("folderCloseBtn"),
    folderUngroupBtn: document.getElementById("folderUngroupBtn"),
    applistOverlay: document.getElementById("applistOverlay"),
    applistScroll: document.getElementById("applistScroll"),
    applistClose: document.getElementById("applistClose"),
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
    togBattPct: document.getElementById("togBattPct"),
    btnMergeMode: document.getElementById("btnMergeMode"),
    btnOpenDemoFolder: document.getElementById("btnOpenDemoFolder"),
    btnOpenAppList: document.getElementById("btnOpenAppList"),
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

  // ---------- Status Bar SVGs (exact center_y = 13.00 inside viewBox height 26) ----------
  // Matches real Update 2 stat_sys_battery_100.png (top=5, bottom=21, h=16, center_y=13.00).
  function renderSignalSvg(simIdx, hasSim, level) {
    const dim = "rgba(255,255,255,0.38)";
    const white = "#ffffff";
    const heights = [5.2, 8.6, 12.2, 16];
    let bars = "";
    for (let i = 0; i < 4; i++) {
      const h = heights[i];
      const x = 14.5 + i * 5.2; // relaxed airy spacing like U2-1
      const y = 21 - h;
      const fill = hasSim && i < level ? white : dim;
      bars += `<rect x="${x}" y="${y}" width="3.1" height="${h}" fill="${fill}"/>`;
    }
    if (!hasSim) {
      return `<svg width="23" height="16" viewBox="0 0 36 26" aria-label="SIM ${simIdx} không có SIM">
        ${bars}
        <path d="M2.2 6.8 L8.4 13 M8.4 6.8 L2.2 13" stroke="#ffffff" stroke-width="2.1" stroke-linecap="square"/>
        <text x="12.5" y="13.2" fill="rgba(255,255,255,0.9)" font-size="8.2" font-weight="700" text-anchor="end" font-family="Open Sans,sans-serif">${simIdx}</text>
      </svg>`;
    }
    return `<svg width="23" height="16" viewBox="0 0 36 26" aria-label="SIM ${simIdx} có sóng">
      ${bars}
      <text x="12" y="12.8" fill="#ffffff" font-size="9.5" font-weight="700" text-anchor="end" font-family="Open Sans,sans-serif">${simIdx}</text>
    </svg>`;
  }

  function renderWifiSvg(on) {
    const active = on ? "#ffffff" : "rgba(255,255,255,0.36)";
    // Spans y=5..21 (center_y=13.00)
    return `<svg width="19" height="16" viewBox="0 0 30 26" aria-label="Wi-Fi">
      <circle cx="15" cy="19.3" r="1.9" fill="${active}"/>
      <path d="M10.4 15.6a6.6 6.6 0 019.2 0" fill="none" stroke="${active}" stroke-width="2.2" stroke-linecap="round"/>
      <path d="M6.8 11.7a11.4 11.4 0 0116.4 0" fill="none" stroke="${active}" stroke-width="2.2" stroke-linecap="round"/>
      <path d="M3.2 7.8a16.4 16.4 0 0123.6 0" fill="none" stroke="${active}" stroke-width="2.2" stroke-linecap="round"/>
    </svg>`;
  }

  function renderBatterySvg(charging) {
    const fill = charging ? "#00bce4" : "#ffffff";
    const bolt = charging
      ? `<path d="M15.4 4.2L10 13.4h4.4L12.6 21.8 19.2 11.8h-4.4l0.6-7.6z" fill="#00bce4" stroke="#000" stroke-width="1.4" stroke-linejoin="round"/>`
      : "";
    // Exact U2-1 bbox: y=5..21 (h=16, center_y=13.00)
    return `<svg width="20" height="16" viewBox="0 0 32 26" aria-label="Pin WP 8.1">
      <rect x="1.5" y="5" width="25.5" height="16" fill="none" stroke="rgba(255,255,255,0.9)" stroke-width="1.8"/>
      <rect x="27.8" y="9.5" width="2.7" height="7" fill="rgba(255,255,255,0.9)"/>
      <rect x="4.2" y="7.7" width="17.2" height="10.6" fill="${fill}"/>
      ${bolt}
    </svg>`;
  }

  function renderStatusBar() {
    el.sbSim1.innerHTML = renderSignalSvg(1, state.sim1, 4);
    el.sbSim2.innerHTML = renderSignalSvg(2, state.sim2, 3);
    el.sbWifi.innerHTML = renderWifiSvg(state.wifi);
    el.sbBatt.innerHTML = renderBatterySvg(state.charging);

    el.sbBattPct.textContent = `${BATTERY_LEVEL}%`;
    el.sbBattPct.classList.toggle("is-hidden", !state.showBattPct);
    el.sbBattPct.classList.toggle("is-charging", state.charging);

    const setTog = (btn, on, onText, offText) => {
      btn.classList.toggle("is-on", on);
      btn.querySelector(".toggle-pill").textContent = on ? onText : offText;
    };
    setTog(el.togSim1, state.sim1, "CÓ SIM", "KHÔNG SIM ×");
    setTog(el.togSim2, state.sim2, "CÓ SIM", "KHÔNG SIM ×");
    setTog(el.togWifi, state.wifi, "BẬT", "TẮT");
    setTog(el.togBatt, state.charging, "ĐANG SẠC", "BÌNH THƯỜNG");
    setTog(el.togBattPct, state.showBattPct, `BẬT (${BATTERY_LEVEL}%)`, "TẮT");
  }

  function updateClock() {
    const d = new Date();
    const hh = String(d.getHours()).padStart(2, "0");
    const mm = String(d.getMinutes()).padStart(2, "0");
    el.sbClock.textContent = `${hh}:${mm}`;
  }

  // ---------- Merge / Folder / Extract-to-Home Logic ----------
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

  // Mirrors AppsMenuContent.extractFromFolderToHome: dissolves folder if only 1 app remains.
  function extractAppFromFolder(folderId, appId) {
    const fi = findTileIndex(folderId);
    if (fi === -1) return;
    const folder = state.tiles[fi];
    const ai = folder.items.findIndex((a) => a.id === appId);
    if (ai === -1) return;

    const [extracted] = folder.items.splice(ai, 1);
    state.tiles.splice(fi + 1, 0, extracted);

    if (folder.items.length <= 1) {
      const remaining = folder.items;
      state.tiles.splice(fi, 1, ...remaining);
      closeFolder();
      renderTiles();
      showToast(`Đã đưa "${extracted.name}" ra Home · tự giải thể "${folder.name}"`);
    } else {
      renderTiles();
      openFolder(folderId);
      showToast(`Đã đưa "${extracted.name}" ra màn hình chính`);
    }
  }

  let folderDragAppId = null;
  function openFolder(folderId) {
    const folder = state.tiles.find((t) => t.id === folderId && t.kind === "folder");
    if (!folder) return;
    closeAppList();
    closeRecents();
    state.openFolderId = folderId;
    el.folderPopupTitle.textContent = `${folder.name} (${folder.items.length})`;
    el.folderGrid.innerHTML = "";

    folder.items.forEach((app) => {
      const wrap = document.createElement("div");
      wrap.className = "tile folder-item-tile";
      wrap.style.background = app.color;
      wrap.draggable = true;
      wrap.dataset.appId = app.id;
      wrap.innerHTML = `
        <button type="button" class="folder-eject-btn" title="Đưa ${app.name} ra màn hình chính" aria-label="Đưa ${app.name} ra màn hình chính">↗</button>
        <span class="tile-icon">${ICONS[app.icon] || ""}</span>
        <span class="tile-label">${app.name}</span>`;

      wrap.querySelector(".folder-eject-btn").addEventListener("click", (e) => {
        e.stopPropagation();
        extractAppFromFolder(folderId, app.id);
      });

      wrap.addEventListener("click", () => {
        showToast(`Đang mở ${app.name}…`);
      });

      // HTML5 drag into drop-out zone
      wrap.addEventListener("dragstart", (e) => {
        folderDragAppId = app.id;
        wrap.classList.add("drag-source");
        e.dataTransfer.effectAllowed = "move";
        e.dataTransfer.setData("text/plain", `folder:${folderId}:${app.id}`);
      });

      wrap.addEventListener("dragend", () => {
        folderDragAppId = null;
        wrap.classList.remove("drag-source");
        el.folderDropOut.classList.remove("drag-over");
      });

      // Touch/pointer drag outside popup bounds also extracts straight to Home
      let startY = null;
      wrap.addEventListener("pointerdown", (e) => {
        if (e.target.closest(".folder-eject-btn") || e.pointerType === "mouse") return;
        startY = e.clientY;
      });
      wrap.addEventListener("pointerup", (e) => {
        if (startY === null) return;
        const dy = e.clientY - startY;
        startY = null;
        if (Math.abs(dy) > 78) {
          extractAppFromFolder(folderId, app.id);
        }
      });

      el.folderGrid.appendChild(wrap);
    });

    el.folderPopup.classList.add("open");
  }

  function closeFolder() {
    state.openFolderId = null;
    el.folderPopup.classList.remove("open");
    el.folderDropOut.classList.remove("drag-over");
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

  // ---------- Render Home Tiles ----------
  let dragId = null;
  function renderTiles() {
    el.tileGrid.innerHTML = "";
    state.tiles.forEach((tile) => {
      const btn = document.createElement("button");
      btn.type = "button";
      btn.className = "tile" + (tile.span === 2 ? " span-2" : "") + (tile.kind === "folder" ? " is-folder" : "");
      btn.style.background = tile.color;
      btn.dataset.id = tile.id;

      if (tile.span === 1) {
        btn.draggable = true;
      }
      if (state.selectedMergeId === tile.id) {
        btn.classList.add("merge-armed");
      }

      if (tile.kind === "folder") {
        // WP 8.1 edge-to-edge 2x2 preview with hairline 2px gap
        let minis = "";
        for (let i = 0; i < 4; i++) {
          const a = tile.items[i];
          if (a) {
            minis += `<span class="folder-mini" style="background:${a.color}">${ICONS[a.icon] || ""}</span>`;
          } else {
            minis += `<span class="folder-mini is-empty"></span>`;
          }
        }
        btn.innerHTML = `
          <div class="folder-preview">${minis}</div>
          <span class="folder-tile-label">${tile.name}</span>`;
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
        if (src && !src.startsWith("folder:") && src !== tile.id) {
          mergeTiles(src, tile.id);
        }
      });

      el.tileGrid.appendChild(btn);
    });
  }

  // ---------- All Apps List Overlay (AppsListFragment) ----------
  function bucketLetter(name) {
    const clean = name
      .normalize("NFD")
      .replace(/[\u0300-\u036f]/g, "")
      .replace(/Đ/g, "D")
      .replace(/đ/g, "d")
      .trim()
      .toUpperCase();
    return clean ? clean[0] : "#";
  }

  function gatherAllApps() {
    const list = [];
    state.tiles.forEach((t) => {
      if (t.kind === "folder") {
        t.items.forEach((a) => list.push(a));
      } else {
        list.push(t);
      }
    });
    return list.sort((a, b) => a.name.localeCompare(b.name, "vi"));
  }

  function openAppList() {
    closeFolder();
    closeRecents();
    state.appListOpen = true;
    const apps = gatherAllApps();
    el.applistScroll.innerHTML = "";
    let currentLetter = "";

    apps.forEach((app) => {
      const letter = bucketLetter(app.name);
      if (letter !== currentLetter) {
        currentLetter = letter;
        const header = document.createElement("div");
        header.className = "applist-letter";
        header.textContent = letter;
        el.applistScroll.appendChild(header);
      }
      const row = document.createElement("button");
      row.type = "button";
      row.className = "applist-row";
      row.innerHTML = `
        <span class="applist-badge" style="background:${app.color}">${ICONS[app.icon] || ""}</span>
        <span class="applist-name">${app.name}</span>`;
      row.addEventListener("click", () => {
        showToast(`Đang mở ${app.name}…`);
      });
      el.applistScroll.appendChild(row);
    });

    el.applistOverlay.classList.add("open");
  }

  function closeAppList() {
    state.appListOpen = false;
    el.applistOverlay.classList.remove("open");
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
    closeAppList();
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

  // ---------- Wire Folder Drag-Out Drop Zone ----------
  el.folderDropOut.addEventListener("dragover", (e) => {
    if (!folderDragAppId) return;
    e.preventDefault();
    el.folderDropOut.classList.add("drag-over");
  });
  el.folderDropOut.addEventListener("dragleave", () => {
    el.folderDropOut.classList.remove("drag-over");
  });
  el.folderDropOut.addEventListener("drop", (e) => {
    e.preventDefault();
    el.folderDropOut.classList.remove("drag-over");
    const payload = e.dataTransfer.getData("text/plain");
    if (payload && payload.startsWith("folder:")) {
      const parts = payload.split(":");
      extractAppFromFolder(parts[1], parts[2]);
    } else if (state.openFolderId && folderDragAppId) {
      extractAppFromFolder(state.openFolderId, folderDragAppId);
    }
  });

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
  el.togBattPct.addEventListener("click", () => {
    state.showBattPct = !state.showBattPct;
    renderStatusBar();
    showToast(state.showBattPct ? `Đã bật % pin (${BATTERY_LEVEL}%)` : "Đã tắt % pin");
  });

  el.btnMergeMode.addEventListener("click", () => {
    state.mergeMode = !state.mergeMode;
    state.selectedMergeId = null;
    el.btnMergeMode.classList.toggle("active", state.mergeMode);
    el.btnMergeMode.textContent = state.mergeMode ? "Đang bật chế độ Gộp (Bấm 2 ô)" : "Bật chế độ chạm để gộp nhóm";
    renderTiles();
    if (state.mergeMode) showToast("Chạm ô 1 rồi chạm ô 2 để tạo nhóm");
  });

  el.btnOpenDemoFolder.addEventListener("click", () => {
    const f = state.tiles.find((t) => t.kind === "folder");
    if (f) {
      openFolder(f.id);
    } else {
      showToast("Chưa có nhóm — hãy đặt lại lưới hoặc gộp 2 app");
    }
  });

  el.btnResetGrid.addEventListener("click", () => {
    closeFolder();
    closeAppList();
    state.tiles = defaultTiles();
    state.selectedMergeId = null;
    state.folderSeq = 1;
    renderTiles();
    showToast("Đã đặt lại lưới 4 cột mặc định");
  });

  el.btnOpenAppList.addEventListener("click", openAppList);
  el.homeAppListBtn.addEventListener("click", openAppList);
  el.applistClose.addEventListener("click", closeAppList);
  el.btnOpenRecents.addEventListener("click", openRecents);
  el.homeRecentsBtn.addEventListener("click", openRecents);
  el.recentsClose.addEventListener("click", closeRecents);
  el.recentsClearBtn.addEventListener("click", clearAllRecents);
  el.folderCloseBtn.addEventListener("click", closeFolder);
  el.folderUngroupBtn.addEventListener("click", ungroupOpenFolder);

  // Capacitive back/home buttons
  document.getElementById("capBack").addEventListener("click", () => {
    if (state.recentsOpen) closeRecents();
    else if (state.appListOpen) closeAppList();
    else if (state.openFolderId) closeFolder();
    else showToast("Phím Quay lại");
  });
  document.getElementById("capHome").addEventListener("click", () => {
    closeRecents();
    closeAppList();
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
