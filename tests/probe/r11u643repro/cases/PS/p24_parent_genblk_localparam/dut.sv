// phantomKeepsImportUnderNamedParent643: grid PS p24_parent_genblk_localparam
package p;
  localparam int unsigned W = 10;
endpackage
module mid import p::*; #(parameter int unsigned W = 9) (output logic [31:0] y);
  assign y = W;
endmodule
module dut (output logic [31:0] y);
  if (1) begin : g
    localparam int unsigned W = 7;
    mid u_mid (.y(y));
  end
endmodule
