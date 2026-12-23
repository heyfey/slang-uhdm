package p;
  typedef struct packed { logic a; logic [2:0] b; } info_t;
  parameter info_t Info = '{a: 1'b1, b: 3'd2};
endpackage
module dut import p::*; (output logic [1:0] x);
  assign x[0] = Info.a;
  assign x[1] = Info.a;
endmodule
