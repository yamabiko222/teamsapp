class RecruitmentsController < ApplicationController
  before_action :authenticate_user!

  def new
    @recruitment = Recruitment.new
    @recruitment.roles.build
  end

  def create
    @recruitment = current_user.recruitments.build(recruitment_params)

    if @recruitment.save
      redirect_to root_path, notice: "募集を投稿しました"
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
