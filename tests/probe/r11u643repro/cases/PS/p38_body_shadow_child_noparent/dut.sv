// phantomKeepsImportUnderNamedParent643: grid PS p38_body_shadow_child_noparent
package p;
  localparam int unsigned W = 10;
endpackage
module mid (output logic [31:0] y);
  import p::*;
  localparam int unsigned W = 9;
  assign y = W;
endmodule
module dut (output logic [31:0] y);
  mid u_mid (.y(y));
endmodule
