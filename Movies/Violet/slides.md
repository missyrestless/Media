---
marp: true
transition: dissolve
style: |
  @keyframes marp-transition-dissolve {
    from {
      opacity: 1;
      --marp-transition-duration: 1s;
    }
    to {
      opacity: 0;
    }
  }
---

<style>
section {
  display: flex;
  flex-direction: column;
  justify-content: center;
  align-items: center;
}

video {
  max-width: 100%;
  max-height: 100%;
  width: auto;
  height: auto;
  object-fit: contain;
}
</style>

<video src="./Violet_Thunder_Fucking_Good.mp4" controls autoplay loop></video>

---

<video src="./Violet_Mirror_Towel.mp4" controls autoplay loop></video>

---

<video src="./Violet_Rear_Fuck_Me.mp4" controls autoplay loop></video>

---

<video src="./Violet_Eirlys_Na_Cockpit.mp4" controls autoplay loop></video>

---

<video src="./Violet_Squirt.mp4" controls autoplay loop></video>

---

<video src="./Violet_Thunder_Legs_Waist_Fuck.mp4" controls autoplay loop></video>

---

<video src="./Violet_Side_Touch.mp4" controls autoplay loop></video>

<script>
setInterval(() => {
  const nextBtn = document.querySelector('button[data-bespoke-marp-osc=next]');
  const targetKey = nextBtn && nextBtn.disabled ? 'Home' : 'ArrowRight';
  document.dispatchEvent(new KeyboardEvent('keydown', { key: targetKey }));
}, 30000);
</script>

<script>
document.addEventListener('DOMContentLoaded', () => {
  const syncVideos = () => {
    const sections = document.querySelectorAll('section');
    const currentHash = window.location.hash.replace('#', '');
    sections.forEach((section, index) => {
      const isHashMatch = currentHash === String(index + 1) || (currentHash === '' && index === 0);
      const isBespokeActive =
        section.getAttribute('data-bespoke-view') === 'active' ||
        section.getAttribute('aria-hidden') === 'false';
      const hasBespokeAttrs =
        section.hasAttribute('data-bespoke-view') || section.hasAttribute('aria-hidden');
      const isVisible = hasBespokeAttrs ? isBespokeActive : isHashMatch;
      section.querySelectorAll('video').forEach((video) => {
        if (!isVisible) {
          video.pause();
          video.currentTime = 0;
        } else if (video.hasAttribute('autoplay')) {
          video.play().catch(() => {});
        }
      });
    });
  };
  window.addEventListener('hashchange', syncVideos);
  const observer = new MutationObserver(syncVideos);
  observer.observe(document.body, {
    attributes: true,
    subtree: true,
    attributeFilter: ['data-bespoke-view', 'aria-hidden', 'class'],
  });
  syncVideos();
});
</script>
