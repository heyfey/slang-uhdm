// ownParamPhantomElabPa547: v11u547 attack SH/a15_bit_width_typed
package p;
  parameter logic [3:0] N = 4'd3;
endpackage
module dut import p::*; #(parameter logic [7:0] N = 8'd200) (output logic [7:0] y);
  assign y = N;
endmodule
