<script>
document.addEventListener('DOMContentLoaded', () => {
  const defaultDuration = 30000;

  function scheduleNextSlide() {
    const activeSlide = document.querySelector('section.bespoke-marp-active') || document.querySelector('section');
    if (!activeSlide) return;

    const timerTag = activeSlide.querySelector('[data-duration]');
    const duration = timerTag ? parseInt(timerTag.getAttribute('data-duration'), 10) : defaultDuration;

    setTimeout(() => {
      document.dispatchEvent(new KeyboardEvent('keydown', { key: 'ArrowRight', keyCode: 39, which: 39 }));
      scheduleNextSlide();
    }, duration);
  }

  setTimeout(scheduleNextSlide, 500);
});
</script>
