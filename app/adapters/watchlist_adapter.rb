class WatchlistAdapter < BaseAdapter
  def screen
    payload = {
      authors: @manuscript.authors
    }

    WatchlistClient.new.submit(payload)
  end

  def normalize_result(result)
    if result[:status] == "passed"
      {
        tool: adapter_name,
        status: "NOT_DETECTED",
        detected: false,
        confidence: 0.0,
        reason: "No issues detected"
      }
    else
      {
        tool: adapter_name,
        status: "DETECTED",
        detected: true,
        confidence: 0.9,
        reason: "Watchlist match found"
      }
    end
  end
end