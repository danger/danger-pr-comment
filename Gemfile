# frozen_string_literal: true

source 'https://rubygems.org'

gemspec

gem 'bundler'
gem 'rake'

group :development do
  gem 'commonmarker', '~> 3.1'
  gem 'rubocop', '1.93.0'
  gem 'rubocop-rake'
  gem 'rubocop-rspec'
  gem 'ruby-gem-release', '0.12.0'
end

group :test do
  gem 'danger-changelog', '~> 1.0', require: false
  gem 'danger-toc', '~> 0.3', require: false
  # Temporary until Danger's git 6 support lands: https://github.com/danger/danger/pull/1561
  gem 'git', '< 6', require: false
  gem 'rspec'
  gem 'simplecov', require: false
  gem 'simplecov-lcov', require: false
end
