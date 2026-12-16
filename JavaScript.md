# Media Web Framework JavaScript Enhancements

The following JavaScript enhancements to `Marp` generated slideshows
are included in the Media Web Framework.

## Autoplay Slideshows

The default Marp slideshow does not auto play, manual clicks are required to move to the
next or previous slide. To add auto play to a Marp slideshow, a `<script>` is embedded
in the generated HTML. The script details are provided here.

```js
<script>
setInterval(() => {
  const nextBtn = document.querySelector('button[data-bespoke-marp-osc=next]');
  const targetKey = nextBtn && nextBtn.disabled ? 'Home' : 'ArrowRight';
  document.dispatchEvent(new KeyboardEvent('keydown', { key: targetKey }));
}, 30000);
</script>
```

## Avoid Overlapping Audio in Video Slideshows

In `Marp` HTML decks, all slides live in the same document, so embedded `<video>` tags
don't automatically pause or mute when you move to another slide — meaning autoplay
videos (or clips you started earlier) can overlap and keep playing audio in the background.

In order to avoid overlapping audio in video slideshows, a `<script>` is embedded in the
HTML to pause off-slide videos on navigation. When the hash/slide changes, videos outside
the currently visible slide are paused. The script details are provided here.


```js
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
```
