# AI-103 Course

Course workspace for AI-103 demos and notes, focused on Python basics and Azure AI Foundry / model SDK examples.

## Repository Structure

- `notes/` - course notes and setup reminders
- `code/requirements.txt` - Python dependencies for the demos
- `code/ai103-demo/python_basics/` - Python fundamentals notebook
- `code/ai103-demo/foundary/` - Azure AI Foundry / model integration notebooks
  - `getting-started.ipynb` - Azure OpenAI (Foundry endpoint) basic chat example
  - `foundary-sdk_example.ipynb` - Azure AI Projects SDK example
  - `foundary-sdk-tools.ipynb` - Foundry SDK tools example
  - `foundaryagent.ipynb` - Foundry agent example
  - `anthropic-example.ipynb` - Anthropic SDK example
- `config.json` - local config template/placeholders (do not commit secrets)

## Prerequisites

- Python 3.10+ (recommended)
- VS Code (or another notebook-capable editor)
- Git
- Azure subscription and Azure AI Foundry project/resource (for Foundry notebooks)
- Access to the model deployments/keys you plan to use

## Setup

1. Clone the repository and open it in VS Code.
2. Create and activate a virtual environment:

   ```powershell
   python -m venv .venv
   .\.venv\Scripts\Activate.ps1
   ```

3. Install dependencies:

   ```powershell
   pip install -r code/requirements.txt
   ```

4. Create a local `.env` file (for example in `code/.env`) with the required values for the notebooks you want to run.

## Environment Variables (examples)

The notebooks use variables such as:

```env
AZURE_OPENAI_ENDPOINT=...
AZURE_OPENAI_API_KEY=...
MODEL_DEPLOYMENT=...
```

Additional variables may be required depending on the notebook (for example Azure AI Projects / Anthropic credentials). Check the first cells of each notebook before running.

## Running the Notebooks

1. Start VS Code and select your Python interpreter (`.venv`).
2. Open a notebook from `code/ai103-demo/`.
3. Run cells in order.

## Notes

- `*.env` and `config.json` are ignored by git; keep secrets out of source control.
- The `code/.venv/` directory is a local environment folder and should not be committed.
