// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;
import {Script} from "forge-std/Script.sol"; 
import {BasicNFTs} from "../src/BasicNFts.sol"; 


contract DeployScript is Script { 
    function setUp() public {} function run() public { 
        vm.startBroadcast(); 
        BasicNFTs basicNfts = new BasicNFTs(); 
        vm.stopBroadcast();
        return basicNfts;
       
     } 
     }