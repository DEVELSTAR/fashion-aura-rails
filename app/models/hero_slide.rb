class HeroSlide < ApplicationRecord
  has_many_attached :images

  validates :title, presence: true
  validates :position, presence: true, numericality: { greater_than: 0 }
  validates :active, inclusion: { in: [true, false] }

  scope :active, -> { where(active: true) }
  scope :ordered, -> { order(:position) }

  def self.ransackable_attributes(auth_object = nil)
    ["id", "title", "subtitle", "button_text", "button_url", "position", "active", "created_at", "updated_at"]
  end

  def self.ransackable_associations(auth_object = nil)
    []
  end
end
