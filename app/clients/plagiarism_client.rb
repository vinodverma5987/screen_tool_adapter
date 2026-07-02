
class PlagiarismClient

  def submit(payload)
    puts "Calling Plagiarism API..."
    puts payload

    {
      status: "completed",
      score: 8
    }
  end
end