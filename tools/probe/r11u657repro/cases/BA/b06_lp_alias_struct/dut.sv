package pk;
  typedef struct packed { logic [7:0] a; logic b; } base_t;
  typedef base_t alias_t;
endpackage
module dut (input logic [8:0] d_i, output logic [8:0] q_o);
  localparam int W = $bits(pk::alias_t);
  assign q_o = d_i + W;
endmodule
