require "test_helper"

class Api::V1::ScreeningsControllerTest < ActionDispatch::IntegrationTest
  test "creates a screening for a supported tool" do
    post api_v1_screenings_path,
         params: { tool: "plagiarism" }.to_json,
         headers: { "Content-Type" => "application/json" }

    assert_response :success
    body = JSON.parse(response.body)
    assert_equal "NOT_DETECTED", body["status"]
  end
end
