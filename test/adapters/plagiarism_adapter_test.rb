require "test_helper"

class PlagiarismAdapterTest < ActiveSupport::TestCase
  test "normalizes plagiarism vendor responses into Hub-facing fields" do
    adapter = PlagiarismAdapter.new(Manuscript.new({ content: "sample text" }))

    normalized = adapter.normalize_result({ status: "completed", score: 8 })

    assert_equal "plagiarism", normalized[:tool]
    assert_equal "NOT_DETECTED", normalized[:status]
    assert_equal false, normalized[:detected]
    assert_equal 0.8, normalized[:confidence]
    assert_equal "Plagiarism score below threshold", normalized[:reason]
  end
end
