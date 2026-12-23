// struct parameter relayed three hops by name: dut -> m1 -> m2 -> leaf
package p;
  typedef struct packed { logic [7:0] a; logic [15:0] b; } cfg_t;
endpackage
module leaf import p::*; #(parameter cfg_t CFG = '0) (output logic [15:0] o);
  assign o = CFG.b + CFG.a;
endmodule
module m2 import p::*; #(parameter cfg_t CFG = '0) (output logic [15:0] o);
  leaf #(.CFG(CFG)) u (.o(o));
endmodule
module m1 import p::*; #(parameter cfg_t CFG = '0) (output logic [15:0] o);
  m2 #(.CFG(CFG)) u (.o(o));
endmodule
module dut import p::*; (output logic [15:0] o);
  localparam cfg_t TOPC = '{a: 8'd3, b: 16'd500};
  m1 #(.CFG(TOPC)) inst (.o(o));
endmodule
