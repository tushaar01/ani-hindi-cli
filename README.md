# ani-hindi-cli

Hindi dubbed anime ko terminal se dhoondo aur dekho. Ye [ani-cli](https://github.com/pystardust/ani-cli) ka reverse-engineered, Hindi-dub-focused cousin hai: wahi fzf menu, history, range, quality aur download, lekin sources alag hain.

## Kaise kaam karta hai

| Step | ani-cli | ani-hindi-cli |
|---|---|---|
| Search | Miruro scrape | [AniList](https://anilist.co) public GraphQL API |
| Episode list | Miruro page scrape | AniList released episode count |
| Video source | scraped HLS streams | official Hindi dub uploads, resolved by `yt-dlp` |
| Playback | mpv / vlc / iina with headers | mpv / vlc / iina with `yt-dlp` formats |

Ye tool koi streaming site scrape nahi karta, koi Cloudflare/DRM bypass nahi karta. Sirf publicly available uploads (jaise official channels ke YouTube videos) chalata hai. Dekho [disclaimer.md](disclaimer.md).

## Dependencies

- `curl`, `jq`, `sed`, `grep`
- [`yt-dlp`](https://github.com/yt-dlp/yt-dlp)
- `fzf` (ya `rofi` / `dmenu`)
- `mpv` (ya `vlc`, `iina`, `syncplay`)
- `ffmpeg` (sirf download ke liye)

## Install

Ubuntu / Debian / WSL (dependencies bhi khud install karta hai):

```sh
git clone https://github.com/tushaar01/ani-hindi-cli.git
cd ani-hindi-cli
./install.sh
```

Uninstall: `./install.sh --uninstall`. Dusre distros pe upar ki dependencies manually install karke `./install.sh` chalao, wo sirf script copy karega.

WSL me Linux `mpv` pehle use hota hai (WSLg), na mile to Windows ka `mpv.exe`.

## Usage

```sh
ani-hindi-cli naruto                    # search, episode choose karo
ani-hindi-cli -q 720 -e 5 doraemon      # seedha episode 5, 720p
ani-hindi-cli -d -e 1-3 death note      # download
ani-hindi-cli --pick -e 2 one piece     # saare matching uploads me se choose
ani-hindi-cli --channel 'muse|animax' demon slayer
ani-hindi-cli -c                        # history se continue
./ani-hindi-cli -e 2x3 "demon slayer"
ANI_HINDI_SEASON=2 ./ani-hindi-cli -e 3 "demon slayer"
ani-hindi-cli -N jujutsu kaisen         # next episode countdown
```

Saare options: `ani-hindi-cli -h` ya `man ./ani-hindi-cli.1`.

## Hindi dub kaise dhoondhta hai

1. Agar `sources.tsv` me us anime ka playlist entry hai, to wahi use hota hai (sabse reliable).
2. Warna YouTube search: `"<title> episode <N> hindi dubbed"`. Results ko filter karta hai: title me `hindi` aur sahi episode number hona chahiye, duration kam se kam 10 min (`ANI_HINDI_MIN_DURATION`), aur optional channel filter.

`sources.tsv` (`~/.config/ani-hindi-cli/sources.tsv`), tab-separated:

```
# anilist_id <TAB> playlist_url <TAB> offset (optional)
```

Example file: [sources.example.tsv](sources.example.tsv). AniList id anime ke page URL me hoti hai (`anilist.co/anime/<id>`).

## Environment variables

| Variable | Default | Matlab |
|---|---|---|
| `ANI_HINDI_LANG` | `hindi` | dub language keyword (title filter + search) |
| `ANI_HINDI_QUALITY` | `best` | `best`, `worst`, ya height jaise `720` |
| `ANI_HINDI_CHANNEL_FILTER` | none | channel name regex |
| `ANI_HINDI_PICK` | `0` | `1` = har baar upload choose karo |
| `ANI_HINDI_SEARCH_DEPTH` | `15` | kitne search results check karne hain |
| `ANI_HINDI_MIN_DURATION` | `600` | seconds, isse chhote videos ignore |
| `ANI_HINDI_PLAYER` | auto | `mpv`, `vlc`, `debug`, `download`, ya koi bhi player |
| `ANI_HINDI_PLAYER_FLAGS` | none | player ke extra flags |
| `ANI_HINDI_MENU` / `_MENU_FLAGS` | `fzf` | `fzf`, `rofi`, `dmenu` |
| `ANI_HINDI_DOWNLOAD_DIR` / `_TMP_DIR` | `.` | download aur temp folder |
| `ANI_HINDI_HIST_DIR` | `~/.local/state` | history folder |
| `ANI_HINDI_CONFIG_DIR` | `~/.config` | `sources.tsv` ka folder |
| `ANI_HINDI_EXACT` | `0` | `1` = sirf exact title match |
| `ANI_HINDI_LOG` | `1` | `logger` se playback log |
| `ANI_HINDI_NO_DETACH`, `_EXIT_AFTER_PLAY`, `_DEFAULT_SOURCE` | `0`, `0`, `search` | ani-cli jaise |

## Limits (jaanbujhkar)

- Hindi dub ki availability official uploads pe depend karti hai. Bohot se anime ka Hindi dub legally online nahi hota, tab "No hindi dub found" aayega.
- AniList episode count original Japanese release ke hisaab se hai. Dub peeche ho sakta hai.
- ani-cli ke `--skip` (ani-skip), Android/iSH aur `catt` support port nahi kiye gaye. `-U` self-update bhi nahi hai, kyunki is repo ka koi fixed upstream URL nahi hai.

## Author

YASH ([@tushaar01](https://github.com/tushaar01))

## Credits

ani-cli (GPL-3.0) ke structure par based. License bhi GPL-3.0 hai, dekho [LICENSE](LICENSE).
