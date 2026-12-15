\# AI-Powered Customer Support Automation Agent



An AI-powered customer support automation system built with \*\*n8n, Google Gemini, Supabase, Gmail, and Telegram\*\*.



The system automates incoming customer email processing, retrieves relevant information from an approved knowledge base, generates and validates AI response drafts, and requires human approval before sending replies.



\---



\## Project Overview



Customer support teams handle repetitive questions every day. This project automates key support operations while keeping human reviewers in control of outgoing communications.



\### Key Capabilities



\- Automated customer email intake through Gmail.

\- AI-powered email classification.

\- Retrieval-Augmented Generation (RAG) using an approved knowledge base.

\- Context-aware response generation with Google Gemini.

\- AI response validation against approved knowledge sources.

\- Sensitive payment card data detection and masking.

\- Escalation of unsupported or uncertain requests.

\- Telegram-based human approval.

\- Gmail reply delivery after approval.

\- Duplicate email detection and prevention.

\- Automated error notifications through Telegram.



\---



\## System Architecture



The architecture illustrates the main processing pipeline, knowledge retrieval, human approval, and error-handling components.



!\[System Architecture](docs/architecture.png)



\### Processing Flow



1\. Gmail receives an incoming customer email.

2\. n8n processes and classifies the message.

3\. Sensitive information is detected and masked.

4\. Relevant knowledge is retrieved from Supabase using pgvector.

5\. Google Gemini generates a response draft.

6\. The generated answer is checked against available knowledge.

7\. A human reviewer receives the draft through Telegram.

8\. Approved replies are sent through Gmail; rejected replies are not sent.



Promotional emails, sensitive-data cases, duplicate messages, and requests without reliable knowledge base matches follow separate handling paths.



\---



\## Technology Stack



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



\---



\## Core Features



\### 1. Automated Email Processing



Gmail Trigger detects incoming customer emails and starts the automation workflow.



\### 2. Retrieval-Augmented Generation (RAG)



The system retrieves relevant information from an approved knowledge base using semantic similarity search before generating a response.



This grounds AI-generated answers in available company policy information and helps reduce unsupported responses.



\### 3. Human-in-the-Loop Approval



AI-generated replies are not sent without human approval.



A reviewer receives a Telegram notification with the generated response.



\- \*\*Approve:\*\* The reply is sent through Gmail.

\- \*\*Reject:\*\* The reply is not sent and is handled according to the workflow's rejection logic.



\### 4. Sensitive Data Protection



The workflow detects payment card information and masks detected data before further AI processing.



Sensitive cases are escalated for human review.



\### 5. Knowledge-Based Answer Validation



The system checks whether relevant and reliable information is available in the approved knowledge base.



If the required information is missing, the request is escalated instead of generating unsupported claims or promises.



\### 6. Duplicate Email Prevention



Supabase stores processed email identifiers to help prevent duplicate processing.



\### 7. Error Handling and Notifications



A separate error-handling workflow sends Telegram notifications when the main processing workflow encounters an error.



\---



\## Workflow Screenshots



The following screenshots show the individual n8n workflows used in the project.



\### 1. Email Intake



!\[Email Intake Workflow](docs/workflow-screenshots/01-email-intake.png)



\### 2. Customer Support Agent



!\[Customer Support Agent Workflow](docs/workflow-screenshots/02-customer-support-agent.png)



\### 3. Error Handler



!\[Error Handler Workflow](docs/workflow-screenshots/03-error-handler.png)



\### 4. Knowledge Base Ingestion



!\[Knowledge Base Ingestion Workflow](docs/workflow-screenshots/04-knowledge-base-ingestion.png)



\### 5. Manual Testing



!\[Manual Test Workflow](docs/workflow-screenshots/05-manual-test.png)



\---



\## Workflow Structure



| Workflow File | Responsibility |

|---|---|

| `00-email-intake.json` | Receives incoming emails from Gmail |

| `01-customer-support-agent.json` | Classifies, processes, retrieves information, and generates responses |

| `02-error-handler.json` | Reports workflow failures |

| `03-knowledge-base-ingestion.json` | Adds approved documents to the vector database |

| `04-manual-test.json` | Supports manual testing of email processing |



\---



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



\---



\## Project Safety Rules



\- AI must not send replies without human approval.

\- AI must not invent company policies.

\- AI must not promise refunds without approved policy information.

\- Sensitive payment information must be masked before AI processing.

\- Unsupported questions must be escalated.

\- Duplicate emails must not be processed again.



\---



\## Repository Structure



```text

customer-support-agent/

│

├── docs/

│   ├── architecture.png

│   └── workflow-screenshots/

│       ├── 01-email-intake.png

│       ├── 02-customer-support-agent.png

│       ├── 03-error-handler.png

│       ├── 04-knowledge-base-ingestion.png

│       └── 05-manual-test.png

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



\---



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



\---



\## Security Notes



\- Never commit API keys, OAuth tokens, service-role keys, bot tokens, or passwords.

\- Use n8n credentials for sensitive integrations.

\- Use fictional or anonymized data for testing.

\- Review exported workflow JSON files before publishing.

\- Review workflow permissions and production settings before deployment.



\---



\## Future Improvements



\- Build a customer support analytics dashboard.

\- Expand automated evaluation scenarios.

\- Add multilingual customer support.

\- Monitor retrieval quality and confidence scores.

\- Improve audit logs and operational monitoring.

\- Perform load and security testing before production deployment.



\---



\## Author



\*\*Fidan Teymurova\*\*



Information Technology Student | Aspiring AI Automation Engineer



\[GitHub Profile](https://github.com/fidanTeymurova-blip)



\---



\*An educational portfolio project demonstrating AI workflow automation, RAG, API integration, data protection, and human-in-the-loop systems.\*

