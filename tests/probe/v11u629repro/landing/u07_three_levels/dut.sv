module c #(parameter B = 1) (output [7:0] o);
  assign o = B;
endmodule
module mid (output [7:0] o1, output [7:0] o2);
  c #(.B(3)) u1(.o(o1));
  c #(.B(7)) u2(.o(o2));
endmodule
module top(output [7:0] o1, output [7:0] o2);
  mid m(.o1(o1), .o2(o2));
endmodule
