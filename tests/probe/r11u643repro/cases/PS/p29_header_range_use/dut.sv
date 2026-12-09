// phantomKeepsImportUnderNamedParent643: grid PS p29_header_range_use
package p;
  localparam int unsigned W = 10;
endpackage
module mid import p::*; #(parameter int unsigned W = 9) (output logic [W-1:0] y);
  assign y = '1;
endmodule
module dut #(parameter int unsigned W = 7) (output logic [8:0] y);
  mid u_mid (.y(y));
endmodule
