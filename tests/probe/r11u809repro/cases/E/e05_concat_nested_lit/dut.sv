module m(input [3:0] i, output [3:0] o);
  assign o = i;
endmodule
module mid (input [2:0] b, input b2, output [3:0] o);
  m u({{b[1:0], 1'b1}, b2}, o);
endmodule
