// ownParamPhantomElabPa547: v11u547 attack SH/a11_string
package p;
  parameter string S = "pk";
endpackage
module dut import p::*; #(parameter string S = "own") (output logic [7:0] y);
  assign y = S.len();
endmodule
