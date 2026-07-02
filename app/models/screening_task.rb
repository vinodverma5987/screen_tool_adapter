class ScreeningTask < ApplicationRecord
  validates :external_id, presence: true, uniqueness: true
  validates :tool, presence: true
  validates :status, presence: true

  def completed?
    status == "completed"
  end
end
