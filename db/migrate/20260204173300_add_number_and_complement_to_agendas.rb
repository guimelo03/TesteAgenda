class AddNumberAndComplementToAgendas < ActiveRecord::Migration[8.0]
  def change
    add_column :agendas, :number, :string
    add_column :agendas, :complement, :string
  end
end
