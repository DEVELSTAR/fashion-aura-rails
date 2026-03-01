class CreateHeroSlides < ActiveRecord::Migration[8.1]
  def change
    create_table :hero_slides do |t|
      t.string :title
      t.string :subtitle
      t.string :button_text
      t.string :button_url
      t.integer :position
      t.boolean :active

      t.timestamps
    end
  end
end
