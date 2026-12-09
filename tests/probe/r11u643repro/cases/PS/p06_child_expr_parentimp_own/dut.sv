// phantomKeepsImportUnderNamedParent643: grid PS p06_child_expr_parentimp_own
package p;
  localparam int unsigned Words = 1024;
  localparam int unsigned W = $clog2(Words);
endpackage
module mid import p::*; #(parameter int unsigned W = 9) (output logic [31:0] y);
  assign y = W;
endmodule
module dut import p::*; #(parameter int unsigned W = 9) (output logic [31:0] y);
  mid u_mid (.y(y));
endmodule
