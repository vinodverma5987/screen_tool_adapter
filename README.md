# Screening Tool Adapter

A small Rails-based screening adapter service that receives screening requests, dispatches them to vendor-specific adapters, normalizes the vendor response into a Hub-friendly result, and persists task state to avoid duplicate processing.

## Features

- JSON API endpoint for screening requests
- Pluggable adapter factory for multiple vendors
- Vendor-specific adapters for:
  - plagiarism
  - watchlist
  - ai_detection
- Normalized response fields:
  - status
  - detected
  - confidence
  - reason
- Task persistence to prevent duplicate reprocessing
- Regression tests for adapters, services, and controller behavior

## Requirements

- Ruby 3.2+
- Rails 8+
- SQLite

## Setup

Install dependencies:

```bash
bundle install
```

Create and migrate the database:

```bash
bin/rails db:create db:migrate
```

Start the Rails server:

```bash
bin/rails server
```

## API Usage

Send a screening request:

```bash
curl -i -X POST http://localhost:3000/api/v1/screenings \
  -H 'Content-Type: application/json' \
  -H 'Accept: application/json' \
  -d '{"tool":"plagiarism","id":"task-1","content":"Sample manuscript text"}'
```

Other example payloads:

```bash
curl -i -X POST http://localhost:3000/api/v1/screenings \
  -H 'Content-Type: application/json' \
  -H 'Accept: application/json' \
  -d '{"tool":"watchlist","id":"task-2","authors":[{"name":"Jane Doe","email":"jane@example.com"}]}'
```

```bash
curl -i -X POST http://localhost:3000/api/v1/screenings \
  -H 'Content-Type: application/json' \
  -H 'Accept: application/json' \
  -d '{"tool":"ai_detection","id":"task-3","title":"Sample Title","content":"Some sample content"}'
```

## Running the Test Script

A convenience script is included to exercise the main API flows:

```bash
chmod +x test_curls.sh
./test_curls.sh
```

## Running Tests

```bash
bin/rails test test/adapters/adapter_factory_test.rb \
  test/adapters/plagiarism_adapter_test.rb \
  test/services/screening_service_test.rb \
  test/controllers/api/v1/screenings_controller_test.rb
```

## Notes

The current implementation is a functional prototype for the adapter design. It covers:
- orchestration of screening tasks
- vendor-specific adapter dispatch
- normalized output for the Hub
- duplicate-safe task handling through persisted task state

It does not yet implement a full production-grade integration with a real external vendor API or a complete Hub callback workflow.
