module c #(parameter A = 1, parameter B = 2) (output [7:0] o);
  assign o = A + B;
endmodule
module top(output [7:0] o1, output [7:0] o2);
  c #(.A(3), .B(4)) u1(.o(o1));
  c #(.A(5), .B(6)) u2(.o(o2));
endmodule
