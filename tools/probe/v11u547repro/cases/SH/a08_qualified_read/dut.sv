// ownParamNoImportFold547: v11u547 attack SH/a08_qualified_read
package p;
  parameter int N = 3;
endpackage
module dut import p::*; #(parameter int N = 6) (output logic [7:0] y, output logic [7:0] z);
  assign y = N;
  assign z = p::N;
endmodule
