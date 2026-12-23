// four hops with a generate block in the second
package p;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } cfg_t;
endpackage
module leaf import p::*; #(parameter cfg_t C = '0) (output logic [3:0] o);
  assign o = C.a & C.b;
endmodule
module m3 import p::*; #(parameter cfg_t C = '0) (output logic [3:0] o);
  leaf #(.C(C)) u (.o(o));
endmodule
module m2 import p::*; #(parameter cfg_t C = '0) (output logic [3:0] o);
  if (1) begin : gb
    m3 #(.C(C)) u (.o(o));
  end
endmodule
module m1 import p::*; #(parameter cfg_t C = '0) (output logic [3:0] o);
  m2 #(.C(C)) u (.o(o));
endmodule
module dut import p::*; (output logic [3:0] o);
  localparam cfg_t L = '{a: 4'hc, b: 4'h6};
  m1 #(.C(L)) u (.o(o));
endmodule
