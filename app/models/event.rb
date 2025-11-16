class Event < ApplicationRecord
  belongs_to :episode

  validates :kind, :description, :performed_by, :performed_at, presence: true
  
  enum :kind, { triage: 0, medical_consultation: 1, exam_request: 2, exam_result: 3, evolution: 4, discharge: 5, transfer: 6 }

  default_scope { order(performed_at: :asc) }
end
