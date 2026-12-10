package p;
  typedef struct packed { logic [31:0] a; } s_t;
  parameter s_t P = '{a: '0};
endpackage
interface ifc ();
  import p::*;
  logic [31:0] w;
  assign w = P;
endinterface
module top;
  ifc i ();
endmodule
