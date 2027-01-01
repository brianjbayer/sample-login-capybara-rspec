# frozen_string_literal: true

require 'capybara'
require 'capybara/cuprite'
require 'capybara/rspec'

require_relative 'config'

### METHODS ###
# Creates the Cuprite-based Capybara-driven browser
# Cuprite only supports Chrome/chromium
# rubocop:disable-next Metrics/MethodLength
def create_cuprite_browser
  Capybara.register_driver(:capybara_cuprite) do |app|
    Capybara::Cuprite::Driver.new(
      app,
      url: Config::Capybara.remote_browser_url,
      headless: Config::Capybara.headless?,
      browser_options: cuprite_browser_options,
      window_size: [1200, 800],
      slowmo: Config::Capybara::Cuprite.slowmo
    )
  end

  Capybara.default_driver = :capybara_cuprite
end

def cuprite_browser_options
  # Chromium only
  {}
end
