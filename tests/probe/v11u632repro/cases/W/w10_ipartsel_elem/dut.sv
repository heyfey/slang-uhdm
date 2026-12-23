module leaf(input [3:0] pa, output qz);
  assign qz = ^pa;
endmodule
module top(input [3:0] bq, input [1:0] cq, output r);
  leaf ux({bq[2+:2], cq}, r);
endmodule
