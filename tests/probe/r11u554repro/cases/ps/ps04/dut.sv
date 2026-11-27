// an imported package parameter selected by a signal index, unqualified
package p;
  parameter logic [3:0][3:0] T = {4'h2, 4'h1, 4'h7, 4'h4};
  parameter logic [15:0] W = 16'h1234;
endpackage
module dut import p::*; (input logic [1:0] i, output logic [3:0] o);
  assign o = T[i];
endmodule
