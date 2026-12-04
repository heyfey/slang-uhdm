package p;
  typedef struct packed { logic v; logic [3:0] d; } s_t;
endpackage
module dut import p::*; (input logic i, output logic o);
  s_t [1:0][2:1] w;
  assign w = '0;
  assign o = w[0][1].v ^ i;
endmodule
