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

![bg contain](./Empress_Thunder_Bath.jpg)

---

![bg contain](./Empress_Bath.jpg)

---

![bg contain](./Empress_Profile.jpg)

---

![bg contain](./Empress_Anime_Garden.jpg)

---

![bg contain](./Empress_Thunder_Waterfall_2.jpg)

---

![bg contain](./Empress_Thunder_Waterfall_1.jpg)

---

![bg contain](./Empress_Garden.jpg)

---

![bg contain](./Empress_Profile_3.jpg)

---

![bg contain](./Empress_Profile_2.jpg)

<script>
setInterval(() => {
  const nextBtn = document.querySelector('button[data-bespoke-marp-osc=next]');
  const targetKey = nextBtn && nextBtn.disabled ? 'Home' : 'ArrowRight';
  document.dispatchEvent(new KeyboardEvent('keydown', { key: targetKey }));
}, 5000);
</script>
