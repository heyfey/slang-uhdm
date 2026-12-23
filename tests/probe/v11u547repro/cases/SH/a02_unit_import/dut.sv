// ownParamDropsImportCopy547: v11u547 attack SH/a02_unit_import
package p;
  parameter int N = 3;
endpackage
import p::*;
module dut #(parameter int N = 6) (output logic [7:0] y);
  assign y = N;
endmodule
