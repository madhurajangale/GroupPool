// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "./LoanContract.sol";

contract LoanFactory {
    address[] public allLoans;
    mapping(address => address[]) public loansByLender;

    event LoanCreated(address indexed lender, address loanAddress, uint256 amount, address borrower);

    function createLoan(
        address borrower,
        address groupPool,
        uint256 interest,
        uint256 duration
    ) external payable {
        require(msg.value > 0, "Principal must be > 0");
        require(interest > 0, "Interest must be > 0");

        LoanContract loan = new LoanContract{value: msg.value}(
            borrower,
            groupPool,
            interest,
            duration
        );

        allLoans.push(address(loan));
        loansByLender[msg.sender].push(address(loan));

        emit LoanCreated(msg.sender, address(loan), msg.value, borrower);
    }

    function getLoans() external view returns (address[] memory) {
        return allLoans;
    }

    function getLoansByLender(address lender) external view returns (address[] memory) {
        return loansByLender[lender];
    }
}
