// struct parameter: a package pattern named by the first actual, relayed one more hop
package p;
  typedef struct packed { int unsigned a; int unsigned b; } cfg_t;
  localparam cfg_t DEF = '{a: 8, b: 64};
endpackage
module leaf import p::*; #(parameter cfg_t C = '0) (output logic [31:0] o);
  assign o = C.a;
endmodule
module mid import p::*; #(parameter cfg_t C = '0) (output logic [31:0] o);
  leaf #(.C(C)) u (.o(o));
endmodule
module dut (output logic [31:0] o);
  mid #(.C(p::DEF)) m (.o(o));
endmodule
