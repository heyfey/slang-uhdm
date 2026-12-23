// nested size casts
package q;
  localparam [9:0] NST = 10'(4'(3));
endpackage
module dut (input logic [9:0] a, output logic y);
  assign y = a == q::NST;
endmodule
