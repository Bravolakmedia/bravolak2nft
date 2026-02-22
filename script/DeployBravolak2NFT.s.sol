//SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Script.sol";
import "../src/Bravolak2NFT.sol";

contract DeployBravolak2NFT is Script {
    function run() external {
        vm.startBroadcast();
        new Bravolak2NFT("ipfs://bafybeiepx7nkhju4w27okqn4md354n6rvqsphw7prd55egfplxzwq7n44e/1.json");
        vm.stopBroadcast();
    }
}