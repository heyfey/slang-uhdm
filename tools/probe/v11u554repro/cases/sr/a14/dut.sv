// a relay whose top pattern is positional with a default member
package p;
  typedef struct packed { logic [7:0] a; logic [7:0] b; logic [7:0] c; } cfg_t;
endpackage
module leaf import p::*; #(parameter cfg_t C = '0) (output logic [7:0] o);
  assign o = C.c;
endmodule
module mid import p::*; #(parameter cfg_t C = '0) (output logic [7:0] o);
  leaf #(.C(C)) u (.o(o));
endmodule
module dut import p::*; (output logic [7:0] o);
  localparam cfg_t L = '{8'd1, 8'd2, 8'd3};
  localparam cfg_t D = '{default: 8'h5};
  mid #(.C(L)) m (.o(o));
  logic [7:0] o2;
  mid #(.C(D)) m2 (.o(o2));
endmodule
