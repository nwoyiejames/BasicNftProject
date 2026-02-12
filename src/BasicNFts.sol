// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;
import "@openzeppelin/contracts/token/ERC721/ERC721.sol";

contract BasicNFTs is ERC721{
    mapping(uint256=>string) private s_tokenIdToTokenURI;
    uint256 private s_tokenCounter;
    constructor() ERC721("BasicNFTs", "Dog") { 
        s_tokenCounter = 0;
    }

    function mintNft(string memory tokenURI) public returns (uint256){
        s_tokenIdToTokenURI[s_tokenCounter] = tokenURI;
        _safeMint(msg.sender, s_tokenCounter);
        s_tokenCounter++;
    }

    function tokenURI(uint256 tokenId) public view override returns (string memory){
        // return "ipfs://bafybeihdwdcefgh4dqkjv67uzcmw7ojee6xedzdetojuzjevtenxquvy/metadata.json";
        return s_tokenIdToTokenURI[tokenId];
    } 
}