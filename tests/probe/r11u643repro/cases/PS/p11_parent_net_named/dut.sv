// phantomKeepsImportUnderNamedParent643: grid PS p11_parent_net_named
package p;
  localparam int unsigned W = 10;
endpackage
module mid import p::*; #(parameter int unsigned W = 9) (output logic [31:0] y);
  assign y = W;
endmodule
module dut (output logic [31:0] y);
  logic [3:0] W;
  assign W = '0;
  mid u_mid (.y(y));
endmodule
