package p;
  typedef struct packed { logic a; logic [2:0] b; } info_t;
  parameter info_t [1:0] Info = '{ '{1'b1, 3'd2}, '{1'b0, 3'd5} };
endpackage
module dut import p::*; (input logic [1:0] d, output logic x);
  assign x = Info[d[0]].a;
endmodule
