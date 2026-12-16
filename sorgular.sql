USE sarj_istasyonu;

-- 1) En çok harcayan müşteriler
SELECT m.Ad, m.Soyad,
       COUNT(s.IslemID) AS IslemSayisi,
       SUM(s.Ucret) AS ToplamHarcama
FROM SarjIslemleri s
JOIN Araclar a ON s.AracID = a.AracID
JOIN Musteriler m ON a.MusteriID = m.MusteriID
GROUP BY m.MusteriID, m.Ad, m.Soyad
ORDER BY ToplamHarcama DESC;

-- 2) İstasyonlara göre gelir
SELECT i.IstasyonAdi, i.Sehir,
       COUNT(s.IslemID) AS IslemSayisi,
       SUM(s.Ucret) AS ToplamGelir
FROM SarjIslemleri s
JOIN Istasyonlar i ON s.IstasyonID = i.IstasyonID
GROUP BY i.IstasyonID, i.IstasyonAdi, i.Sehir
ORDER BY ToplamGelir DESC;

-- 3) Aylık gelir
SELECT DATE_FORMAT(IslemTarihi, '%Y-%m') AS Ay,
       COUNT(*) AS IslemSayisi,
       SUM(Ucret) AS AylikGelir
FROM SarjIslemleri
GROUP BY Ay
ORDER BY Ay;

-- 4) Şarj tipine göre kullanım ve gelir
SELECT t.TipAdi,
       COUNT(s.IslemID) AS KullanimSayisi,
       SUM(s.YuklenenKwh) AS ToplamKwh,
       SUM(s.Ucret) AS ToplamGelir
FROM SarjIslemleri s
JOIN SarjTipleri t ON s.TipID = t.TipID
GROUP BY t.TipID, t.TipAdi;

-- 5) Hiç hızlı şarj yapmamış araçlar
SELECT a.Plaka, am.Marka, am.Model, m.Ad, m.Soyad
FROM Araclar a
JOIN AracModelleri am ON a.ModelID = am.ModelID
JOIN Musteriler m ON a.MusteriID = m.MusteriID
WHERE a.AracID NOT IN (
    SELECT s.AracID
    FROM SarjIslemleri s
    JOIN SarjTipleri t ON s.TipID = t.TipID
    WHERE t.TipAdi = 'Hızlı'
);
