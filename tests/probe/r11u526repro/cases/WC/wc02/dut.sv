// cast wider than the literal: x msb pads with x, 0/1 msb pads with 0
package p;
  localparam W = 12;
  localparam A = (W)'('bx1?);
  localparam B = (W)'('b1?0);
  localparam C = (W)'(4'b?1);
endpackage
module top import p::*; (input logic [11:0] a, output logic y1, y2, y3);
  assign y1 = a inside {A};
  assign y2 = a inside {B};
  assign y3 = a inside {C};
endmodule
