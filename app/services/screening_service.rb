class ScreeningService
  def initialize(params)
    @tool = params[:tool]
    @manuscript = Manuscript.new(params)
  end

  def call
    task = ScreeningTask.find_or_initialize_by(external_id: @manuscript.id || "default")
    return existing_result(task) if task.completed?

    task.tool = @tool
    task.payload = @manuscript.to_h.to_json
    task.status = "processing"
    task.attempts = task.attempts.to_i + 1
    task.save!

    adapter = AdapterFactory.build(@tool, @manuscript)
    result = adapter.screen
    normalized = adapter.normalize_result(result)

    task.status = "completed"
    task.result = normalized.to_json
    task.save!

    normalized.merge(task_id: task.external_id, tool: @tool)
  rescue ActiveRecord::RecordInvalid, ActiveRecord::RecordNotUnique
    task = ScreeningTask.find_by(external_id: @manuscript.id || "default")
    task.present? ? existing_result(task) : { error: "Unable to process screening" }
  end

  private

  def existing_result(task)
    return { error: "Unable to process screening" } if task.result.blank?

    JSON.parse(task.result).deep_symbolize_keys.merge(task_id: task.external_id, tool: task.tool)
  end

end