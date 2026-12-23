package p;
  typedef struct packed { logic v; logic [3:0] d; } s_t;
endpackage
module dut import p::*; (input wire s_t [1:0][2:1] a, output logic o);
  assign o = a[0][1].v;
endmodule
