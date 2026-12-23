// ownParamPhantomElabPa547: v11u547 attack SH/h04_two_pkgs_override
package p;
  parameter int N = 3;
endpackage
package q;
  parameter int N = 7;
endpackage
module sub import p::*, q::*; #(parameter int N = 5) (output logic [7:0] y);
  assign y = N;
endmodule
module dut(output logic [7:0] y0, output logic [7:0] y1);
  sub #(.N(9)) u0 (.y(y0));
  sub u1 (.y(y1));
endmodule
