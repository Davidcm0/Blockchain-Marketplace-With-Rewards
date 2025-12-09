//Licencia
// SPDX-License-Identifier: LGPL-3.0-only

//Version
pragma solidity 0.8.30;

contract Vendor {

    address owner;

    constructor(address owner_) {
        owner = owner_;
    }

    event Deposit(address indexed sender, uint256 amount);
    event withdrawEvent(uint amount);

    receive() external payable { 
        emit Deposit(msg.sender, msg.value);
    }

    function getBalance() public view returns (uint256) {
        return address(this).balance;
    }

    function withdraw(uint256 amount) public {
        require(msg.sender == owner, "Only owner can withdraw");
        require(address(this).balance >= amount, "Insufficient balance");
        (bool success,) = payable(owner).call{value: amount}("");
        require(success, "02");
        emit withdrawEvent(amount);
    }

}