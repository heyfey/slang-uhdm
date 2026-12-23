module c #(parameter A = 2, parameter [7:0] B = A) (output [7:0] o);
  assign o = 8'(B);
endmodule
module top(output [7:0] o1, output [7:0] o2);
  c #(.B('d3)) u1(.o(o1));
  c #(.B(7)) u2(.o(o2));
endmodule
