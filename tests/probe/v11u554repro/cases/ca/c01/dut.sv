// ranged untyped package parameter, literal width cast, read qualified
package q;
  parameter [7:0] ALPHA = 8'(3);
endpackage
module dut (input logic [7:0] a, output logic y);
  assign y = a == q::ALPHA;
endmodule
