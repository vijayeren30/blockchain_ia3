const MedicineAuth = artifacts.require("MedicineAuth");

module.exports = function (deployer) {
  deployer.deploy(MedicineAuth);
};
