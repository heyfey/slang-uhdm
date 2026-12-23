// phantomKeepsImportUnderNamedParent643: grid PS p23_two_inst
package p;
  localparam int unsigned W = 10;
endpackage
module mid import p::*; #(parameter int unsigned W = 9) (output logic [31:0] y);
  assign y = W;
endmodule
module dut #(parameter int unsigned W = 7) (output logic [31:0] y, output logic [31:0] z);
  mid u_a (.y(y));
  mid #(.W(3)) u_b (.y(z));
endmodule
