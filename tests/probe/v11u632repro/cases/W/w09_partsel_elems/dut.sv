module leaf(input [3:0] pa, output qz);
  assign qz = ^pa;
endmodule
module top(input [3:0] bq, output r);
  leaf ux({bq[1:0], bq[3:2]}, r);
endmodule
