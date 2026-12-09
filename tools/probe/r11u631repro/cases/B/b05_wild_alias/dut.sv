package pk;
  typedef struct packed { logic [31:0] a; logic [15:0] b; } base_t;
  typedef base_t alias_t;
endpackage
module dut import pk::*; (input logic [$bits(alias_t)-1:0] d, output logic o);
  assign o = ^d;
endmodule
