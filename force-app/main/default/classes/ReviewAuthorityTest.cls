@IsTest
private class ReviewAuthorityTest {
    private static ReviewAuthority.InputRow makeRow(Decimal limitUsd, Boolean nonstandard, Boolean documentsComplete) {
        ReviewAuthority.InputRow row = new ReviewAuthority.InputRow();
        row.limitUsd = limitUsd;
        row.nonstandard = nonstandard;
        row.documentsComplete = documentsComplete;
        return row;
    }

    @IsTest static void boundaryCases() {
        System.assertEquals('Underwriter', ReviewAuthority.decide(makeRow(2000000, false, true)));
        System.assertEquals('Senior underwriter + Compliance', ReviewAuthority.decide(makeRow(5000000, true, true)));
        System.assertEquals('Senior underwriter + Compliance then Director', ReviewAuthority.decide(makeRow(6000000, true, true)));
        System.assertEquals('Missing documents', ReviewAuthority.decide(makeRow(1, true, false)));
        System.assertEquals('Invalid input', ReviewAuthority.decide(makeRow(0, false, true)));
        System.assertEquals('Invalid input', ReviewAuthority.decide(null));
        System.assertEquals(0, ReviewAuthority.evaluate(null).size());
    }

    @IsTest static void bulkOrder() {
        List<ReviewAuthority.InputRow> batchRows = new List<ReviewAuthority.InputRow>();
        for (Integer i = 0; i < 100; i++) {
            batchRows.add(makeRow(2000000, false, true));
            batchRows.add(makeRow(5000000, true, true));
        }
        Test.startTest();
        List<String> results = ReviewAuthority.evaluate(batchRows);
        Test.stopTest();
        System.assertEquals(200, results.size());
        for (Integer i = 0; i < 200; i++) {
            String expected = Math.mod(i, 2) == 0 ? 'Underwriter' : 'Senior underwriter + Compliance';
            System.assertEquals(expected, results[i]);
        }
    }
}
