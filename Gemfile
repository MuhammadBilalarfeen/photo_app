group :development do
  gem 'bootstrap-generators'
end

# frozen_string_literal: true
source "https://rubygems.org"

# Rails
gem "rails", "~> 8.1.1"

# Modern asset pipeline
gem "propshaft"

# Authentication
gem "devise"
gem "devise-bootstrap-views"
gem 'stripe'


# Web server
gem "puma", ">= 5.0"

gem 'carrierwave'
gem 'mini_magick'

# JavaScript & Hotwire
gem "importmap-rails"
gem "turbo-rails"
gem "stimulus-rails"

# API builder
gem "jbuilder"

# Cache / Job / Action Cable adapters
gem "solid_cache"
gem "solid_queue"
gem "solid_cable"

# Windows support
gem "tzinfo-data", platforms: %i[windows jruby]

# Performance
gem "bootsnap", require: false

# Optional deployment & asset acceleration
gem "kamal", require: false
gem "thruster", require: false

# Development & Testing
group :development, :test do
  gem "debug", platforms: %i[mri windows], require: "debug/prelude"
  gem "brakeman", require: false
  gem "rubocop-rails-omakase", require: false
end

group :development do
  gem "web-console"
end

group :test do
  gem "capybara"
  gem "selenium-webdriver"
end

# Use SQLite in all environments
gem "sqlite3", ">= 2.1"

