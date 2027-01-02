module top(input a, output b);
  integer iv = 1;
  wire [3:0] wn;
  wire [1:0] bb;
  not #(iv,wn) g[1:0] (bb, {a, a});
endmodule
