component output="false" {
    public array function listRequests(required string status) output="false" {
        // In-memory sample data; avoids external credentials and database dependencies.
        var data = [
            {id=101, title="Bridge inspection", status="Open"},
            {id=102, title="Permit review", status="Closed"},
            {id=103, title="Traffic signal", status="Open"}
        ];
        var results = [];
        var entry = {};
        for (entry in data) {
            if (arguments.status == "All" || entry.status == arguments.status) {
                arrayAppend(results, entry);
            }
        }
        return results;
    }
}
