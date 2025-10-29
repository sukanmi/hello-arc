// SPDX-License-Identifier: MIT
pragma solidity ^0.8.13;

contract BuilderReputation {
    struct Builder {
        string name;
        uint256 score;
        bool exists;
    }

    address public admin;
    mapping(address => Builder) public builders;
    address[] public allBuilders;

    event BuilderRegistered(address indexed builder, string name);
    event ScoreUpdated(address indexed builder, uint256 newScore);

    modifier onlyAdmin() {
        require(msg.sender == admin, "Not authorized");
        _;
    }

    constructor() {
        admin = msg.sender;
    }

    function registerBuilder(string memory _name) public {
        require(!builders[msg.sender].exists, "Already registered");
        builders[msg.sender] = Builder(_name, 0, true);
        allBuilders.push(msg.sender);
        emit BuilderRegistered(msg.sender, _name);
    }

    function addContribution(address _builder, uint256 _points) public onlyAdmin {
        require(builders[_builder].exists, "Builder not found");
        builders[_builder].score += _points;
        emit ScoreUpdated(_builder, builders[_builder].score);
    }

    function getReputation(address _builder) public view returns (string memory, uint256) {
        require(builders[_builder].exists, "Builder not found");
        Builder memory b = builders[_builder];
        return (b.name, b.score);
    }

    function getAllBuilders() public view returns (address[] memory) {
        return allBuilders;
    }
}
