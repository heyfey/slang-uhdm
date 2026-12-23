package pk;
  typedef struct packed { logic [7:0] a; logic b; } base_t;
  typedef base_t alias_t;
endpackage
module dut (output int o);
  assign o = $bits(pk::alias_t) - 1;
endmodule
