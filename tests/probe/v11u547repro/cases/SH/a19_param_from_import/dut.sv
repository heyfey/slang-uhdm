// ownParamPhantomElabPa547: v11u547 attack SH/a19_param_from_import
package p;
  parameter int N = 3;
  parameter int W = 8;
endpackage
module dut import p::*; #(parameter int N = W - 2) (output logic [7:0] y);
  assign y = N;
endmodule
