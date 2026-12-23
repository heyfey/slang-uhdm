module sub(output logic sg);
  assign sg = 1'b1;
endmodule
module leaf(input [1:0] pa, input pb, output qz);
  assign qz = ^pa ^ pb;
endmodule
module top(input m0, input k, output r);
  sub su(.sg());
  leaf ux({su.sg, m0}, k, r);
endmodule
