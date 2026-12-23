package p;
  typedef struct packed { logic a; logic b; } info_t;
  parameter info_t Info = '{a:1'b1, b:1'b0};
endpackage
module dut import p::*; (input logic [1:0] d, output logic [1:0] x);
  assign x = d;
endmodule
