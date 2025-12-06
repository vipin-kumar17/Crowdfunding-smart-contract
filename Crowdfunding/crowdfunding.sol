// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

contract CrowdFund {
    address public owner;
    uint public goal;
    uint public deadline;
    uint public totalFunded;
    bool public withdrawn;

    mapping(address => uint) public contributions;

    constructor(uint _goal, uint _durationInDays) {
        require(_goal > 0, "Goal must be greater than zero");
        require(_durationInDays > 0, "Duration must be greater than zero");

        owner = msg.sender;
        goal = _goal;
        deadline = block.timestamp + (_durationInDays * 1 days);
    }

    function fund() external payable {
        require(block.timestamp < deadline, "Funding time is over");
        require(msg.value > 0, "Send some ETH");
        contributions[msg.sender] += msg.value;
        totalFunded += msg.value;
    }

    function withdraw() external {
        require(msg.sender == owner, "Only owner can withdraw");
        require(block.timestamp >= deadline, "Deadline not reached");
        require(totalFunded >= goal, "Goal not reached");
        require(!withdrawn, "Already withdrawn");

        withdrawn = true;
        payable(owner).transfer(totalFunded);
    }

    function refund() external {
        require(block.timestamp >= deadline, "Deadline not reached");
        require(totalFunded < goal, "Goal was reached");

        uint amount = contributions[msg.sender];
        require(amount > 0, "No funds to refund");

        contributions[msg.sender] = 0;
        payable(msg.sender).transfer(amount);
    }
}
