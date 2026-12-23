module top;
  logic a, b, c, d, y;
  assign y = a &&& b &&& c &&& d ? 1'b1 : 1'b0;
endmodule
