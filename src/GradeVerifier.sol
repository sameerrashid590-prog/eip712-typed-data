// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {EIP712} from "@openzeppelin/contracts/utils/cryptography/EIP712.sol";
import {ECDSA} from "@openzeppelin/contracts/utils/cryptography/ECDSA.sol";

contract GradeVerifier is EIP712 {
    bytes32 constant TYPEHASH = keccak256("Grade(address student,uint256 score)");
    constructor() EIP712("ClassGrades", "1") {}
    function digest(address student, uint256 score) public view returns (bytes32) {
        return _hashTypedDataV4(keccak256(abi.encode(TYPEHASH, student, score)));
    }
    function verify(address student, uint256 score, bytes calldata sig) external view returns (bool) {
        return student != address(0) && ECDSA.recover(digest(student, score), sig) == student;
    }
}
