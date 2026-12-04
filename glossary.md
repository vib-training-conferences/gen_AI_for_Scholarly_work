| Component | Definition |
|---|---|
| Goal | The outcome the user wants. It sets what success means and when the work is done. |
| Prompt / task | The specific request or instruction that starts a run, usually in plain language. |
| System prompt | Standing instructions that shape the agent’s role, tone, priorities and limits on every task. |
| Model (LLM) | The trained language model that understands, reasons and generates. It sets the upper limit on quality. |
| Agent | A model working in a loop. It plans, picks actions, uses tools, checks results and adapts until the goal is met. |
| Tool | A function or external service the agent can call to act or get information, such as search, code execution or sending email. |
| Connector (MCP) | A standard protocol for linking tools and data sources to an agent without custom wiring for each one. |
| Context window | The limited working space the model can see at once: instructions, conversation, files and tool results. When it’s full, something has to be cleared or summarized. |
| Memory | Information saved outside the context window, such as preferences or past decisions, and recalled in later sessions. |
| Retrieval (RAG) | Searching documents or databases at run time and bringing only the relevant pieces into the context. |
| Skill | A packaged, reusable set of instructions and resources the agent loads when a task calls for it. |
| Workflow | A predefined sequence of steps where the code, not the model, decides the path. It’s more predictable than an agent and less flexible. |
| Subagent / multi-agent | Separate agents that each handle part of a larger task in their own context and report results back to a lead agent. |
| Harness | The software around the model. It runs the loop, routes tools, manages context, memory and permissions, and handles errors. |
| Guardrails / permissions | Rules and checks that limit what the agent may do, such as blocking risky actions or requiring approval. |
| Human in the loop | A point where a person reviews, approves or corrects the agent’s work before it continues or goes out. |
| Evaluation | Systematic testing of agent outputs against criteria or test cases to measure and improve quality. |
