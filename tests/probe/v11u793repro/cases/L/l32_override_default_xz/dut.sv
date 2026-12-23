module sub #(parameter Q = 4'b1x0x) (output [7:0] a);
  assign a = Q;
endmodule
module top(output [7:0] o0, output [7:0] o1);
  sub #(.Q(4'b1101)) u0(.a(o0));
  sub u1(.a(o1));
endmodule
