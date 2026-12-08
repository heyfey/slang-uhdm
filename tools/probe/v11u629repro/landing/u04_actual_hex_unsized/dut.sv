module c #(parameter B = 1) (output [7:0] o);
  assign o = B;
endmodule
module top(output [7:0] o1, output [7:0] o2);
  c #(.B('h3)) u1(.o(o1));
  c #(.B('h7)) u2(.o(o2));
endmodule
