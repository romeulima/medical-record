class Patient < ApplicationRecord
  validates :first_name, :last_name, :document, :birth_date, :phone, presence: true
  validates :document, uniqueness: true

  has_many :episodes, dependent: :destroy
end
