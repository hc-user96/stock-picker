def stock_picker(prices)
  profit = 0
  time_to_buy_and_sell = []
  prices.each_with_index do |buy, buy_idx|
    prices.drop(buy_idx + 1).each_with_index do |sell, sell_idx|
      difference = sell - buy
      if difference > profit 
        profit = difference
        time_to_buy_and_sell = [buy_idx, (sell_idx + buy_idx + 1)]
      end
    end
  end

  return time_to_buy_and_sell
end

dont_buy = [100, 1]
buy_early = [10, 30, 5, 10]
sell_late = [1, 100, 4, 101]

p stock_picker(dont_buy)
p stock_picker(buy_early)
p stock_picker(sell_late)


