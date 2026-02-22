//SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import "../src/Bravolak2NFT.sol";

contract Bravolak2NFTTest is Test {
    Bravolak2NFT nft;
    address user = address(1);

    function setUp() public {
        nft = new Bravolak2NFT("ipfs://test/");
    }
    function testMintNFT() public {
        nft.mint(user);
        assertEq(nft.ownerOf(1), user);
    }
    function testOnlyOwnerCanMint() public {
        vm.prank(user);
        vm.expectRevert();
        nft.mint(user);
    }
}