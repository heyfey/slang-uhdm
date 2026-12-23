// two instances of the middle: one relays a pattern, one a different pattern
package p;
  typedef struct packed { int unsigned a; int unsigned b; } cfg_t;
endpackage
module leaf import p::*; #(parameter cfg_t C = '0) (output logic [31:0] o);
  assign o = C.a - C.b;
endmodule
module mid import p::*; #(parameter cfg_t C = '0) (output logic [31:0] o);
  leaf #(.C(C)) u (.o(o));
endmodule
module dut import p::*; (output logic [31:0] o1, output logic [31:0] o2);
  localparam cfg_t L1 = '{a: 10, b: 1};
  localparam cfg_t L2 = '{a: 20, b: 2};
  mid #(.C(L1)) ma (.o(o1));
  mid #(.C(L2)) mb (.o(o2));
endmodule
