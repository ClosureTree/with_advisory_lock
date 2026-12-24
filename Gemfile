# frozen_string_literal: true

source 'https://rubygems.org'

gemspec

gem 'rake'

if ENV['RAILS_VERSION'] == 'edge'
  gem 'activerecord', github: 'rails/rails', branch: 'main'
  gem 'railties', github: 'rails/rails', branch: 'main'
else
  gem 'railties', '~> 8.1.0'
end

gem 'dotenv'

platforms :ruby do
  gem 'mysql2'
  gem 'pg'
  gem 'sqlite3'
  gem 'trilogy'
end

group :test do
  gem 'benchmark'
  gem 'padded_cell', '~> 0.5.1', require: false
end
