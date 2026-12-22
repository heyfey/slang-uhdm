module sub #(parameter Q = 4'b0000) (output [7:0] a);
  assign a = Q;
endmodule
module top(output [7:0] o);
  sub #(.Q(4'sb1x0x)) u(.a(o));
endmodule
