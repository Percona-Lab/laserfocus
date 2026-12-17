require "test_helper"

class SeasonHelperTest < ActionView::TestCase
  test "winter runs from December 15th through January 5th" do
    assert winter_season?(Date.new(2026, 12, 15))
    assert winter_season?(Date.new(2026, 12, 31))
    assert winter_season?(Date.new(2027, 1, 1))
    assert winter_season?(Date.new(2027, 1, 5))
  end

  test "no winter theme outside the window" do
    assert_not winter_season?(Date.new(2026, 12, 14))
    assert_not winter_season?(Date.new(2027, 1, 6))
    assert_not winter_season?(Date.new(2026, 7, 1))
  end

  test "defaults to today" do
    travel_to Date.new(2026, 12, 24) do
      assert winter_season?
    end
    travel_to Date.new(2026, 11, 24) do
      assert_not winter_season?
    end
  end
end
