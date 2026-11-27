// range narrower than the cast
package q;
  localparam [3:0] NAR = 8'('hff);
endpackage
module dut (input logic [3:0] a, output logic y);
  assign y = a == q::NAR;
endmodule
