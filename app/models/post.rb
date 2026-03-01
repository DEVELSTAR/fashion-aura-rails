class Post < ApplicationRecord
  belongs_to :subcategory
  has_many_attached :images

  def self.ransackable_attributes(auth_object = nil)
    ["id", "title", "description", "price", "subcategory_id", "created_at", "updated_at"]
  end

  def self.ransackable_associations(auth_object = nil)
    ["subcategory"]
  end
end
