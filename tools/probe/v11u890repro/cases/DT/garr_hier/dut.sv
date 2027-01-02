module top(input a, output b);
  integer iv = 1;
  wire [1:0] bb;
  not #(top.iv) g[1:0] (bb, {a, a});
endmodule
