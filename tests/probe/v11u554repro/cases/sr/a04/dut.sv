// a default taken from a package pattern, relayed without an override at the top
package p;
  typedef struct packed { int unsigned a; int unsigned b; } cfg_t;
  localparam cfg_t DEF = '{a: 11, b: 22};
endpackage
module leaf import p::*; #(parameter cfg_t C = '0) (output logic [31:0] o);
  assign o = C.b;
endmodule
module mid import p::*; #(parameter cfg_t C = DEF) (output logic [31:0] o);
  leaf #(.C(C)) u (.o(o));
endmodule
module dut (output logic [31:0] o);
  mid m (.o(o));
endmodule
