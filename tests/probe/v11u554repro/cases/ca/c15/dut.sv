// a 64-bit range with a wide size cast
package q;
  localparam [63:0] BIG = 64'('h1234_5678_9abc);
endpackage
module dut (input logic [63:0] a, output logic y);
  assign y = a == q::BIG;
endmodule
