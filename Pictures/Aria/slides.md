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

![bg contain](./Aria_Fawn_Shower.jpg)

---

![bg contain](./Aria_Couch_Morning.jpg)

---

![bg contain](./Aria_Fawn_Water.jpg)

---

![bg contain](./Aria_Fawn_Shower_Good.jpg)

---

![bg contain](./Aria_Couch.jpg)

---

![bg contain](./Aria_Fawn_Couch_3.jpg)

---

![bg contain](./Aria_Fawn_Beach_1.jpg)

---

![bg contain](./Aria_Fawn_Shower_Cock.jpg)

<script>
setInterval(() => {
  const nextBtn = document.querySelector('button[data-bespoke-marp-osc=next]');
  const targetKey = nextBtn && nextBtn.disabled ? 'Home' : 'ArrowRight';
  document.dispatchEvent(new KeyboardEvent('keydown', { key: targetKey }));
}, 5000);
</script>
