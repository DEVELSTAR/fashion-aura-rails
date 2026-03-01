ActiveAdmin.register Subcategory do
  permit_params :name, :category_id
  
  filter :name
  filter :category
  filter :created_at
end
