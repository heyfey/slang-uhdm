// size casts of unsigned parameters, width a parameter
module top(output logic [4:0] o);
  localparam bit [7:0] K = 8'd37;
  localparam int unsigned U = 3;
  localparam int W = 5;
  typedef enum logic [W-1:0] { A = W'(K), B = 5'(U), C = W'(U + 1) } e_t;
  e_t e;
  assign e = B;
  assign o = e;
endmodule
