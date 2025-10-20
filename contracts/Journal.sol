// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Journal {
    struct Entry {
        address author;
        string content;
        uint256 timestamp;
    }

    Entry[] public entries;

    event EntryAdded(address indexed author, string content, uint256 timestamp);

    function addEntry(string calldata _content) external {
        entries.push(Entry(msg.sender, _content, block.timestamp));
        emit EntryAdded(msg.sender, _content, block.timestamp);
    }

    function getEntries() external view returns (Entry[] memory) {
        return entries;
    }
}
