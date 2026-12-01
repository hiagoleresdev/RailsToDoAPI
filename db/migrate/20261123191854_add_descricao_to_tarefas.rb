class AddDescricaoToTarefas < ActiveRecord::Migration[8.1]
  def change
    add_column :tarefas, :descricao, :text
  end
end
