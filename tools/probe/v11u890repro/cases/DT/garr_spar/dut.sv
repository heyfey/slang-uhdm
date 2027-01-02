module top(input a, output b);
  specparam SP = 5;
  wire [1:0] bb;
  not #SP g[1:0] (bb, {a, a});
endmodule
