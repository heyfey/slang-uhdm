// size casts of negative operands: a literal, a negative signed parameter
module top(output logic [7:0] o);
  localparam int K = -3;
  localparam N = -2;
  typedef enum logic [7:0] { A = 8'(K), B = 8'(-1), C = 8'(N), D = 8'(K + 10) } e_t;
  e_t e;
  assign e = A;
  assign o = e;
endmodule
