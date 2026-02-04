class CreateAuditLogs < ActiveRecord::Migration[8.0]
  def change
    create_table :audit_logs do |t|
      t.references :auditable, polymorphic: true, null: false
      t.references :user, null: false, foreign_key: true
      t.string :action
      t.jsonb :audited_changes

      t.timestamps
    end
  end
end
