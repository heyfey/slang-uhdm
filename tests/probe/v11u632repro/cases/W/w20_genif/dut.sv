module leaf(input [1:0] pa, input pb, output qz);
  assign qz = ^pa ^ pb;
endmodule
module top #(parameter bit EN = 1) (input m0, input m1, input k, output r);
  if (EN) begin : gy
    leaf ux({m1, m0}, k, r);
  end
endmodule
