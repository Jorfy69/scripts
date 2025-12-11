
Param ( 

    [Parameter(HelpMessage = "Specifies the log name(s) to query (e.g., 'System', 'Application').")]
    $Logname,

    [Parameter(HelpMessage = "Retrieves only the N most recent events.")]
    $Newest,

    [Parameter(HelpMessage = "Retrieves events recorded after a specific date/time.")]
    $After,

    [Parameter(HelpMessage = "Retrieves events recorded before a specific date/time.")]
    $Before,

    [Parameter(HelpMessage = "If specified, lists the available log names instead of querying events.")]
    [switch]$List,

    [Parameter(HelpMessage = "Tells what event type you would like")]
    $Entrytype,

    [switch]$help
)
$HelpText = @"
Options:
    -LogName       Which log you want to read (System, Application, etc.)[Mandatory]
    -Newest        Show only the newest N entries (example: -Newest 25)
    -EntryType     Filter by type (Information, Warning, Error, SuccessAudit, FailureAudit)
    -After         Only show events that happened after this date/time ex. 2025-01-15 14:30
    -Before        Only show events that happened before this date/time ex. 2025-01-15 14:30
    -List          Show all available log names instead of entries
    -Help          Show this help message

Examples:
    .\EventLogTool.ps1 -List
        Lists all log names.

    .\EventLogTool.ps1 -LogName System -Newest 20
        Shows the 20 newest System log entries.

    .\EventLogTool.ps1 -LogName Application -EntryType Error -Newest 10
        Shows the 10 newest Application Errors.
"@
$Getdate = Get-Date -Format "yyyy-MM-dd-HH-mm"
$Resultspath = "D:\scripts\scriptsResults\Event-Log-$Getdate.csv"


If($List) {
    Get-EventLog -List 
}
If($help) {
    Write-Host $HelpText
}
If(-Not $Newest -eq 0) {
    Get-EventLog -LogName $Logname -Newest $Newest -EntryType $Entrytype -After $Begin -Before $End | Out-File -FilePath $Resultspath 
    Write-Host "Saved newest events to $Resultspath"
}
if ($After ) {
    Get-EventLog -LogName $Logname -EntryType $Entrytype -After $After | Out-File -FilePath $Resultspath
}
if ($Before) {
    Get-EventLog -LogName $Logname -EntryType $Entrytype -Before $Before | Out-File -FilePath $Resultspath
}
if ($After -and $Before){
     Get-EventLog -LogName $Logname -EntryType $Entrytype -After $After -Before $Before | Out-File -FilePath $Resultspath
}