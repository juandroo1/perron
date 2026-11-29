# VHS script for docs/demo.gif: two Perron tools called directly over MCP, without a model.
# Record from the repository root (live data, tomorrow's date):
#   docker compose up -d --wait
#   docker build -t perron-demo docs/demo
#   docker run --rm --network perron_default -v "$PWD:/vhs" perron-demo docs/demo/demo.tape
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
