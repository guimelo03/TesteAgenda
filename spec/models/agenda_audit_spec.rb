require "rails_helper"

RSpec.describe "Agenda auditing", type: :model do
  it "cria audit logs em create e update" do
    user = create(:user)
    Current.user = user

    agenda = create(:agenda, user: user)

    expect(agenda.audit_logs.where(action: "create")).to exist
    expect(agenda.audit_logs.where(action: "update")).not_to exist

    agenda.update!(title: "Novo título")

    expect(agenda.audit_logs.where(action: "update")).to exist
  ensure
    Current.user = nil
  end

  it "cria audit log em destroy" do
    user = create(:user)
    Current.user = user

    agenda = create(:agenda, user: user)
    agenda_id = agenda.id

    expect { agenda.destroy! }.to change { AuditLog.where(action: "destroy", auditable_id: agenda_id).count }.by(1)
  ensure
    Current.user = nil
  end
end
