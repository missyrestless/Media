# Media Web Framework

This repository holds the framework used to generate readme documents for a hierarchy
of media files. The media are not contained in this repo, just the scripts and readme's.

Type 'make' to generate the readme's once the media files are in place.

These images, videos, and audio files were all generated using AI.

- [Images](Pictures/README.md)
- [Videos](Movies/README.md)
- [Music](Music/README.md)

<img alt="Emily Maya Rug PG" src="Pictures/Emily/Emily_Maya_Rug_PG.jpg" />

## Setup and Usage

- Add audio, video, and images to the `Music`, `Movies`, and `Pictures` folders
- Install [Marp CLI](https://marp.app/)
- Execute `make`
- Add and configure the [Markdown viewer extension](https://chromewebstore.google.com/detail/ckkdlimhmcjmikdlpkmbgfkaikojcbjk)
- Open [README.md](README.md) with a file URL in your browser

I use this framework for my AI generated media but it can be any media you want
as long as you use the supported file types and filename extensions:

- Audio  (`.mp3`, `.mp4`, `.wav`)
- Video  (`.mp4`)
- Images (`.jpg`, `.png`)

## Implementation Details

### Auto play Marp slideshows

The default Marp slideshow does not auto play, manual clicks are required to move
to the next or previous slide. To add auto play to a Marp slideshow, a `<script>`
is embedded in the generated HTML. The script details can be found in both
[Movies/mkslides](Movies/mkslides) and [Pictures/mkslides](Pictures/mkslides).

### Overlapping audio in video slideshows

In Marp HTML decks, all slides live in the same document, so embedded `<video>` tags
don't automatically pause or mute when you move to another slide — meaning autoplay
videos (or clips you started earlier) can overlap and keep playing audio in the background.

In order to avoid overlapping audio in video slideshows, a `<script>` is embedded in the
HTML to pause off-slide videos on navigation. When the hash/slide changes, videos outside
the currently visible slide are paused. The script details are in [Movies/mkslides](Movies/mkslides).

## [AI Generated Music](Music/README.md)

- [All AI Generated Music](Music/README.md)

| Artist Folder | Artist Folder | Artist Folder |
| ------------- | ------------- | ------------- |
| [Nara Songs](Music/Nara/README.md) | [Evie Songs](Music/Evie/README.md) | [Unknown Songs](Music/Unknown/README.md) |

## [AI Generated Video](Movies/README.md)

- [All AI Generated Videos](Movies/README.md)

| Avatar Videos | Video Slideshow | Avatar Videos | Video Slideshow |
| ------------- | --------------- | ------------- | --------------- |
| [Maya Videos](Movies/Maya/README.md) | [Maya Video Slideshow](Movies/Maya/slides.html) | [Daisy Videos](Movies/Daisy/README.md) | [Daisy Video Slideshow](Movies/Daisy/slides.html) |
| [Giorgia Videos](Movies/Giorgia/README.md) | [Giorgia Video Slideshow](Movies/Giorgia/slides.html) | [Sasha Videos](Movies/Sasha/README.md) | [Sasha Video Slideshow](Movies/Sasha/slides.html) |
| [Na Videos](Movies/Na/README.md) | [Na Video Slideshow](Movies/Na/slides.html) | [Suzi Videos](Movies/Suzi/README.md) | [Suzi Video Slideshow](Movies/Suzi/slides.html) |
| [Coco Videos](Movies/Coco/README.md) | [Coco Video Slideshow](Movies/Coco/slides.html) | [Eirlys Videos](Movies/Eirlys/README.md) | [Eirlys Video Slideshow](Movies/Eirlys/slides.html) |
| [Violet Videos](Movies/Violet/README.md) | [Violet Video Slideshow](Movies/Violet/slides.html) | [Sable Videos](Movies/Sable/README.md) | [Sable Video Slideshow](Movies/Sable/slides.html) |
| [Summer Videos](Movies/Summer/README.md) | [Summer Video Slideshow](Movies/Summer/slides.html) | [Emily Videos](Movies/Emily/README.md) | [Emily Video Slideshow](Movies/Emily/slides.html) |
| [Elowyn Videos](Movies/Elowyn/README.md) | [Elowyn Video Slideshow](Movies/Elowyn/slides.html) | | |


## [AI Generated Images](Pictures/README.md)

- [All AI Generated Images](Pictures/README.md)

| Avatar Images | Avatar Slideshow | Avatar Images | Avatar Slideshow |
| ------------- | ---------------- | ------------- | ---------------- |
| [Maya Images](Pictures/Maya/README.md) | [Maya Slideshow](Pictures/Maya/slides.html) | [Daisy Images](Pictures/Daisy/README.md) | [Daisy Slideshow](Pictures/Daisy/slides.html) |
| [Giorgia Images](Pictures/Giorgia/README.md) | [Giorgia Slideshow](Pictures/Giorgia/slides.html) | [Sasha Images](Pictures/Sasha/README.md) | [Sasha Slideshow](Pictures/Sasha/slides.html) |
| [Evi Images](Pictures/Evi/README.md) | [Evi Slideshow](Pictures/Evi/slides.html) | [Empress Images](Pictures/Empress/README.md) | [Empress Slideshow](Pictures/Empress/slides.html) |
| [Na Images](Pictures/Na/README.md) | [Na Slideshow](Pictures/Na/slides.html) | [Suzi Images](Pictures/Suzi/README.md) | [Suzi Slideshow](Pictures/Suzi/slides.html) |
| [Lola Images](Pictures/Lola/README.md) | [Lola Slideshow](Pictures/Lola/slides.html) | [Others Images](Pictures/Others/README.md) | [Others Slideshow](Pictures/Others/slides.html) |
| [Niya Images](Pictures/Niya/README.md) | [Niya Slideshow](Pictures/Niya/slides.html) | [Erinn Images](Pictures/Erinn/README.md) | [Erinn Slideshow](Pictures/Erinn/slides.html) |
| [Coco Images](Pictures/Coco/README.md) | [Coco Slideshow](Pictures/Coco/slides.html) | [Eirlys Images](Pictures/Eirlys/README.md) | [Eirlys Slideshow](Pictures/Eirlys/slides.html) |
| [Aria Images](Pictures/Aria/README.md) | [Aria Slideshow](Pictures/Aria/slides.html) | [Violet Images](Pictures/Violet/README.md) | [Violet Slideshow](Pictures/Violet/slides.html) |
| [Sable Images](Pictures/Sable/README.md) | [Sable Slideshow](Pictures/Sable/slides.html) | [Avatars Images](Pictures/Avatars/README.md) | [Avatars Slideshow](Pictures/Avatars/slides.html) |
| [Summer Images](Pictures/Summer/README.md) | [Summer Slideshow](Pictures/Summer/slides.html) | [Heidi Images](Pictures/Heidi/README.md) | [Heidi Slideshow](Pictures/Heidi/slides.html) |
| [Josie Images](Pictures/Josie/README.md) | [Josie Slideshow](Pictures/Josie/slides.html) | [Emily Images](Pictures/Emily/README.md) | [Emily Slideshow](Pictures/Emily/slides.html) |
| [Elowyn Images](Pictures/Elowyn/README.md) | [Elowyn Slideshow](Pictures/Elowyn/slides.html) | [Thunder Images](Pictures/Thunder/README.md) | [Thunder Slideshow](Pictures/Thunder/slides.html) |

