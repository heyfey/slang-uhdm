// unsigned'() of a parameter and nested casts
module top(output int o);
  localparam int P = 6;
  typedef enum int { A = unsigned'(P), B = unsigned'(int'(7)), C = int'(unsigned'(2)) } e_t;
  e_t e;
  assign e = A;
  assign o = e;
endmodule
