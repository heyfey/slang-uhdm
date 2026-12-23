package pk;
  typedef enum logic [8:0] { A, B } base_t;
endpackage
module dut (input logic [8:0] d_i, output logic [8:0] q_o);
  logic [$bits(pk::base_t)-1:0] v;
  assign v = d_i;
  assign q_o = v;
endmodule
