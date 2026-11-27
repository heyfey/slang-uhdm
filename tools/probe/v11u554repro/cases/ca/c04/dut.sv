// range wider than the cast
package q;
  localparam [15:0] WID = 4'(9);
endpackage
module dut (input logic [15:0] a, output logic y);
  assign y = a == q::WID;
endmodule
