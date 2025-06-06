require 'faker'
pus "efface la base"
Stroll.destroy_all
Dog.destroy_all
Dogsitter.destroy_all
City.destroy_all


puts "Création des cities"
10.times do
  City.create!(city_name: Faker::Address.city)
end

puts "Création des dogsitters"
25.times do
  Dogsitter.create!(
    first_name: Faker::Name.first_name,
    last_name: Faker::Name.last_name,
    city: City.all.sample
  )
end
puts "création des dogs"
15.times do
  Dog.create!(
    name: Faker::Creature::Dog.name,
    breed: Faker::Creature::Dog.breed,
    city: City.all.sample
  )
end

puts "création ds strools"
8.times do
    Stroll.create!(
        dog: Dog.all.sample,
        dogsitter: Dogsitter.all.sample
    )
end
puts " Mission accomplie"
