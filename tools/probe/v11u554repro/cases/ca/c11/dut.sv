// size cast of an expression of other package parameters
package q;
  localparam int A = 3;
  localparam int B = 4;
  localparam [6:0] SUM = 7'(A + B);
endpackage
module dut (input logic [6:0] a, output logic y);
  assign y = a == q::SUM;
endmodule
