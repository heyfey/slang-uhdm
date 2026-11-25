module child #(parameter string msg = "none", parameter int W = 1) (input [W-1:0] a, output [W-1:0] y);
  assign y = a;
endmodule
module dut(input [1:0] a, output [1:0] y);
  child #(.msg("a message with spaces"), .W(2)) u (.a(a), .y(y));
endmodule
