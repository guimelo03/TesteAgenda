class Agenda < ApplicationRecord
  belongs_to :user
  has_rich_text :description

  validates :title, :scheduled_at, presence: true
  validates :cep, :address, :number, :complement, presence: true, unless: :remote?
  validates :meeting_link, format: {
    with: /\Ahttps?:\/\//,
    message: "deve começar com http:// ou https://"
  },
  allow_blank: true

  has_many :audit_logs, as: :auditable

  after_create :audit_create
  after_update :audit_update
  before_destroy :audit_destroy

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
      auditable: self,
      user: Current.user,
      action: "destroy",
      audited_changes: attributes.except("create_at", "updated_at")
    )
  end
end
