module top;
  logic a, b, y;
  always_comb if (a && b) y = 1'b1; else y = 1'b0;
endmodule
