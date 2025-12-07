require("@nomicfoundation/hardhat-toolbox");

/** @type import('hardhat/config').HardhatUserConfig */
module.exports = {
  solidity: "0.8.20",
  networks: {
    // Docker içindeki ağa bağlanmak için 'ganache' ismini kullanıyoruz
    localhost: {
      url: "http://ganache:8545",
      chainId: 1337,
    },
    // Geliştirme aşamasında varsayılan ağ
    ganache: {
      url: "http://ganache:8545",
      chainId: 1337,
    }
  }
};