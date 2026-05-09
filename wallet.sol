// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
contract EthWallet {
    address public owner;
    constructor() {
        owner = msg.sender;
    }
    receive() external payable{}
   function withdraw(uint256 _amount) external {
    require(msg.sender == owner, "only owner can withdraw");
    (bool success, ) = msg.sender.call{value: _amount}("");
    require(success, "Transfer failed");
}
    function getBalance() external view returns(uint256){
        return address(this).balance;
    }

}
