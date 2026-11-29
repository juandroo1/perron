# VHS script for docs/demo.gif (docs/demo.md). Calls two Perron tools directly, without a model.
Output docs/demo.gif

Require perron

Set Shell bash
Set FontSize 18
Set Width 1320
Set Height 400
Set Padding 24
Set TypingSpeed 35ms
Set Framerate 12

Hide
Type "export PS1='> ' TOMORROW=$(TZ=Europe/Zurich date -d tomorrow +%F) && clear"
Enter
Show

Sleep 500ms
Type "# A trip with at least 10 minutes for every transfer"
Enter
Type "perron plan_trip from=Bern to=Zermatt datetime=${TOMORROW}T08:00 min_transfer_minutes=10 limit=2"
Sleep 300ms
Enter
Wait@30s
Sleep 5s
Hide
Type "clear"
Enter
Show

Type "# An ambiguous stop name: candidates with IDs instead of a silent guess"
Enter
Type "perron get_departures stop=Buchs datetime=${TOMORROW}T07:00"
Sleep 300ms
Enter
Wait@30s
Sleep 6s
