package pk;
  typedef struct packed { logic [7:0] a; logic b; } base_t;
  typedef base_t alias_t;
endpackage
module dut (input logic [8:0] d_i, output logic [8:0] q_o);
  pk::alias_t v;
  assign v.a = d_i[7:0];
  assign v.b = d_i[8];
  assign q_o = v;
endmodule
