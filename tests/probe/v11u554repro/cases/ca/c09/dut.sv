// an ascending range
package q;
  localparam [0:7] ASC = 8'(6);
endpackage
module dut (input logic [7:0] a, output logic y);
  assign y = a == q::ASC;
endmodule
