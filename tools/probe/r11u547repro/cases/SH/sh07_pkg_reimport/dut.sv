// § ownParamDropsImportCopy547: a package declaring a name it also wildcard-imports
package p;
  parameter int N = 3;
  parameter int M = 4;
endpackage
package q;
  import p::*;
  parameter int N = 7;
endpackage
module dut import q::*; (output logic [7:0] y);
  assign y = N;
endmodule
