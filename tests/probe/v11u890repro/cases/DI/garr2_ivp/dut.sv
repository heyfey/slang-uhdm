module top(input a, output b);
  parameter P = 3;
  integer iv = P;
  wire [1:0] bb;
  buf #(iv, 2) g[1:0] (bb, {a, a});
endmodule
