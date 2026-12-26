`define BLK(n, s) logic w_``n; assign w_``n = s; sub n (.a(w_``n), .b(e), .y(y)); logic v_``n; assign v_``n = ~s;
module dut(input logic x, input logic e, output logic y);
  `BLK(u_a, x)
endmodule
module sub #(parameter int W = 1) (input logic [W-1:0] a, input logic b, output logic [W-1:0] y);
  assign y = b ? a : ~a;
endmodule
