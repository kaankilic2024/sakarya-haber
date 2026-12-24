#!/usr/bin/env bash
# Botun hafızasını depoya kaydeder. Art arda hafıza kayıtları tek commit'te tutulur, depo şişmez.
dal="${GITHUB_REF_NAME:-main}"
dosyalar="gorulenler.json rss_durumu.json kaynaklar.json"
git config user.name haber-bot
git config user.email haber-bot@users.noreply.github.com
ekle() { for d in $dosyalar; do [ -f "$d" ] && git add "$d"; done; ! git diff --cached --quiet; }

ekle || exit 0
eski=$(git rev-parse HEAD)
if [ "$(git log -1 --format='%an %s')" = "haber-bot hafıza" ] && git rev-parse -q --verify HEAD~1 >/dev/null; then
  git commit -q --amend --reset-author -m "hafıza"
else
  git commit -qm "hafıza"
fi
git push -q --force-with-lease="$dal:$eski" origin "HEAD:$dal" && exit 0

# Çalışma sürerken depoya başka bir değişiklik yüklenmiş: onu al, hafızanın yeni halini üstüne koy
gecici=$(mktemp -d)
for d in $dosyalar; do [ -f "$d" ] && cp "$d" "$gecici/"; done
for i in 1 2 3 4; do
  git fetch -q origin "$dal" && git reset -q --hard FETCH_HEAD && cp "$gecici"/* . || { sleep 5; continue; }
  ekle || exit 0
  git commit -qm "hafıza"
  git push -q origin "HEAD:$dal" && exit 0
  sleep 5
done
echo "Hafıza kaydedilemedi"; exit 1
