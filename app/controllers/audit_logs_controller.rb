class AuditLogsController < ApplicationController
  def index
    authorize AuditLog
    @audit_logs = policy_scope(AuditLog)
    .includes(:user)
    .order(created_at: :desc)
    .paginate(page: params[:page], per_page: 20)
  end
end
