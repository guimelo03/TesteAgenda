class AgendaPolicy < ApplicationPolicy
  def index?
    user.present?
  end

  def show?
    record.public? ||
      record.user_id == user.id ||
      user.admin? ||
      record.invited_users.exists?(id: user.id)
  end

  def create?
    user.present?
  end

  def update?
    return true if user.admin?
    record.user_id == user.id
  end

  def destroy?
    return true if user.admin?
    record.user_id == user.id
  end

  def decline_invite?
    user.present? && record.user_id != user.id && record.invited_users.exists?(id: user.id)
  end

  class Scope < Scope
    def resolve
      return scope.all if user.admin?
      scope.left_joins(:agenda_invites)
      .where(
        "agendas.public = :pub OR agendas.user_id = :uid OR agenda_invites.user_id = :uid",
        pub: true,
        uid: user.id
      ).distinct
    end
  end
end
