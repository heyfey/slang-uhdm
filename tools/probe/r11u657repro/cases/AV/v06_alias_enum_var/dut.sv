package pk;
  typedef enum logic [1:0] { A, B } base_t;
  typedef base_t alias_t;
endpackage
module dut (input logic [1:0] d_i, output logic [1:0] q_o);
  pk::alias_t v;
  assign v = pk::alias_t'(d_i);
  assign q_o = v;
endmodule
