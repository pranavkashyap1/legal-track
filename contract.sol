// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "@openzeppelin/contracts/utils/Counters.sol";

contract FIRSystem {
    using Counters for Counters.Counter;
    Counters.Counter private _firCounter;

    struct FIR {
        uint256 id;
        string cid;
        string status;
        address complainant;
        address assignedOfficer;
        uint256 timestamp;
    }

    mapping(uint256 => FIR) private _firs;
    address public owner;

    event FIRRegistered(uint256 indexed firId, address indexed complainant, string cid);

    constructor() {
        owner = msg.sender;
    }

    function registerFIR(string memory cid) external {
        require(bytes(cid).length > 0, "CID cannot be empty");

        _firCounter.increment();
        uint256 firId = _firCounter.current();

        _firs[firId] = FIR({
            id: firId,
            cid: cid,
            status: "Pending",
            complainant: msg.sender,
            assignedOfficer: address(0),
            timestamp: block.timestamp
        });

        emit FIRRegistered(firId, msg.sender, cid);
    }

    function getFIR(uint256 firId) external view returns (FIR memory) {
        require(_firs[firId].id != 0, "FIR does not exist");
        return _firs[firId];
    }
}
