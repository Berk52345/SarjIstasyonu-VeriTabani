# Şarj İstasyonu Veri Tabanı

Elektrikli araç şarj istasyonları için MySQL ile tasarlanmış ilişkisel veri tabanı. Veri Tabanı dersi projesi.

## Tablolar

| Tablo | Açıklama |
|---|---|
| Musteriler | Müşteri bilgileri |
| AracModelleri | Marka, model, batarya kapasitesi |
| Araclar | Plaka, sahibi ve modeli (FK: MusteriID, ModelID) |
| Istasyonlar | İstasyon adı ve şehir |
| SarjTipleri | Normal / Hızlı şarj, güç ve kWh fiyatı |
| SarjIslemleri | Şarj kayıtları (FK: AracID, IstasyonID, TipID) |

Tasarım 3NF'ye uygundur: her bilgi tek bir tabloda tutulur.

![ER diyagramı](er_diyagrami.png)

## Dosyalar

- `sarj_istasyonu.sql`: tabloları oluşturan ve örnek verileri ekleyen script
- `sorgular.sql`: 5 rapor sorgusu (JOIN, GROUP BY, DATE_FORMAT, alt sorgu)

## Çalıştırma

1. MySQL Workbench'te `sarj_istasyonu.sql` dosyasını açıp çalıştırın.
2. Ardından `sorgular.sql` içindeki sorguları çalıştırın.

## Kullanılan araçlar

MySQL 8.4, MySQL Workbench, dbdiagram.io
