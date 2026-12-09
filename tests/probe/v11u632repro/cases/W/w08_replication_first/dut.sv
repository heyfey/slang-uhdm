module leaf(input [3:0] pa, output qz);
  assign qz = ^pa;
endmodule
module top(input [1:0] m, output r);
  leaf ux({2{m}}, r);
endmodule
