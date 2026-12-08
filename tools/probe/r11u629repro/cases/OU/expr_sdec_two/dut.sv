module c #(parameter A = 2, parameter B = A + 1) (output [7:0] o);
  assign o = 8'(B);
endmodule
module top(output [7:0] o1, output [7:0] o2);
  c #(.B(4'd3)) u1(.o(o1));
  c #(.B(7)) u2(.o(o2));
endmodule
