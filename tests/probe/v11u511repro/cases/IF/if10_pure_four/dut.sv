module top;
  logic a, b, c, d, y;
  always_comb if (a &&& b &&& c &&& d) y = 1'b1; else y = 1'b0;
endmodule
