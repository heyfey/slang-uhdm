// ownParamDropsImportCopy547: v11u547 attack SH/a20_program
package p;
  parameter int N = 3;
endpackage
module dut import p::*; #(parameter int N = 2, parameter int M = N * 3) (output logic [7:0] y);
  assign y = M;
endmodule
