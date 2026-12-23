package pk;
  typedef struct packed { logic [7:0] a; logic b; } base_t;
  parameter int P = 9;
endpackage
module dut import pk::*; (input logic [8:0] d_i, output logic [8:0] q_o);
  logic [$bits(base_t)-1:0] v;
  assign v = d_i;
  assign q_o = v;
endmodule
