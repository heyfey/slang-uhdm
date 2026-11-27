// the ranged cast parameter read by another package parameter only
package q;
  localparam [5:0] BASE = 6'(7);
  localparam int NEXT = BASE + 1;
endpackage
module dut (output logic [31:0] o);
  assign o = q::NEXT;
endmodule
