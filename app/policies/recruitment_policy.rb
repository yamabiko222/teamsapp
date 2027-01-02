class RecruitmentPolicy < ApplicationPolicy
  # 募集した本人で、「募集中」のときだけ編集できる
  def update?
    record.user == user && record.recruiting?
  end
end
