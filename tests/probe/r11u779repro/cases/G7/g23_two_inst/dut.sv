module sub #(parameter R = 4'b0)(input a, output o);
  assign o = a ^ a ^ R[0];
endmodule
module top(input a, output [1:0] o);
  sub uP(.a(a), .o(o[0]));
  sub uQ(.a(a), .o(o[1]));
endmodule
