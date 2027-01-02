module sub(input a, output [1:0] bb);
  reg [3:0] rg;
  buf #rg g[1:0] (bb, {a, a});
endmodule
module top(input a, output [1:0] b);
  sub u(a, b);
endmodule
