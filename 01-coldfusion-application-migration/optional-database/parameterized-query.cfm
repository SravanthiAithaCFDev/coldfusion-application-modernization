<!--- OPTIONAL sample; requires a separately configured DSN: MigrationDemoDSN.
      This file is not part of the no-database quick-start. --->
<cfparam name="url.status" default="Open" type="string">
<cfif NOT listFindNoCase("Open,Closed", url.status)>
    <cfheader statuscode="400" statustext="Bad Request">
    <cfoutput>Invalid status</cfoutput>
    <cfabort>
</cfif>
<cfquery name="qRequests" datasource="MigrationDemoDSN">
    SELECT RequestID, Title, Status
    FROM dbo.DemoServiceRequest
    WHERE Status = <cfqueryparam value="#url.status#" cfsqltype="cf_sql_nvarchar" maxlength="20">
    ORDER BY RequestID
</cfquery>
<!doctype html><html lang="en"><head><meta charset="utf-8"><title>Parameterized Query</title></head><body>
<h1>Database Query Example</h1>
<ul><cfoutput query="qRequests"><li>#RequestID# - #encodeForHTML(Title)# (#encodeForHTML(Status)#)</li></cfoutput></ul>
</body></html>
