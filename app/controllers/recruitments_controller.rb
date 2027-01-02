class RecruitmentsController < ApplicationController
  before_action :authenticate_user!, except: [ :index, :show ]

  def index
    @recruitments = Recruitment.includes(:user, :roles).order(created_at: :desc, id: :desc).page(params[:page]).per(10)
  end

  def show
    @recruitment = Recruitment.find(params[:id])
  end

  def new
    @recruitment = Recruitment.new
    @recruitment.roles.build
  end

  def create
    @recruitment = current_user.recruitments.build(recruitment_params)

    if @recruitment.save
      redirect_to @recruitment, notice: "募集を投稿しました"
    else
      render :new, status: :unprocessable_content
    end
  end

  private

  def recruitment_params
    params.expect(recruitment: [
      :title, :purpose, :beginner_welcome, :min_members, :capacity,
      :owner_weekly_hours, :technologies, :owner_experience, :owner_goal,
      :contact_tool, :contact_url,
      roles_attributes: [ [ :name, :required_hours, :new_role_ok ] ]
    ])
  end
end
