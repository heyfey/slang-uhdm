// cast of a parameter and of an expression
module top(output logic [4:0] o);
  localparam int K = 6;
  typedef enum logic [4:0] { A = 5'(K), B = 5'(K + 2), C = 5'(K * 7) } e_t;
  e_t e;
  assign e = C;
  assign o = e;
endmodule
