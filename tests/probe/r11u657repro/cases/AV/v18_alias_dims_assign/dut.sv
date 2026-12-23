package pk;
  typedef struct packed { logic [7:0] a; logic b; } base_t;
  typedef base_t [1:0] alias_t;
endpackage
module dut (input logic [17:0] d_i, output logic [17:0] q_o);
  pk::alias_t v;
  assign v = d_i;
  assign q_o = v;
endmodule
