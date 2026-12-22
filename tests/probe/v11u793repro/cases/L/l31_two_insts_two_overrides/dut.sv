module sub #(parameter Q = 4'b0000) (output [7:0] a);
  assign a = Q;
endmodule
module top(output [7:0] o0, output [7:0] o1, output [7:0] o2);
  sub #(.Q(4'b1x0x)) u0(.a(o0));
  sub #(.Q(3'bz01)) u1(.a(o1));
  sub u2(.a(o2));
endmodule
