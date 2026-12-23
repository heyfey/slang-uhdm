// § ownParamDropsImportCopy547: a shadowed name read in the shadowing value equals the package's
package p;
  localparam int N = 3;
  localparam int M = 4;
endpackage
module dut import p::*; (input logic [15:0] a, output logic [2:0] q, output logic [7:0] y);
  localparam int N = 3;
  assign q = a[1 +: N];
  assign y = N;
endmodule
