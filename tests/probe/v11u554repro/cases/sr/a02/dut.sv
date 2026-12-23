// struct parameter relayed two hops positionally
package p;
  typedef struct packed { int unsigned x; int unsigned y; } pt_t;
endpackage
module leaf import p::*; #(parameter pt_t P = '0) (output logic [31:0] o);
  assign o = P.x ^ P.y;
endmodule
module mid import p::*; #(parameter pt_t P = '0) (output logic [31:0] o);
  leaf #(P) u (.o(o));
endmodule
module dut import p::*; (output logic [31:0] o);
  localparam pt_t Q = '{x: 5, y: 9};
  mid #(Q) m (.o(o));
endmodule
