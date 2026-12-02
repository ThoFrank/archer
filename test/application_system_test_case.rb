require "test_helper"

class ApplicationSystemTestCase < ActionDispatch::SystemTestCase
  driven_by :selenium, using: :headless_chrome, screen_size: [ 1400, 1400 ]

  def after_teardown
    # Capybara 3.40's storage reset uses a wildcard origin rejected by Chrome 158.
    # Start a fresh browser for each test until Capybara supports this Chrome version.
    Capybara.current_session.quit
    super
  end
end
