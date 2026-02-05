class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :agendas, dependent: :destroy
  has_many :audit_logs, dependent: :nullify

  def admin?
    admin
  end
end
