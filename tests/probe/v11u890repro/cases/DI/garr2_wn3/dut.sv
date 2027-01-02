module top(input a, output b);
  wire [3:0] iv = 3;
  wire [1:0] bb;
  buf #(iv, 2) g[1:0] (bb, {a, a});
endmodule
