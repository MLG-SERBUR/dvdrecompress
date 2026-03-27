$files = @("encode_16.mkv", "encode_18.mkv", "encode_20.mkv", "encode_22.mkv", "encode_grain.mkv", "encode_noflag.mkv", "encode_opengop.mkv")
$results = @()

foreach ($f in $files) {
    if (-Not (Test-Path $f)) {
        continue
    }
    $size = (Get-Item $f).Length / 1MB
    
    ffmpeg -y -i sample.mkv -i $f -lavfi "[0:v][1:v]ssim" -f null - 2> ssim.log
    $ssim_text = Get-Content ssim.log -Raw
    $ssim_val = ""
    if ($ssim_text -match "All:([0-9\.]+)") {
        $ssim_val = $matches[1]
    }
    
    ffmpeg -y -i sample.mkv -i $f -lavfi "[0:v][1:v]psnr" -f null - 2> psnr.log
    $psnr_text = Get-Content psnr.log -Raw
    $psnr_val = ""
    if ($psnr_text -match "average:([0-9\.]+)") {
        $psnr_val = $matches[1]
    }
    
    $line = "$f | Size: $([math]::round($size, 2)) MB | SSIM: $ssim_val | PSNR: $psnr_val"
    $results += $line
}

$results | Out-File -Encoding utf8 results.txt
