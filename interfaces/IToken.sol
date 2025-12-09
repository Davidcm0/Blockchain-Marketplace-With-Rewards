//Licencia
// SPDX-License-Identifier: LGPL-3.0-only

//Version
pragma solidity 0.8.30;

interface IToken {
    
    function mint(address to, uint256 amount) external;
}