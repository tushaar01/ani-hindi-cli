# Hacking ani-hindi-cli

ani-cli scrapes one streaming site. ani-hindi-cli splits the problem in two, so each half can be swapped on its own:

```
query ──► anilist_search ──► id, title ──► anilist_info ──► released episodes ──► ep_list
                                                │
                       episode N ──► find_sources ──► url ──► player (mpv / vlc / yt-dlp)
```

| ani-cli function | ani-hindi-cli function | What changed |
|---|---|---|
| `miruro_search` | `anilist_search` | GraphQL POST + `jq` instead of `sed` on HTML |
| `miruro_episodes` | `anilist_info` + `make_ep_list` | episode count from API, not page scrape |
| `miruro_media`, `miruro_m3u8`, `select_quality` | `find_sources`, `get_video_link`, `ytdl_format` | `yt-dlp` resolves streams, quality is a yt-dlp format string |
| `process_hist_entry` | `process_hist_entry` | asks AniList if a newer episode exists |
| `time_until_next_ep` | `time_until_next_ep` | AniList `nextAiringEpisode` instead of animeschedule |
| `play_episode`, `play`, `download` | same names | players get a page URL and a `--ytdl-format` |
| `menu`, `nth`, `die`, `info`, `dep_ch*` | unchanged | UI layer is source independent |

## Contract between the layers

- `anilist_search` prints `id<TAB>title`, one per line. `nth` relies on this.
- `anilist_info` prints `english<TAB>romaji<TAB>released<TAB>next_ep<TAB>secs<TAB>status`.
- Every source function prints candidates as `url<TAB>channel | length | title`, best first. The first column is what gets played.

Keep these formats and the menu, history, range and loop code keep working.

## Adding a source

Write a function next to `youtube_source` that takes `(title, episode)` and prints candidates in the format above, then call it from `find_sources`. Prefer sources that are public and official, and let `yt-dlp` do the extraction (`yt-dlp --list-extractors` shows what it supports).

If a source only needs a fixed list, you do not even need code: add a line to `sources.tsv`.

## Debugging

- `ANI_HINDI_PLAYER=debug ani-hindi-cli -S 1 -e 1 <query>` prints every candidate upload, the selected link and the yt-dlp format without starting a player.
- `sh -x ani-hindi-cli ...` traces the script.
- If the wrong video gets picked, run with `--pick` and look at the channel names, then narrow with `--channel`.
- The episode regex lives in `youtube_source`. Titles like `S01E05`, `Ep 5`, `Episode 05` and `E5` match.
