*Command Structure*: `-c:v libx264 -preset veryslow -flags +ilme+ildct -x264-params bff=1 -tune film -c:a copy`

| Profile | Output Size | Approx Bitrate | SSIM | PSNR |
|---------|-------------|----------------|------|------|
| **Source Sample** | 52.30 MB | 7,192 kb/s | 1.00000 | Baseline |
| CRF 16  | 40.39 MB | 5,500 kb/s | 0.94516 | 32.60 |
| **CRF 18** | **29.56 MB**| **4,000 kb/s** | **0.94443** | **32.58** |
| CRF 20  | 20.17 MB | 2,800 kb/s | 0.94329 | 32.56 |
| CRF 22  | 13.09 MB | 1,800 kb/s | 0.94162 | 32.52 |

### Parameter Variations (Tested on CRF 18)

| Variation | Output Size | SSIM | Observation |
|-----------|-------------|------|-------------|
| **Baseline CRF 18** | 29.56 MB | 0.944434 | |
| **`-tune grain`** | 43.80 MB | 0.944713 | Huge 48% size bloat for a completely unnoticeable (0.0003) metric increase. The original `-tune film` was definitely correct! |
| **No `+ilme+ildct` flags**| 29.56 MB | 0.944434 | **Identical bit-for-bit metrics and size.** Modern FFmpeg correctly triggers interlaced MBAFF logic solely off `-x264-params bff=1`. Older ffmpeg interlacing flags are entirely redundant. |
| **`open-gop=1`** | 29.54 MB | 0.944455 | Very marginal (20 KB) efficiency gain across this minute-long clip. It is completely safe and standard to use to scratch out a percentage of efficiency on longer encodes. |
