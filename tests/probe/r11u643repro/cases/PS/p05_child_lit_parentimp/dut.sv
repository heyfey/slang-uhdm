// phantomKeepsImportUnderNamedParent643: grid PS p05_child_lit_parentimp
package p;
  localparam int unsigned W = 10;
endpackage
module mid import p::*; #(parameter int unsigned W = 9) (output logic [31:0] y);
  assign y = W;
endmodule
module dut import p::*; (output logic [31:0] y);
  mid u_mid (.y(y));
endmodule
