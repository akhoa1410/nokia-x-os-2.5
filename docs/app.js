(function () {
  var buttons = Array.prototype.slice.call(document.querySelectorAll('.shot-btn'));
  var lightbox = document.getElementById('lightbox');
  var lbImg = document.getElementById('lb-img');
  var lbCaption = document.getElementById('lb-caption');
  var closeBtn = lightbox ? lightbox.querySelector('.lb-close') : null;
  var prevBtn = lightbox ? lightbox.querySelector('.lb-prev') : null;
  var nextBtn = lightbox ? lightbox.querySelector('.lb-next') : null;

  if (!lightbox || !lbImg || !lbCaption || buttons.length === 0) return;

  var items = buttons.map(function (btn) {
    var img = btn.querySelector('img');
    return {
      src: img.getAttribute('src'),
      alt: img.getAttribute('alt') || ''
    };
  });
  var current = 0;

  function show(index) {
    current = (index + items.length) % items.length;
    lbImg.src = items[current].src;
    lbImg.alt = items[current].alt;
    lbCaption.textContent = items[current].alt;
    lightbox.hidden = false;
    document.body.style.overflow = 'hidden';
  }

  function hide() {
    lightbox.hidden = true;
    document.body.style.overflow = '';
  }

  buttons.forEach(function (btn, idx) {
    btn.addEventListener('click', function () {
      show(idx);
    });
  });

  closeBtn.addEventListener('click', hide);
  prevBtn.addEventListener('click', function () { show(current - 1); });
  nextBtn.addEventListener('click', function () { show(current + 1); });

  lightbox.addEventListener('click', function (e) {
    if (e.target === lightbox) hide();
  });

  document.addEventListener('keydown', function (e) {
    if (lightbox.hidden) return;
    if (e.key === 'Escape') hide();
    else if (e.key === 'ArrowLeft') show(current - 1);
    else if (e.key === 'ArrowRight') show(current + 1);
  });
})();
