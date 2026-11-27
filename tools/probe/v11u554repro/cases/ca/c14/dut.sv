// one-bit range with a size cast
package q;
  localparam [0:0] ONE = 1'(1);
endpackage
module dut (input logic a, output logic y);
  assign y = a == q::ONE;
endmodule
