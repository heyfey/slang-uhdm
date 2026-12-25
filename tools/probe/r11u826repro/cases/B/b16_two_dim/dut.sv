// § arrElemBoundReduceEnc826: a two-dimensional array parameter; the bound
// is golden's, the parameter's size (golden 4, ours 2) is another cause.
package r_pkg;
  parameter int unsigned W = 3;
  parameter logic [W-1:0] SEL [2][2] = '{'{3'd5, 3'd6}, '{3'd1, 3'd2}};
endpackage
module top import r_pkg::*; (output logic o);
  assign o = 1'b0;
endmodule
