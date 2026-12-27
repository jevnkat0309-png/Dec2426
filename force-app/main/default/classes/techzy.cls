@IsTest
private class techzyTest {

    @IsTest
    static void createsAndFindsAccount() {
        techzy service = new techzy();

        Test.startTest();
        Account acc = service.createAccount('Techzy Demo');
        List<Account> results = service.findAccounts('Techzy');
        Test.stopTest();

        Assert.isNotNull(acc.Id);
        Assert.areEqual(1, results.size());
    }

    @IsTest
    static void updatesPhones() {
        techzy service = new techzy(5);
        Account acc = service.createAccount('Phone Demo');

        service.updatePhones(new Set<Id>{ acc.Id }, '1234567890');

        Account updated = [SELECT Phone FROM Account WHERE Id = :acc.Id];
        Assert.areEqual('1234567890', updated.Phone);
    }

    @IsTest
    static void rejectsBlankName() {
        try {
            new techzy().createAccount('');
            Assert.fail('Expected an exception');
        } catch (IllegalArgumentException e) {
            Assert.isTrue(e.getMessage().contains('required'));
        }
    }
}
hi Techzy class.