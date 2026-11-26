// ownParamPhantomElabPa547: v11u547 attack SH/a04_nested_override
package p;
  parameter int N = 3;
endpackage
module sub import p::*; #(parameter int N = 4) (output logic [7:0] y);
  assign y = N + 1;
endmodule
module dut(output logic [7:0] y0, output logic [7:0] y1, output logic [7:0] y2);
  sub #(.N(10)) u0 (.y(y0));
  sub #(.N(20)) u1 (.y(y1));
  sub u2 (.y(y2));
endmodule
