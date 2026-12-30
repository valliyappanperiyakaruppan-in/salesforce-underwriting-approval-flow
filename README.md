# Underwriting Authority

Standalone Salesforce Flow action for a portfolio example. All rules and amounts are illustrative. This sample contains the decision logic only. The wider architecture in the portfolio is a design proposal.

Pass USD amounts, not millions. The action calculates required reviewers, never grants approval. A plus denotes parallel reviews. The caller must check permissions and revision, gate final approval and implement timed escalation.

## Test in a development org

Use a new scratch org or sandbox with a Salesforce CLI alias named demo. Run from this directory.

```sh
sf project deploy start --source-dir force-app --target-org demo --test-level RunSpecifiedTests --tests ReviewAuthorityTest
sf apex run test --class-names ReviewAuthorityTest --target-org demo --result-format human --wait 10
```

In Flow Builder add an Apex action named **Underwriting Authority**. Supply limitUsd, nonstandard, documentsComplete. The method returns one decision per input in order. It reads no records and performs no DML. Treat invalid inputs as exceptions for review.

## Sample inputs and expected outputs

- 2000000, false, true → Underwriter
- 5000000, true, true → Senior underwriter + Compliance
- 6000000, true, true → Senior underwriter + Compliance then Director
- 1, true, false → Missing documents
- 0, false, true → Invalid input

Both Apex tests passed in Salesforce Developer Edition on 30 December 2026. The tests cover boundary conditions and the output order of a mixed batch of 200 inputs.
