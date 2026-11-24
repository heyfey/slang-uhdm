parameter int Z = 4;
module c;
  typedef logic [15:Z] t_t;
  t_t v;
endmodule
module top; c u1(); c u2(); endmodule
