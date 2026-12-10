package pk;
  typedef union packed { logic [3:0] v; logic [3:0] w; } u_t;
endpackage
module top(input logic [3:0] d, output logic o);
  import pk::*;
  u_t a [2];
  pk::u_t b [2];
  assign a[0].v = d;
  assign b[1].w = ~d;
  assign o = a[0].w[0] ^ b[1].v[1];
endmodule
