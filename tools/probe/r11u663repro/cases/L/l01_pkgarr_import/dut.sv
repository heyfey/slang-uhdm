package p;
  typedef struct packed { logic a; logic [2:0] b; } info_t;
  parameter info_t [1:0] Info = '{'{a: 1'b1, b: 3'd2}, '{a: 1'b0, b: 3'd5}};
endpackage
module dut import p::*; (output logic [1:0] x);
  assign x[0] = Info[0].a;
  assign x[1] = Info[1].a;
endmodule
