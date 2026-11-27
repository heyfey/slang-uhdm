// struct parameter relayed three hops: local pattern -> typed formals
package p;
  typedef struct packed { int unsigned a; int unsigned b; } cfg_t;
endpackage
module leaf import p::*; #(parameter cfg_t C = '0) (output logic [31:0] o);
  assign o = C.a;
endmodule
module mid2 import p::*; #(parameter cfg_t C = '0) (output logic [31:0] o);
  leaf #(.C(C)) u (.o(o));
endmodule
module mid import p::*; #(parameter cfg_t C = '0) (output logic [31:0] o);
  mid2 #(.C(C)) u (.o(o));
endmodule
module dut import p::*; (output logic [31:0] o);
  localparam cfg_t L = '{a: 8, b: 64};
  mid #(.C(L)) m (.o(o));
endmodule
