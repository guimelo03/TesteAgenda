require "rails_helper"

RSpec.describe "Agendas create", type: :request do
  let(:user) { create(:user) }

  before do
    sign_in user
    Current.user = user
  end

  after do
    Current.user = nil
  end

  def valid_remote_params(overrides = {})
    {
      agenda: {
        title: "Daily",
        scheduled_at: 1.day.from_now,
        public: true,
        remote: true,
        meeting_link: "https://meet.google.com/abc-defg-hij"
      }.merge(overrides)
    }
  end

  def valid_in_person_params(overrides = {})
    {
      agenda: {
        title: "Presencial",
        scheduled_at: 1.day.from_now,
        public: false,
        remote: false,
        cep: "01001000",
        address: "Praça da Sé - Sé - São Paulo - SP",
        number: "100",
        complement: "Sala 12"
      }.merge(overrides)
    }
  end

  it "cria agenda remota válida e registra auditoria" do
    expect {
      post agendas_path, params: valid_remote_params
    }.to change(Agenda, :count).by(1)
    .and change(AuditLog.where(action: "create"), :count).by(1)

    expect(response).to have_http_status(:found)
  end

  it "não cria agenda remota sem meeting_link (422)" do
    expect {
      post agendas_path, params: valid_remote_params(meeting_link: nil)
    }.not_to change(Agenda, :count)

    expect(response).to have_http_status(:unprocessable_content)
  end

  it "não cria agenda presencial sem endereço (422)" do
    expect {
      post agendas_path, params: valid_in_person_params(address: nil)
    }.not_to change(Agenda, :count)

    expect(response).to have_http_status(:unprocessable_content)
  end

  it "não permite forçar user_id via params" do
    other = create(:user)

    post agendas_path, params: valid_remote_params(user_id: other.id)

    expect(Agenda.last.user_id).to eq(user.id)
  end
end
