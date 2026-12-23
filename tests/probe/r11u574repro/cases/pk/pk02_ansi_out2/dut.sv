package p;
  typedef struct packed { logic v; logic [3:0] d; } s_t;
endpackage
module dut import p::*; (input logic i, output s_t [1:0][2:1] y);
  assign y = '0;
endmodule
