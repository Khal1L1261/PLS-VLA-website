# PLS-VLA Project Page

Static, responsive academic project page. Layout inspired by SMoDP and the Academic Project Page Template. No build tools or external runtime dependencies.

## Add your assets
- `assets/images/architecture.png`
- `assets/videos/behavior1k_segmentation.mp4`
- `assets/videos/libero_task_01.mp4` through `libero_task_05.mp4`
- `assets/videos/reachy_pick_place.mp4`

Files load automatically. MP4 encoded as H.264 is recommended. Edit the `simulation` and `real` objects at the end of `index.html` to set actual task names and verified trial/success counts. The page calculates per-task success rates and the five-task unweighted mean when all five values are available. The descriptive title, abstract, and captions are provisional; add the approved author list and review the text before publishing.

## GitHub Pages
Upload the contents of this directory (not the enclosing folder) to a repository named `pls-vla`. Under Settings → Pages choose Deploy from a branch → main → / (root). The project URL is `https://YOUR-USERNAME.github.io/pls-vla/`. Keep relative paths intact. Avoid GitHub files larger than 100 MB; compress or externally host large videos.

No project images, videos, author list or results have been supplied. No publication or deployment is implied. Confirm permission to release ongoing research before making the repository public.

## Video update
The real-robot section now embeds the supplied Google Drive video (with an external link). Playback requires the video's sharing permissions to allow visitors to view it; access has not been verified. To host a local MP4 instead, remove `driveId` from the `real` object and copy the video to `assets/videos/reachy_pick_place.mp4`.

For the five LIBERO MP4s, run `powershell -ExecutionPolicy Bypass -File .\import-libero.ps1` from the extracted project directory on Windows. The script copies exactly five MP4 files from the supplied local folder, in filename order, to the five expected asset paths. It prints the mapping; confirm task order. It does not move or modify originals, but replaces existing copies at the destination. No actual video bytes are included in this ZIP.
