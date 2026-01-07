# Heats 🏃‍♂️

A Rails 8.1 application for managing track and field race events, lane assignments, and results.

## Requirements

- Ruby 3.2+ 
- Rails 8.1
- SQLite3 

## Setup

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd heats
   ```

2. **Install dependencies**
   ```bash
   bundle install
   ```

3. **Setup database**
   ```bash
   rails db:create
   rails db:migrate
   rails db:seed
   ```

4. **Start the development server**
   ```bash
   bin/dev
   ```

5. **Visit the application**
   Open [http://localhost:3000](http://localhost:3000)

## Development

This application is built with Rails 8.1 and uses SQLite as the database for both development and production environments.

### Running the Development Server
```bash
bin/dev
```

### Running Tests & CI
```bash
# Run the full local CI suite
bin/ci
```

### Code Quality
The `bin/ci` command runs the complete continuous integration suite including:
- RSpec tests
- linting via rubocop
