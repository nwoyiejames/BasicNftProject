// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;
import {Test} from "forge-std/Test.sol";
import {DeployScript} from "../script/DeployScript.s.sol";  

contract BasicNFTsTest is Test{
    DeployScript public deployScript;
    BasicNFTs public basicNfts;
    string public constant PUG_URI =
        "ipfs://bafybeig37ioir76s7mg5oobetncojcm3c3hxasyd4rvid4jqhy4gkaheg4/?filename=0-PUG.json";
    address public user = makeAddr("user");
    uint256 public constant STARTING_BALANCE = 1e18;


    function setUp() public {
        deployScript = new DeployScript();
        basicNfts = deployScript.run();
       

    
     }


    // function testMint() public {
    //      basicNfts = deployScript.run();
    //     uint256 tokenId = basicNfts.mintNft();
    //     assertEq(tokenId, 0);
}

    function testNameIcorrects()public{
        string memory expectedName="Dog";

        string memory actualName=basicNfts.name();
       assertEq((keccak256(abi.encodePacked(expected))),(keccak256(abi.encodePacked(actualName))));
    }
function testCanMintAndHaveABalance()public{
vm.prank(user);
basicNfts.mintNft(PUG_URI);
assertEq(basicNfts.balanceOf(user),STARTING_BALANCE);
assertEq(keccak256(abi.encodePacked(PUG_URI)), keccak256(abi.encodePacked(basicNfts.tokenURI(0))));
}

