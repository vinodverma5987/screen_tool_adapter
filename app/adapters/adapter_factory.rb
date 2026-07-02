class AdapterFactory
  REGISTRY = {
    "plagiarism" => PlagiarismAdapter,
    "watchlist" => WatchlistAdapter,
    "ai_detection" => AiDetectionAdapter
  }

  def self.build(tool, manuscript)
    adapter_class = REGISTRY[tool]
    raise "Unknown Tool" unless adapter_class

    adapter_class.new(manuscript)
  end

  def self.register(tool, adapter_class)
    REGISTRY[tool] = adapter_class
  end
end