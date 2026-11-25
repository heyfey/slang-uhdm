module child #(parameter string msg = "none") (input a, output y);
  assign y = a;
endmodule
module dut(input [1:0] a, output [1:0] y);
  child #(.msg("one")) u0 (.a(a[0]), .y(y[0]));
  child #(.msg("two")) u1 (.a(a[1]), .y(y[1]));
endmodule
