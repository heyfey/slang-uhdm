// x / z size casts at other widths, a wider-than-64 enum with small values
module top(output logic [7:0] o, output logic [79:0] w);
  typedef enum logic [7:0] { A = 8'('z), B = 8'(4'bx01z), C = 8'(1) } e_t;
  typedef enum logic [79:0] { W0 = 80'(0), W1 = 80'(7), W2 = 80'(64'hFFFF_FFFF_FFFF_FFFF) } w_t;
  e_t e; w_t x;
  assign e = C; assign x = W1;
  assign o = e; assign w = x;
endmodule
