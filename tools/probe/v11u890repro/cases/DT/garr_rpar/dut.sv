module top(input a, output b);
  parameter real RP = 1.5;
  wire [1:0] bb;
  not #(RP) g[1:0] (bb, {a, a});
endmodule
