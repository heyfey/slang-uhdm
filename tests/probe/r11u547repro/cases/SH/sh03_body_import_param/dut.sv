// § ownParamDropsImportCopy547: body import, then a body parameter of the same name
package p;
  parameter int N = 3;
  parameter int M = 4;
endpackage
module dut(output logic [7:0] y, output logic [7:0] z);
  import p::*;
  parameter int N = 6;
  assign y = N;
  assign z = M;
endmodule
