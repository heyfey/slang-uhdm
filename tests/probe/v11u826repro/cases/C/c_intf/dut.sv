package c_pkg;
  typedef logic [3:0] c_t;
  typedef struct packed { logic v; c_t c; } s_t;
  parameter s_t P = '{v: 1'b1, c: 4'h3};
endpackage
interface ifc import c_pkg::*; ();
  logic o;
  assign o = P.v;
endinterface
module top (output logic o);
  ifc i ();
  assign o = i.o;
endmodule
