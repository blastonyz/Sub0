// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

contract Registry {
    address public token;
    address public escrow;
    address public voting;

    struct Project {
        uint256 id;
        string title;
        string description;
        address token;
        address escrow;
        address voting;
        address creator;
    }

    uint256 public projectCount;
    mapping(uint256 => Project) public projects;

    event ProjectRegistered(uint256 indexed id, string title, address indexed creator);

    constructor(address _token, address _escrow, address _voting) {
        token = _token;
        escrow = _escrow;
        voting = _voting;
    }

    function registerProject(string memory _title, string memory _description) external {
        uint256 newId = ++projectCount;

        projects[newId] = Project({
            id: newId,
            title: _title,
            description: _description,
            token: token,
            escrow: escrow,
            voting: voting,
            creator: msg.sender
        });

        emit ProjectRegistered(newId, _title, msg.sender);
    }

    function getProject(uint256 _id) external view returns (Project memory) {
        require(_id > 0 && _id <= projectCount, "Proyecto inexistente");
        return projects[_id];
    }
}