// § ownParamDropsImportCopy547: a shadowed name read in an indexed part-select width
package p;
  localparam int N = 3;
  localparam int M = 4;
endpackage
module dut import p::*; (input logic [15:0] a, output logic [8:0] q, output logic [3:0] z);
  localparam int N = 9;
  assign q = a[1 +: N];
  assign z = M;
endmodule
