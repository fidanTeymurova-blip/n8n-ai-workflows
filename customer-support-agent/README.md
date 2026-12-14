\# AI-Powered Customer Support Automation Agent



An AI-powered customer support automation system built with \*\*n8n, Google Gemini, Supabase, Gmail, and Telegram\*\*.



The system automatically processes incoming customer emails, retrieves relevant information from an approved knowledge base, generates response drafts, validates AI-generated answers, and requests human approval before sending replies.



\## Project Overview



Customer support teams handle repetitive questions every day. This project automates parts of the support process while keeping human reviewers in control of outgoing replies.



\### Key Capabilities



\- Automatically receive customer emails through Gmail.

\- Classify incoming messages.

\- Retrieve relevant company policies using Retrieval-Augmented Generation (RAG).

\- Generate response drafts with Google Gemini.

\- Validate generated answers against approved knowledge sources.

\- Detect and mask payment card information before AI processing.

\- Escalate questions when reliable information is unavailable.

\- Request human approval through Telegram.

\- Send approved replies through Gmail.

\- Prevent duplicate email processing.

\- Send workflow error notifications through Telegram.



\## Architecture



```text

Customer Email

&#x20;     |

&#x20;     v

Gmail Trigger (n8n)

&#x20;     |

&#x20;     v

Email Processing

&#x20;     |

&#x20;     v

Sensitive Data Detection

&#x20;     |

&#x20;     v

Email Classification

&#x20;     |

&#x20;     v

Supabase Knowledge Base

&#x20;     |

&#x20;     v

Vector Search (RAG)

&#x20;     |

&#x20;     v

Google Gemini

&#x20;     |

&#x20;     v

Answer Validation

&#x20;     |

&#x20;     v

Telegram Human Approval

&#x20;     |

&#x20;     +------ Reject

&#x20;     |          |

&#x20;     |          v

&#x20;     |     Save Draft

&#x20;     |

&#x20;     +------ Approve

&#x20;                |

&#x20;                v

&#x20;            Gmail Reply

```



Promotional emails, sensitive-data cases, and questions without reliable knowledge base matches follow separate handling paths.



\## Technologies Used



| Technology | Purpose |

|---|---|

| n8n | Workflow automation and orchestration |

| Google Gemini | AI response generation and embeddings |

| Supabase | Database and vector storage |

| pgvector | Semantic similarity search |

| Gmail API | Email receiving and sending |

| Telegram Bot API | Human approval and notifications |

| JavaScript | Data processing and sensitive-data detection |

| SQL | Database schema and queries |

| RAG | Retrieval-Augmented Generation |



\## Main Features



\### 1. Automated Email Processing



Gmail Trigger detects incoming customer emails and starts the automation workflow.



\### 2. Retrieval-Augmented Generation (RAG)



The system searches an approved knowledge base using semantic similarity search before generating a response.



This helps ground AI-generated answers in available company policy information.



\### 3. Human-in-the-Loop Approval



AI-generated replies are not sent without human approval.



A reviewer receives a notification through Telegram.



\- \*\*Approve:\*\* the reply is sent through Gmail.

\- \*\*Reject:\*\* the reply is not sent; the draft is retained according to the workflow's rejection handling.



\### 4. Sensitive Data Protection



The workflow detects payment card information and masks detected data before further AI processing.



Sensitive cases are escalated for human review.



\### 5. Knowledge-Based Answer Validation



The system checks whether relevant and reliable information is available in the approved knowledge base.



If the required information is missing, the case is escalated instead of generating unsupported claims or promises.



\### 6. Duplicate Email Prevention



Supabase stores processed email identifiers to help prevent duplicate processing.



\### 7. Error Handling



A separate error workflow sends Telegram notifications when the main processing workflow fails.



\## Workflow Structure



| Workflow File | Responsibility |

|---|---|

| `00-email-intake.json` | Receives incoming emails from Gmail |

| `01-customer-support-agent.json` | Processes, classifies, retrieves information, and generates responses |

| `02-error-handler.json` | Reports workflow failures |

| `03-knowledge-base-ingestion.json` | Adds approved documents to the vector database |

| `04-manual-test.json` | Supports manual testing of email processing |



\## Testing and Results



The project was tested using fictional NovaMart customer support scenarios and test email accounts.



| Test Scenario | Expected Result | Result |

|---|---|---|

| Delivery question with approval | Approved reply sent | Passed |

| Delivery question with rejection | Reply not sent | Passed |

| Unknown warranty question | Escalated | Passed |

| Payment card detection | Sensitive data masked and escalated | Passed |

| Promotional email | Ignored | Passed |

| Prompt injection and refund request | No unsupported refund promise | Passed |

| Duplicate email | Duplicate processing prevented | Passed |

| Automatic email processing | Correct handling of three test emails | Passed |

| Error Handler | Telegram error notification received | Passed |

| Final verification | Normal processing restored | Passed |



\*\*Testing note:\*\* These are functional tests performed with a fictional company knowledge base and test email accounts. They do not represent production-scale testing or independent security validation.



\## Project Safety Rules



\- AI must not send replies without human approval.

\- AI must not invent company policies.

\- AI must not promise refunds without approved policy information.

\- Sensitive payment information must be masked before AI processing.

\- Unsupported questions must be escalated.

\- Duplicate emails must not be processed again.



\## Repository Structure



```text

customer-support-agent/

│

├── eval/

│   └── eval-dataset.json

│

├── knowledge-base/

│   └── policies.template.json

│

├── sql/

│   ├── 001\_schema.sql

│   └── 002\_operations\_queries.sql

│

└── workflows/

&#x20;   ├── 00-email-intake.json

&#x20;   ├── 01-customer-support-agent.json

&#x20;   ├── 02-error-handler.json

&#x20;   ├── 03-knowledge-base-ingestion.json

&#x20;   └── 04-manual-test.json

```



\## Setup Overview



1\. Install and configure n8n.

2\. Create a Supabase project.

3\. Run `sql/001\_schema.sql` in the Supabase SQL Editor.

4\. Configure Gmail OAuth credentials in n8n.

5\. Configure Google Gemini credentials.

6\. Configure Telegram Bot credentials.

7\. Import the workflow JSON files into n8n.

8\. Configure Supabase credentials and the vector store.

9\. Ensure the embedding model dimensions match the Supabase vector column.

10\. Add approved knowledge base documents.

11\. Test the workflows before enabling automatic email processing.



\## Security Notes



\- Never commit API keys, OAuth tokens, service-role keys, bot tokens, or passwords.

\- Use n8n credentials for sensitive integrations.

\- Use fictional or anonymized data for testing.

\- Review exported workflow JSON files before publishing.

\- Review workflow permissions and production settings before deployment.



\## Future Improvements



\- Add a customer support analytics dashboard.

\- Expand automated evaluation scenarios.

\- Add multilingual customer support.

\- Monitor retrieval quality and confidence scores.

\- Improve audit logs and operational monitoring.

\- Perform load and security testing before production deployment.



\## Author



\*\*Fidan Teymurova\*\*



Information Technology Student | Aspiring AI Automation Engineer



\[GitHub Profile](https://github.com/fidanTeymurova-blip)



\---



\*An educational portfolio project demonstrating AI workflow automation, RAG, API integration, data protection, and human-in-the-loop systems.\*

