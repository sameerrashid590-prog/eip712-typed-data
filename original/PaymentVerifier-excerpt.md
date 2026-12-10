# Recovered verify function

```solidity
function verify(
    address to,
    uint256 amount,
    uint256 nonce,
    bytes memory signature,
    address expectedSigner
) public view returns (bool) {

    bytes32 structHash = keccak256(
        abi.encode(
            PAYMENT_TYPEHASH,
            to,
            amount,
            nonce
        )
    );

    bytes32 digest = _hashTypedDataV4(
        structHash
    );

    address recovered = ECDSA.recover(
        digest,
        signature
    );

    require(
        recovered == expectedSigner,
        "Invalid signature"
    );

    return true;
}
```
