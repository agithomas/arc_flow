# arc-flow

Local viewer for an Elastic Agent Builder conversation export. Open a conversation JSON and the page draws the run: each user message, agent thought, tool call, approval pause, and final reply.

The page runs in the browser. The JSON is never uploaded.

## Install

Python 3 is the only requirement. It serves the static page. There are no packages to install.

Check that it is on your PATH:

```bash
python3 --version
```

On Debian or Ubuntu, if that command is missing:

```bash
sudo apt-get update
sudo apt-get install -y python3
```

## Start

From this directory:

```bash
chmod +x start.sh   # once, if the script is not already executable
./start.sh
```

Then open [http://127.0.0.1:9710/](http://127.0.0.1:9710/).

Change the bind address or port with environment variables:

```bash
PORT=3000 HOST=127.0.0.1 ./start.sh
```

Ctrl-C stops the server.

## Use

1. In Elastic Agent Builder, export the conversation as JSON.
2. Open the page, drop the file on the canvas, or choose **Open JSON**.
3. **Overview** lists each turn. Open a run to see the flow. Select a node for the thought, the tool arguments, and the result.

The file must contain a `conversation.events` array (or be the conversation object itself). Anything else is rejected with an alert.

## Layout

| Path | What it is |
| --- | --- |
| `agent-builder-trace/index.html` | The viewer |
| `start.sh` | Local static server |
| `.gitignore` | Ignores editor files, virtualenvs, and secrets |

This directory is not a git repository yet. When you are ready, `git init` here and add these files.
