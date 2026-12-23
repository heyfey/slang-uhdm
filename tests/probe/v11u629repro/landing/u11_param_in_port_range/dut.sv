module c #(parameter B = 1) (output [B-1:0] o);
  assign o = '0;
endmodule
module top(output [2:0] o1, output [6:0] o2);
  c #(.B(3)) u1(.o(o1));
  c #(.B(7)) u2(.o(o2));
endmodule
