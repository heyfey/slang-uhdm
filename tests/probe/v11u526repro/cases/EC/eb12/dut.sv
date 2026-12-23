// signed'() / unsigned'() / int'() of signed parameters, negative and positive
module top(output int o);
  localparam int KN = -3;
  localparam int KP = 12;
  localparam int KM = -9;
  localparam logic signed [7:0] S8 = -8'sd4;
  localparam logic signed [7:0] S9 = -8'sd6;
  typedef enum int { A = signed'(KN), B = signed'(KP), C = unsigned'(KM), D = int'(-7), E = signed'(S8), F = unsigned'(S9) } e_t;
  e_t e;
  assign e = B;
  assign o = e;
endmodule
