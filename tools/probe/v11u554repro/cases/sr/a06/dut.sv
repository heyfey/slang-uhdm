// relay into a generate-if block
package p;
  typedef struct packed { int unsigned a; int unsigned b; } cfg_t;
endpackage
module leaf import p::*; #(parameter cfg_t C = '0) (output logic [31:0] o);
  assign o = C.b;
endmodule
module mid import p::*; #(parameter cfg_t C = '0, parameter bit EN = 1) (output logic [31:0] o);
  if (EN) begin : g_on
    leaf #(.C(C)) u (.o(o));
  end else begin : g_off
    assign o = '0;
  end
endmodule
module dut import p::*; (output logic [31:0] o);
  localparam cfg_t L = '{a: 3, b: 12};
  mid #(.C(L)) m (.o(o));
endmodule
