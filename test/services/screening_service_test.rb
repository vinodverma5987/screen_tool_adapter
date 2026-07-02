require "test_helper"

class ScreeningServiceTest < ActiveSupport::TestCase
  test "creates a task and returns a normalized result for plagiarism" do
    result = ScreeningService.new({ tool: "plagiarism", content: "sample text", id: "task-1" }).call

    assert_equal "task-1", result[:task_id]
    assert_equal "NOT_DETECTED", result[:status]
    assert_equal "plagiarism", result[:tool]

    task = ScreeningTask.find_by(external_id: "task-1")
    assert_equal "completed", task.status
    assert_equal 1, task.attempts
  end

  test "does not reprocess the same task twice" do
    first = ScreeningService.new({ tool: "plagiarism", content: "sample text", id: "task-2" }).call
    second = ScreeningService.new({ tool: "plagiarism", content: "sample text", id: "task-2" }).call

    assert_equal first[:task_id], second[:task_id]
    assert_equal "NOT_DETECTED", second[:status]

    task = ScreeningTask.find_by(external_id: "task-2")
    assert_equal 1, task.attempts
  end
end
