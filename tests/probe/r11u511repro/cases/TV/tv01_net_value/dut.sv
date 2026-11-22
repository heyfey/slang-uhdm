// § taggedValueScopedName511
module top(input logic [7:0] d);
  typedef union tagged packed { logic [3:0] a; logic [7:0] b; } u_t;
  u_t t;
  always_comb t = tagged b d;
endmodule
