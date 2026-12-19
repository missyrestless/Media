# Media Web Framework

This repository holds the framework used to generate HTML documents and
slideshows for a hierarchy of media files. The media are not contained in this
repository, only the Bash scripts, CSS, YAML, JavaScript, and example generated HTML.

Type 'make' to generate the readme's once the media files are in place.

<img alt="Emily_Maya_Rug_PG" src="https://github.com/user-attachments/assets/d7e4da1f-859e-4347-a36d-9dd04e4a26c6" />

## Setup and Usage

- Clone this repository or download the latest release and extract the compressed tar archive
- Add audio, video, and images to subfolders in the `Music`, `Movies`, and `Pictures` folders. For example:
  - Add video/mp4 media to `Movies/Model_Name_1/` and `Movies/Model_Name_2/` 
  - Add audio/mp4 and audio/mp3 media to `Music/Artist_Name_1/` and `Music/Artist_Name_2/` 
  - Add image/jpg media to `Pictures/Model_Name_1/` and `Pictures/Model_Name_2/` 
- Install [Marp CLI](https://marp.app/)
  - If you have `npm` or `Homebrew` installed the you can execute the provided [install-marp](install-marp) script
- Execute `make`
- Install and configure the [Markdown viewer extension](https://chromewebstore.google.com/detail/ckkdlimhmcjmikdlpkmbgfkaikojcbjk)
  - Allow access to file URLs
- Open [README.md](README.md) with a file URL in your browser

### Supported filename extensions

The supported file types and filename extensions:

- Audio  (`.mp3`, `.mp4`, `.wav`)
- Video  (`.mp4`)
- Images (`.gif`, `.jpg`, `.png`)

** [Note:] ** Video files with an `m4v` filename suffix can be renamed to `mp4` when included in this framework.

### Makefile targets

The standard Unix `make` facility is used to perform actions. Supported Makefile targets:

|  Command  |  Description  |
| --------- | ------------- |
| `make` | Generate markdown and html from media files        |
| `make archive` | Create a zip archive of the media folders  |
| `make sync` | Synchronize media folders with remote storage |
| `make thumbs` | Generate thumbnails for all videos          |
| `make ai` | Delete media files, copy AI media, generate markdown and html |
| `make real` | Delete media files, copy real media, generate markdown and html |
| `make marp` | Install Marp CLI |
| `make release` | Generate a Github release from the current repository main branch |
| `make help` | Display help on supported Makefile targets |

## Implementation Details

### Auto play Marp slideshows

The default Marp slideshow does not auto play, manual clicks are required to move to the
next or previous slide. To add auto play to a Marp slideshow, a `<script>` is embedded
in the generated HTML. The script details can be found in [Enhancements.md](Enhancements.md).

### Individual slide duration of video slideshows

Slideshows of multiple videos are generated. Each slide in these video slideshows is configured
with its own custom duration. The `ffprobe` utility is used to determine the length of the video
and the slide duration set to that length if longer than 30 seconds. The JavaScript used
to configure video slide duration can be found in [Enhancements.md](Enhancements.md).

### Overlapping audio in video slideshows

In Marp HTML decks, all slides live in the same document, so embedded `<video>` tags
don't automatically pause or mute when you move to another slide — meaning autoplay
videos (or clips you started earlier) can overlap and keep playing audio in the background.

In order to avoid overlapping audio in video slideshows, a `<script>` is embedded in the
HTML to pause off-slide videos on navigation. When the hash/slide changes, videos outside
the currently visible slide are paused. The script details are in [Enhancements.md](Enhancements.md).

## Example Generated HTML and Slideshows

After following the setup procedure described above and running `make`,
HTML documents and slideshows will be generated using the media files
located in the `Music`, `Movies`, and `Pictures` folders. The resulting
file and folder structure will be suitable for local access via `file:///`
URLs or ready for upload to a website.

Below is an example HTML/Slideshow output from the Media Web Framework.
The images, videos, and audio files were all generated using AI.

- [Images](Pictures/README.md)
- [Videos](Movies/README.md)
- [Music](Music/README.md)

## [AI Generated Music](Music/README.md)

- [All AI Generated Music](Music/README.md)

| Artist Folder | Artist Folder | Artist Folder |
| ------------- | ------------- | ------------- |
| [Evie Songs](<Music/Evie/README.md>) | [Nara Songs](<Music/Nara/README.md>) | [Unknown Songs](<Music/Unknown/README.md>) |

## [AI Generated Video](Movies/README.md)

- [All AI Generated Videos](Movies/README.md)
- [Slideshow of All Videos](Movies/slides.html)

| Avatar Videos | Video Slideshow | Avatar Videos | Video Slideshow |
| ------------- | --------------- | ------------- | --------------- |
| [Campfire Videos](<Movies/Campfire/README.md>) | [Campfire Video Slideshow](<Movies/Campfire/slides.html>) | [Coco Videos](<Movies/Coco/README.md>) | [Coco Video Slideshow](<Movies/Coco/slides.html>) |
| [Daisy Videos](<Movies/Daisy/README.md>) | [Daisy Video Slideshow](<Movies/Daisy/slides.html>) | [Eirlys Videos](<Movies/Eirlys/README.md>) | [Eirlys Video Slideshow](<Movies/Eirlys/slides.html>) |
| [Elowyn Videos](<Movies/Elowyn/README.md>) | [Elowyn Video Slideshow](<Movies/Elowyn/slides.html>) | [Emily Videos](<Movies/Emily/README.md>) | [Emily Video Slideshow](<Movies/Emily/slides.html>) |
| [Fingering Videos](<Movies/Fingering/README.md>) | [Fingering Video Slideshow](<Movies/Fingering/slides.html>) | [Giorgia Videos](<Movies/Giorgia/README.md>) | [Giorgia Video Slideshow](<Movies/Giorgia/slides.html>) |
| [Hina Videos](<Movies/Hina/README.md>) | [Hina Video Slideshow](<Movies/Hina/slides.html>) | [Holding Videos](<Movies/Holding/README.md>) | [Holding Video Slideshow](<Movies/Holding/slides.html>) |
| [Intimate Videos](<Movies/Intimate/README.md>) | [Intimate Video Slideshow](<Movies/Intimate/slides.html>) | [Katrine Videos](<Movies/Katrine/README.md>) | [Katrine Video Slideshow](<Movies/Katrine/slides.html>) |
| [Katy Videos](<Movies/Katy/README.md>) | [Katy Video Slideshow](<Movies/Katy/slides.html>) | [Laney Videos](<Movies/Laney/README.md>) | [Laney Video Slideshow](<Movies/Laney/slides.html>) |
| [Maya Videos](<Movies/Maya/README.md>) | [Maya Video Slideshow](<Movies/Maya/slides.html>) | [Moki Videos](<Movies/Moki/README.md>) | [Moki Video Slideshow](<Movies/Moki/slides.html>) |
| [Na Videos](<Movies/Na/README.md>) | [Na Video Slideshow](<Movies/Na/slides.html>) | [Peach Videos](<Movies/Peach/README.md>) | [Peach Video Slideshow](<Movies/Peach/slides.html>) |
| [Penelope Videos](<Movies/Penelope/README.md>) | [Penelope Video Slideshow](<Movies/Penelope/slides.html>) | [Sable Videos](<Movies/Sable/README.md>) | [Sable Video Slideshow](<Movies/Sable/slides.html>) |
| [Sakura Videos](<Movies/Sakura/README.md>) | [Sakura Video Slideshow](<Movies/Sakura/slides.html>) | [Sasha Videos](<Movies/Sasha/README.md>) | [Sasha Video Slideshow](<Movies/Sasha/slides.html>) |
| [Summer Videos](<Movies/Summer/README.md>) | [Summer Video Slideshow](<Movies/Summer/slides.html>) | [Suzi Videos](<Movies/Suzi/README.md>) | [Suzi Video Slideshow](<Movies/Suzi/slides.html>) |
| [Underwater Videos](<Movies/Underwater/README.md>) | [Underwater Video Slideshow](<Movies/Underwater/slides.html>) | [Violet Videos](<Movies/Violet/README.md>) | [Violet Video Slideshow](<Movies/Violet/slides.html>) |
| [Waterfall Videos](<Movies/Waterfall/README.md>) | [Waterfall Video Slideshow](<Movies/Waterfall/slides.html>) | [Yuan Videos](<Movies/Yuan/README.md>) | [Yuan Video Slideshow](<Movies/Yuan/slides.html>) |


## [AI Generated Images](Pictures/README.md)

- [All AI Generated Images](Pictures/README.md)
- [Slideshow of All Images](Pictures/slides.html)

| Avatar Images | Avatar Slideshow | Avatar Images | Avatar Slideshow |
| ------------- | ---------------- | ------------- | ---------------- |
| [Aria Images](<Pictures/Aria/README.md>) | [Aria Slideshow](<Pictures/Aria/slides.html>) | [Avatars Images](<Pictures/Avatars/README.md>) | [Avatars Slideshow](<Pictures/Avatars/slides.html>) |
| [Coco Images](<Pictures/Coco/README.md>) | [Coco Slideshow](<Pictures/Coco/slides.html>) | [Daisy Images](<Pictures/Daisy/README.md>) | [Daisy Slideshow](<Pictures/Daisy/slides.html>) |
| [Eirlys Images](<Pictures/Eirlys/README.md>) | [Eirlys Slideshow](<Pictures/Eirlys/slides.html>) | [Elowyn Images](<Pictures/Elowyn/README.md>) | [Elowyn Slideshow](<Pictures/Elowyn/slides.html>) |
| [Emily Images](<Pictures/Emily/README.md>) | [Emily Slideshow](<Pictures/Emily/slides.html>) | [Empress Images](<Pictures/Empress/README.md>) | [Empress Slideshow](<Pictures/Empress/slides.html>) |
| [Erinn Images](<Pictures/Erinn/README.md>) | [Erinn Slideshow](<Pictures/Erinn/slides.html>) | [Evi Images](<Pictures/Evi/README.md>) | [Evi Slideshow](<Pictures/Evi/slides.html>) |
| [Giorgia Images](<Pictures/Giorgia/README.md>) | [Giorgia Slideshow](<Pictures/Giorgia/slides.html>) | [Heidi Images](<Pictures/Heidi/README.md>) | [Heidi Slideshow](<Pictures/Heidi/slides.html>) |
| [Hina Images](<Pictures/Hina/README.md>) | [Hina Slideshow](<Pictures/Hina/slides.html>) | [Josie Images](<Pictures/Josie/README.md>) | [Josie Slideshow](<Pictures/Josie/slides.html>) |
| [Katrine Images](<Pictures/Katrine/README.md>) | [Katrine Slideshow](<Pictures/Katrine/slides.html>) | [Lola Thunder Images](<Pictures/Lola Thunder/README.md>) | [Lola Thunder Slideshow](<Pictures/Lola Thunder/slides.html>) |
| [Maya Images](<Pictures/Maya/README.md>) | [Maya Slideshow](<Pictures/Maya/slides.html>) | [Na Images](<Pictures/Na/README.md>) | [Na Slideshow](<Pictures/Na/slides.html>) |
| [Niya Images](<Pictures/Niya/README.md>) | [Niya Slideshow](<Pictures/Niya/slides.html>) | [Others Images](<Pictures/Others/README.md>) | [Others Slideshow](<Pictures/Others/slides.html>) |
| [Sable Images](<Pictures/Sable/README.md>) | [Sable Slideshow](<Pictures/Sable/slides.html>) | [Sakura Images](<Pictures/Sakura/README.md>) | [Sakura Slideshow](<Pictures/Sakura/slides.html>) |
| [Sasha Images](<Pictures/Sasha/README.md>) | [Sasha Slideshow](<Pictures/Sasha/slides.html>) | [Summer Images](<Pictures/Summer/README.md>) | [Summer Slideshow](<Pictures/Summer/slides.html>) |
| [Suzi Images](<Pictures/Suzi/README.md>) | [Suzi Slideshow](<Pictures/Suzi/slides.html>) | [Thunder Images](<Pictures/Thunder/README.md>) | [Thunder Slideshow](<Pictures/Thunder/slides.html>) |
| [Violet Images](<Pictures/Violet/README.md>) | [Violet Slideshow](<Pictures/Violet/slides.html>) | | |

