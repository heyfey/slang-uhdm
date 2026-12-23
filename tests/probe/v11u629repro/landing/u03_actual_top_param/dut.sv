module c #(parameter B = 1) (output [7:0] o);
  assign o = B;
endmodule
module top #(parameter T = 3) (output [7:0] o1, output [7:0] o2);
  c #(.B(T)) u1(.o(o1));
  c #(.B(7)) u2(.o(o2));
endmodule
