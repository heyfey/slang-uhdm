// § taggedValueScopedName511
module top(input logic [7:0] d);
  typedef struct packed { logic [3:0] hi, lo; } pair_t;
  typedef union tagged packed { logic [7:0] b; pair_t p; } u_t;
  u_t t;
  always_comb t = tagged p '{hi: d[7:4], lo: d[3:0]};
endmodule
