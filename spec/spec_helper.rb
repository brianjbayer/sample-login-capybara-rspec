# frozen_string_literal: true

# require 'uri' until teamcapybara/capybara#2865 is released in gem
# as the capybara gem loads it indirectly
require 'uri'

require 'capybara'
require 'capybara/rspec'
require 'debug'
require 'selenium-webdriver'
require 'site_prism'

require 'support/capybara_browser'
require 'support/config'
require 'support/page_helpers'

## Configure Test Framework ##
RSpec.configure do |config|
  config.expect_with :rspec do |expectations|
    expectations.include_chain_clauses_in_custom_matcher_descriptions = true
  end

  config.mock_with :rspec do |mocks|
    mocks.verify_partial_doubles = true
  end
end
