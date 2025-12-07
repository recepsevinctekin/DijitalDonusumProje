# 🎓 Blockchain Tabanlı Sertifika Doğrulama Sistemi

> **Ders:** Dijital Dönüşüme Giriş  
> **Kurum:** Konya Teknik Üniversitesi  
> **Teknoloji:** Docker, Solidity, Hardhat, Ganache, Ethers.js, Web UI

![Project Status](https://img.shields.io/badge/Status-Completed-success)
![Docker](https://img.shields.io/badge/Docker-Enabled-blue)
![Blockchain](https://img.shields.io/badge/Blockchain-Ganache-orange)

## 📋 Proje Özeti
Bu proje, Docker konteynerleri üzerinde çalışan yerel bir blokzincir ağı kullanarak; dijital sertifikaların **oluşturulması (issue)**, **doğrulanması (verify)** ve **iptal edilmesi (revoke)** süreçlerini simüle eder.

Sistem, **KVKK (Kişisel Verilerin Korunması Kanunu)** prensiplerine tam uyumlu olarak tasarlanmıştır. Kişisel veriler (Ad, Soyad, Öğrenci No) asla blokzincire açık metin olarak yazılmaz; bunun yerine **Hash + Salt** yöntemiyle şifrelenerek saklanır.

## 🚀 Özellikler
* **Tam Dockerize Yapı:** Tek komutla tüm blokzincir ağını ve uygulamayı ayağa kaldırma.
* **Akıllı Kontrat (Smart Contract):** Solidity ile yazılmış güvenli kayıt defteri.
* **Web Arayüzü (Bonus):** Kullanıcı dostu modern web arayüzü ile sertifika sorgulama.
* **Gizlilik:** `Keccak256` hash algoritması ve tuzlama (salting) ile veri güvenliği.
* **Yetkilendirme:** Sadece yetkili cüzdan (Owner) sertifika oluşturabilir ve iptal edebilir.

---

## 🛠 Kurulum ve Çalıştırma

Projeyi bilgisayarınızda çalıştırmak için **Docker Desktop** uygulamasının yüklü ve çalışıyor olması gerekmektedir.

### 1. Depoyu İndirin
Projeyi bilgisayarınıza klonlayın veya indirin:
```bash
git clone [https://github.com/KULLANICI_ADINIZ/REPO_ADINIZ.git](https://github.com/KULLANICI_ADINIZ/REPO_ADINIZ.git)
cd DijitalDonusumProje

2. Sistemi Başlatın
Docker Compose kullanarak Ganache (Blockchain), Hardhat ve Web Sunucusunu başlatın:
docker-compose up -d

3. Bağımlılıkları Yükleyin (İlk Sefer İçin)
Gerekli Node.js paketlerini konteynerlere yükleyin:
docker compose exec hardhat npm install
docker compose exec client npm install

4. Akıllı Kontratı Zincire Yükleyin (Deploy)
Kontratı yerel Ganache ağına gönderin:
docker compose exec hardhat npx hardhat run scripts/deploy.js --network localhost
ÖNEMLİ: Bu komut size 0x... ile başlayan bir Kontrat Adresi verecektir. Bu adresi kopyalayın.

5. Uygulamayı Açın
Tarayıcınızda şu adrese gidin:  http://localhost:3000

Kopyaladığınız kontrat adresini ilgili kutucuğa yapıştırın ve sistemi kullanmaya başlayın.

Proje Mimarisi
Sistem 3 ana konteynerden oluşur:

Servis,Açıklama,Port
Ganache,Yerel Ethereum Blokzinciri (Sanal Banka),8545
Hardhat,Kontrat Derleme ve Deploy Aracı,-
Client,Web Arayüzü ve Kullanıcı Etkileşimi,3000

Güvenlik ve KVKK Yöntemi
Kişisel verilerin gizliliği için aşağıdaki algoritma kullanılır:

Girdi: Öğrenci No + Ad Soyad

Salt: Rastgele üretilen 16 baytlık gizli anahtar.

İşlem: Keccak256(ÖğrenciNo + AdSoyad + Salt)

Sonuç: Blokzincire sadece çıkan Hash değeri yazılır.