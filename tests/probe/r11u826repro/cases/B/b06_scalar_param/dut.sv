// § arrElemBoundReduceEnc826 (boundary): the same bound on a SCALAR package
// parameter is built elsewhere and was equal before the law.
package r_pkg;
  parameter int unsigned W = 3;
  parameter logic [W-1:0] SEL = 3'd5;
endpackage
module top import r_pkg::*; (output logic o);
  assign o = 1'b0;
endmodule
