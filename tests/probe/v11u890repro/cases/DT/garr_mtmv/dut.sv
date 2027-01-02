module top(input a, output b);
  integer iv = 1;
  wire [1:0] bb;
  not #(iv:2:3) g[1:0] (bb, {a, a});
endmodule
