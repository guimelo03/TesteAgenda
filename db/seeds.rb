User.find_or_create_by!(email: "admin@local") do
  u.password = "123456"
  u.password_confirmation = "123456"
  u.admin = true
end
