module sub #(parameter R = 4'b0)(input a, output [3:0] o);
  assign o = (a & a) ^ R;
endmodule
module top(input a, output [3:0] o);
  sub uP(.a(a), .o(o));
endmodule
