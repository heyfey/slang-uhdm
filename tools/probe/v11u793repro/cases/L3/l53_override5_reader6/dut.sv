module sub #(parameter Q = 3'bz1x) (output [5:0] a);
  assign a = Q;
endmodule
module top(output [5:0] o);
  sub #(.Q(5'b1x1z0)) u1(.a(o));
endmodule
