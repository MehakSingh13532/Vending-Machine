// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract VendingMachine {
    address public owner;
    mapping(address => uint) public purchasedItems;
    uint public itemPrice = 0.01 ether;
    uint public availableItems = 100;

    constructor() {
        owner = msg.sender;
    }

    // Purchase an item from the vending machine
    function purchase(uint amount) public payable {
        require(msg.value >= amount * itemPrice, "Insufficient Ether sent");
        require(availableItems >= amount, "Not enough items in stock");
        purchasedItems[msg.sender] += amount;
        availableItems -= amount;
    }

    // Restock the vending machine (owner only)
    function restock(uint amount) public {
        require(msg.sender == owner, "Only owner can restock");
        availableItems += amount;
    }

    // Return items available in the vending machine
    function getAvailableItems() public view returns (uint) {
        return availableItems;
    }
}
