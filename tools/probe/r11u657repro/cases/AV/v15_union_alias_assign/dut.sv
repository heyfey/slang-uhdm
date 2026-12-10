package pk;
  typedef union packed { logic [8:0] a; logic [8:0] b; } base_t;
  typedef base_t alias_t;
endpackage
module dut (input logic [8:0] d_i, output logic [8:0] q_o);
  pk::alias_t v;
  assign v = d_i;
  assign q_o = v;
endmodule
