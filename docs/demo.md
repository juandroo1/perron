# Demo recording

`docs/demo.gif` at the top of the README shows two Perron tools called directly over MCP, without a model: a trip with a minimum transfer time (`plan_trip`) and candidates for an ambiguous stop name (`get_departures`). It is recorded with [VHS](https://github.com/charmbracelet/vhs) in Docker, so anyone can record it again with live data.

## Files

- `docs/demo/demo.tape`: the VHS script (commands, terminal size, timing).
- `docs/demo/perron.sh`: the `perron <tool> key=value …` helper used in the recording; it calls the tool with the [MCP Inspector](https://github.com/modelcontextprotocol/inspector) CLI and prints the text result.
- `docs/demo/Dockerfile`: VHS 0.12.1 with Node 24 and the MCP Inspector 2.14.0.

## Recording

```bash
docker compose up -d --wait                                    # Perron MCP on the Compose network
docker build -t perron-demo docs/demo
docker run --rm --network perron_default -v "$PWD:/vhs" perron-demo docs/demo/demo.tape
```

The recording uses tomorrow's date (Europe/Zurich) and two calls to transport.opendata.ch. Keep the GIF under 5 MB.

The helper also works outside the recording, for example against the published port: `PERRON_URL=http://127.0.0.1:8080/mcp docs/demo/perron.sh find_stops query=Bern` (needs `mcp-inspector` and `jq`).
