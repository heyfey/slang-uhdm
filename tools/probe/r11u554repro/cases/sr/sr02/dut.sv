// struct parameter relayed two hops, the second in a generate block: local pattern -> typed formal -> typed formal
package p;
  typedef struct packed { int unsigned a; int unsigned b; } cfg_t;
endpackage
module leaf import p::*; #(parameter cfg_t C = '0) (output logic [31:0] o);
  assign o = C.a;
endmodule
module mid import p::*; #(parameter cfg_t C = '0) (output logic [31:0] o);
  if (C.a == 1) begin : g0
    assign o = 0;
  end else begin : g1
    leaf #(.C(C)) u (.o(o));
  end
endmodule
module dut import p::*; (output logic [31:0] o);
  localparam cfg_t L = '{a: 8, b: 64};
  mid #(.C(L)) m (.o(o));
endmodule
