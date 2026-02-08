class AgendaInvite < ApplicationRecord
  belongs_to :agenda
  belongs_to :user
  belongs_to :invited_by, class_name: "User"

  validates :user_id, uniqueness: { scope: :agenda_id }
end
