class AiDetectionAdapter < BaseAdapter

  def screen
    payload = {
      title: @manuscript.title,
      text: @manuscript.content
    }

    AiDetectionClient.new.submit(payload)
  end
end