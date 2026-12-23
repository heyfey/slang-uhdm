// hex wildcard literal (abstains: hexToBin has no wildcard digit)
package p;
  localparam W = 16;
  localparam A = (W)'('h0_c??);
endpackage
module top import p::*; (input logic [15:0] a, output logic y1);
  assign y1 = a inside {A};
endmodule
