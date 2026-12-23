interface cif(input [1:0] pa, input pb);
  logic sg;
  assign sg = ^pa ^ pb;
endinterface
module top(input m0, input m1, input k, output r);
  cif ci({m1, m0}, k);
  assign r = ci.sg;
endmodule
