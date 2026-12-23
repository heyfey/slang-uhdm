package p;
  typedef struct packed { logic [31:0] a; } s_t;
  parameter s_t P = '{a: '0};
endpackage
interface ifc #(parameter logic [31:0] R = '0) ();
endinterface
module top;
  import p::*;
  ifc #(.R(P)) c ();
endmodule
