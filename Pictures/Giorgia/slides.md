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

![bg contain](./Giorgia_PG_Paradise.jpg)

---

![bg contain](./Giorgia_Profile_Sultry.jpg)

---

![bg contain](./Giorgia_Suzi_Thunder_Sauna.jpg)

---

![bg contain](./Giorgia_PG_Me_Otters.jpg)

---

![bg contain](./Giorgia_Truckbed_Cute.jpg)

---

![bg contain](./Giorgia_PG_Portfolio.jpg)

---

![bg contain](./Giorgia_Thunder_Fireplace.jpg)

---

![bg contain](./Giorgia_Thunder_Sauna_1.jpg)

---

![bg contain](./Giorgia_Thunder_Sauna_2.jpg)

---

![bg contain](./Giorgia_Thunder_Sauna_PG.jpg)

---

![bg contain](./Giorgia_Suzi_Sauna.jpg)

---

![bg contain](./Giorgia_Boots_Sultry.jpg)

---

![bg contain](./Giorgia_PG_Nice.jpg)

---

![bg contain](./Giorgia_PG_1.jpg)

---

![bg contain](./Giorgia_Velvet_Gown.jpg)

---

![bg contain](./Giorgia_Thunder_Hottub_1.jpg)

---

![bg contain](./Giorgia_Thunder_Hottub_3.jpg)

---

![bg contain](./Giorgia_Nude_Elegant.jpg)

---

![bg contain](./Giorgia_Thunder_Hottub_2.jpg)

<script>
setInterval(() => {
  const nextBtn = document.querySelector('button[data-bespoke-marp-osc=next]');
  const targetKey = nextBtn && nextBtn.disabled ? 'Home' : 'ArrowRight';
  document.dispatchEvent(new KeyboardEvent('keydown', { key: targetKey }));
}, 5000);
</script>
