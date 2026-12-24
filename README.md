# Sakarya haber botu
Sakarya dışında geçen ama Sakarya'yı ilgilendiren haberleri bulup mail atar.

Gizli ayarlar (Settings > Secrets and variables > Actions): `GEMINI_API_KEY`, `MAIL_ADRES` (gönderen Gmail), `MAIL_SIFRE` (Gmail uygulama şifresi), `MAIL_ALICI` (virgülle birden fazla olabilir).

Arama kelimeleri ve hariç tutulan siteler `ayarlar.json`, taranan şehir siteleri `siteler.json` içindedir. Hangi sitenin RSS adresinin bulunduğu `rss_durumu.json` dosyasında görünür.

Haberler biriktirilir ve `ayarlar.json` içindeki `mail_saatleri` saatlerinde tek mailde gönderilir. Yeni haber yoksa mail gitmez.

Gece 01.00-08.30 arasında yalnızca `gece` ayarındaki saatlerde (04.30 ve 08.00) taranır, mail gitmez; bulunanlar 08.30 mailine kalır.

## Bir şey bozulursa
- Çalışma kırmızı biterse günlükteki `SORUN:` satırına bakın. GitHub bunu depo sahibine mail atar.
- Mail gitmiyorsa: Gmail şifresi değiştiyse uygulama şifresi de silinir, yenisini alıp `MAIL_SIFRE` gizli ayarını güncelleyin.
- Bot hiç çalışmıyorsa: cron-job.org görevine ve GitHub token'ının bitiş tarihine bakın.
- Gemini bir modeli kapatırsa `ayarlar.json` içindeki `gemini_modelleri` listesine yenisini ekleyin.
