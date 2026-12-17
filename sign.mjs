import { ethers } from "ethers";

const wallet = new ethers.Wallet(process.env.PRIVATE_KEY);

const domain = {
    name: "PaymentVerifier",
    version: "1",
    chainId: 11155111,
    verifyingContract: "0x2222222222222222222222222222222222222222"
};

const types = {
    Payment: [
        { name: "to", type: "address" },
        { name: "amount", type: "uint256" },
        { name: "nonce", type: "uint256" }
    ]
};

const payment = {
    to: "0x1111111111111111111111111111111111111111",
    amount: 100,
    nonce: 0
};

const signature = await wallet.signTypedData(
    domain,
    types,
    payment
);

const recovered = ethers.verifyTypedData(
    domain,
    types,
    payment,
    signature
);

console.log("Wallet:", wallet.address);
console.log("Payment:", payment);
console.log("Signature:", signature);
console.log("Recovered:", recovered);
