// ownParamPhantomElabPa547: v11u547 attack SH/h07_wider_used_in_dim
package p;
  parameter logic [3:0] N = 4'd2;
endpackage
module dut import p::*; #(parameter logic [7:0] N = 8'd5) (input logic [7:0] d, output logic [7:0] y);
  logic [N-1:0] r;
  assign r = d[N-1:0];
  assign y = 8'(r);
endmodule
