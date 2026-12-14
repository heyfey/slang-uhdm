package p;
  typedef struct packed { logic a; logic [2:0] b; } info_t;
  parameter info_t [2:0] Info = '{ '{a:1'b1, b:3'd2}, '{a:1'b0, b:3'd5}, '{a:1'b1, b:3'd7} };
endpackage
module dut import p::*; (input logic [1:0] d, output logic x);
  assign x = Info[d].a;
endmodule
