// phantomKeepsImportUnderNamedParent643: grid PS p19_parent_imports_unused
package q;
  localparam int unsigned Z = 11;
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
