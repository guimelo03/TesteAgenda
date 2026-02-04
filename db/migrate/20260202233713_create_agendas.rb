class CreateAgendas < ActiveRecord::Migration[8.0]
  def change
    create_table :agendas do |t|
      t.string :title
      t.datetime :scheduled_at
      t.boolean :remote
      t.boolean :public
      t.string :cep
      t.string :address
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
