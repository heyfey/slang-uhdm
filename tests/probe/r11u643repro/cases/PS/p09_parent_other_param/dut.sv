// phantomKeepsImportUnderNamedParent643: grid PS p09_parent_other_param
package p;
  localparam int unsigned W = 10;
endpackage
module mid import p::*; #(parameter int unsigned W = 9) (output logic [31:0] y);
  assign y = W;
endmodule
module dut #(parameter int unsigned X = 7) (output logic [31:0] y);
  mid u_mid (.y(y));
endmodule
