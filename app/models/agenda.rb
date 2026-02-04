class Agenda < ApplicationRecord
  belongs_to :user
  has_rich_text :description

  validates :title, :scheduled_at, :remote, :public, presence: true
  validates :cep, :address, presence: true, unless: :remote?

  def remote?
    remote
  end
end
