class Category < ApplicationRecord
  has_many :subcategories

  def self.ransackable_attributes(auth_object = nil)
    ["id", "name", "created_at", "updated_at"]
  end

  def self.ransackable_associations(auth_object = nil)
    ["subcategories"]
  end
end
