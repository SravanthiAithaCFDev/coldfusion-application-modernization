<!--- Modernized, independently written example for a ColdFusion 2023 demonstration. --->
<cfparam name="url.status" default="All" type="string">
<cfset allowedStatuses = ["All", "Open", "Closed"]>
<cfset selectedStatus = trim(url.status)>
<cfif NOT arrayFindNoCase(allowedStatuses, selectedStatus)>
    <cfset selectedStatus = "All">
</cfif>
<cfset service = new components.RequestService()>
<cfset requests = service.listRequests(selectedStatus)>
<!doctype html>
<html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1"><title>Modernized Requests</title>
<style>body{font-family:system-ui,sans-serif;max-width:52rem;margin:2rem auto;padding:0 1rem;line-height:1.6}label,button,select{font:inherit}li{padding:.3rem}a:focus-visible,button:focus-visible,select:focus-visible{outline:3px solid orange}</style>
</head>
<body>
<main><h1>Service Requests: Modernized Example</h1>
<form method="get" action="index.cfm">
<label for="status">Filter by status</label>
<select id="status" name="status">
<cfloop array="#allowedStatuses#" index="optionStatus">
  <cfoutput><option value="#encodeForHTMLAttribute(optionStatus)#"<cfif optionStatus EQ selectedStatus> selected</cfif>>#encodeForHTML(optionStatus)#</option></cfoutput>
</cfloop>
</select><button type="submit">Filter</button>
</form>
<cfoutput><p>Showing #arrayLen(requests)# request(s).</p></cfoutput>
<ul>
<cfoutput><cfloop array="#requests#" index="item">
  <li>## #item.id# - #encodeForHTML(item.title)# (#encodeForHTML(item.status)#)</li>
</cfloop></cfoutput>
</ul>
<p>This is a refactoring and validation demonstration, not proof that these legacy constructs were removed in ColdFusion 2023.</p>
</main></body></html>
