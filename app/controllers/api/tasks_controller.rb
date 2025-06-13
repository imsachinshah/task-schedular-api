class Api::TasksController < ApplicationController
  before_action :set_task, only: %i[show update destroy]

  def index
    tasks = Task.all

    tasks = tasks.where(priority: params[:priority]) if params[:priority].present?
    tasks = tasks.where(status: params[:status]) if params[:status].present?
    tasks = tasks.order(:due_date)

    render json: TaskSerializer.new(tasks).serializable_hash
  end

  def show
    render json: TaskSerializer.new(@task).serializable_hash
  end

  def create
    task = Task.new(task_params)
    if task.save
      render json: TaskSerializer.new(task).serializable_hash, status: :created
    else
      render json: { errors: task.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    if @task.update(task_params)
      render json: TaskSerializer.new(@task).serializable_hash
    else
      render json: { errors: @task.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    @task.destroy
    head :no_content
  end

  private

  def set_task
    @task = Task.find_by(id: params[:id])
    render json: { error: "Task not found" }, status: :not_found unless @task
  end

  def task_params
    params.require(:task).permit(:title, :description, :priority, :due_date, :status, :reminder)
  end
end
