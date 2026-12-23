// phantomKeepsImportUnderNamedParent643: grid PS p12_grandparent_own
package p;
  localparam int unsigned W = 10;
endpackage
module mid import p::*; #(parameter int unsigned W = 9) (output logic [31:0] y);
  assign y = W;
endmodule
module mid2 (output logic [31:0] y);
  mid u_mid (.y(y));
endmodule
module dut #(parameter int unsigned W = 7) (output logic [31:0] y);
  mid2 u_mid2 (.y(y));
endmodule
