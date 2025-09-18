# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
# db/seeds.rb

# db/seeds.rb

puts "Cleaning database..."
Review.destroy_all
Restaurant.destroy_all

puts "Creating restaurants and reviews..."

restaurants = [
  { name: "Din Tai Fung", address: "1356 Broadway, New York, USA", phone_number: "+1 212-889-0905", category: "chinese", reviews: [
    { rating: 5, content: "Los dumplings estaban perfectos, llenos de sabor y jugo." },
    { rating: 4, content: "El servicio fue rápido aunque el lugar estaba lleno." },
    { rating: 5, content: "Probamos el xiaolongbao, simplemente increíble." },
    { rating: 4, content: "Un poco caro, pero la calidad lo vale." },
    { rating: 5, content: "La mejor experiencia de comida china que tuve en NY." }
  ]},
  { name: "Da Enzo al 29", address: "Via dei Vascellari 29, Roma, Italia", phone_number: "+39 06 581 2260", category: "italian", reviews: [
    { rating: 5, content: "La carbonara más auténtica que probé en mi vida." },
    { rating: 4, content: "Ambiente pequeño pero con mucho encanto." },
    { rating: 5, content: "Excelente atención, muy cálidos y amables." },
    { rating: 4, content: "La pasta al dente, perfecta." },
    { rating: 5, content: "El tiramisú fue el mejor cierre para la cena." }
  ]},
  { name: "Sushi Saito", address: "1 Chome-9-15 Akasaka, Tokio, Japón", phone_number: "+81 3-3589-4412", category: "japanese", reviews: [
    { rating: 5, content: "El sushi más fresco y delicado que probé jamás." },
    { rating: 5, content: "Una experiencia gastronómica de nivel mundial." },
    { rating: 4, content: "El lugar es pequeño pero exclusivo." },
    { rating: 5, content: "Cada pieza de sushi era una obra de arte." },
    { rating: 4, content: "Un poco difícil conseguir reserva, pero vale la pena." }
  ]},
  { name: "Le Meurice Alain Ducasse", address: "228 Rue de Rivoli, París, Francia", phone_number: "+33 1 44 58 10 10", category: "french", reviews: [
    { rating: 5, content: "Alta cocina francesa con un servicio excepcional." },
    { rating: 5, content: "El menú degustación fue inolvidable." },
    { rating: 4, content: "Precios muy altos, pero acorde a la experiencia." },
    { rating: 5, content: "El ambiente del salón es majestuoso." },
    { rating: 4, content: "Gran carta de vinos franceses." }
  ]},
  { name: "Chez Léon", address: "Rue des Bouchers 18, Bruselas, Bélgica", phone_number: "+32 2 511 14 15", category: "belgian", reviews: [
    { rating: 5, content: "Los mejillones con papas fritas fueron espectaculares." },
    { rating: 4, content: "Servicio atento y ambiente típico belga." },
    { rating: 5, content: "Probamos la cerveza local y fue excelente." },
    { rating: 4, content: "Lugar turístico pero la comida cumple muy bien." },
    { rating: 5, content: "Una visita obligada en Bruselas." }
  ]},
  { name: "Joe's Shanghai", address: "46 Bowery, New York, USA", phone_number: "+1 212-233-8888", category: "chinese", reviews: [
    { rating: 5, content: "Los dumplings de sopa son legendarios." },
    { rating: 4, content: "Ambiente bullicioso pero auténtico." },
    { rating: 5, content: "Gran relación calidad-precio." },
    { rating: 4, content: "Siempre lleno, conviene reservar." },
    { rating: 5, content: "Definitivamente volveré." }
  ]},
  { name: "Trattoria Mario", address: "Via Rosina 2r, Florencia, Italia", phone_number: "+39 055 218550", category: "italian", reviews: [
    { rating: 5, content: "La bistecca alla fiorentina estaba increíble." },
    { rating: 4, content: "Lugar pequeño pero lleno de vida." },
    { rating: 5, content: "Auténtica cocina toscana." },
    { rating: 4, content: "El vino de la casa fue perfecto acompañante." },
    { rating: 5, content: "Un clásico de Florencia que no decepciona." }
  ]},
  { name: "Sukiyabashi Jiro", address: "4 Chome-2-15 Ginza, Tokio, Japón", phone_number: "+81 3-3535-3600", category: "japanese", reviews: [
    { rating: 5, content: "Una experiencia única en sushi tradicional." },
    { rating: 5, content: "El maestro Jiro es un verdadero artista." },
    { rating: 4, content: "Muy caro, pero vale cada yen." },
    { rating: 5, content: "El pescado era extremadamente fresco." },
    { rating: 4, content: "Un lugar icónico de Japón." }
  ]},
  { name: "Le Jules Verne", address: "Tour Eiffel, París, Francia", phone_number: "+33 1 83 77 34 34", category: "french", reviews: [
    { rating: 5, content: "Comer en la Torre Eiffel es un sueño cumplido." },
    { rating: 5, content: "El menú fue sofisticado y delicioso." },
    { rating: 4, content: "La vista es incomparable." },
    { rating: 5, content: "El servicio fue muy atento." },
    { rating: 4, content: "Un poco turístico, pero la experiencia lo compensa." }
  ]},
  { name: "Noordzee Mer du Nord", address: "Rue Sainte-Catherine 45, Bruselas, Bélgica", phone_number: "+32 2 513 11 92", category: "belgian", reviews: [
    { rating: 5, content: "Los mariscos más frescos de Bruselas." },
    { rating: 4, content: "Ambiente relajado al aire libre." },
    { rating: 5, content: "Excelente lugar para un almuerzo rápido." },
    { rating: 4, content: "Muy concurrido al mediodía." },
    { rating: 5, content: "Las croquetas de camarón son imperdibles." }
  ]}
]

restaurants.each do |data|
  resto = Restaurant.create!(
    name: data[:name],
    address: data[:address],
    phone_number: data[:phone_number],
    category: data[:category]
  )
  data[:reviews].each do |review|
    Review.create!(
      rating: review[:rating],
      content: review[:content],
      restaurant: resto
    )
  end
end

puts "Finished! Created #{Restaurant.count} restaurants and #{Review.count} reviews."
