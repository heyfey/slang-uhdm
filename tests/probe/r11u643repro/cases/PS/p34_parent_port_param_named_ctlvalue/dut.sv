// phantomKeepsImportUnderNamedParent643: grid PS p34_parent_port_param_named_ctlvalue
package p;
  localparam int unsigned W = 10;
endpackage
module mid import p::*; #(parameter int unsigned W = 9) (output logic [31:0] y);
  assign y = W;
endmodule
module dut #(parameter int unsigned W = 10) (output logic [31:0] y);
  mid u_mid (.y(y));
endmodule
