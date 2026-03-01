ActiveAdmin.register HeroSlide do
  permit_params :title, :subtitle, :button_text, :button_url, :position, :active, images: []

  index do
    selectable_column
    id_column
    column :title
    column :subtitle
    column :position
    column :active
    column :created_at
    actions
  end

  filter :title
  filter :subtitle
  filter :position
  filter :active
  filter :created_at

  form partial: 'form'

  show do
    attributes_table do
      row :title
      row :subtitle
      row :button_text
      row :button_url
      row :position
      row :active
      row :created_at
      row :updated_at
    end

    panel "Images" do
      if hero_slide.images.attached?
        hero_slide.images.each do |image|
          div do
            image_tag url_for(image), width: "300", height: "200", style: "object-fit: cover; margin: 10px; border-radius: 8px;"
          end
        end
      else
        div "No images uploaded", class: "empty_state"
      end
    end
  end
end
