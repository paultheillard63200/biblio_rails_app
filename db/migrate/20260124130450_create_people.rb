class CreatePeople < ActiveRecord::Migration[8.1]
  def change
    create_table :people do |t|
      t.string :nom, null: false
      t.string :prenom, null: false
      t.string :email

      t.timestamps
    end
  end
end
