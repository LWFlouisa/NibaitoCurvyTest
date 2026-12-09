def predict_patchwork(b, c, d, f, g, a, e, i, o, u)
  [[[[b, a], [b, e], [b, i], [b, o], [b, u]], [[c, a], [c, e], [c, i], [c, o], [c, u]], [[d, a], [d, e], [d, i], [d, o], [d, u]], [[f, a], [f, e], [f, i], [f, o], [f, u]], [[g, a], [g, e], [g, i], [g, o], [g, u]]], [[[c, a], [c, e], [c, i], [c, o], [c, u]], [[d, a], [d, e], [d, i], [d, o], [d, u]], [[f, a], [f, e], [f, i], [f, o], [f, u]], [[g, a], [g, e], [g, i], [g, o], [g, u]], [[b, a], [b, e], [b, i], [b, o], [b, u]]], [[[d, a], [d, e], [d, i], [d, o], [d, u]], [[f, a], [f, e], [f, i], [f, o], [f, u]], [[g, a], [g, e], [g, i], [g, o], [g, u]], [[b, a], [b, e], [b, i], [b, o], [b, u]], [[c, a], [c, e], [c, i], [c, o], [c, u]]], [[[f, a], [f, e], [f, i], [f, o], [f, u]], [[g, a], [g, e], [g, i], [g, o], [g, u]], [[b, a], [b, e], [b, i], [b, o], [b, u]], [[c, a], [c, e], [c, i], [c, o], [c, u]], [[d, a], [d, e], [d, i], [d, o], [d, u]]], [[[g, a], [g, e], [g, i], [g, o], [g, u]], [[b, a], [b, e], [b, i], [b, o], [b, u]], [[c, a], [c, e], [c, i], [c, o], [c, u]], [[d, a], [d, e], [d, i], [d, o], [d, u]], [[f, a], [f, e], [f, i], [f, o], [f, u]]]]
end

def patchwork_con(a, c, d, e, g)
  [a, c, d, e, g].sample
end

def patchwork_row(a, c, d, e, g)
  [a, c, d, e, g].sample
end

def patchwork_col(a, c, d, e, g)
  [a, c, d, e, g].sample
end

def patchwork_arr(a, c)
  [a, c].sample
end

def patchwork_ml(*args)
  b1, b2, c1, c2, d1, d2,
  f1, f2, g1, g2, a1, a2,
  e1, e2, i1, i2, o1, o2,
  u1,                 u2 = args

  current_symbol      = predict_patchwork(b1, c1, d1, f1, g1, a1, e1, i1, o1, u1)
  current_description = predict_patchwork(b2, c2, d2, f2, g2, a2, e2, i2, o2, u2)

  current_probability = predict_patchwork(0.0625, 0.125, 0.23425, 0.3435, 0.45275, 0.562, 0.67125, 0.7805, 0.88975, 0.944375)

  con = patchwork_con(0, 1, 2, 3, 4)
  row = patchwork_row(0, 1, 2, 3, 4)
  col = patchwork_col(0, 1, 2, 3, 4)
  arr = patchwork_arr(0, 1)

  symbol      = current_symbol[con][row][col][arr]
  description = current_description[con][row][col][arr]
  probability = current_probability[con][row][col][arr]

  con = patchwork_con(0, 1, 2, 3, 4)
  row = patchwork_row(0, 1, 2, 3, 4)
  col = patchwork_col(0, 1, 2, 3, 4)
  arr = patchwork_arr(0, 1)

  offset      = current_probability[con][row][col][arr]

  final = probability * offset

  converted_odds_favor   = 1 / final
  converted_odds_against = 1 / (1 - final)

  [symbol, description, "#{converted_odds_favor} / #{converted_odds_against}"]
end

search_space   = ARGV[0].to_i
file_extension = ARGV[1]

search_space.times do
  result = patchwork_ml(ARGV[2],   ARGV[3],
                        ARGV[4],   ARGV[5],
                        ARGV[6],   ARGV[7],
                        ARGV[8],   ARGV[9],
                        ARGV[10], ARGV[11],
                        ARGV[12], ARGV[13],
                        ARGV[14], ARGV[15],
                        ARGV[15], ARGV[16],
                        ARGV[17], ARGV[18],
                        ARGV[19], ARGV[20])

  puts "#{result[0]} #{result[1]} #{result[2]}"

  File.open("new_concept.#{file_extension}", "a") { |f|
    f.puts "# #{result[0]}"
    f.puts result[1]
  }
end
