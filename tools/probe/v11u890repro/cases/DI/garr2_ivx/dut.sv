module top(input a, output b);
  integer iv = 1 + 1;
  wire [1:0] bb;
  buf #(iv, 2) g[1:0] (bb, {a, a});
endmodule
