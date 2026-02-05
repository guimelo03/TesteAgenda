require "rails_helper"

RSpec.describe AgendaPolicy, type: :policy do
  around do |example|
    Current.user = create(:user)
    example.run
  ensure
    Current.user = nil
  end

  before do
    Current.user = owner
  end

  after do
    Current.user = nil
  end

  let(:owner) { create(:user) }
  let(:other_user) { create(:user) }

  let(:admin) { create(:user, admin: true) }

  let(:public_agenda)  { create(:agenda, user: owner, public: true) }
  let(:private_agenda) { create(:agenda, user: owner, public: false) }

  describe "#show?" do
    it "permite ver agenda pública" do
      policy = described_class.new(other_user, public_agenda)
      expect(policy.show?).to eq(true)
    end

    it "permite o dono ver agenda privada" do
      policy = described_class.new(owner, private_agenda)
      expect(policy.show?).to eq(true)
    end

    it "bloqueia outro usuário de ver agenda privada" do
      policy = described_class.new(other_user, private_agenda)
      expect(policy.show?).to eq(false)
    end

    it "admin pode ver agendas privads de outros usuários" do
      expect(described_class.new(admin, private_agenda).show?).to eq(true)
    end
  end

  describe "#update? e #destroy?" do
    it "permite apenas o dono" do
      expect(described_class.new(owner, private_agenda).update?).to eq(true)
      expect(described_class.new(other_user, private_agenda).update?).to eq(false)

      expect(described_class.new(owner, private_agenda).destroy?).to eq(true)
      expect(described_class.new(other_user, private_agenda).destroy?).to eq(false)
    end

    it "admin pode atualizar agendas de outros usuários" do
      expect(described_class.new(admin, private_agenda).update?).to eq(true)
    end
  end

  describe "Scope" do
    it "retorna públicas + privadas do usuário" do
      create(:agenda, user: other_user, public: false)

      resolved = described_class::Scope.new(owner, Agenda.all).resolve

      expect(resolved).to include(public_agenda, private_agenda)
      expect(resolved.count).to eq(2)
    end
  end
end
