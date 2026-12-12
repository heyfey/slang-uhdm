package p;
  typedef struct packed { logic a; int b; } s_t;
  parameter s_t P = '{a: 1'b1, int: 3};
endpackage
module dut import p::*; (output logic o);
  assign o = P.a;
endmodule
