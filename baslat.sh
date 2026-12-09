#!/usr/bin/env bash
# Cloud Pass oyununu RTX 3050 Ti ile Edge'de normal pencere/sekme olarak açar.
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PORT=8420
URL="http://127.0.0.1:${PORT}/?v=$(date +%s)"

# Yerel sunucu yoksa başlat (oyun kapanınca elle durdurmak için: pkill -f "http.server ${PORT}")
if ! ss -ltn 2>/dev/null | grep -q ":${PORT} "; then
  nohup python3 -m http.server "${PORT}" --bind 127.0.0.1 --directory "${DIR}" >/dev/null 2>&1 &
  sleep 0.6
  echo "Yerel sunucu başlatıldı: ${URL}"
fi

# Önceki oyun penceresi varsa kapat (ayrı GPU profili kullanıldığı için diğer Edge pencerelerin etkilenmez)
pkill -f "user-data-dir=${DIR}/.gpu-profile" 2>/dev/null
sleep 0.4

# Pencereli Edge'de çalışan tek GPU yolu: NVIDIA EGL + ANGLE.
# Vsync/frame-limit kapalı: NVIDIA->Intel ekran aktarımında 15-20 FPS'e kilitlenmeyi önler.
env __NV_PRIME_RENDER_OFFLOAD=1 \
    __GLX_VENDOR_LIBRARY_NAME=nvidia \
    __EGL_VENDOR_LIBRARY_FILENAMES=/usr/share/glvnd/egl_vendor.d/10_nvidia.json \
  /opt/microsoft/msedge/msedge \
    --user-data-dir="${DIR}/.gpu-profile" \
    --use-gl=angle --use-angle=gl-egl \
    --ignore-gpu-blocklist \
    --disable-gpu-vsync --disable-frame-rate-limit \
    --no-first-run --no-default-browser-check \
    --start-maximized \
    ${EDGE_EXTRA} \
    "${URL}" >/dev/null 2>&1 &
disown

echo "Cloud Pass açıldı. Sağ üstte 'RTX 3050 Ti · ... FPS' yazmalı."
