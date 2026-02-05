require "rails_helper"

RSpec.describe "Agendas update/destroy", type: :request do
  let(:owner) { create(:user) }
  let(:other_user) { create(:user) }

  before do
    Current.user = owner
  end

  after do
    Current.user = nil
  end

  let!(:agenda) { create(:agenda, :private, user: owner, title: "Título antigo") }

  it "dono consegue atualizar e gera audit log de update" do
    sign_in owner
    Current.user = owner

    expect {
      patch agenda_path(agenda), params: { agenda: { title: "Título novo" } }
    }.to change { AuditLog.where(action: "update").count }.by(1)

    expect(response).to have_http_status(:found)
    expect(agenda.reload.title).to eq("Título novo")
  end

  it "outro usuário não consegue atualizar (404 por privacidade)" do
    sign_in other_user
    Current.user = other_user

    patch agenda_path(agenda), params: { agenda: { title: "Hack" } }
    expect(response).to have_http_status(:not_found)
    expect(agenda.reload.title).to eq("Título antigo")
  end

  it "dono consegue deletar e gera audit log de destroy" do
    sign_in owner
    Current.user = owner

    agenda_id = agenda.id

    expect {
      delete agenda_path(agenda)
    }.to change(Agenda, :count).by(-1).and change {
      AuditLog.where(action: "destroy", auditable_id: agenda_id).count
    }.by(1)

    expect(response).to have_http_status(:found)
  end

  it "outro usuário não consegue deletar (404 por privacidade)" do
    sign_in other_user
    Current.user = other_user

    expect {
      delete agenda_path(agenda)
    }.not_to change(Agenda, :count)

    expect(response).to have_http_status(:not_found)
  end
end
