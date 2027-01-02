`define DL 3
module top(input a, output b);
  wire [1:0] bb;
  not #`DL g[1:0] (bb, {a, a});
endmodule
