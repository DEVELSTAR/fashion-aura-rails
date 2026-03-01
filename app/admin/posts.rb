ActiveAdmin.register Post do

  # See permitted parameters documentation:
  # https://github.com/activeadmin/activeadmin/blob/master/docs/2-resource-customization.md#setting-up-strong-parameters
  #
  permit_params :title, :description, :price, :subcategory_id, images: []

  # Disable filters that cause issues with Active Storage
  filter :title
  filter :subcategory
  filter :created_at

  form do |f|
    f.inputs do
      f.input :title
      f.input :description
      f.input :price
      f.input :subcategory
      f.input :images, as: :file, input_html: { multiple: true }
    end
    f.actions
  end

  show do
    attributes_table do
      row :title
      row :description
      row :price
      row :subcategory
      row :images do |post|
        if post.images.attached?
          post.images.each do |img|
            span image_tag url_for(img), size: "80x80", style: "margin-right:8px; border-radius:8px;"
          end
        end
      end
    end
  end
  
end
