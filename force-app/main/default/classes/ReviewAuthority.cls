public with sharing class ReviewAuthority {
    public class InputRow {
        @InvocableVariable(required=true) public Decimal limitUsd;
        @InvocableVariable(required=true) public Boolean nonstandard;
        @InvocableVariable(required=true) public Boolean documentsComplete;
    }

    @InvocableMethod(label='Underwriting Authority')
    public static List<String> evaluate(List<InputRow> rows) {
        List<String> decisions = new List<String>();
        if (rows == null) return decisions;
        for (InputRow row : rows) {
            decisions.add(decide(row));
        }
        return decisions;
    }

    public static String decide(InputRow r) {
        if (r == null) return 'Invalid input';
        if (r.limitUsd == null || r.limitUsd <= 0 || r.nonstandard == null ||
            r.documentsComplete == null) return 'Invalid input';
        if (!r.documentsComplete) return 'Missing documents';
        String path = r.limitUsd > 2000000 ? 'Senior underwriter' : 'Underwriter';
        if (r.nonstandard) path += ' + Compliance';
        if (r.limitUsd > 5000000) path += ' then Director';
        return path;
    }
}
