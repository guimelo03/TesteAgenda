class AgendaPolicy < ApplicationPolicy
  def index?
    user.present?
  end

  def show?
    return true if user.admin?
    record.public? || record.user_id == user.id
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

  class Scope < Scope
    def resolve
      return scope.all if user.admin?
      scope.where(public: true).or(scope.where(user_id: user.id))
    end
  end
end
