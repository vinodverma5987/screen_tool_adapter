class BaseAdapter
  def initialize(manuscript)
    @manuscript = manuscript
  end

  def screen
    raise NotImplementedError
  end

  def normalize_result(result)
    {
      tool: adapter_name,
      status: "NOT_DETECTED",
      detected: false,
      confidence: 0.0,
      reason: "No issues detected"
    }
  end

  private

  def adapter_name
    self.class.name.sub("Adapter", "").underscore
  end
end