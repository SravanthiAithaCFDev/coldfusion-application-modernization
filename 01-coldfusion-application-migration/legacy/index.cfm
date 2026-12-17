<!--- Fictional legacy-style approach for comparison: no real ODOT code. --->
<cfparam name="url.status" default="All">
<cfset requests = [
    {id=101, title="Bridge inspection", status="Open"},
    {id=102, title="Permit review", status="Closed"},
    {id=103, title="Traffic signal", status="Open"}
]>
<!doctype html>
<html lang="en"><head><meta charset="utf-8"><title>Legacy-style Requests</title></head>
<body>
<h1>Service Requests: Legacy-style Example</h1>
<form method="get" action="index.cfm">
<label for="status">Status</label>
<select id="status" name="status">
  <option value="All">All</option><option value="Open">Open</option><option value="Closed">Closed</option>
</select><button type="submit">Filter</button>
</form>
<ul>
<cfloop array="#requests#" index="item">
    <cfif url.status EQ "All" OR url.status EQ item.status>
        <cfoutput><li>###item.id# - #encodeForHTML(item.title)# (#encodeForHTML(item.status)#)</li></cfoutput>
    </cfif>
</cfloop>
</ul>
<p>Illustrative legacy-style code: page-level filtering logic and directly accessed URL value.</p>
</body></html>
