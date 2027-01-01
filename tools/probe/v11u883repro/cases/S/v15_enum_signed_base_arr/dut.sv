module t(input logic [7:0] a, output logic [7:0] y);
  enum logic signed [3:0] {NEG = -1, POS = 1} m [2];
  assign y = m[0];
endmodule
