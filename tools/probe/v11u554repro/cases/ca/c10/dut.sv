// two packed dimensions on an untyped package localparam with a size cast
package q;
  localparam [1:0][3:0] TWO = 8'(3);
endpackage
module dut (input logic [7:0] a, output logic y);
  assign y = a == q::TWO;
endmodule
