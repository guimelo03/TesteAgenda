class CreateAgendaInvites < ActiveRecord::Migration[8.0]
  def change
    create_table :agenda_invites do |t|
      t.references :agenda, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true
      t.references :invited_by, null: false, foreign_key: { to_table: :users }

      t.timestamps
    end

    add_index :agenda_invites, [ :agenda_id, :user_id ], unique: true
  end
end
