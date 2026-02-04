class AgendasController < ApplicationController
  before_action :authenticate_user!
  before_action :set_agendas, only: %i[show edit update destroy]

  def index
    @agendas = policy_scope(Agenda).order(scheduled_at: :asc)
  end

  def show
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
  end

  def update
  end

  def destroy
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

  def set_agendas
    @agenda = Agenda.find(params[:id])
    authorize @agenda, :show?
  end
end
