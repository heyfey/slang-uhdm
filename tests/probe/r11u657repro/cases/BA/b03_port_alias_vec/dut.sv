package pk;
  typedef logic [8:0] base_t;
  typedef base_t alias_t;
endpackage
module dut (input logic [$bits(pk::alias_t)-1:0] d_i, output logic [$bits(pk::alias_t)-1:0] q_o);
  assign q_o = d_i;
endmodule
