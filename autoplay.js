<script>
setInterval(() => {
  const nextBtn = document.querySelector('button[data-bespoke-marp-osc=next]');
  const targetKey = nextBtn && nextBtn.disabled ? 'Home' : 'ArrowRight';
  document.dispatchEvent(new KeyboardEvent('keydown', { key: targetKey }));
}, 30000);
</script>
