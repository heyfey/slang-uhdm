// a localparam alias of the formal relayed to the leaf
package p;
  typedef struct packed { int unsigned a; int unsigned b; } cfg_t;
endpackage
module leaf import p::*; #(parameter cfg_t C = '0) (output logic [31:0] o);
  assign o = C.b;
endmodule
module mid import p::*; #(parameter cfg_t C = '0) (output logic [31:0] o);
  localparam cfg_t C2 = C;
  leaf #(.C(C2)) u (.o(o));
endmodule
module dut import p::*; (output logic [31:0] o);
  localparam cfg_t L = '{a: 1, b: 77};
  mid #(.C(L)) m (.o(o));
endmodule
