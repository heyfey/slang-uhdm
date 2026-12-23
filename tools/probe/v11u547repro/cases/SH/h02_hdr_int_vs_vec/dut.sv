// ownParamPhantomElabPa547: v11u547 attack SH/h02_hdr_int_vs_vec
package p;
  parameter logic [3:0] N = 4'd3;
endpackage
module dut import p::*; #(parameter int N = 77) (output logic [7:0] y);
  assign y = N;
endmodule
