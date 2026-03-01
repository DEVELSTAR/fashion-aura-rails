class Subcategory < ApplicationRecord
  belongs_to :category

  def self.ransackable_attributes(auth_object = nil)
    ["id", "name", "category_id", "created_at", "updated_at"]
  end

  def self.ransackable_associations(auth_object = nil)
    ["category"]
  end
end
