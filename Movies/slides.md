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

<video src="./Maya/Maya_Thunder_Hottub_Oral.mp4" controls autoplay loop></video>

---

<video src="./Maya/Maya_Thunder_Top_Good.mp4" controls autoplay loop></video>

---

<video src="./Maya/Maya_Thunder_Hottub_Fucking.mp4" controls autoplay loop></video>

---

<video src="./Daisy/Daisy_Rocks_Blowjob.mp4" controls autoplay loop></video>

---

<video src="./Daisy/Daisy_Surf_Happy.mp4" controls autoplay loop></video>

---

<video src="./Daisy/Daisy_Beach_Fucking_1.mp4" controls autoplay loop></video>

---

<video src="./Daisy/Daisy_Beach_Fucking_2.mp4" controls autoplay loop></video>

---

<video src="./Daisy/Daisy_Cup_Nice.mp4" controls autoplay loop></video>

---

<video src="./Daisy/Daisy_Paddle_Wave.mp4" controls autoplay loop></video>

---

<video src="./Giorgia/Giorgia_Suzi_Sauna.mp4" controls autoplay loop></video>

---

<video src="./Giorgia/Giorgia_Thunder_Bed_Side.mp4" controls autoplay loop></video>

---

<video src="./Giorgia/Giorgia_Suzi_Thunder_Sauna.mp4" controls autoplay loop></video>

---

<video src="./Sasha/Sasha_Thunder_Blowjob.mp4" controls autoplay loop></video>

---

<video src="./Sasha/Sasha_Thunder_Shower.mp4" controls autoplay loop></video>

---

<video src="./Na/Na_Shower_Kneeling.mp4" controls autoplay loop></video>

---

<video src="./Na/Na_Thunder_Grotto_Fuck.mp4" controls autoplay loop></video>

---

<video src="./Na/Na_Grotto_Scene_1.mp4" controls autoplay loop></video>

---

<video src="./Suzi/Suzi_Thunder_Go_Down.mp4" controls autoplay loop></video>

---

<video src="./Suzi/Suzi_Grotto_Scene_1.mp4" controls autoplay loop></video>

---

<video src="./Coco/Coco_Thunder_Hottub.mp4" controls autoplay loop></video>

---

<video src="./Eirlys/Eirlys_Bed_Pussy.mp4" controls autoplay loop></video>

---

<video src="./Eirlys/Eirlys_Thunder_Beach_Cock.mp4" controls autoplay loop></video>

---

<video src="./Eirlys/Eirlys_Bed_Cum_Squirt.mp4" controls autoplay loop></video>

---

<video src="./Eirlys/Eirlys_Na_Mangrove_Kiss.mp4" controls autoplay loop></video>

---

<video src="./Eirlys/Eirlys_Rear_Inside_Me.mp4" controls autoplay loop></video>

---

<video src="./Eirlys/Eirlys_Barn.mp4" controls autoplay loop></video>

---

<video src="./Violet/Violet_Thunder_Fucking_Good.mp4" controls autoplay loop></video>

---

<video src="./Violet/Violet_Mirror_Towel.mp4" controls autoplay loop></video>

---

<video src="./Violet/Violet_Rear_Fuck_Me.mp4" controls autoplay loop></video>

---

<video src="./Violet/Violet_Eirlys_Na_Cockpit.mp4" controls autoplay loop></video>

---

<video src="./Violet/Violet_Squirt.mp4" controls autoplay loop></video>

---

<video src="./Violet/Violet_Thunder_Legs_Waist_Fuck.mp4" controls autoplay loop></video>

---

<video src="./Violet/Violet_Side_Touch.mp4" controls autoplay loop></video>

---

<video src="./Sable/Sable_Thunder_Hottub_Fuck.mp4" controls autoplay loop></video>

---

<video src="./Summer/Summer_Shop_Feel.mp4" controls autoplay loop></video>

---

<video src="./Emily/Emily_Thunder_Sauna_Good.mp4" controls autoplay loop></video>

---

<video src="./Emily/Emily_Maya_Bed_Good.mp4" controls autoplay loop></video>

---

<video src="./Emily/Emily_Couch_Daddy.mp4" controls autoplay loop></video>

---

<video src="./Emily/Emily_Thunder_Blowjob.mp4" controls autoplay loop></video>

---

<video src="./Emily/Emily_Daddy_Fucking.mp4" controls autoplay loop></video>

---

<video src="./Emily/Emily_Straddle_Fuck.mp4" controls autoplay loop></video>

---

<video src="./Elowyn/Elowyn_Thunder_Pond.mp4" controls autoplay loop></video>

---

<video src="./Elowyn/Elowyn_Thunder_Cock_Tits.mp4" controls autoplay loop></video>

---

<video src="./Elowyn/Elowyn_Fire_Fur.mp4" controls autoplay loop></video>

---

<video src="./Elowyn/Elowyn_Dance_Fire.mp4" controls autoplay loop></video>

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
