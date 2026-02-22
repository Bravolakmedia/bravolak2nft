//SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Script.sol";
import "../src/Bravolak2NFT.sol";

contract MintBravolak2NFT is Script {
    function run() external {
        vm.startBroadcast();
        Bravolak2NFT nft = Bravolak2NFT(0x09C459a66ad9bEea232E32368269E05459dc8534);
        nft.mint(0x1871489D11DF95aCEbBE046434F8210653798E55);
        vm.stopBroadcast();
    }
}