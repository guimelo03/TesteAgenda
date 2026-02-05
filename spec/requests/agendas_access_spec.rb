require "rails_helper"

RSpec.describe "Agendas access", type: :request do
  let(:owner) { create(:user) }
  let(:other_user) { create(:user) }

  before do
    Current.user = owner
  end

  after do
    Current.user = nil
  end

  let!(:public_agenda) { create(:agenda, :public, user: owner, title: "Pública do owner") }
  let!(:private_agenda) { create(:agenda, :private, user: owner, title: "Privada do owner") }

  it "bloqueia o usuário não autenticado" do
    get agendas_path(page: 1)
    expect(response).to have_http_status(:found)
    expect(response).to redirect_to(new_user_session_path)
  end

  it "permite usuário autenticado ver index" do
    sign_in other_user
    get agendas_path(page: 1)
    expect(response).to have_http_status(:ok)
  end

  it "no index, usuário vê agendas públicas e suas agendas privadas" do
    other_private = create(:agenda, :private, user: other_user, title: "Privada do other")

    sign_in other_user
    get agendas_path(page: 1)

    body = response.body
    expect(body).to include("Pública do owner")
    expect(body).to include("Privada do other")
    expect(body).not_to include("Privada do owner")
  end

  it "no show, usuário pode ver agenda pública" do
    sign_in other_user
    get agenda_path(public_agenda)
    expect(response).to have_http_status(:ok)
  end

  it "no show, agenda privada de outro usuário retorna 404" do
    sign_in other_user
    get agenda_path(private_agenda)
    expect(response).to have_http_status(:not_found)
  end

  it "admin consegue acessar agenda privada de outro usuário" do
    admin = create(:user, admin: true)
    sign_in admin

    get agenda_path(private_agenda)
    expect(response).to have_http_status(:ok)
  end
end
