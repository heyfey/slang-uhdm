// phantomKeepsImportUnderNamedParent643: grid PS p27_body_shadow_range
package p;
  localparam int unsigned W = 10;
endpackage
module mid (output logic [31:0] y, output logic [31:0] z);
  import p::*;
  localparam int unsigned W = 9;
  logic [W-1:0] r;
  assign r = '1;
  assign y = W;
  assign z = r;
endmodule
module dut #(parameter int unsigned W = 7) (output logic [31:0] y, output logic [31:0] z);
  mid u_mid (.y(y), .z(z));
endmodule
