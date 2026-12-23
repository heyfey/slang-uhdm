// a parameter width (not localparam) and a parameter-keyword constant
package q;
  parameter int W = 12;
  parameter [W-1:0] PW = W'(5);
endpackage
module dut (input logic [11:0] a, output logic y);
  assign y = a != q::PW;
endmodule
