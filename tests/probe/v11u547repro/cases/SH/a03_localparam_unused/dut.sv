// ownParamDropsImportCopy547: v11u547 attack SH/a03_localparam_unused
package p;
  parameter int N = 3;
  parameter int M = 2;
endpackage
module dut(output logic [7:0] y);
  import p::*;
  localparam int N = 12;
  assign y = M;
endmodule
