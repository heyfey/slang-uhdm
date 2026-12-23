module c #(parameter B = 1) (output [7:0] o);
  assign o = 8'(B) - 8'd1;
endmodule
module top(output [7:0] o1, output [7:0] o2);
  c #(.B(3)) u1(.o(o1));
  c #(.B(200)) u2(.o(o2));
endmodule
