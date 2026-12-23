// the middle hop overrides with its own pattern; the leaf reads it directly (no relay)
package p;
  typedef struct packed { int unsigned a; int unsigned b; } cfg_t;
endpackage
module leaf import p::*; #(parameter cfg_t C = '0) (output logic [31:0] o);
  assign o = C.a;
endmodule
module mid import p::*; #(parameter cfg_t C = '0) (output logic [31:0] o);
  localparam cfg_t K = '{a: C.b, b: 2};
  leaf #(.C(K)) u (.o(o));
endmodule
module dut import p::*; (output logic [31:0] o);
  localparam cfg_t L = '{a: 1, b: 7};
  mid #(.C(L)) m (.o(o));
endmodule
