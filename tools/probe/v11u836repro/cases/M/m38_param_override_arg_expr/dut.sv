`define I(N) sub2 #(.W(N + 1)) u(.a(a), .y(y));
module sub2 #(parameter W = 1) (input logic [W-1:0] a, output logic [W-1:0] y);
  assign y = a;
endmodule
module top(input logic [3:0] a, output logic [3:0] y);
  `I(3)
endmodule
