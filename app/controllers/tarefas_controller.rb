class TarefasController < ApplicationController

    public

    def index
        tarefas = Tarefa.all
        render json: tarefas
    end

    def show
        tarefa = Tarefa.find_by(id: params[:id])

        if tarefa.nil?
            render json: { erro: "Tarefa não encontrada"}, status: :not_found
            return
        end
        render json: tarefa

    end

    def create
        tarefa = Tarefa.create(tarefa_params)

        render json: tarefa, status: :created
    end

    def update
        tarefa = Tarefa.find_by(id: params[:id])

       if tarefa.nil?
            render json: { erro: "Tarefa não encontrada"}, status: :not_found
            return 
        end

        tarefa.update(tarefa_params)
        render json: tarefa
    end
    
    def destroy
        tarefa = Tarefa.find_by(id: params[:id])

        if tarefa.nil?
            render json: { erro: "Tarefa não encontrada"}, status: :not_found
            return 
        end

        tarefa.destroy
        head :no_content 
    end 


    private

    def tarefa_params
        params.require(:tarefa).permit(:titulo, :descricao, :concluida)
    end

end
