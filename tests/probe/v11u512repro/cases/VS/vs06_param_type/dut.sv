module m #(parameter type T = logic)(); T v; endmodule
module top();
  typedef struct packed signed { logic [3:0] a; } t_t;
  m #(.T(t_t)) u();
endmodule
