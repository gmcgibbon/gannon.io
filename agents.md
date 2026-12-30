# Agent Guide

## Project overview

`gannon.io` is a Ruby on Rails website running Ruby 4.1. The repository contains two Rails applications:

- The root application serves the home page and talks pages.
- `blog/` is a mountable Rails engine, packaged as the local `blog` gem and mounted at `/blog`.

The application uses Rails edge from GitHub, SQLite, Puma, ViewComponent, import maps, Turbo, Stimulus, and Tailwind CSS. Production is built with `Dockerfile` and deployed with Kamal using `config/deploy.yml`.

## Repository layout

- `app/` — root application controllers, models, views, components, helpers, and JavaScript.
- `blog/app/` — blog engine implementation, namespaced under `Blog`.
- `config/routes.rb` — root routes and the `Blog::Engine` mount.
- `db/talks.yml` — talk data used by the root application.
- `test/` — root application Minitest tests.
- `blog/test/` — blog engine Minitest tests and fixtures.
- `app/assets/` and `config/tailwind.config.js` — CSS and asset sources.
- `public/assets/` — compiled or fingerprinted assets; do not hand-edit these files.
- `config/deploy.yml` and `.kamal/` — deployment configuration and secrets wiring.

## Development commands

Run these commands from the repository root unless noted otherwise:

```sh
bundle install
bin/dev                         # Rails server on port 3000 plus Tailwind watcher
bin/rails server                 # Rails server only
bin/rails test                   # Root application tests
bin/rails test test/path_test.rb # One root test file
bin/rubocop                      # RuboCop for the repository
bin/rails tailwindcss:build      # Build CSS once
```

Run blog engine tests from the engine directory:

```sh
cd blog
bin/rails test
```

The CI workflow runs `bin/rubocop`, root `bin/rails test`, and blog `bin/rails test`. Run the narrowest relevant test while iterating, then run the affected suite and RuboCop before finalizing.

## Code conventions

- Target Ruby 4.1 and keep `# frozen_string_literal: true` in Ruby files.
- Follow the repository RuboCop configuration, including the remote shared configuration in `.rubocop.yml`; do not add local style exceptions without a concrete reason.
- Use standard Rails naming and file placement. Keep root application code unnamespaced and blog engine code under `Blog`.
- Use ViewComponent for reusable rendered units. Components live beside their templates under `app/components` or `blog/app/components`.
- Use import maps and existing Hotwire conventions for browser behavior. Do not introduce a JavaScript bundler unless the task requires it.
- Prefer existing Rails and project patterns over new abstractions. Keep controllers thin and put domain behavior on models or components where appropriate.
- Preserve existing route helpers and engine boundaries. Changes to blog routes, controllers, models, or components should remain inside the `Blog` namespace.
- Add or update Minitest coverage for observable behavior, especially model scopes, controller responses, component rendering, and route changes.

## Change workflow

1. Read the neighboring implementation and its tests before editing.
2. Make the smallest change that satisfies the requested behavior; avoid unrelated refactors.
3. Update tests and fixtures when behavior or data contracts change.
4. Run the focused test or smoke check, then the affected suite and `bin/rubocop`.
5. Do not commit secrets, edit `config/master.key`, or hand-edit generated assets.
6. For deployment changes, inspect `Dockerfile`, `config/deploy.yml`, and `.kamal/secrets`; never print secret values.

## Deployment notes

The production image is built for Ruby 4.1 and launched through the Docker entrypoint with Thruster and Rails. Kamal deploys the `blog` image to the configured host, serves `gannon.io` over managed SSL, and supplies `RAILS_MASTER_KEY` as a secret. Validate application behavior locally before changing deployment configuration.
