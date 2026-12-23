package pk;
  typedef logic [8:0] base_t;
endpackage
module dut (input logic [8:0] d_i, output logic [8:0] q_o);
  logic [$bits(pk::base_t)-1:0] v;
  assign v = d_i;
  assign q_o = v;
endmodule
