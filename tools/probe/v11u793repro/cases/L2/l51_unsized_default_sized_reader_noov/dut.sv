module sub #(parameter Q = 'b0000) (output [7:0] a);
  assign a = Q;
endmodule
module top(output [7:0] o);
  sub #(.Q(4'b1101)) u(.a(o));
endmodule
