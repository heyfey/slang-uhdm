module top(input a, output b);
  real rv;
  wire [1:0] bb;
  not #rv g[1:0] (bb, {a, a});
endmodule
