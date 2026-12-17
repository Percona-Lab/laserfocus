module SeasonHelper
  # The winter theme runs from December 15th through January 5th, inclusive.
  def winter_season?(date = Date.current)
    (date.month == 12 && date.day >= 15) || (date.month == 1 && date.day <= 5)
  end
end
