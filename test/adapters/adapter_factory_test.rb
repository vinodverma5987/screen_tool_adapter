require "test_helper"

class AdapterFactoryTest < ActiveSupport::TestCase
  test "builds a registered adapter" do
    adapter = AdapterFactory.build("plagiarism", Manuscript.new({ content: "sample" }))

    assert_instance_of PlagiarismAdapter, adapter
  end

  test "registers a new adapter class" do
    stub_class = Class.new(BaseAdapter) do
      def screen
        { status: "completed" }
      end
    end

    AdapterFactory.register("stubbed", stub_class)
    adapter = AdapterFactory.build("stubbed", Manuscript.new({ content: "sample" }))

    assert_instance_of stub_class, adapter
  end
end
