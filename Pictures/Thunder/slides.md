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

![bg contain](./Thunder_Profile.jpg)

<script>
setInterval(() => {
  const nextBtn = document.querySelector('button[data-bespoke-marp-osc=next]');
  const targetKey = nextBtn && nextBtn.disabled ? 'Home' : 'ArrowRight';
  document.dispatchEvent(new KeyboardEvent('keydown', { key: targetKey }));
}, 9000);
</script>
