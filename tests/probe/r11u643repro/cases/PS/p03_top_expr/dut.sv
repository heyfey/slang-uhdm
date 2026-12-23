// phantomKeepsImportUnderNamedParent643: grid PS p03_top_expr
package p;
  localparam int unsigned Words = 1024;
  localparam int unsigned W = $clog2(Words);
endpackage
module dut import p::*; #(parameter int unsigned W = 9) (output logic [31:0] y);
  assign y = W;
endmodule
