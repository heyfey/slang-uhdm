// struct parameter relayed positionally from a top parameter whose default names a package pattern
package p;
  typedef struct packed { int unsigned a; logic b; } cfg_t;
  localparam cfg_t DEF = '{a: 64, b: 1'b1};
endpackage
module leaf import p::*; #(parameter cfg_t C) (output logic [31:0] o);
  assign o = C.a;
endmodule
module mid import p::*; #(parameter cfg_t C) (output logic [31:0] o);
  leaf #(C) u (o);
endmodule
module dut import p::*; #(parameter cfg_t P = DEF) (output logic [31:0] o);
  mid #(P) m (o);
endmodule
