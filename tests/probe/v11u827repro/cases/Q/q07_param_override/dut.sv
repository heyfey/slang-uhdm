`define INSTW(n, w, s) sub #(.W(w)) n (.a(s), .b(e), .y(y));
module dut(input logic [1:0] x, input logic e, output logic [1:0] y);
  `INSTW(u_a, 2, x)
endmodule
module sub #(parameter int W = 1) (input logic [W-1:0] a, input logic b, output logic [W-1:0] y);
  assign y = b ? a : ~a;
endmodule
