// ownParamNoImportFold547: v11u547 attack SH/a18_genblock_local
package p;
  parameter int N = 3;
endpackage
module dut import p::*; (output logic [7:0] y);
  if (1) begin : g
    localparam int N = 6;
    assign y = N;
  end
endmodule
