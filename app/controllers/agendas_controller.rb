class AgendasController < ApplicationController
  before_action :authenticate_user!
  before_action :set_agenda, only: %i[show edit update destroy]

  def index
    @agendas = policy_scope(Agenda).order(scheduled_at: :asc)
  end

  def show
    authorize @agenda, :show?
  end

  def new
    @agenda = Agenda.new
    authorize @agenda, :create?
  end

  def create
    @agenda = current_user.agendas.build(agenda_params)
    authorize @agenda, :create?

    if @agenda.save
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
  end

  def destroy
    authorize @agenda, :destroy?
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
      :description
    )
  end

  def visible_agendas
    Agenda.where(public: true).or(Agenda.where(user: current_user))
  end

  def set_agenda
    @agenda = Agenda.find(params[:id])
  end
end
