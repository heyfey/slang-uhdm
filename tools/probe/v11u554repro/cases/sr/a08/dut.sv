// the chain starts at a package pattern named by the first actual, then relays twice
package p;
  typedef struct packed { int unsigned a; int unsigned b; } cfg_t;
  localparam cfg_t K = '{a: 2, b: 30};
endpackage
module leaf import p::*; #(parameter cfg_t C = '0) (output logic [31:0] o);
  assign o = C.a * C.b;
endmodule
module m2 import p::*; #(parameter cfg_t C = '0) (output logic [31:0] o);
  leaf #(.C(C)) u (.o(o));
endmodule
module mid import p::*; #(parameter cfg_t C = '0) (output logic [31:0] o);
  m2 #(.C(C)) u (.o(o));
endmodule
module dut (output logic [31:0] o);
  mid #(.C(p::K)) m (.o(o));
endmodule
