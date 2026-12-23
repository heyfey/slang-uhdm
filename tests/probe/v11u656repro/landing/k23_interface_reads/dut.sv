package p;
  typedef struct packed { logic [31:0] a; } s_t;
  parameter s_t P = '{a: 32'd5};
endpackage
interface ifc;
  import p::*;
  logic [31:0] v;
  assign v = P.a;
endinterface
module top(output logic [31:0] o);
  ifc i ();
  assign o = i.v;
endmodule
