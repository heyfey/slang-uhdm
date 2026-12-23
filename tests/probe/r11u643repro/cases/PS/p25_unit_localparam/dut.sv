// phantomKeepsImportUnderNamedParent643: grid PS p25_unit_localparam
localparam int unsigned W = 7;
package p;
  localparam int unsigned W = 10;
endpackage
module mid import p::*; #(parameter int unsigned W = 9) (output logic [31:0] y);
  assign y = W;
endmodule
module dut (output logic [31:0] y);
  mid u_mid (.y(y));
endmodule
