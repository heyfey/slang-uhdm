module top(input a, output b);
  parameter P = 2;
  wire [1:0] bb;
  not #(P+1) g[1:0] (bb, {a, a});
endmodule
