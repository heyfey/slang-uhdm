module c #(parameter B = 1) (output [7:0] o);
  assign o = B;
endmodule
module top(output [7:0] o1, output [7:0] o2);
  localparam P3 = 3;
  localparam P5 = 5;
  c #(.B(P3 + P5)) u1(.o(o1));
  c #(.B(P3)) u2(.o(o2));
endmodule
