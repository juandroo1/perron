# Third-party notices

Perron's own code is under the [MIT License](LICENSE). The repository also contains material from other projects and data sources, listed here with their licenses and terms (as of 2026-11-29).

## MCP servers in the benchmark

Perron Bench compares Perron with these servers. They run unchanged, in the pinned versions their documentation describes, and are only called through their tools. The repository holds no copy of their code, only:

- the snapshots of their `initialize` and `tools/list` responses (tool names, descriptions and schemas) in [`tests/fixtures/foreign-servers/`](tests/fixtures/foreign-servers/);
- their tool results inside the benchmark traces in [`bench/results/`](bench/results/).

| Bench ID | Project | Version | License | Copyright |
|---|---|---|---|---|
| `official` | MCP server of the [Transport API](https://transport.opendata.ch/docs.html) (`https://transport.opendata.ch/mcp`), source on [GitLab](https://gitlab.com/opendata.ch/Transport) | hosted, tracked by the `tools/list` hash | MIT | © 2012–2026 Opendata.ch |
| `spt` | [swiss-public-transport-mcp](https://github.com/tpjnorton/swiss-public-transport-mcp) | swiss-public-transport-mcp 0.1.10 | MIT | © 2026 swiss-public-transport-mcp contributors |
| `stm` | [swiss-transport-mcp](https://github.com/malkreide/swiss-transport-mcp) | swiss-transport-mcp 0.5.0 | MIT | © 2026 Hayal Oezkan |

`stm` is registered and pinned, but it never ran in a published benchmark (no API key); only its `tools/list` snapshot is in the repository.

The bench image installs `spt` and `stm` from PyPI when it is built (pinned with hashes in [`bench/python/`](bench/python/)). The image is not published.

All three are under the MIT License, whose text is:

> Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:
>
> The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.
>
> THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.

## Data

- **Timetable data:** [opentransportdata.swiss](https://opentransportdata.swiss), via [transport.opendata.ch](https://transport.opendata.ch). Use, processing and publication are governed by the [terms of use of opentransportdata.swiss](https://opentransportdata.swiss/en/terms-of-use/), which ask that opentransportdata.swiss be named as the source. Perron names it in every tool result.
- **Streets, addresses and walks** in Transport API responses come from OpenStreetMap: © OpenStreetMap contributors, [ODbL 1.0](https://opendatacommons.org/licenses/odbl/1-0/). In the recorded fixtures this is one address (in `locations-coordinates.json`); walks in connections appear as durations only.

The fixtures in [`tests/fixtures/`](tests/fixtures/) and the traces in [`bench/results/`](bench/results/) are dated snapshots of API responses from November 2026, kept as test data and as the evidence for the benchmark results. They are not a current timetable and are not updated.
