module top(input a, output b);
  localparam L = 4;
  wire [1:0] bb;
  not #L g[1:0] (bb, {a, a});
endmodule
