// § ownParamDropsImportCopy547: the parameter written BEFORE the import
package p;
  parameter int N = 3;
  parameter int M = 4;
endpackage
module dut(output logic [7:0] y, output logic [7:0] z);
  localparam int N = 6;
  import p::*;
  assign y = N;
  assign z = M;
endmodule
