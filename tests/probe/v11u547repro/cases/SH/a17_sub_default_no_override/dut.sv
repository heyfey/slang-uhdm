// ownParamPhantomElabPa547: v11u547 attack SH/a17_sub_default_no_override
package p;
  parameter int N = 3;
endpackage
module sub import p::*; #(parameter int N = 4) (output logic [7:0] y);
  logic [N-1:0] r;
  assign r = '1;
  assign y = r;
endmodule
module dut(output logic [7:0] y);
  sub u (.y(y));
endmodule
