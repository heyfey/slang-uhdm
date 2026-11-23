module mod(input x, output y);
endmodule
module top;
  logic p, q, r, y1, y2, y3;
  mod a(.x(p), .y(y1)), b(.x(q), .y(y2)), c(.x(r), .y(y3));
endmodule
