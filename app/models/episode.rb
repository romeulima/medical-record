class Episode < ApplicationRecord
  belongs_to :patient

  has_many :events, dependent: :destroy

  validates :chief_complaint, :triage_level, :status, :unit, :admitted_at, presence: true
  
  enum :triage_level, { red: 0, orange: 1, yellow: 2, green: 3, blue: 4 }

  enum :status, { awaiting_triage: 0, in_care: 1, awaiting_exam: 2, discharged: 3, cancelled: 4 }

  scope :active, -> { where.not(status: [:discharged, :cancelled]) }
end
