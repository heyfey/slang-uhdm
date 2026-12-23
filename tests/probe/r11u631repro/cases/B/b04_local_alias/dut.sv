module dut(input logic [47:0] i, output logic o);
  typedef struct packed { logic [31:0] a; logic [15:0] b; } base_t;
  typedef base_t alias_t;
  logic [$bits(alias_t)-1:0] d;
  assign d = i;
  assign o = ^d;
endmodule
