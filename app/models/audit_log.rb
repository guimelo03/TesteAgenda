class AuditLog < ApplicationRecord
  belongs_to :auditable, polymorphic: true
  belongs_to :user

  belongs_to :auditable, polymorphic: true, optional: true
  belongs_to :user
end
