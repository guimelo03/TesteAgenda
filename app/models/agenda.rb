class Agenda < ApplicationRecord
  belongs_to :user
  has_rich_text :description

  validates :title, :scheduled_at, :remote, :public, presence: true
  validates :cep, :address, presence: true, unless: :remote?

  has_many :audit_logs, as: :auditable, dependent: :destroy

  after_create :audit_create
  after_update :audit_update
  after_destroy :audit_destroy

  def remote?
    remote
  end

  private

  def audit_create
    AuditLog.create!(
      auditable: self,
      user: Current.user,
      action: "create",
      audited_changes: saved_changes.except("created_at", "updated_at")
    )
  end

  def audit_update
    AuditLog.create!(
      auditable: self,
      user: Current.user,
      action: "update",
      audited_changes: saved_changes.except("created_at", "updated_at")
    )
  end

  def audit_destroy
    AuditLog.create!(
      auditable_type: self.class.name,
      auditable_id: id,
      user: Current.user,
      action: "destroy",
      audited_changes: {}
    )
  end
end
