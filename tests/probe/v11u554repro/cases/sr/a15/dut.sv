// relay through a generate loop instance of the middle module
package p;
  typedef struct packed { int unsigned a; int unsigned b; } cfg_t;
endpackage
module leaf import p::*; #(parameter cfg_t C = '0) (output logic [31:0] o);
  assign o = C.a;
endmodule
module mid import p::*; #(parameter cfg_t C = '0) (output logic [31:0] o);
  leaf #(.C(C)) u (.o(o));
endmodule
module dut import p::*; (output logic [63:0] o);
  localparam cfg_t L = '{a: 9, b: 8};
  for (genvar g = 0; g < 2; g++) begin : gl
    mid #(.C(L)) m (.o(o[g*32 +: 32]));
  end
endmodule
