// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;
import {Test} from "lib/forge-std/src/Test.sol";
//import {MoodNft} from "../src/mood.sol";
import {DeployMoodNft} from "../../script/DeployMoodNft.s.sol";

contract DeployMoodNftTest is Test{
DeployMoodNft public deployMoodNft;

    function setUp() public returns(MoodNft){
        deployMoodNft=new DeployMoodNft();
        //return deployMoodNft.run();

}
function testConvertSVGToImaage() public view{
    string memory svg='<svg viewBox="0 0 200 200" width="400"  height="400" xmlns="http://www.w3.org/2000/svg">\n  <circle cx="100" cy="100" fillmellow r="78" stroke="black" stroke-width="3"/>\n  <g class="eyes">\n    <circle cx="70" cy="82" r="12"/>\n    <circle cx="127" cy="82" r="12"/>\n  </g>\n  <path d="m136.81 116.53c.69 26.17-64.11 42-81.52-.73" style="fill:none; stroke: black; stroke-width: 3;"/>\n</svg>';
    string memory expectedURI="data:image/svg+xml;base64,PHN2ZyB2aWV3Qm94PSIwIDAgMjAwIDIwMCIgd2lkdGg9IjQwMCIgIGhlaWdodD0iNDAwIiB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciPgogIDxjaXJjbGUgY3g9IjEwMCIgY3k9IjEwMCIgZmlsbWVsbG93IiByPSI3OCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIzIi8+CiAgPGcgY2xhc3M9ImV5ZXMiPgogICAgPGNpcmNsZSBjeD0iNzAiIGN5PSI4MiIgcj0iMTIiLz4KICAgIDxjaXJjbGUgY3g9IjEyNyIgY3k9IjgyIiByPSIxMiIvPgogIDwvZz4KICA8cGF0aCBkPSJtMTM2LjgxIDExNi41M2MuNjkgMjYuMTctNjQuMTEgNDItODEuNTItLjczIiBzdHlsZT0iZmlsbDpub25lOyBzdHJva2U6IGJsYWNrOyBzdHJva2Utd2lkdGg6IDM7Ii8+Cjwvc3ZnPg=="


   string memory creatingSvg= deployMoodNft.svgToImageURI(svg);

    assert(keccak256(abi.encodePacked(creatingsvg))==keccak256(abi.encodePacked(expectedURI)));
}
}