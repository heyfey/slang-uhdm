// ownParamPhantomElabPa547: v11u547 attack SH/a16_localparam_body_used_twice
package p;
  parameter int N = 3;
endpackage
module dut(input logic [15:0] d, output logic [7:0] y, output logic [3:0] z);
  import p::*;
  localparam int N = 4;
  assign y = N;
  assign z = d[N +: 4];
endmodule
