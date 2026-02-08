class AgendasController < ApplicationController
  helper AuditLogsHelper

  before_action :authenticate_user!
  before_action :set_agenda, only: %i[show edit update destroy decline_invite]
  before_action :load_invite_users, only: %i[new edit create update]

  def index
    @agendas = policy_scope(Agenda)
    .order(scheduled_at: :asc)
    .paginate(page: params[:page], per_page: 9)
  end

  def show
    authorize @agenda, :show?
  end

  def new
    @agenda = Agenda.new
    authorize @agenda, :create?
  end

  def create
    @agenda = current_user.agendas.build(agenda_params.except(:invited_user_ids))
    authorize @agenda, :create?

    if @agenda.save
      sync_invites!(@agenda)
      redirect_to agendas_path, notice: "Agenda criada com sucesso!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    authorize @agenda, :update?
  end

  def update
    authorize @agenda, :update?

    if @agenda.update(agenda_params.except(:invited_user_ids))
      sync_invites!(@agenda)
      redirect_to agenda_path(@agenda), notice: "Agenda atualizada com sucesso!"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    authorize @agenda, :destroy?

    @agenda.destroy!
    redirect_to agendas_path, notice: "Agenda removida com sucesso!"
  end

  def decline_invite
    authorize @agenda, :show?

    @agenda.agenda_invites.where(user_id: current_user.id).delete_all
    redirect_to agendas_path, notice: "Convite recusado. A agenda não aparecerá mais para você."
  end

  private

  def agenda_params
    params.require(:agenda).permit(
      :title,
      :scheduled_at,
      :remote,
      :public,
      :cep,
      :address,
      :number,
      :complement,
      :meeting_link,
      :description,
      invited_user_ids: []
    )
  end

  def load_invite_users
    @invite_users = User.where.not(id: current_user.id).order(:email)
  end

  def visible_agendas
    Agenda.where(public: true).or(Agenda.where(user: current_user))
  end

  def set_agenda
    @agenda = Agenda.find(params[:id])
  end

  def invited_users_ids_params
    Array(agenda_params[:invited_user_ids]).reject(&:blank?).map(&:to_i)
  end

  def sync_invites!(agenda)
    return unless current_user.admin? || agenda.user_id == current_user.id

    ids = invited_users_ids_params

    ids -= [ agenda.user_id ]

    agenda.agenda_invites.where.not(user_id: ids).delete_all

    ids.each do |user_id|
      agenda.agenda_invites.find_or_create_by(user_id: user_id) do |inv|
        inv.invited_by_id = current_user.id
      end
    end
  end
end
