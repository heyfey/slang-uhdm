package pk;
  typedef struct packed { logic [1:0] x; logic y; } s_t;
endpackage
module dut (input logic [7:0] a, output logic o);
  pk::s_t v;
  assign v = pk::s_t'(a[2:0]);
  assign o = v.y;
endmodule
