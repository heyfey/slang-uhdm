// phantomKeepsImportUnderNamedParent643: grid PS p18_parent_explicit_import
package p;
  localparam int unsigned W = 10;
endpackage
module mid import p::*; #(parameter int unsigned W = 9) (output logic [31:0] y);
  assign y = W;
endmodule
module dut (output logic [31:0] y);
  import p::W;
  mid u_mid (.y(y));
endmodule
