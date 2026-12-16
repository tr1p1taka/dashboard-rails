class StatsController < ApplicationController
  protect_from_forgery with: :null_session, only: [:create, :update, :destroy]

  def index
    @stats = Stat.order(:id)
  end

  def data
    render json: Stat.order(:id).map { |s| { id: s.id, label: s.label, value: s.value } }
  end

  def create
    stat = Stat.new(stat_params)
    if stat.save
      render json: { id: stat.id, label: stat.label, value: stat.value }, status: :created
    else
      render json: { errors: stat.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    stat = Stat.find(params[:id])
    if stat.update(stat_params)
      render json: { id: stat.id, label: stat.label, value: stat.value }
    else
      render json: { errors: stat.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    Stat.find(params[:id]).destroy
    render json: { ok: true }
  end

  private

  def stat_params
    params.require(:stat).permit(:label, :value)
  end
end