class WatchlistClient
  def submit(payload)
    puts "Calling Watchlist API..."
    puts payload

    {
      status: "passed"
    }
  end
end