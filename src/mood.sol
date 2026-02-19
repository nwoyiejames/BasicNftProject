// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;
import {ERC721} from "lib/openzeppelin-contracts/contracts/token/ERC721/ERC721.sol"; 
import {Base64} from "lib/OpenZeppelin/openzeppelin-contracts/contracts/utils/Base64.sol";


contract MoodNft is ERC721{
  //errors
  error MoodNft__CanNotChangeMood(uint256 tokenId);
    uint256 private s_tokenCounter;
    string private s_sadSvgImageUri;
    string private s_happySvgImageUri;

    enum Mood{
        HAPPY,
        SAD
    }
    mapping(uint256=>Mood) private s_tokenIdToMood;

     
    
    constructor(string memory sadSvgImageUri,string memory happySvgImageUri)ERC721("MoodNft","MyMood"){
        s_tokenCounter = 0;
        s_sadSvgImageUri = sadSvgImageUri;
        s_happySvgImageUri = happySvgImageUri;
    }

    function mintNft() public{
        if(msg.sender==address[0]){

        _safeMint(msg.sender, s_tokenCounter);
        s_tokenIdToMood[s_tokenCounter]=Mood.HAPPY;
        s_tokenCounter++;

        }
    }


function changeMood(uint256 tokenId) public{
  // Only the owner of the token can change the mood
 if(!_isApprovedOrOwner(msg.sender, tokenId)){
    revert MoodNft__CanNotChangeMood(tokenId);
 }
  // Toggle the mood between HAPPY and SAD
  if(s_tokenIdToMood[tokenId] == Mood.HAPPY){
    s_tokenIdToMood[tokenId] = Mood.SAD;    
 }
 else{
    s_tokenIdToMood[tokenId] = Mood.HAPPY;


}

function _baseURI() internal pure override returns (string memory){
    return "data:application/json;base64,";
}

function tokenURI(uint256 tokenId) public view override returns (string memory){
    string memory imageURI;
    if(s_tokenIdToMood[tokenId]==Mood.HAPPY){
        imageURI=s_happySvgImageUri;
         }
        else{ imageURI=s_sadSvgImageUri; 
        }
     
     return string(
  abi.encodePacked(
    _baseURI(),
    Base64.encode(
      bytes(
        abi.encodePacked(
          '{"name: "',
          name(),
          '", description: "An NFT that reflects your mood!", "attributes": [{"trait_type": "Mood", "value": 100}], "image": ',
          imageURI,
          '"}'
        )
      )
    )
  )
);
}

}