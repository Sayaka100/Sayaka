source "https://rubygems.org"

gem "json", "< 3"
gem "simple_calendar"
gem "devise"

gem "rails", "~> 8.1.4"
gem "propshaft"
#Database
gem "sqlite3", ">= 2.1"
# Web server
gem "puma", ">= 5.0"
#JavaScript
gem "importmap-rails"
gem "turbo-rails"
gem "stimulus-rails"
#JSON
gem "jbuilder"
#Time zone
gem "tzinfo-data", platforms: %i[windows jruby]
#Solid adapters
gem "solid_cache"
gem "solid_queue"
gem "solid_cable"
#Performance
gem "bootsnap", require: false
#Deployment
gem "kamal", require: false
gem "thruster", require: false
#Active Storage
gem "image_processing", "~> 2.3"
#Environment variables
gem "dotenv-rails"
#Production database
group :production do
 gem "pg"
end
#Development and test
 group :development, :test do
 gem "debug", platforms: %i[mri windows], require: "debug/prelude"
 gem "bundler-audit", require: false
 gem "brakeman", require: false
 gem "rubocop-rails-omakase", require: false
end
#Development only
 group :development do
 gem "web-console"
end
#Test only
 group :test do
 gem "capybara"
 gem "selenium-webdriver"
end