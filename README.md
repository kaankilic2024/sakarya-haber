# Sakarya haber botu
Sakarya dışında geçen ama Sakarya'yı ilgilendiren haberleri bulup mail atar.

Gizli ayarlar (Settings > Secrets and variables > Actions): `GEMINI_API_KEY`, `MAIL_ADRES` (gönderen Gmail), `MAIL_SIFRE` (Gmail uygulama şifresi), `MAIL_ALICI` (virgülle birden fazla olabilir).

Arama kelimeleri ve hariç tutulan siteler `ayarlar.json`, taranan şehir siteleri `siteler.json` içindedir. Hangi sitenin RSS adresinin bulunduğu `rss_durumu.json` dosyasında görünür.

Haberler biriktirilir ve `ayarlar.json` içindeki `mail_saatleri` saatlerinde tek mailde gönderilir. Yeni haber yoksa mail gitmez.
