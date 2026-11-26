// ownParamDropsImportCopy547: v11u547 attack SH/a14_pkg_shadow_pkg
package p;
  parameter int N = 3;
endpackage
package q;
  import p::*;
  parameter int N = 9;
  parameter int M = N + 1;
endpackage
module dut(output logic [7:0] y);
  assign y = q::M;
endmodule
