// signed'() of a parameter, unsigned'() of a negative literal, a parenthesised cast
module top(output int o);
  localparam logic [3:0] P = 4'd9;
  typedef enum int { A = signed'(P), B = unsigned'(-1), C = (3'(2)), D = signed'(-2) } e_t;
  e_t e;
  assign e = A;
  assign o = e;
endmodule
