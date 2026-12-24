# Mini Doctor Chat

A small web application that simulates a doctor consultation over chat, built for the Alodokter Developer Technical Assessment. All doctors and replies are dummy data.

You can filter doctors by specialty, open a chat, send messages, receive an automatic reply, and end the consultation.

## Run the app

You need Ruby 3.2.3 and Bundler. SQLite is the only database, and it needs no server.

```bash
git clone https://github.com/bachtiarrizaa/alodokter-test.git
cd alodokter-test
bin/setup
```

`bin/setup` installs the gems, creates the database with six dummy doctors, and starts the app at http://localhost:3000. To start it again later, run `bin/dev`.

## Try the main flow

1. Select a specialty, such as **Dermatology**, then select **All** to return to the full list.
2. Select **Chat now** on any doctor. The chat shows that doctor's name.
3. Send a message. The doctor replies automatically.
4. Send only spaces. The app shows an error and saves nothing.
5. Select **End Consultation** and confirm. The history stays visible, and the message form is gone.
6. Go back and choose the same doctor. A new consultation starts.

## Run the tests

```bash
bin/rails test
bin/rubocop
bin/brakeman
```

The 22 tests cover the models, the services, and the full flow over HTTP. They include sending a message directly to the server after the consultation has ended.

## How it works

```text
Browser -> Route -> Controller -> Service -> Model -> SQLite
   ^                    |
   +------- View <------+
```

| Service | Purpose |
|---|---|
| `Consultations::Start` | Resumes the active consultation with a doctor, or creates one |
| `Consultations::SendMessage` | Saves the user's message and the doctor's reply together |
| `Consultations::Finish` | Ends the consultation |

### Technical decisions

- **Services only for changes.** Pages that only read data call the models directly, because a service there would add no logic.
- **SQLite instead of memory.** A database was optional. It gives us validations and relations, and chats survive a restart.
- **Plain Rails forms.** The flow needs no WebSockets or custom JavaScript.
- **Browser session instead of login.** The session remembers which consultations belong to the visitor. Other browsers get a 404.
- **10-minute timeout (extra feature).** A consultation ends after 10 minutes without a user message. The status is calculated on each request, so there is no background job. To see it quickly, lower `TIMEOUT` in `app/models/consultation.rb`.

### Known limitations

- A page left open shows that the consultation timed out only after a reload or the next message.
- Clearing cookies removes access to earlier chats.
- Ruby 3.2 is past its end of life. Brakeman reports two warnings about the Ruby version, one of them a critical vulnerability, so `bin/brakeman` and the security check in CI fail. Upgrade Ruby before any production use.

## Use of AI

I used Claude Code to plan, write, and test this project.

**Prompts that helped most** (translated from Indonesian and shortened)

1. "Help me write a PRD from this requirements document. Discussion only for now."
2. "Write the PRD and the database design. Split the work into phases and list the unit tests. I will review them first."
3. "Use MVC for the workflow: routes, controller, service, then models."

**Tools:** Claude Code, with its Google Drive and Google Docs connectors to read the requirements. Selenium with headless Firefox was used to check the finished flow.

**Example of corrected AI output:** the first version of the chat form passed all 22 tests, but a browser screenshot showed the message field shrinking when an error appeared. Rails wraps invalid fields in an extra `div`, which broke the layout. The fix turns that wrapper off in `config/application.rb`, and a test now checks for it.
