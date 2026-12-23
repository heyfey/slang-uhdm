module c #(parameter B = 1) (output [31:0] o);
  assign o = B;
endmodule
module top(output [31:0] o1, output [31:0] o2);
  c #(.B(100000)) u1(.o(o1));
  c #(.B(7)) u2(.o(o2));
endmodule
