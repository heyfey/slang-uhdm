// § ownParamDropsImportCopy547: a shadowed name read in a for-loop bound
package p;
  localparam int N = 3;
  localparam int M = 4;
endpackage
module dut import p::*; (input logic [15:0] a, output logic [15:0] q);
  localparam int N = 9;
  always_comb begin
    q = '0;
    for (int i = 0; i < N; i++) q[i] = a[i];
  end
endmodule
