// size casts of signed parameters: negative, zero, positive, and of a signed sized parameter
module top(output logic [5:0] o);
  localparam int KN = -1;
  localparam int K0 = 0;
  localparam int KP = 9;
  localparam logic signed [3:0] S4 = -4'sd2;
  typedef enum logic [5:0] { A = 6'(KN), B = 6'(K0), C = 6'(KP), D = 6'(S4) } e_t;
  e_t e;
  assign e = C;
  assign o = e;
endmodule
