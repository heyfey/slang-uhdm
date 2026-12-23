// phantomKeepsImportUnderNamedParent643: grid PS p17_parent_imports_other_pkg
package q;
  localparam int unsigned W = 11;
endpackage
package p;
  localparam int unsigned W = 10;
endpackage
module mid import p::*; #(parameter int unsigned W = 9) (output logic [31:0] y);
  assign y = W;
endmodule
module dut import q::*; (output logic [31:0] y);
  mid u_mid (.y(y));
endmodule
