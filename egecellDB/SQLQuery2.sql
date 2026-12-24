CREATE DATABASE EgecellDB;
GO

USE EgecellDB;
GO

CREATE TABLE Konular (
    KonuID INT IDENTITY(1,1) PRIMARY KEY,
    KonuAdi NVARCHAR(100) NOT NULL
);

CREATE TABLE Paketler (
    PaketID INT IDENTITY(1,1) PRIMARY KEY,
    PaketAdi NVARCHAR(100) NOT NULL,
    Kategori NVARCHAR(20) CHECK (Kategori IN ('Mobil', 'Fiber')) NOT NULL,
    AylikFiyat DECIMAL(10,2) NOT NULL,
    Ozellikler NVARCHAR(200) NOT NULL
);

CREATE TABLE Kampanyalar (
    KampanyaID INT IDENTITY(1,1) PRIMARY KEY,
    KampanyaAdi NVARCHAR(100) NOT NULL,
    IndirimOrani INT NOT NULL,
    Aciklama NVARCHAR(250) NOT NULL
);

CREATE TABLE Basvurular (
    BasvuruID INT IDENTITY(1,1) PRIMARY KEY,
    AdSoyad NVARCHAR(100) NOT NULL,
    Email NVARCHAR(100) NOT NULL,
    KonuID INT NOT NULL,
    PaketID INT NULL,
    KampanyaID INT NULL,
    Mesaj NVARCHAR(500) NOT NULL,
    GonderimTarihi DATETIME DEFAULT GETDATE(),
    CONSTRAINT FK_Basvuru_Konu FOREIGN KEY (KonuID) REFERENCES Konular(KonuID),
    CONSTRAINT FK_Basvuru_Paket FOREIGN KEY (PaketID) REFERENCES Paketler(PaketID),
    CONSTRAINT FK_Basvuru_Kampanya FOREIGN KEY (KampanyaID) REFERENCES Kampanyalar(KampanyaID)
);
GO

INSERT INTO Konular (KonuAdi) VALUES
('Mobil Paket Başvurusu'),
('Fiber Altyapı Sorgulama'),
('Kampanya Bilgisi'),
('Teknik Destek');

INSERT INTO Paketler (PaketAdi, Kategori, AylikFiyat, Ozellikler) VALUES
('Ege Genç 15 GB', 'Mobil', 249.00, '1000 DK | 250 SMS | 15 GB'),
('Ege Plus 30 GB', 'Mobil', 349.00, '2000 DK | 500 SMS | 30 GB'),
('Ege Sınırsız 60 GB', 'Mobil', 499.00, 'Sınırsız DK | 1000 SMS | 60 GB'),
('100 Mbps Fiber', 'Fiber', 399.00, 'Limitsiz | 20 Mbps Upload | Taahhütsüz'),
('200 Mbps Fiber', 'Fiber', 479.00, 'Limitsiz | 30 Mbps Upload | Wi-Fi 6 Modem'),
('1000 Mbps GigaFiber', 'Fiber', 649.00, 'Limitsiz | 500 Mbps Upload | Wi-Fi 6 Modem');

INSERT INTO Kampanyalar (KampanyaAdi, IndirimOrani, Aciklama) VALUES
('İlk Ay Hediye', 100, 'Online başvuru yapan yeni fiber abonelerine ilk ay ücretsiz'),
('Öğrenci İndirimi', 20, 'Üniversite öğrencilerine tüm mobil ve ev interneti paketlerinde %20 indirim'),
('Arkadaşını Getir', 10, 'Davet ettiğin her arkadaşın için sana ve arkadaşına +5 GB hediye');

INSERT INTO Basvurular (AdSoyad, Email, KonuID, PaketID, KampanyaID, Mesaj, GonderimTarihi) VALUES
('Arda Aydın', 'arda.aydin@gmail.com', 2, 6, 2, 'Bağcılar bölgesinde 1000 Mbps GigaFiber altyapısı mevcut mu? Öğrenci indirimiyle geçmek istiyorum.', '2026-12-01 10:15:00'),
('İsmail Esen', 'ismail.esen@gmail.com', 1, 1, 2, 'Ege Genç 15 GB paketine başvurdum ancak öğrenci indirimi faturaya yansımamış, destek rica ediyorum.', '2026-12-02 14:20:00'),
('Hüseyin Koç', 'huseyin.koc@gmail.com', 4, 5, NULL, 'Akşam saatlerinde 200 Mbps Fiber hızım 40 Mbps seviyelerine düşüyor, sürekli kopma yaşıyorum.', '2026-12-03 09:45:00'),
('Muhammet Yusuf Kumaşoğlu', 'myusuf.kumasoglu@gmail.com', 3, 3, 3, 'Arkadaşını Getir kampanyasından yararlandım fakat +5 GB hediye internet hattıma tanımlanmadı.', '2026-12-04 16:10:00'),
('Hüseyin Alaca', 'huseyin.alaca@gmail.com', 3, 4, 1, 'İlk Ay Hediye kampanyası kapsamında ücretsiz olması gerekirken ilk ay faturası çıkarılmış, düzeltilmesini istiyorum.', '2026-12-05 11:30:00'),
('Batuhan Yılmaz', 'batuhan.yilmaz@gmail.com', 2, 6, NULL, 'Güngören adresimde 1000 Mbps GigaFiber altyapı sorgulaması ve geçiş koşulları hakkında bilgi almak istiyorum.', '2026-12-06 18:05:00'),
('Kaan Demir', 'kaan.demir@gmail.com', 4, 4, 1, '100 Mbps Fiber modem kurulumu için randevu almama rağmen teknik ekip gelmedi, yeni randevu oluşturabilir misiniz?', '2026-12-07 13:50:00'),
('Kerem Yıldız', 'kerem.yildiz@gmail.com', 3, 2, 2, 'Ege Plus 30 GB paketinde Öğrenci İndirimi şartlarını ve geçerlilik süresini öğrenmek istiyorum.', '2026-12-08 15:00:00'),
('Emirhan Çetin', 'emirhan.cetin@gmail.com', 1, 3, 3, 'Ege Sınırsız 60 GB tarifesine geçmek ve Arkadaşını Getir avantajını kullanmak istiyorum.', '2026-12-09 10:25:00'),
('Yusuf Arslan', 'yusuf.arslan@gmail.com', 4, 1, NULL, 'Müşteri hizmetlerine ulaşmakta çok zorlanıyorum, çağrı merkezinde bekleme süreleri çok uzun.', '2026-12-10 17:40:00'),
('Mert Özkan', 'mert.ozkan@gmail.com', 1, 2, NULL, 'Ege Plus 30 GB için numara taşıma başvurusu yaptım ama 3 gündür onay mesajı gelmedi, kontrol edebilir misiniz?', '2026-12-11 12:15:00'),
('Burak Şahin', 'burak.sahin@gmail.com', 2, 6, 1, 'İlk Ay Hediye kampanyasıyla 1000 Mbps GigaFiber başvurusu yapmak istiyorum, kurulum ücreti alınıyor mu?', '2026-12-12 16:35:00');
GO

SELECT PaketAdi, Kategori, AylikFiyat
FROM Paketler
WHERE Kategori = 'Fiber' AND AylikFiyat > 350;

SELECT B.AdSoyad, K.KonuAdi,
       ISNULL(P.PaketAdi, 'Seçilmedi') AS SecilenPaket,
       ISNULL(KM.KampanyaAdi, 'Yok') AS SecilenKampanya,
       B.GonderimTarihi
FROM Basvurular B
INNER JOIN Konular K ON B.KonuID = K.KonuID
LEFT JOIN Paketler P ON B.PaketID = P.PaketID
LEFT JOIN Kampanyalar KM ON B.KampanyaID = KM.KampanyaID;

SELECT Kategori, COUNT(*) AS PaketSayisi,
       AVG(AylikFiyat) AS OrtalamaFiyat,
       SUM(AylikFiyat) AS ToplamFiyat
FROM Paketler
GROUP BY Kategori;

SELECT PaketAdi, AylikFiyat
FROM Paketler
WHERE AylikFiyat > (SELECT AVG(AylikFiyat) FROM Paketler);

UPDATE Paketler SET AylikFiyat = 269.00 WHERE PaketAdi = 'Ege Genç 15 GB';
DELETE FROM Basvurular WHERE Email = 'mert.ozkan@gmail.com';

SELECT CONCAT(UPPER(AdSoyad), ' - ', Email) AS BasvuruSahibi,
       LEFT(Mesaj, 25) + '...' AS MesajOzeti
FROM Basvurular;

SELECT AdSoyad, GonderimTarihi,
       DATEDIFF(DAY, GonderimTarihi, GETDATE()) AS GecenGunSayisi
FROM Basvurular;

SELECT COUNT(PaketID) AS ToplamPaketSayisi,
       AVG(AylikFiyat) AS OrtalamaPaketFiyati,
       SUM(AylikFiyat) AS ToplamPaketTutari
FROM Paketler;
GO

CREATE INDEX IX_Basvurular_Email ON Basvurular (Email);
GO

CREATE PROCEDURE sp_YeniBasvuruEkle
    @AdSoyad NVARCHAR(100),
    @Email NVARCHAR(100),
    @KonuID INT,
    @PaketID INT = NULL,
    @KampanyaID INT = NULL,
    @Mesaj NVARCHAR(500)
AS
BEGIN
    INSERT INTO Basvurular (AdSoyad, Email, KonuID, PaketID, KampanyaID, Mesaj)
    VALUES (@AdSoyad, @Email, @KonuID, @PaketID, @KampanyaID, @Mesaj);
END;
GO

CREATE OR ALTER TRIGGER trg_PaketSilinceGuncelle
ON Paketler
INSTEAD OF DELETE
AS
BEGIN
    UPDATE Basvurular SET PaketID = NULL WHERE PaketID IN (SELECT PaketID FROM deleted);
    DELETE FROM Paketler WHERE PaketID IN (SELECT PaketID FROM deleted);
END;
GO
