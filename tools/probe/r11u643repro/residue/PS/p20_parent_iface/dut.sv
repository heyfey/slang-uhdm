// phantomKeepsImportUnderNamedParent643: grid PS p20_parent_iface
package p;
  localparam int unsigned W = 10;
endpackage
interface mid import p::*; #(parameter int unsigned W = 9) ();
  logic [W-1:0] s;
endinterface
module dut #(parameter int unsigned W = 7) (output logic [31:0] y);
  mid u_mid ();
  assign y = $bits(u_mid.s);
endmodule
