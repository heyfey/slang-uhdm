// relay into a generate loop of leaves
package p;
  typedef struct packed { int unsigned a; int unsigned b; } cfg_t;
endpackage
module leaf import p::*; #(parameter cfg_t C = '0, parameter int I = 0) (output logic [31:0] o);
  assign o = C.a + I;
endmodule
module mid import p::*; #(parameter cfg_t C = '0) (output logic [63:0] o);
  for (genvar g = 0; g < 2; g++) begin : gl
    leaf #(.C(C), .I(g)) u (.o(o[g*32 +: 32]));
  end
endmodule
module dut import p::*; (output logic [63:0] o);
  localparam cfg_t L = '{a: 4, b: 6};
  mid #(.C(L)) m (.o(o));
endmodule
