// ownParamPhantomElabPa547: v11u547 attack SH/a12_array_param
package p;
  parameter int A [2] = '{1, 2};
endpackage
module dut import p::*; #(parameter int A [2] = '{5, 6}) (output logic [7:0] y);
  assign y = A[0] + A[1];
endmodule
