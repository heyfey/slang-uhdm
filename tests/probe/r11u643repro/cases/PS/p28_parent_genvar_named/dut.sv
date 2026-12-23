// phantomKeepsImportUnderNamedParent643: grid PS p28_parent_genvar_named
package p;
  localparam int unsigned W = 10;
endpackage
module mid import p::*; #(parameter int unsigned W = 9) (output logic [31:0] y);
  assign y = W;
endmodule
module dut (output logic [31:0] y);
  for (genvar W = 0; W < 1; W++) begin : g
    mid u_mid (.y(y));
  end
endmodule
