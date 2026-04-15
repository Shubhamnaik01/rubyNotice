class Notice < ApplicationRecord
  # 1. Validations: Character limits (Assignment Requirement)
  validates :title, presence: true, length: { maximum: 100 }
  validates :body, presence: true, length: { maximum: 500 }
  validates :author_name, presence: true
  validates :category, presence: true

  # 2. The "Weight" Logic: Pinned notices first, then newest (Requirement)
  # This creates a reusable sorting rule
  scope :ordered, -> { order(pinned: :desc, created_at: :desc) }
end