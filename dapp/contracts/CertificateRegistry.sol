// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract CertificateRegistry {
    address public owner;

    struct Certificate {
        bytes32 id;           // Sertifikanın benzersiz kimliği (ID)
        bytes32 holderHash;   // Kişisel verilerin şifrelenmiş hali (Öğrenci No + Ad vs.)
        string  title;        // Sertifika adı (Ör: Blockchain Uzmanlık Belgesi)
        string  issuer;       // Veren kurum (Ör: Konya Teknik Üni)
        uint64  issuedAt;     // Veriliş tarihi
        uint64  expiresAt;    // Son geçerlilik tarihi (0 ise süresiz)
        bool    revoked;      // İptal durumu
    }

    mapping(bytes32 => Certificate) public certificates;

    // İşlem gerçekleşince dış dünyaya haber veren olaylar (Event)
    event CertificateIssued(bytes32 indexed id, bytes32 indexed holderHash, string title, string issuer, uint64 issuedAt, uint64 expiresAt);
    event CertificateRevoked(bytes32 indexed id, uint64 revokedAt);

    // Sadece kontrat sahibi (Owner) bu işlemi yapabilir kuralı
    modifier onlyOwner() {
        require(msg.sender == owner, "not owner");
        _;
    }

    constructor() {
        owner = msg.sender; // Kontratı kim yüklerse sahibi odur
    }

    // Sertifika Ekleme Fonksiyonu
    function issue(
        bytes32 id,
        bytes32 holderHash,
        string calldata title,
        string calldata issuer,
        uint64 expiresAt
    ) external onlyOwner {
        require(certificates[id].issuedAt == 0, "exists"); // Daha önce eklenmiş mi?
        
        certificates[id] = Certificate(id, holderHash, title, issuer, uint64(block.timestamp), expiresAt, false);
        
        emit CertificateIssued(id, holderHash, title, issuer, uint64(block.timestamp), expiresAt);
    }

    // Sertifika İptal Etme Fonksiyonu
    function revoke(bytes32 id) external onlyOwner {
        Certificate storage c = certificates[id];
        require(c.issuedAt != 0, "not found");
        require(!c.revoked, "already revoked");
        
        c.revoked = true;
        emit CertificateRevoked(id, uint64(block.timestamp));
    }

    // Sertifika Doğrulama Fonksiyonu (Herkes çağırabilir)
    function verify(bytes32 id, bytes32 holderHash)
        external
        view
        returns (bool valid, bool isRevoked, uint64 issuedAt, uint64 expiresAt, string memory title, string memory issuer)
    {
        Certificate memory c = certificates[id];
        
        if (c.issuedAt == 0) {
            return (false, false, 0, 0, "", ""); // Kayıt yoksa geçersiz dön
        }

        // Geçerli olması için: İptal edilmemiş olmalı, Hash tutmalı, Süresi dolmamış olmalı
        bool ok = !c.revoked && c.holderHash == holderHash && (c.expiresAt == 0 || c.expiresAt >= block.timestamp);
        
        return (ok, c.revoked, c.issuedAt, c.expiresAt, c.title, c.issuer);
    }
}