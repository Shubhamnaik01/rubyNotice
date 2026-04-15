class Notice < ApplicationRecord
  # 1. Validations: Character limits (Assignment Requirement)
  validates :title, presence: true, length: { maximum: 100 }
  validates :body, presence: true, length: { maximum: 500 }
  validates :author_name, presence: true

  ALLOWED_CATEGORIES = ["General", "Event", "Job", "Other"].freeze
  validates :category, presence: true, inclusion: { in: ALLOWED_CATEGORIES }

  scope :ordered, -> { order(pinned: :desc, created_at: :desc) }
end