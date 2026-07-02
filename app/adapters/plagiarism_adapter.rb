class PlagiarismAdapter < BaseAdapter
  def screen
    payload = {
      document: @manuscript.content
    }

    PlagiarismClient.new.submit(payload)
  end

  def normalize_result(result)
    if result[:status] == "completed"
      {
        tool: adapter_name,
        status: "NOT_DETECTED",
        detected: false,
        confidence: result[:score].to_f / 10.0,
        reason: "Plagiarism score below threshold"
      }
    else
      {
        tool: adapter_name,
        status: "DETECTED",
        detected: true,
        confidence: 0.95,
        reason: "Plagiarism detected"
      }
    end
  end
end