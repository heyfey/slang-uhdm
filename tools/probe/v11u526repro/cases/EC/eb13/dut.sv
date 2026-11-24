// signed'() of unsized literals and an expression, unsigned'() of a sized literal
module top(output int o);
  typedef enum int { A = signed'(5), B = signed'(3 + 4), C = unsigned'(8'hF0), D = unsigned'(11), E = signed'('h9), F = signed'(-8'sd3) } e_t;
  e_t e;
  assign e = B;
  assign o = e;
endmodule
