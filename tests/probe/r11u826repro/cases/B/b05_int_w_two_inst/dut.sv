// § arrElemBoundReduceEnc826: a signed int W, two instances of the importer.
package r_pkg;
  parameter int W = 3;
  parameter logic [W-1:0] SEL [3] = '{3'd5, 3'd6, 3'd7};
endpackage
module sub import r_pkg::*; (output logic o);
  assign o = 1'b1;
endmodule
module top (output logic o);
  sub u0 (.o(o));
  sub u1 (.o());
endmodule
