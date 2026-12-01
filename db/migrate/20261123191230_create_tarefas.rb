class CreateTarefas < ActiveRecord::Migration[8.1]
  def change
    create_table :tarefas do |t|
      t.string :titulo, null: false
      t.boolean :concluida, default: false

      t.timestamps
    end
  end
end
