module top(input a, output b);
  real iv = 0.5;
  wire [1:0] bb;
  buf #(iv, 2) g[1:0] (bb, {a, a});
endmodule
