package pk;
  typedef struct packed { logic [1:0] a; logic b; } s_t;
endpackage
module dut (input logic [5:0] x, output logic [5:0] o);
  pk::s_t [1:0] v [1];
  assign v[0] = x;
  assign o = v[0];
endmodule
