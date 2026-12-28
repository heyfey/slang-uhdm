module sub #(parameter A0 = ~(4'b1010)) (output [7:0] o);
  assign o = A0;
endmodule
module top(output [7:0] o);
  sub u(.o(o));
endmodule
