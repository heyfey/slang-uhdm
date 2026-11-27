// struct parameter relayed: the top parameter has its own pattern default, relayed two hops
package p;
  typedef struct packed { int unsigned a; logic b; } cfg_t;
endpackage
module leaf import p::*; #(parameter cfg_t C = '0) (output logic [31:0] o);
  assign o = C.a;
endmodule
module mid import p::*; #(parameter cfg_t C = '0) (output logic [31:0] o);
  leaf #(.C(C)) u (.o(o));
endmodule
module dut import p::*; #(parameter cfg_t P = '{a: 5, b: 1'b0}) (output logic [31:0] o);
  mid #(.C(P)) m (.o(o));
endmodule
