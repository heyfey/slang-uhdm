// phantomKeepsImportUnderNamedParent643: grid PS p13_parent_own_override
package p;
  localparam int unsigned W = 10;
endpackage
module mid import p::*; #(parameter int unsigned W = 9) (output logic [31:0] y);
  assign y = W;
endmodule
module dut #(parameter int unsigned W = 7) (output logic [31:0] y);
  mid #(.W(5)) u_mid (.y(y));
endmodule
