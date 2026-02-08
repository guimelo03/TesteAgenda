class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :agendas, dependent: :destroy
  has_many :audit_logs, dependent: :nullify
  has_many :agenda_invites, dependent: :destroy
  has_many :invited_agendas, through: :agenda_invites, source: :agenda

  def admin?
    admin
  end
end
