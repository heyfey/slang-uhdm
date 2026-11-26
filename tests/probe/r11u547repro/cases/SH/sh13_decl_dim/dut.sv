// § ownParamDropsImportCopy547: a shadowed name read in a declaration dimension
package p;
  localparam int N = 3;
  localparam int M = 4;
endpackage
module dut import p::*; (input logic [15:0] a, output logic [15:0] q);
  localparam int N = 9;
  logic [N-1:0] w;
  assign w = a[8:0];
  assign q = {7'b0, w};
endmodule
