package pk;
  typedef struct packed { logic [7:0] a; logic b; } base_t;
  typedef base_t alias_t;
endpackage
module dut (input logic [8:0] d_i, output logic [8:0] q_o);
  wire [$bits(pk::alias_t)-1:0] w;
  assign w = d_i;
  assign q_o = w;
endmodule
