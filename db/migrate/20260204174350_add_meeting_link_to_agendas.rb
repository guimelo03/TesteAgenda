class AddMeetingLinkToAgendas < ActiveRecord::Migration[8.0]
  def change
    add_column :agendas, :meeting_link, :string
  end
end
