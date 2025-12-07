const hre = require("hardhat");
const fs = require("fs");
const path = require("path");

async function main() {
  // 1. Kontratı hazırla
  const CertificateRegistry = await hre.ethers.getContractFactory("CertificateRegistry");
  
  // 2. Kontratı zincire gönder (Deploy)
  console.log("Kontrat deploy ediliyor...");
  const registry = await CertificateRegistry.deploy();
  
  // 3. İşlemin bitmesini bekle
  await registry.waitForDeployment();
  const address = await registry.getAddress();

  console.log("CertificateRegistry şuraya yüklendi:", address);

  // 4. Adresi client'ın okuyabileceği bir yere yaz (İsteğe bağlı kolaylık sağlar, biz ekrana da yazdırıyoruz)
  console.log("LÜTFEN BU ADRESİ KAYDEDİN:", address);
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});