module top(input a, output b);
  parameter P = 2;
  parameter Q = 3;
  wire [1:0] bb;
  not #(P,Q) g[1:0] (bb, {a, a});
endmodule
