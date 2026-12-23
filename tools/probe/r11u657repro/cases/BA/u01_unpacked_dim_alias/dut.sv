package pk;
  typedef struct packed { logic [7:0] a; logic b; } base_t;
  typedef base_t alias_t;
endpackage
module dut (input logic [8:0] d_i, output logic [8:0] q_o);
  logic [7:0] v [$bits(pk::alias_t)-1:0];
  assign v[0] = d_i[7:0];
  assign q_o = {1'b0, v[0]};
endmodule
