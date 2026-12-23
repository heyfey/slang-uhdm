package pk;
  typedef struct packed { logic [31:0] a; logic [15:0] b; } base_t;
  typedef base_t alias_t;
endpackage
module dut(output logic [31:0] o);
  localparam int W = $bits(pk::alias_t);
  assign o = W;
endmodule
