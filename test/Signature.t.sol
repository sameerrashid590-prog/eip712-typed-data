// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;
import {GradeVerifier} from "../src/GradeVerifier.sol";
interface SignVm {
    function addr(uint256) external returns (address);
    function sign(uint256, bytes32) external returns (uint8,bytes32,bytes32);
}
contract SignatureTest {
    SignVm constant vm = SignVm(address(uint160(uint256(keccak256("hevm cheat code")))));
    // A fixed dummy signing key used only inside the local test.
    uint256 constant TEST_KEY = 12345;
    function testSignature() public {
        GradeVerifier verifier = new GradeVerifier();
        address student = vm.addr(TEST_KEY);
        (uint8 v, bytes32 r, bytes32 s) = vm.sign(TEST_KEY, verifier.digest(student, 80));
        bytes memory sig = abi.encodePacked(r,s,v);
        require(verifier.verify(student, 80, sig));
        require(!verifier.verify(student, 81, sig));
    }
}
