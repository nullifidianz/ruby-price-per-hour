class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
  has_many :items, dependent: :destroy

  validates :name, presence: { message: "Nome de usuário é obrigatório" },
            length: {
              minimum: 2,
              maximum: 50,
              too_short: "Nome deve ter pelo menos 2 caracteres",
              too_long: "Nome deve ter no máximo 50 caracteres"
            }

  # Validação adicional de email (Devise já valida, mas adicionamos mensagem customizada)
  validates :email, format: {
    with: /\A[\w+\-.]+@[a-z\d\-]+(\.[a-z\d\-]+)*\.[a-z]+\z/i,
    message: "E-mail inválido. Use um formato como: seu@email.com"
  }, if: :email_changed?

  validate :password_strength, if: :password_required?

  validates :hourly_rate, presence: true, numericality: { greater_than: 0 }, on: :update
  validates :hours_per_day, presence: true, numericality: { greater_than: 0 }, on: :update

  def daily_income
    return 0 if hourly_rate.nil? || hours_per_day.nil?
    hourly_rate * hours_per_day
  end

  private

  def password_strength
    return if password.blank?

    requirements = []
    requirements << "pelo menos 8 caracteres" if password.length < 8
    requirements << "uma letra maiúscula (A-Z)" unless password.match?(/[A-Z]/)
    requirements << "uma letra minúscula (a-z)" unless password.match?(/[a-z]/)
    requirements << "um número (0-9)" unless password.match?(/\d/)
    requirements << "um caractere especial (!@#$%^&*)" unless password.match?(/[!@#$%^&*(),.?":{}|<>]/)

    if requirements.any?
      errors.add(:password, "A senha deve conter: #{requirements.join(', ')}")
    end
  end

  def password_required?
    !persisted? || !password.nil? || !password_confirmation.nil?
  end
end
