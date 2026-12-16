# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

Stat.find_or_create_by!(label: "Visites") { |s| s.value = 120 }
Stat.find_or_create_by!(label: "Ventes") { |s| s.value = 45 }
Stat.find_or_create_by!(label: "Inscriptions") { |s| s.value = 18 }