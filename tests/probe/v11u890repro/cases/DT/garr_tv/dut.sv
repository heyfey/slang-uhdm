module top(input a, output b);
  time tv;
  wire [1:0] bb;
  not #(tv) g[1:0] (bb, {a, a});
endmodule
