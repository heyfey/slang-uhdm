package pk;
  typedef struct packed { logic [7:0] a; logic b; } base_t;
  parameter int P = 9;
endpackage
module dut (output int o);
  assign o = $bits(pk::base_t) + 1;
endmodule
