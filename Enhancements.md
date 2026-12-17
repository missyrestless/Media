# Media Web Framework Enhancements

The following CSS, YAML, and JavaScript enhancements to `Marp`
generated slideshows are included in the Media Web Framework.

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

### Video Slideshow Autoplay

For video slideshows the duration of each video slide is set using `ffprobe` to
determine the length of the video. If the length is less than 30 seconds the
duration of the slide is set to 30 seconds. If the length is 30 seconds or more
then the duration of the slide is set to the length of the video.

This dynamic slide duration is accomplished with the following JavaScript:

```js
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
```

## Avoid Vertical Video Trim in Video Slideshows

To stop `Marp` from vertically trimming or cutting off embedded `<video>` elements,
constrain the video's height using `max-height` and `object-fit: contain` in CSS.

By default, Marp `<section>` slides have fixed dimensions (such as 1280px by 720px),
and tall or unstyled `<video>` elements overflow the bottom edge instead of scaling.

This behavior can be avoided by fixing Video Trimming via Global CSS.

Add a `<style>` block at the top of your Markdown file (or inside your custom theme CSS)
to force videos to stay within the vertical bounds of the slide while preserving aspect ratio:


```css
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
```

## Add a Dissolve Transition Effect Between Slides

`Marp` supports several transition effects between slides. The transition effect
implemented in this project is a dissolve. The effect is defined in YAML frontmatter
in the slides' markdown:

```yaml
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
