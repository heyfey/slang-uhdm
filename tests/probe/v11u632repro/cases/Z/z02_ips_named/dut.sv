module leaf(input [5:0] pa, input pb, output qz);
  assign qz = ^pa ^ pb;
endmodule
module top(input [3:0] bq, input [1:0] cq, input k, output r);
  leaf ux(.pa({bq[2+:2], cq, bq[1:0]}), .pb(k), .qz(r));
endmodule
