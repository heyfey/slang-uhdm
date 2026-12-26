`define TWO u_1 (.a(x), .b(e), .y(y1)), u_2 (.a(x), .b(e), .y(y2))
module dut(input logic x, input logic e, output logic y1, output logic y2);
  sub `TWO;
endmodule
module sub #(parameter int W = 1) (input logic [W-1:0] a, input logic b, output logic [W-1:0] y);
  assign y = b ? a : ~a;
endmodule
