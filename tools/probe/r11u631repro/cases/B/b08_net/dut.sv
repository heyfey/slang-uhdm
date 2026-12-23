package pk;
  typedef struct packed { logic [31:0] a; logic [15:0] b; } base_t;
  typedef base_t alias_t;
endpackage
module dut(input logic [47:0] i, output logic o);
  logic [$bits(pk::alias_t)-1:0] n;
  assign n = i;
  assign o = ^n;
endmodule
