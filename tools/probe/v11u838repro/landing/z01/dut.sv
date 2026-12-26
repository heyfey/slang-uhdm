// the design's own listing: two modules nobody instantiates, a module
// instantiated only in a branch that is not taken, a module with
// parameters without defaults that is instantiated, an interface and a
// package beside them
package pk;
  typedef logic [3:0] nib_t;
endpackage
interface bus_if;
  logic v;
endinterface
module leaf #(parameter int W) (input logic [W-1:0] i, output logic [W-1:0] o);
  assign o = ~i;
endmodule
module unused_child(input logic a, output logic b);
  assign b = a;
endmodule
module top_a(input logic [3:0] i, output logic [3:0] o);
  leaf #(.W(4)) u (.i(i), .o(o));
  if (0) begin : never
    unused_child c (.a(i[0]), .b());
  end
endmodule
module top_b import pk::*; (input nib_t x, output nib_t y);
  bus_if b ();
  assign b.v = x[0];
  assign y = {3'b0, b.v};
endmodule
