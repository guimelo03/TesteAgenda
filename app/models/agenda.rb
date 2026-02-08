class Agenda < ApplicationRecord
  belongs_to :user
  has_rich_text :description

  validates :title, :scheduled_at, presence: true
  validates :cep, :address, :number, :complement, presence: true, unless: :remote?
  validate :meeting_link_must_be_http_url

  has_many :audit_logs, as: :auditable
  has_many :agenda_invites, dependent: :destroy
  has_many :invited_users, through: :agenda_invites, source: :user

  after_create :audit_create
  after_update :audit_update
  before_destroy :audit_destroy

  def remote?
    remote
  end

  def meeting_link_url
    return nil if meeting_link.blank?
    uri = URI.parse(meeting_link)
    return nil unless uri.is_a?(URI::HTTP) || uri.is_a?(URI::HTTPS) && uri.host.present?
    meeting_link
  end

  private

  def parsed_meeting_link
    return nil if meeting_link.blank?
    URI.parse(meeting_link)
  rescue URI::InvalidURIError
    nil
  end

  def meeting_link_must_be_http_url
    uri = parsed_meeting_link
    return if uri.nil?

    unless uri.is_a?(URI::HTTP) || uri.is_a?(URI::HTTPS) && uri.host.present?
      errors.add(:meeting_link, "deve ser uma URL válida (http/https)")
    end
  end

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
