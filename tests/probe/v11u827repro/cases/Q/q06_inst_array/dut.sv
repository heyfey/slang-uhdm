`define ARR(n, s) sub n [1:0] (.a(s), .b(e), .y(yy));
module dut(input logic [1:0] x, input logic e, output logic [1:0] yy);
  `ARR(u_a, x)
endmodule
module sub #(parameter int W = 1) (input logic [W-1:0] a, input logic b, output logic [W-1:0] y);
  assign y = b ? a : ~a;
endmodule
