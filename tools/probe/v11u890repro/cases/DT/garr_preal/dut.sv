module top(input a, output b);
  wire [1:0] bb;
  not #(0.1) g[1:0] (bb, {a, a});
endmodule
