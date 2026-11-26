// § ownParamDropsImportCopy547: shadowed name in a range and an instance override
package p;
  parameter int W = 3;
  parameter int K = 2;
endpackage
module leaf #(parameter int W = 1) (input logic [W-1:0] a, output logic [W-1:0] b);
  assign b = a;
endmodule
module dut import p::*; #(parameter int W = 4) (input logic [W-1:0] a, output logic [W-1:0] b);
  leaf #(.W(W + K - 2)) u (.a(a), .b(b));
endmodule
