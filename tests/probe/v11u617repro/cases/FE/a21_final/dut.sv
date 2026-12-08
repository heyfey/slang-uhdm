module top #(parameter int W = 5) (input logic [W-1:0] a);
  final foreach (a[k]) $display(a[k]);
endmodule
