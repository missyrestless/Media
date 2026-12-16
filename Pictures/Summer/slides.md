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

![bg contain](./Summer_Daisy_Boards.jpg)

---

![bg contain](./Summer_Bed_Alone.jpg)

---

![bg contain](./Summer_Bed_Slit.jpg)

---

![bg contain](./Summer_Rising_Good.jpg)

---

![bg contain](./Summer_Bed_Hot.jpg)

---

![bg contain](./Summer_BW_Lean.jpg)

---

![bg contain](./Summer_Hand_Hip.jpg)

---

![bg contain](./Summer_Bed_Sultry.jpg)

---

![bg contain](./Summer_bed_elbows.jpg)

---

![bg contain](./Summer_Sultry_Nude.jpg)

---

![bg contain](./Summer_Workbench.jpg)

<script>
setInterval(() => {
  const nextBtn = document.querySelector('button[data-bespoke-marp-osc=next]');
  const targetKey = nextBtn && nextBtn.disabled ? 'Home' : 'ArrowRight';
  document.dispatchEvent(new KeyboardEvent('keydown', { key: targetKey }));
}, 9000);
</script>
