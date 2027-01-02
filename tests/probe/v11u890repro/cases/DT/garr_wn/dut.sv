module top(input a, output b);
  wire [3:0] wn;
  wire [1:0] bb;
  not #(wn) g[1:0] (bb, {a, a});
endmodule
