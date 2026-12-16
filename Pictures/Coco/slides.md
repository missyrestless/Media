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

![bg contain](./Coco_Thunder_Hottub.jpg)

---

![bg contain](./Coco_Profile.jpg)

---

![bg contain](./Coco_Thunder_Holding.jpg)

---

![bg contain](./Coco_Thunder_Holding_2.jpg)

---

![bg contain](./Coco_Couch_PG.jpg)

---

![bg contain](./Coco_Thunder_Hottub_2.jpg)

---

![bg contain](./Coco_Thunder_Hottub_3.jpg)

---

![bg contain](./Coco_Thunder_Leg_Up.jpg)

<script>
setInterval(() => {
  const nextBtn = document.querySelector('button[data-bespoke-marp-osc=next]');
  const targetKey = nextBtn && nextBtn.disabled ? 'Home' : 'ArrowRight';
  document.dispatchEvent(new KeyboardEvent('keydown', { key: targetKey }));
}, 9000);
</script>
