# Ruby Event OOP

A small Ruby object-oriented project to manage **users** and **events**. It demonstrates basic OOP patterns: classes, instance/class variables, and time handling.

## Project structure

```
ruby-event-oop/
├── app.rb          # Entry point and demo script
├── lib/
│   ├── user.rb     # User model
│   └── event.rb    # Event model
├── Gemfile
├── Gemfile.lock
└── README.md
```

## Setup

1. Clone or enter the project directory.
2. Install dependencies with Bundler:

   ```bash
   bundle install
   ```

3. Run the app:

   ```bash
   ruby app.rb
   ```

   The script creates sample users and drops into a `pry` session so you can experiment with `User` and `Event`.

## Dependencies

- **pry** – Interactive REPL for debugging and exploration
- **rubocop** – Linter and style checker (optional)

## Classes

### User (`lib/user.rb`)

Represents a user with an email and age.

- **Attributes:** `email`, `age`
- **Class methods:**
  - `User.all` – returns all created users
  - `User.find_by_email(email)` – returns the user with the given email, or `nil`

**Example:**

```ruby
user = User.new("julie@email.com", 32)
User.all
User.find_by_email("julie@email.com")
```

### Event (`lib/event.rb`)

Represents an event with a start time, duration, title, and list of attendees.

- **Attributes:** `start_date` (parsed as `Time`), `duration` (minutes), `title`, `attendees` (array of strings)
- **Instance methods:**
  - `postpone_24h` – shifts the start date by 24 hours
  - `end_date` – returns the end time (`start_date + duration` in minutes)
  - `is_past?` – true if the event has already started
  - `is_future?` – true if the event has not started yet
  - `is_soon?` – true if the event is in the future and within 30 minutes
  - `to_s` – prints a formatted summary (title, start, duration, attendees)

**Example:**

```ruby
event = Event.new("2025-03-01 14:00", 60, "Meeting", ["julie@email.com", "jean@email.com"])
event.postpone_24h
event.end_date
event.is_future?
event.to_s
```

## License

For educational use.
