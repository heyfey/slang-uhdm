// ownParamDropsImportCopy547: v11u547 attack SH/a07_reexport
package p;
  parameter int N = 3;
endpackage
package q;
  import p::*;
  export p::*;
  parameter int M = 4;
endpackage
module dut import q::*; #(parameter int N = 11) (output logic [7:0] y, output logic [7:0] z);
  assign y = N;
  assign z = M;
endmodule
