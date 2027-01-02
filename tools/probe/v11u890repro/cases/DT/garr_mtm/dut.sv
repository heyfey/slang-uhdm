module top(input a, output b);
  wire [1:0] bb;
  not #(1:2:3) g[1:0] (bb, {a, a});
endmodule
