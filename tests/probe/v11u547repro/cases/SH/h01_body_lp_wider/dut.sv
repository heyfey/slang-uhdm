// ownParamPhantomElabPa547: v11u547 attack SH/h01_body_lp_wider
package p;
  parameter logic [3:0] N = 4'd3;
endpackage
module dut(output logic [7:0] y);
  import p::*;
  localparam logic [7:0] N = 8'd200;
  assign y = N;
endmodule
