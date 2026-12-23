module sub #(parameter E = 4'd0)(input a, output o);
  assign o = a ^ E[0];
endmodule
module top(input a, output o);
  sub #(.E(4'b10x1)) uE(.a(a), .o(o));
endmodule
